#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <linux/capability.h>
#include <linux/if.h>
#include <linux/if_tun.h>
#include <linux/landlock.h>
#include <linux/sockios.h>
#include <linux/seccomp.h>
#include <linux/filter.h>
#include <linux/audit.h>
#include <linux/if_arp.h>
#include <arpa/inet.h>
#include <limits.h>
#include <stddef.h>
#include <ftw.h>
#include <sched.h>
#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <poll.h>
#include <sys/ioctl.h>
#include <sys/mount.h>
#include <sys/prctl.h>
#include <sys/socket.h>
#include <sys/stat.h>
#include <sys/syscall.h>
#include <sys/types.h>
#include <sys/un.h>
#include <sys/wait.h>
#include <unistd.h>

#ifndef TTEST_DISPATCH_PYTHON
#error "TTEST_DISPATCH_PYTHON must name the Python interpreter that runs the dispatcher check"
#endif
#ifndef TTEST_DISPATCH_SCRIPT
#error "TTEST_DISPATCH_SCRIPT must name the dispatcher whose --check guards this helper"
#endif

#define VAULT "/dev/shm"

static volatile sig_atomic_t child_pid;

static void forward(int signal_number) {
    if (child_pid > 0) kill(child_pid, signal_number);
}

static int fail(const char *step) {
    fprintf(stderr, "ttest-e2e-netns: %s: %s\n", step, strerror(errno));
    return 70;
}

static int write_text(const char *path, const char *text) {
    int fd = open(path, O_WRONLY | O_CLOEXEC);
    if (fd < 0) return -1;
    size_t length = strlen(text);
    ssize_t written = write(fd, text, length);
    int error = errno;
    close(fd);
    errno = error;
    return written == (ssize_t)length ? 0 : -1;
}

static int run_dispatcher(const char *option, const char *argument, int connection) {
    pid_t check = fork();
    if (check < 0) return 70;
    if (!check) {
        if (connection >= 0 && (dup2(connection, 0) < 0 || dup2(connection, 1) < 0)) _exit(70);
        execl(TTEST_DISPATCH_PYTHON, TTEST_DISPATCH_PYTHON, "-I", TTEST_DISPATCH_SCRIPT, option, argument, (char *)NULL);
        _exit(127);
    }
    int status;
    while (waitpid(check, &status, 0) < 0)
        if (errno != EINTR) return 70;
    if (!WIFEXITED(status)) return 70;
    return WEXITSTATUS(status);
}

static int map_identity(uid_t uid, gid_t gid) {
    char line[64];
    if (write_text("/proc/self/setgroups", "deny")) return -1;
    snprintf(line, sizeof(line), "%u %u 1\n", (unsigned)uid, (unsigned)uid);
    if (write_text("/proc/self/uid_map", line)) return -1;
    snprintf(line, sizeof(line), "%u %u 1\n", (unsigned)gid, (unsigned)gid);
    if (write_text("/proc/self/gid_map", line)) return -1;
    return getuid() == uid && getgid() == gid ? 0 : (errno = EPERM, -1);
}

static int link_up(const char *name) {
    int fd = socket(AF_INET, SOCK_DGRAM | SOCK_CLOEXEC, 0);
    if (fd < 0) return -1;
    struct ifreq request = { 0 };
    snprintf(request.ifr_name, sizeof(request.ifr_name), "%s", name);
    int result = ioctl(fd, SIOCGIFFLAGS, &request);
    if (!result) {
        request.ifr_flags |= IFF_UP;
        result = ioctl(fd, SIOCSIFFLAGS, &request);
    }
    int error = errno;
    close(fd);
    errno = error;
    return result;
}

static int open_tun(void) {
    return open("/dev/net/tun", O_RDWR | O_CLOEXEC);
}

static int make_tap(int fd, const char *name, uid_t uid, gid_t gid) {
    struct ifreq request = { 0 };
    request.ifr_flags = IFF_TAP | IFF_NO_PI;
    snprintf(request.ifr_name, sizeof(request.ifr_name), "%s", name);
    int result = ioctl(fd, TUNSETIFF, &request);
    if (!result) result = ioctl(fd, TUNSETOWNER, (unsigned long)uid);
    if (!result) result = ioctl(fd, TUNSETGROUP, (unsigned long)gid);
    if (!result) result = ioctl(fd, TUNSETPERSIST, 1UL);
    int error = errno;
    close(fd);
    errno = error;
    return result;
}

static int private_mounts(void) {
    return mount(NULL, "/", NULL, MS_REC | MS_PRIVATE, NULL);
}

static int mount_vault(const char *size) {
    char options[64];
    snprintf(options, sizeof(options), "mode=0700,size=%s", size);
    return mount("ttest-vault", VAULT, "tmpfs", MS_NOSUID | MS_NODEV, options);
}

static int drop_capabilities(void) {
    FILE *file = fopen("/proc/sys/kernel/cap_last_cap", "re");
    int last = -1;
    if (!file) return -1;
    if (fscanf(file, "%d", &last) != 1 || last < 0) { fclose(file); errno = EINVAL; return -1; }
    fclose(file);
    for (int capability = 0; capability <= last; capability++)
        if (prctl(PR_CAPBSET_DROP, capability, 0, 0, 0)) return -1;
    if (prctl(PR_CAP_AMBIENT, PR_CAP_AMBIENT_CLEAR_ALL, 0, 0, 0)) return -1;
    struct __user_cap_header_struct header = { .version = _LINUX_CAPABILITY_VERSION_3 };
    struct __user_cap_data_struct data[_LINUX_CAPABILITY_U32S_3] = { 0 };
    if (syscall(SYS_capset, &header, data)) return -1;
    return prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0);
}

static int valid_name(const char *name) {
    size_t length = strlen(name);
    return length && length < IFNAMSIZ &&
           strspn(name, "abcdefghijklmnopqrstuvwxyz0123456789-_") == length;
}

static int valid_size(const char *size) {
    size_t digits = strspn(size, "0123456789");
    return digits && digits < 12 && (!size[digits] || (strchr("kmg", size[digits]) && !size[digits + 1]));
}

static void report(const char *key, int result, int *ok, int *first) {
    printf("%s\"%s\": ", *first ? "{" : ", ", key);
    *first = 0;
    if (!result) { printf("true"); return; }
    printf("\"%s\"", strerror(errno));
    *ok = 0;
}

static int tun_loaded(void) {
    FILE *modules = fopen("/proc/modules", "re");
    if (!modules) return -1;
    char *line = NULL;
    size_t length = 0;
    int loaded = 0;
    while (getline(&line, &length, modules) >= 0)
        if (!strncmp(line, "tun ", 4)) { loaded = 1; break; }
    int error = ferror(modules) ? errno : ENODEV;
    free(line);
    fclose(modules);
    if (!loaded) { errno = error; return -1; }
    return 0;
}

static int probe_child_status(pid_t child) {
    if (child < 0) return -1;
    int status;
    while (waitpid(child, &status, 0) < 0)
        if (errno != EINTR) return -1;
    if (WIFEXITED(status) && !WEXITSTATUS(status)) return 0;
    errno = WIFEXITED(status) ? WEXITSTATUS(status) : EIO;
    return -1;
}

#if defined(__x86_64__)
#define NATIVE_ARCH AUDIT_ARCH_X86_64
#elif defined(__aarch64__)
#define NATIVE_ARCH AUDIT_ARCH_AARCH64
#else
#error "unsupported seccomp architecture"
#endif

#define PUMP_ALLOW(name) BPF_JUMP(BPF_JMP | BPF_JEQ | BPF_K, SYS_##name, 0, 1), \
                         BPF_STMT(BPF_RET | BPF_K, SECCOMP_RET_ALLOW)

static int confine_pump(void) {
    static struct sock_filter table[] = {
        BPF_STMT(BPF_LD | BPF_W | BPF_ABS, offsetof(struct seccomp_data, arch)),
        BPF_JUMP(BPF_JMP | BPF_JEQ | BPF_K, NATIVE_ARCH, 1, 0),
        BPF_STMT(BPF_RET | BPF_K, SECCOMP_RET_KILL_PROCESS),
        BPF_STMT(BPF_LD | BPF_W | BPF_ABS, offsetof(struct seccomp_data, nr)),
        PUMP_ALLOW(read), PUMP_ALLOW(write), PUMP_ALLOW(exit), PUMP_ALLOW(exit_group), PUMP_ALLOW(rt_sigreturn),
        BPF_STMT(BPF_RET | BPF_K, SECCOMP_RET_KILL_PROCESS)
    };
    struct sock_fprog program = { .len = sizeof(table) / sizeof(*table), .filter = table };
    return prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0) ||
           prctl(PR_SET_SECCOMP, SECCOMP_MODE_FILTER, &program, 0, 0);
}

static int probe_seccomp(int forbidden) {
    pid_t child = fork();
    if (child < 0) return -1;
    if (!child) {
        int fds[2];
        char sent = 'K', received = 0;
        if (prctl(PR_SET_DUMPABLE, 0, 0, 0, 0) || pipe2(fds, O_CLOEXEC | O_NONBLOCK) || confine_pump()) _exit(errno);
        if (forbidden) syscall(SYS_getpid);
        int success = syscall(SYS_write, fds[1], &sent, 1) == 1 &&
                      syscall(SYS_read, fds[0], &received, 1) == 1 && received == sent;
        syscall(SYS_exit, success ? 0 : EIO);
        __builtin_unreachable();
    }
    if (!forbidden) return probe_child_status(child);
    int status;
    while (waitpid(child, &status, 0) < 0) if (errno != EINTR) return -1;
    return WIFSIGNALED(status) && WTERMSIG(status) == SIGSYS ? 0 : (errno = EPROTO, -1);
}

static int probe_udp_handoff(void) {
    int ends[2];
    if (socketpair(AF_UNIX, SOCK_SEQPACKET | SOCK_CLOEXEC, 0, ends)) return -1;
    struct stat inner = { 0 }, outer, received;
    struct iovec data = { .iov_base = &inner, .iov_len = sizeof(inner) };
    union { struct cmsghdr align; char bytes[CMSG_SPACE(sizeof(int))]; } control = { 0 };
    struct msghdr msg = { .msg_iov = &data, .msg_iovlen = 1,
                          .msg_control = control.bytes, .msg_controllen = sizeof(control.bytes) };
    pid_t child = fork();
    if (!child) {
        close(ends[0]);
        uid_t uid = getuid();
        gid_t gid = getgid();
        if (unshare(CLONE_NEWUSER | CLONE_NEWNET) || map_identity(uid, gid) ||
            stat("/proc/self/ns/net", &inner)) _exit(errno);
        int fd = socket(AF_INET, SOCK_DGRAM | SOCK_CLOEXEC, 0);
        if (fd < 0) _exit(errno);
        struct cmsghdr *c = CMSG_FIRSTHDR(&msg);
        c->cmsg_level = SOL_SOCKET;
        c->cmsg_type = SCM_RIGHTS;
        c->cmsg_len = CMSG_LEN(sizeof(fd));
        memcpy(CMSG_DATA(c), &fd, sizeof(fd));
        _exit(sendmsg(ends[1], &msg, MSG_NOSIGNAL) == sizeof(inner) ? 0 : errno);
    }
    close(ends[1]);
    int result = probe_child_status(child);
    if (!result) {
        ssize_t n = recvmsg(ends[0], &msg, MSG_CMSG_CLOEXEC);
        struct cmsghdr *c = CMSG_FIRSTHDR(&msg);
        if (n < 0) result = -1;
        else if (n != sizeof(inner) || (msg.msg_flags & (MSG_TRUNC | MSG_CTRUNC)) || !c ||
                 c->cmsg_level != SOL_SOCKET || c->cmsg_type != SCM_RIGHTS ||
                 c->cmsg_len != CMSG_LEN(sizeof(int))) { errno = EPROTO; result = -1; }
        else {
            int fd;
            memcpy(&fd, CMSG_DATA(c), sizeof(fd));
            int ns = ioctl(fd, SIOCGSKNS);
            if (ns < 0 || fstat(ns, &received) || stat("/proc/self/ns/net", &outer)) result = -1;
            else if (received.st_dev != inner.st_dev || received.st_ino != inner.st_ino ||
                     (received.st_dev == outer.st_dev && received.st_ino == outer.st_ino)) {
                errno = EXDEV; result = -1;
            }
            if (ns >= 0) close(ns);
            close(fd);
        }
    }
    close(ends[0]);
    return result;
}

static int probe_bind_device(void) {
    int fd = socket(AF_INET, SOCK_DGRAM | SOCK_CLOEXEC, 0);
    if (fd < 0) return -1;
    char device[IFNAMSIZ] = { 0 };
    socklen_t length = sizeof(device);
    int result = setsockopt(fd, SOL_SOCKET, SO_BINDTODEVICE, "lo", sizeof("lo"));
    if (!result) result = getsockopt(fd, SOL_SOCKET, SO_BINDTODEVICE, device, &length);
    if (!result && (length != sizeof("lo") || memcmp(device, "lo", sizeof("lo")))) {
        errno = ENODEV; result = -1;
    }
    close(fd);
    return result;
}

static int probe_landlock_unix(void) {
    struct sockaddr_un path = { .sun_family = AF_UNIX, .sun_path = VAULT "/landlock-probe" };
    int server = socket(AF_UNIX, SOCK_DGRAM | SOCK_CLOEXEC, 0);
    if (server < 0) return -1;
    int result = bind(server, (struct sockaddr *)&path, sizeof(path));
    if (!result) {
        pid_t child = fork();
        if (!child) {
            close(server);
            int fd = socket(AF_UNIX, SOCK_DGRAM | SOCK_CLOEXEC, 0);
            if (fd < 0 || connect(fd, (struct sockaddr *)&path, sizeof(path))) _exit(errno);
            close(fd);
            struct landlock_ruleset_attr rules = { .handled_access_fs = LANDLOCK_ACCESS_FS_RESOLVE_UNIX };
            int rulesfd = syscall(SYS_landlock_create_ruleset, &rules, sizeof(rules.handled_access_fs), 0);
            if (rulesfd < 0 || syscall(SYS_landlock_restrict_self, rulesfd, 0)) _exit(errno);
            fd = socket(AF_UNIX, SOCK_DGRAM | SOCK_CLOEXEC, 0);
            if (fd < 0) _exit(errno);
            if (!connect(fd, (struct sockaddr *)&path, sizeof(path))) _exit(EPROTO);
            _exit(errno == EACCES ? 0 : errno);
        }
        result = probe_child_status(child);
        int error = errno;
        if (unlink(path.sun_path) && !result) result = -1;
        else errno = error;
    }
    close(server);
    return result;
}

enum net_mode { CLOSED, GENERA_TAP, CADR_UDP };
#define MAX_KEEPS 16
struct keeps { int count; const char *path[MAX_KEEPS]; };

static int sysctl_set(const char *section, const char *key, const char *value) {
    char path[160], buf[16];
    snprintf(path, sizeof(path), "/proc/sys/net/%s/%s", section, key);
    if (write_text(path, value)) return -1;
    FILE *file = fopen(path, "re");
    if (!file) return -1;
    int ok = fscanf(file, "%15s", buf) == 1 && !strcmp(buf, value);
    fclose(file);
    return ok ? 0 : (errno = EIO, -1);
}

static int disable_ipv6(void) {
    return sysctl_set("ipv6/conf/all", "disable_ipv6", "1") ||
           sysctl_set("ipv6/conf/default", "disable_ipv6", "1");
}

static int interface_address(int fd, const char *tap, unsigned long op, const char *ip) {
    struct ifreq req = { 0 };
    struct sockaddr_in addr = { .sin_family = AF_INET };
    inet_pton(AF_INET, ip, &addr.sin_addr);
    memcpy(&req.ifr_addr, &addr, sizeof(addr));
    snprintf(req.ifr_name, IFNAMSIZ, "%s", tap);
    return ioctl(fd, op, &req);
}

static int configure_genera(const char *tap) {
    static const unsigned char host[] = { 2, 0, 0, 0, 0, 0x25 }, guest[] = { 0x40, 0, 0, 0, 0, 0 };
    int fd = socket(AF_INET, SOCK_DGRAM | SOCK_CLOEXEC, 0);
    if (fd < 0) return -1;
    struct ifreq link = { 0 };
    snprintf(link.ifr_name, IFNAMSIZ, "%s", tap);
    link.ifr_hwaddr.sa_family = ARPHRD_ETHER;
    memcpy(link.ifr_hwaddr.sa_data, host, sizeof(host));
    struct arpreq entry = { 0 }, query = { 0 };
    struct sockaddr_in peer = { .sin_family = AF_INET };
    inet_pton(AF_INET, "10.0.0.2", &peer.sin_addr);
    memcpy(&entry.arp_pa, &peer, sizeof(peer));
    snprintf(entry.arp_dev, sizeof(entry.arp_dev), "%s", tap);
    query = entry;
    entry.arp_ha.sa_family = ARPHRD_ETHER;
    memcpy(entry.arp_ha.sa_data, guest, sizeof(guest));
    entry.arp_flags = ATF_PERM | ATF_COM;
    int result = ioctl(fd, SIOCSIFHWADDR, &link) || interface_address(fd, tap, SIOCSIFADDR, "10.0.0.1") ||
                 interface_address(fd, tap, SIOCSIFNETMASK, "255.255.255.0") || link_up(tap) ||
                 ioctl(fd, SIOCSARP, &entry) || ioctl(fd, SIOCGARP, &query);
    if (!result && ((query.arp_flags & entry.arp_flags) != entry.arp_flags ||
                    memcmp(query.arp_ha.sa_data, guest, sizeof(guest)))) { errno = EPROTO; result = -1; }
    close(fd);
    if (result || sysctl_set("ipv4", "ip_forward", "0")) return -1;
    const char *links[] = { "all", "default", tap };
    const char *keys[] = { "forwarding", "route_localnet", "accept_local", "proxy_arp", "accept_redirects", "send_redirects" };
    for (size_t i = 0; i < sizeof(links)/sizeof(*links); ++i) {
        char section[64];
        snprintf(section, sizeof(section), "ipv4/conf/%s", links[i]);
        for (size_t k = 0; k < sizeof(keys)/sizeof(*keys); ++k)
            if (sysctl_set(section, keys[k], "0")) return -1;
    }
    return sysctl_set("ipv4", "ip_unprivileged_port_start", "23");
}

static int masked_view(const struct keeps *keeps, uid_t uid);

static int genera_namespace(void) {
    return sethostname("genera-museum", strlen("genera-museum")) || disable_ipv6();
}

static int probe(uid_t uid, gid_t gid, int sandbox) {
    int ok = 1, first = 1, fd = -1, tap_ok = 1, independent = 1;
    if (!sandbox) report("tun-loaded", tun_loaded(), &tap_ok, &first);
    report("seccomp-allowlist", probe_seccomp(0), &independent, &first);
    report("seccomp-denial", probe_seccomp(1), &independent, &first);
    report("udp-handoff", probe_udp_handoff(), &independent, &first);
    report("landlock-abi", syscall(SYS_landlock_create_ruleset, NULL, 0, LANDLOCK_CREATE_RULESET_VERSION) < 1,
           &independent, &first);
    report("unshare-user", unshare(CLONE_NEWUSER), &ok, &first);
    if (ok) report("identity-map", map_identity(uid, gid), &ok, &first);
    if (ok) report("unshare-net", unshare(CLONE_NEWNET), &ok, &first);
    if (ok && !sandbox) report("genera-namespace", unshare(CLONE_NEWUTS | CLONE_NEWIPC) || genera_namespace(), &ok, &first);
    if (ok) report("loopback-up", link_up("lo"), &ok, &first);
    if (ok && !sandbox && tap_ok) report("tun-open", (fd = open_tun()) < 0, &tap_ok, &first);
    if (ok && !sandbox && tap_ok) report("tap-create", make_tap(fd, "ttestprobe0", uid, gid), &tap_ok, &first);
    if (ok && !sandbox && tap_ok) report("genera-network", configure_genera("ttestprobe0"), &tap_ok, &first);
    if (ok) report("unshare-mount", unshare(CLONE_NEWNS), &ok, &first);
    if (ok) report("private-mounts", private_mounts(), &ok, &first);
    if (ok && !sandbox) report("genera-view", masked_view(&(struct keeps){ 0 }, uid), &ok, &first);
    if (ok) report("tmpfs-mount", mount_vault("1m"), &ok, &first);
    if (ok) {
        int file = open(VAULT "/probe", O_WRONLY | O_CREAT | O_EXCL | O_CLOEXEC, 0600);
        int result = file < 0 || write(file, "probe", 5) != 5 ? -1 : 0;
        if (file >= 0) close(file);
        report("tmpfs-write", result, &ok, &first);
    }
    if (ok) report("capabilities-dropped", drop_capabilities(), &ok, &first);
    if (ok) {
        report("bindtodevice", probe_bind_device(), &independent, &first);
        report("landlock-resolve-unix", probe_landlock_unix(), &independent, &first);
    }
    ok = ok && tap_ok && independent;
    printf(", \"ok\": %s}\n", ok ? "true" : "false");
    return ok ? 0 : 69;
}

static int usage(void) {
    fprintf(stderr, "usage: ttest-e2e-netns [--parent PID] [--net-mode closed] [--tap NAME] [--vault-size SIZE] -- COMMAND [ARG...]\n"
                    "       ttest-e2e-netns [--parent PID] --net-mode genera-tap --tap tun0 [--keep-ro DIR]... [--vault-size SIZE] -- COMMAND [ARG...]\n"
                    "       ttest-e2e-netns [--parent PID] --probe|--probe-sandbox\n");
    return 64;
}

static int bind_fd(int fd, const char *target, int readonly) {
    char source[64];
    snprintf(source, sizeof(source), "/proc/self/fd/%d", fd);
    return mount(source, target, NULL, MS_BIND, NULL) ||
           (readonly && mount(NULL, target, NULL, MS_BIND | MS_REMOUNT | MS_RDONLY | MS_NODEV | MS_NOSUID, NULL));
}

static int generated_file(const char *target, const char *text) {
    const char *source = "/run/.genera-config";
    int fd = open(source, O_CREAT | O_EXCL | O_WRONLY | O_CLOEXEC, 0444);
    if (fd < 0) return -1;
    int result = write(fd, text, strlen(text)) != (ssize_t)strlen(text) || bind_fd(fd, target, 1);
    close(fd);
    return result || unlink(source);
}

static int restore_directory(int fd, const char *target, int readonly) {
    char path[PATH_MAX];
    if (strlen(target) >= sizeof(path)) { errno = ENAMETOOLONG; return -1; }
    strcpy(path, target);
    for (char *p = path + 1; ; ++p) {
        if (*p && *p != '/') continue;
        char saved = *p;
        *p = 0;
        struct stat st;
        if (lstat(path, &st) < 0) {
            if (errno != ENOENT || mkdir(path, 0700)) return -1;
        } else if (!S_ISDIR(st.st_mode)) { errno = ENOTDIR; return -1; }
        *p = saved;
        if (!saved) break;
    }
    return bind_fd(fd, target, readonly);
}

static int keep_entry(const char *name, const struct stat *st, int type, struct FTW *walk) {
    (void)name; (void)walk;
    if (type == FTW_DNR || type == FTW_NS || S_ISSOCK(st->st_mode)) { errno = EPERM; return -1; }
    return 0;
}

static int masked_view(const struct keeps *keeps, uid_t uid) {
    const char *masks[] = { "/run", "/tmp", "/home", "/var", "/root", "/nix/var" };
    char root[96], system[PATH_MAX];
    int dirs[MAX_KEEPS];
    snprintf(root, sizeof(root), "/tmp/ttest-e2e-displays-%u", (unsigned)uid);
    int lease = open(root, O_PATH | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC);
    if (lease < 0 || !realpath("/run/current-system", system) || strncmp(system, "/nix/store/", 11)) return -1;
    for (int i = 0; i < keeps->count; ++i) {
        const char *path = keeps->path[i];
        char real[PATH_MAX];
        if (!realpath(path, real) || strcmp(real, path) ||
            (strncmp(path, "/tmp/", 5) && strncmp(path, "/home/", 6)) || !strncmp(path, root, strlen(root))) {
            errno = EINVAL; return -1;
        }
        for (int j = 0; j < i; ++j) {
            size_t n = strlen(path), m = strlen(keeps->path[j]);
            if (!strncmp(path, keeps->path[j], n < m ? n : m) &&
                (n == m || (n < m ? keeps->path[j][n] : path[m]) == '/')) { errno = EINVAL; return -1; }
        }
        dirs[i] = open(path, O_PATH | O_DIRECTORY | O_CLOEXEC | O_NOFOLLOW);
        if (dirs[i] < 0) return -1;
    }
    if (chdir("/")) return -1;
    for (size_t i = 0; i < sizeof(masks)/sizeof(*masks); ++i)
        if (mount("genera-mask", masks[i], "tmpfs", MS_NODEV | MS_NOSUID, "mode=0755")) return -1;
    const char *optional[] = { "/mnt", "/dev/mqueue", "/gnu", "/etc/nixos" };
    for (size_t i = 0; i < sizeof(optional)/sizeof(*optional); ++i) {
        struct stat st;
        if (lstat(optional[i], &st)) { if (errno == ENOENT) continue; return -1; }
        if (!S_ISDIR(st.st_mode) || mount("genera-mask", optional[i], "tmpfs", MS_NODEV | MS_NOSUID, "mode=0755")) return -1;
    }
    if (restore_directory(lease, root, 0)) return -1;
    close(lease);
    for (int i = 0; i < keeps->count; ++i) {
        if (restore_directory(dirs[i], keeps->path[i], 1) || nftw(keeps->path[i], keep_entry, 16, FTW_PHYS)) return -1;
        close(dirs[i]);
    }
    if (symlink(system, "/run/current-system")) return fail("current system");
    if (generated_file("/etc/hosts", "127.0.0.1 localhost\n10.0.0.1 genera-museum\n")) return fail("hosts view");
    if (generated_file("/etc/nsswitch.conf", "passwd: files\ngroup: files\nhosts: files\n")) return fail("name service view");
    return mount("sysfs", "/sys", "sysfs", MS_RDONLY | MS_NODEV | MS_NOSUID | MS_NOEXEC, NULL);
}

static int enter(enum net_mode mode, const struct keeps *keeps, const char *tap, const char *size, uid_t uid, gid_t gid) {
    int genera = mode == GENERA_TAP;
    if (genera && tun_loaded()) return fail("tun module");
    if (unshare(CLONE_NEWUSER | CLONE_NEWNET | CLONE_NEWNS | (genera ? CLONE_NEWUTS | CLONE_NEWIPC : 0))) return fail("unshare");
    if (map_identity(uid, gid)) return fail("identity map");
    if (genera && genera_namespace()) return fail("genera namespace");
    if (link_up("lo")) return fail("loopback");
    if (tap) {
        int fd = open_tun();
        if (fd < 0 || make_tap(fd, tap, uid, gid)) return fail("tap");
    }
    if (genera && configure_genera(tap)) return fail("genera network");
    if (private_mounts()) return fail("private mounts");
    if (genera && masked_view(keeps, uid)) return fail("genera view");
    if (mount_vault(size)) return fail("vault");
    if (setenv("TTEST_VAULT", VAULT, 1)) return fail("environment");
    if (drop_capabilities()) return fail("capabilities");
    return 0;
}

static int listen_verifier(struct sockaddr_un *address) {
    const char *lease = getenv("NAMESPACE");
    address->sun_family = AF_UNIX;
    if (!lease || lease[0] != '/' ||
        snprintf(address->sun_path, sizeof(address->sun_path), "%s/netns-%ld.sock", lease, (long)getpid())
        >= (int)sizeof(address->sun_path)) {
        errno = ENAMETOOLONG;
        return -1;
    }
    int fd = socket(AF_UNIX, SOCK_STREAM | SOCK_CLOEXEC, 0);
    if (fd < 0) return -1;
    if (bind(fd, (struct sockaddr *)address, sizeof(*address)) || listen(fd, 8)) {
        int error = errno;
        close(fd);
        errno = error;
        return -1;
    }
    return fd;
}

int main(int argc, char **argv) {
    pid_t parent = getppid();
    const char *tap = NULL, *size = "64m", *expected = NULL;
    int probing = 0, sandbox = 0, selected = 0, taps = 0, index = 1;
    enum net_mode mode = CLOSED;
    struct keeps keeps = { 0 };
    for (; index < argc; index++) {
        if (!strcmp(argv[index], "--")) { index++; break; }
        if (!strcmp(argv[index], "--probe")) {
            if (sandbox) return usage();
            probing = 1;
        } else if (!strcmp(argv[index], "--probe-sandbox")) {
            if (probing) return usage();
            probing = sandbox = 1;
        }
        else if (index + 1 < argc && !strcmp(argv[index], "--net-mode")) {
            if (selected++) return usage();
            const char *value = argv[++index];
            if (!strcmp(value, "genera-tap")) mode = GENERA_TAP;
            else if (!strcmp(value, "cadr-udp")) mode = CADR_UDP;
            else if (strcmp(value, "closed")) return usage();
        } else if (index + 1 < argc && !strcmp(argv[index], "--keep-ro")) {
            if (keeps.count >= MAX_KEEPS) return usage();
            keeps.path[keeps.count++] = argv[++index];
        }
        else if (index + 1 < argc && !strcmp(argv[index], "--parent")) expected = argv[++index];
        else if (index + 1 < argc && !strcmp(argv[index], "--tap")) { ++taps; tap = argv[++index]; }
        else if (index + 1 < argc && !strcmp(argv[index], "--vault-size")) size = argv[++index];
        else return usage();
    }
    if ((probing && selected) || (mode != GENERA_TAP && keeps.count) || mode == CADR_UDP ||
        (mode == GENERA_TAP && (taps != 1 || strcmp(tap, "tun0")))) return usage();
    if (probing ? index < argc || tap : index >= argc) return usage();
    if ((tap && !valid_name(tap)) || !valid_size(size)) return usage();
    if (prctl(PR_SET_PDEATHSIG, SIGKILL) || getppid() != parent) return 70;
    if (expected) {
        char actual[32];
        snprintf(actual, sizeof(actual), "%ld", (long)parent);
        if (strcmp(expected, actual)) return 70;
    }
    int status = run_dispatcher("--check", NULL, -1);
    if (status) return status;
    uid_t uid = getuid();
    gid_t gid = getgid();
    if (probing) return probe(uid, gid, sandbox);
    struct sockaddr_un address = { 0 };
    int verifier = listen_verifier(&address);
    if (verifier < 0) return fail("verifier socket");
    sigset_t signals, previous;
    sigemptyset(&signals);
    sigaddset(&signals, SIGTERM);
    sigaddset(&signals, SIGINT);
    sigaddset(&signals, SIGHUP);
    struct sigaction action = { .sa_handler = forward };
    sigemptyset(&action.sa_mask);
    if (sigprocmask(SIG_BLOCK, &signals, &previous) || sigaction(SIGTERM, &action, NULL) ||
        sigaction(SIGINT, &action, NULL) || sigaction(SIGHUP, &action, NULL)) {
        unlink(address.sun_path);
        return 70;
    }
    pid_t helper = getpid();
    pid_t child = fork();
    if (!child) {
        signal(SIGTERM, SIG_DFL);
        signal(SIGINT, SIG_DFL);
        signal(SIGHUP, SIG_DFL);
        sigprocmask(SIG_SETMASK, &previous, NULL);
        close(verifier);
        if (prctl(PR_SET_PDEATHSIG, SIGKILL) || getppid() != helper) _exit(70);
        if (enter(mode, &keeps, tap, size, uid, gid)) _exit(70);
        execvp(argv[index], argv + index);
        _exit(127);
    }
    child_pid = child;
    sigprocmask(SIG_SETMASK, &previous, NULL);
    char inner[32];
    snprintf(inner, sizeof(inner), "%ld", (long)child);
    int failed = child < 0;
    while (!failed) {
        pid_t reaped = waitpid(child, &status, WNOHANG);
        if (reaped == child) break;
        if (reaped < 0 && errno != EINTR) { failed = 1; break; }
        struct pollfd ready = { .fd = verifier, .events = POLLIN };
        if (poll(&ready, 1, 100) <= 0) continue;
        int connection = accept4(verifier, NULL, NULL, SOCK_CLOEXEC);
        if (connection < 0) continue;
        run_dispatcher("--verify-netns", inner, connection);
        close(connection);
    }
    close(verifier);
    if (unlink(address.sun_path)) failed = 1;
    if (failed) return 70;
    return WIFEXITED(status) ? WEXITSTATUS(status) : 128 + WTERMSIG(status);
}
