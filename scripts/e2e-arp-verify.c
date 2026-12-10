#define _GNU_SOURCE
#include <arpa/inet.h>
#include <dlfcn.h>
#include <errno.h>
#include <fcntl.h>
#include <linux/rtnetlink.h>
#include <linux/if_tun.h>
#include <net/if.h>
#include <net/if_arp.h>
#include <stdint.h>
#include <stdlib.h>
#include <limits.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/socket.h>
#include <sys/stat.h>
#include <sys/uio.h>
#include <unistd.h>

static const unsigned char guest_mac[6] = {0x40};
static const unsigned char tap_mac[6] = {2, 0, 0, 0, 0, 0x25};

static int routes_to_tap(uint32_t address) {
    struct {
        struct nlmsghdr h;
        struct rtmsg r;
        struct rtattr attr;
        uint32_t dst;
    } query = {.h = {.nlmsg_type = RTM_GETROUTE, .nlmsg_len = sizeof(query),
                     .nlmsg_flags = NLM_F_REQUEST, .nlmsg_seq = 1},
               .r = {.rtm_family = AF_INET, .rtm_dst_len = 32},
               .attr = {.rta_type = RTA_DST, .rta_len = RTA_LENGTH(4)}, .dst = address};
    unsigned index = if_nametoindex("tun0");
    int fd = socket(AF_NETLINK, SOCK_RAW | SOCK_CLOEXEC, NETLINK_ROUTE);
    if (fd < 0) return 0;
    struct sockaddr_nl kernel = {.nl_family = AF_NETLINK};
    struct { struct nlmsghdr h; char rest[8192]; } reply;
    int n = -1, match = 0;
    if (sendto(fd, &query, sizeof(query), 0, (void *)&kernel, sizeof(kernel)) == sizeof(query))
        n = recv(fd, &reply, sizeof(reply), MSG_TRUNC);
    close(fd);
    if (n < (int)NLMSG_LENGTH(sizeof(struct rtmsg)) || n > (int)sizeof(reply) ||
        !NLMSG_OK(&reply.h, n) || reply.h.nlmsg_len < NLMSG_LENGTH(sizeof(struct rtmsg)) ||
        reply.h.nlmsg_seq != 1 || reply.h.nlmsg_type != RTM_NEWROUTE) return 0;
    struct rtmsg *r = NLMSG_DATA(&reply.h);
    int len = RTM_PAYLOAD(&reply.h);
    for (struct rtattr *a = RTM_RTA(r); RTA_OK(a, len); a = RTA_NEXT(a, len)) {
        unsigned output;
        if (a->rta_type == RTA_OIF && RTA_PAYLOAD(a) == sizeof(output)) {
            memcpy(&output, RTA_DATA(a), sizeof(output));
            match = index && index == output;
        }
    }
    return r->rtm_family == AF_INET && r->rtm_type == RTN_UNICAST && !len && match;
}

static int record_fd = -1;

__attribute__((constructor)) static void open_record(void) {
    const char *arg = getenv("TTEST_ARP_RECORD_FD");
    char *end;
    struct stat vault, log;
    if (!arg) _exit(70);
    long n = strtol(arg, &end, 10);
    if (*end || n < 3 || n > INT_MAX || fcntl(n, F_SETFD, FD_CLOEXEC) < 0 ||
        stat("/dev/shm", &vault) || fstat(n, &log) || vault.st_dev != log.st_dev ||
        !S_ISREG(log.st_mode) || log.st_nlink || log.st_size) _exit(70);
    record_fd = n;
}

static int record(const uint8_t fields[16]) {
    return write(record_fd, fields, 16) == 16;
}

static uint8_t request_class(unsigned long op) {
    switch (op) {
    case SIOCDARP: return 1;
    case SIOCSIFADDR: case SIOCSIFBR: case SIOCSIFBRDADDR: case SIOCSIFDSTADDR:
    case SIOCSIFENCAP: case SIOCSIFFLAGS: case SIOCSIFHWADDR: case SIOCSIFLINK:
    case SIOCSIFMAP: case SIOCSIFMEM: case SIOCSIFMETRIC: case SIOCSIFMTU:
    case SIOCSIFNAME: case SIOCSIFNETMASK: case SIOCSIFPFLAGS: case SIOCSIFSLAVE:
    case SIOCSIFTXQLEN: case SIOCSIFVLAN: return 2;
    case TUNSETCARRIER: case TUNSETDEBUG: case TUNSETFILTEREBPF: case TUNSETGROUP:
    case TUNSETIFF: case TUNSETIFINDEX: case TUNSETLINK: case TUNSETNOCSUM:
    case TUNSETOFFLOAD: case TUNSETOWNER: case TUNSETPERSIST: case TUNSETQUEUE:
    case TUNSETSNDBUF: case TUNSETSTEERINGEBPF: case TUNSETTXFILTER: case TUNSETVNETBE:
    case TUNSETVNETHDRSZ: case TUNSETVNETLE: return 3;
    default: return 4;
    }
}

/* The pinned x86-64 ioctl ABI passes the optional third word in rdx, including
   on no-argument callers. Forward that word without reading an absent va_arg. */
int mg_ioctl(int, unsigned long, unsigned long) __asm__("ioctl");
int mg_ioctl(int fd, unsigned long op, unsigned long arg) {
    int (*real_ioctl)(int, unsigned long, ...) = dlsym(RTLD_NEXT, "ioctl");
    uint8_t fields[16] = {0};
    if (!real_ioctl) { errno = ENOSYS; return -1; }
    if (op != SIOCSARP) {
        int rc = real_ioctl(fd, op, arg), saved = errno;
        if (rc == -1 && saved == EPERM) {
            fields[0] = request_class(op);
            if (!record(fields)) _exit(70);
        }
        errno = saved;
        return rc;
    }
    struct arpreq req = {0}, check = {0};
    struct iovec local = {&req, sizeof(req)}, remote = {(void *)arg, sizeof(req)};
    int copied = process_vm_readv(getpid(), &local, 1, &remote, 1, 0) == sizeof(req);
    struct sockaddr_in addr;
    memcpy(&addr, &req.arp_pa, sizeof(addr));
    fields[1] = addr.sin_family != AF_INET ? 2 : addr.sin_addr.s_addr == htonl(0x0a000002) ? 0 :
        addr.sin_addr.s_addr == htonl(0x0a000001) ? 1 : 2;
    fields[2] = !memcmp(req.arp_ha.sa_data, guest_mac, 6) ? 0 : !memcmp(req.arp_ha.sa_data, tap_mac, 6) ? 1 :
        !memcmp(req.arp_ha.sa_data, (unsigned char[6]){0}, 6) ? 2 : 3;
    fields[3] = !!(req.arp_flags & ATF_COM);
    fields[4] = !!(req.arp_flags & ATF_PERM);
    fields[5] = !!(req.arp_flags & ATF_PUBL);
    fields[6] = !!(req.arp_flags & ATF_NETMASK);
    fields[7] = !!(req.arp_flags & ~(ATF_COM | ATF_PERM | ATF_PUBL | ATF_NETMASK));
    fields[8] = !req.arp_dev[0] ? 0 : !strncmp(req.arp_dev, "tun0", IFNAMSIZ) ? 1 : 2;
    check.arp_pa = req.arp_pa;
    strcpy(check.arp_dev, "tun0");
    if (!real_ioctl(fd, SIOCGARP, &check)) {
        fields[9] = 1;
        fields[10] = !!(check.arp_flags & ATF_COM);
        fields[11] = !!(check.arp_flags & ATF_PERM);
        fields[12] = check.arp_ha.sa_family == req.arp_ha.sa_family &&
            !memcmp(check.arp_ha.sa_data, req.arp_ha.sa_data, 6);
    }
    fields[13] = copied && !fields[1] && !fields[2] && !fields[5] && !fields[6] &&
        (fields[8] == 1 || (!fields[8] && routes_to_tap(addr.sin_addr.s_addr))) &&
        fields[9] && fields[10] && fields[11] && fields[12];
    if (!record(fields)) _exit(70);
    if (fields[13]) return 0;
    errno = EPERM;
    return -1;
}
