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
#include <linux/netlink.h>
#include <linux/rtnetlink.h>
#include <arpa/inet.h>
#include <netinet/in.h>
#include <limits.h>
#include <stddef.h>
#include <ftw.h>
#include <sched.h>
#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <poll.h>
#include <pwd.h>
#include <time.h>
#include <sys/vfs.h>
#include <linux/magic.h>
#include <sys/ioctl.h>
#include <sys/mount.h>
#include <sys/prctl.h>
#include <sys/socket.h>
#include <sys/stat.h>
#include <sys/syscall.h>
#include <sys/sysmacros.h>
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

static int confine_relay(void) {
    static struct sock_filter table[] = {
        BPF_STMT(BPF_LD | BPF_W | BPF_ABS, offsetof(struct seccomp_data, arch)),
        BPF_JUMP(BPF_JMP | BPF_JEQ | BPF_K, NATIVE_ARCH, 1, 0),
        BPF_STMT(BPF_RET | BPF_K, SECCOMP_RET_KILL_PROCESS),
        BPF_STMT(BPF_LD | BPF_W | BPF_ABS, offsetof(struct seccomp_data, nr)),
        PUMP_ALLOW(read), PUMP_ALLOW(write), PUMP_ALLOW(ppoll), PUMP_ALLOW(wait4), PUMP_ALLOW(kill),
        PUMP_ALLOW(exit_group), PUMP_ALLOW(rt_sigreturn),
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

enum { R_U = 21100, R_T, C_U, C_T, G_U, L_U };
struct cadr {
    char text[4097];
    const char *role, *generation, *device, *launcher, *launcher_hash, *booking, *booking_hash;
    int status, synthetic;
    struct sockaddr_in local[2], bridge;
    struct keeps keeps;
};

static long decimal(const char *s) {
    if (!*s || s[strspn(s, "0123456789")] || (*s == '0' && s[1])) return -1;
    errno = 0;
    long n = strtol(s, NULL, 10);
    return errno ? -1 : n;
}

static int status_pipe(const char *value) {
    long n = decimal(value);
    struct stat st;
    struct statfs fs;
    if (n < 3 || n > INT_MAX || fstat(n, &st) || !S_ISFIFO(st.st_mode) || fstatfs(n, &fs) ||
        fs.f_type != PIPEFS_MAGIC || (fcntl(n, F_GETFL) & O_ACCMODE) != O_WRONLY ||
        fcntl(n, F_SETFD, FD_CLOEXEC)) return -1;
    return (int)n;
}

static int private_dir(int parent, const char *name) {
    int fd = openat(parent, name, O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC | O_RDONLY);
    struct stat st;
    if (fd >= 0 && (fstat(fd, &st) || st.st_uid != getuid() || (st.st_mode & 07777) != 0700)) {
        close(fd); errno = EPERM; return -1;
    }
    return fd;
}

static int private_text(int dir, const char *name, char text[4097], struct stat *st) {
    int fd = openat(dir, name, O_RDONLY | O_NOFOLLOW | O_NONBLOCK | O_CLOEXEC | O_NOCTTY);
    if (fd < 0) return errno == ENOENT ? 69 : 70;
    ssize_t n = -1;
    if (!fstat(fd, st) && S_ISREG(st->st_mode) && st->st_uid == getuid() &&
        (st->st_mode & 07777) == 0600 && st->st_nlink == 1 && st->st_size > 0 && st->st_size <= 4096)
        n = read(fd, text, 4097);
    close(fd);
    if (n <= 0 || n > 4096 || n != st->st_size || text[n-1] != '\n') return 70;
    for (ssize_t i = 0; i < n; ++i)
        if (text[i] != '\n' && ((unsigned char)text[i] < 32 || (unsigned char)text[i] > 126)) return 70;
    text[n] = 0;
    return 0;
}

static int fields(char **text, const char *key, char **values, size_t count) {
    char *line = strsep(text, "\n");
    if (!line || strcmp(strsep(&line, " "), key)) return -1;
    for (size_t i = 0; i < count; ++i) {
        values[i] = strsep(&line, " ");
        if (!values[i] || !*values[i]) return -1;
    }
    return line ? -1 : 0;
}

static int relay_address(struct sockaddr_in *addr, const char *ip, const char *port) {
    long p = decimal(port);
    if (p < 1024 || p > 65535 || (p >= R_U && p <= L_U) || inet_pton(AF_INET, ip, &addr->sin_addr) != 1) return -1;
    unsigned a = ntohl(addr->sin_addr.s_addr);
    if (!(a >> 24) || (a >> 24) >= 224 || (a >> 16) == 0xa9fe) return -1;
    addr->sin_family = AF_INET;
    addr->sin_port = htons(p);
    return 0;
}

static int hash_pin(char **text, const char *key, const char **path, const char **hash) {
    char *v[2];
    if (fields(text, key, v, 2) || *v[0] != '/' || strlen(v[1]) != 64 ||
        strspn(v[1], "0123456789abcdef") != 64) return -1;
    *path = v[0]; *hash = v[1];
    return 0;
}

static int contains_path(const char *dir, const char *path) {
    size_t n = strlen(dir);
    return !strncmp(dir, path, n) && (!path[n] || path[n] == '/');
}

static int parse_relay(struct cadr *c, const char *private_path) {
    char *s = c->text, *v[3];
    if (fields(&s, "ttest-cadr-relay", v, 1) || strcmp(v[0], "2") || fields(&s, "local", v, 3) ||
        relay_address(&c->local[0], v[0], v[1]) || relay_address(&c->local[1], v[0], v[2]) ||
        fields(&s, "device", v, 1) || !valid_name(v[0])) return -1;
    c->device = v[0];
    if (fields(&s, "bridge", v, 2) || relay_address(&c->bridge, v[0], v[1]) ||
        c->local[0].sin_port == c->local[1].sin_port || c->bridge.sin_port == c->local[0].sin_port ||
        c->bridge.sin_port == c->local[1].sin_port) return -1;
    c->synthetic = (ntohl(c->bridge.sin_addr.s_addr) >> 24) == 127;
    if (c->synthetic != ((ntohl(c->local[0].sin_addr.s_addr) >> 24) == 127) ||
        c->synthetic != !strcmp(c->device, "lo") || c->synthetic != !strcmp(c->role, "canary") ||
        hash_pin(&s, "launcher", &c->launcher, &c->launcher_hash) ||
        hash_pin(&s, "booking", &c->booking, &c->booking_hash)) return -1;
    char leases[96];
    snprintf(leases, sizeof(leases), "/tmp/ttest-e2e-displays-%u", (unsigned)getuid());
    while (s && *s) {
        struct stat st;
        char real[PATH_MAX];
        if (c->keeps.count == 8 || fields(&s, "keep", v, 1) ||
            (strncmp(v[0], "/tmp/", 5) && strncmp(v[0], "/home/", 6)) || !realpath(v[0], real) ||
            strcmp(real, v[0]) || stat(real, &st) || !S_ISDIR(st.st_mode) || contains_path(real, private_path) ||
            contains_path(private_path, real) || contains_path(real, leases) || contains_path(leases, real)) return -1;
        for (int i = 0; i < c->keeps.count; ++i)
            if (contains_path(c->keeps.path[i], real) || contains_path(real, c->keeps.path[i])) return -1;
        c->keeps.path[c->keeps.count++] = v[0];
    }
    return c->keeps.count ? 0 : -1;
}

static int consume_generation(struct cadr *c) {
    struct passwd *pw = getpwuid(getuid());
    char path[PATH_MAX];
    if (!pw || pw->pw_dir[0] != '/' || snprintf(path, sizeof(path), "%s/.local/state/ttest-mc", pw->pw_dir) >= (int)sizeof(path)) return 70;
    int dir = open(pw->pw_dir, O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC);
    const char *parts[] = { ".local", "state", "ttest-mc" };
    for (size_t i = 0; dir >= 0 && i < 3; ++i) {
        int next = i == 2 ? private_dir(dir, parts[i]) : openat(dir, parts[i], O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC);
        int error = errno;
        close(dir); dir = next; errno = error;
    }
    if (dir < 0) return errno == ENOENT ? 69 : 70;
    int arm = -1, spent = -1;
    struct stat st, moved;
    char record[4097], *s = record, *v[1];
    int rc = private_text(dir, "relay.conf", c->text, &st);
    if (rc) goto done;
    if (parse_relay(c, path)) { rc = 70; goto done; }
    if ((arm = private_dir(dir, "arm")) < 0 || (spent = private_dir(dir, "spent")) < 0) {
        rc = errno == ENOENT ? 69 : 70; goto done;
    }
    rc = private_text(arm, c->generation, record, &st);
    if (rc) goto done;
    time_t now = time(NULL);
    if (fields(&s, "ttest-cadr-arm", v, 1) || strcmp(v[0], "1") || fields(&s, "generation", v, 1) ||
        strcmp(v[0], c->generation) || fields(&s, "role", v, 1) || strcmp(v[0], c->role) ||
        fields(&s, "booking", v, 1) || strcmp(v[0], c->booking_hash) || fields(&s, "expires", v, 1) ||
        now < 0 || decimal(v[0]) <= now || !s || *s ||
        renameat2(arm, c->generation, spent, c->generation, RENAME_NOREPLACE) ||
        fstatat(spent, c->generation, &moved, AT_SYMLINK_NOFOLLOW) || moved.st_dev != st.st_dev || moved.st_ino != st.st_ino) rc = 70;
 done:
    if (arm >= 0) close(arm);
    if (spent >= 0) close(spent);
    close(dir);
    return rc;
}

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

static int masked_view(const struct keeps *keeps, uid_t uid, const char *hosts);
static int private_devices(int genera);
#define GENERA_HOSTS "127.0.0.1 localhost\n10.0.0.1 genera-museum\n"
#define CADR_HOSTS "127.0.0.1 localhost\n127.0.0.1 ttest-cadr\n"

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
    if (ok && !sandbox) report("genera-view", masked_view(&(struct keeps){ 0 }, uid, GENERA_HOSTS), &ok, &first);
    if (ok && !sandbox) report("private-devices", private_devices(1), &ok, &first);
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
                    "       ttest-e2e-netns [--parent PID] --net-mode cadr-udp --role probe|canary|acceptance|ladder --generation NAME --status-fd N\n"
                    "       ttest-e2e-netns [--parent PID] --probe|--probe-sandbox\n");
    return 64;
}

static int bind_fd(int fd, const char *target, int readonly) {
    char source[64];
    snprintf(source, sizeof(source), "/proc/self/fd/%d", fd);
    return mount(source, target, NULL, MS_BIND, NULL) ||
           (readonly && mount(NULL, target, NULL, MS_BIND | MS_REMOUNT | MS_RDONLY | MS_NODEV | MS_NOSUID, NULL));
}

static int private_devices(int genera) {
    static const struct { const char *path; unsigned major, minor; } nodes[] = {
        { "/dev/null", 1, 3 }, { "/dev/zero", 1, 5 }, { "/dev/full", 1, 7 },
        { "/dev/random", 1, 8 }, { "/dev/urandom", 1, 9 }, { "/dev/tty", 5, 0 }, { "/dev/net/tun", 10, 200 }
    };
    size_t count = sizeof(nodes)/sizeof(*nodes) - 2 * !genera;
    int sources[sizeof(nodes)/sizeof(*nodes)];
    for (size_t i = 0; i < count; ++i) {
        struct stat st;
        sources[i] = open(nodes[i].path, O_PATH | O_NOFOLLOW | O_CLOEXEC);
        if (sources[i] < 0 || fstat(sources[i], &st)) return -1;
        if (!S_ISCHR(st.st_mode) || st.st_rdev != makedev(nodes[i].major, nodes[i].minor)) {
            errno = ENODEV; return -1;
        }
    }
    unsigned long flags = MS_NOSUID | MS_NOEXEC;
    if (mount("ttest-dev", "/dev", "tmpfs", flags, "mode=0755,size=1m") ||
        mkdir(VAULT, 0700) || mkdir("/dev/pts", 0755) || (genera && mkdir("/dev/net", 0755))) return -1;
    for (size_t i = 0; i < count; ++i) {
        int fd = open(nodes[i].path, O_CREAT | O_EXCL | O_CLOEXEC | O_WRONLY, 0600);
        if (fd < 0 || close(fd) || bind_fd(sources[i], nodes[i].path, 0)) return -1;
        close(sources[i]);
    }
    struct mount_attr nodev = { .attr_set = MOUNT_ATTR_NODEV }, devices = { .attr_clr = MOUNT_ATTR_NODEV };
    return mount("ttest-pts", "/dev/pts", "devpts", flags, "newinstance,ptmxmode=0666,mode=0600") ||
           symlink("pts/ptmx", "/dev/ptmx") || mount(NULL, "/dev", NULL, MS_REMOUNT | MS_RDONLY | flags, NULL) ||
           mount_setattr(AT_FDCWD, "/", AT_RECURSIVE, &nodev, sizeof(nodev)) ||
           mount_setattr(AT_FDCWD, "/dev", AT_RECURSIVE, &devices, sizeof(devices));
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

static int masked_view(const struct keeps *keeps, uid_t uid, const char *hosts) {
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
    if (generated_file("/etc/hosts", hosts)) return fail("hosts view");
    if (generated_file("/etc/nsswitch.conf", "passwd: files\ngroup: files\nhosts: files\n")) return fail("name service view");
    return mount("sysfs", "/sys", "sysfs", MS_RDONLY | MS_NODEV | MS_NOSUID | MS_NOEXEC, NULL);
}

#define CADR_BOOTSTRAP "import hashlib,sys\n" \
    "a=sys.argv\n" \
    "try:\n b=open(a[1],'rb').read();k=open(a[5],'rb').read()\n" \
    "except OSError:\n sys.exit(70)\n" \
    "hashlib.sha256(b).hexdigest()==a[2] and hashlib.sha256(k).hexdigest()==a[6] or sys.exit(70)\n" \
    "sys.argv[:]=[a[1]]+a[3:]\n" \
    "del a,k\n" \
    "exec(compile(b,sys.argv[0],'exec'))\n"

static struct sockaddr_in loopback(int port) {
    return (struct sockaddr_in){ .sin_family = AF_INET, .sin_port = htons(port), .sin_addr.s_addr = htonl(INADDR_LOOPBACK) };
}

static int same_address(const struct sockaddr_in *a, const struct sockaddr_in *b) {
    return a->sin_family == b->sin_family && a->sin_port == b->sin_port && a->sin_addr.s_addr == b->sin_addr.s_addr;
}

static int inner_socket(int local, int peer) {
    struct sockaddr_in self = loopback(local), other = loopback(peer);
    int fd = socket(AF_INET, SOCK_DGRAM | SOCK_CLOEXEC, 0);
    if (fd < 0) return -1;
    if (bind(fd, (struct sockaddr *)&self, sizeof(self)) || connect(fd, (struct sockaddr *)&other, sizeof(other))) {
        int error = errno;
        close(fd);
        errno = error;
        return -1;
    }
    return fd;
}

static int hand_over(int pair) {
    int fds[2] = { inner_socket(R_U, C_U), inner_socket(R_T, C_T) }, result = -1;
    if (fds[0] >= 0 && fds[1] >= 0) {
        char tag = 'S';
        struct iovec data = { .iov_base = &tag, .iov_len = 1 };
        union { struct cmsghdr align; char bytes[CMSG_SPACE(sizeof(fds))]; } control = { 0 };
        struct msghdr msg = { .msg_iov = &data, .msg_iovlen = 1,
                              .msg_control = control.bytes, .msg_controllen = sizeof(control.bytes) };
        struct cmsghdr *header = CMSG_FIRSTHDR(&msg);
        header->cmsg_level = SOL_SOCKET;
        header->cmsg_type = SCM_RIGHTS;
        header->cmsg_len = CMSG_LEN(sizeof(fds));
        memcpy(CMSG_DATA(header), fds, sizeof(fds));
        result = sendmsg(pair, &msg, MSG_NOSIGNAL) == 1 ? 0 : -1;
    }
    int error = errno;
    for (int i = 0; i < 2; ++i) if (fds[i] >= 0) close(fds[i]);
    errno = error;
    return result;
}

static int await_ready(int pair) {
    char byte = 0;
    ssize_t n;
    while ((n = read(pair, &byte, 1)) < 0 && errno == EINTR);
    if (n == 1 && byte == 'R') return 0;
    if (n >= 0) errno = ECONNABORTED;
    return -1;
}

static int enter_cadr(const struct cadr *c, int pair, uid_t uid, gid_t gid) {
    if (unshare(CLONE_NEWUSER | CLONE_NEWNET | CLONE_NEWNS | CLONE_NEWUTS | CLONE_NEWIPC)) return fail("unshare");
    if (map_identity(uid, gid)) return fail("identity map");
    if (disable_ipv6()) return fail("ipv6");
    if (link_up("lo")) return fail("loopback");
    if (hand_over(pair)) return fail("relay sockets");
    if (sethostname("ttest-cadr", strlen("ttest-cadr"))) return fail("hostname");
    if (private_mounts()) return fail("private mounts");
    if (masked_view(&c->keeps, uid, CADR_HOSTS)) return fail("cadr view");
    if (private_devices(0)) return fail("cadr devices");
    if (mount_vault("512m")) return fail("cadr vault");
    if (await_ready(pair)) return fail("relay ready");
    close(pair);
    return drop_capabilities() ? fail("cadr capabilities") : 0;
}

static void cadr_exec(const struct cadr *c) {
    static const char *keys[] = { "NAMESPACE", "TTEST_DISPATCH_PID", "TTEST_DISPATCH_DIR_FD", "TTEST_QMP_SOCKET" };
    static char values[4][PATH_MAX + 32];
    char *environment[] = { values[0], values[1], values[2], values[3], "TTEST_VAULT=" VAULT, "LC_ALL=C", NULL };
    for (int i = 0; i < 4; ++i) {
        const char *value = getenv(keys[i]);
        if (!value || snprintf(values[i], sizeof(values[i]), "%s=%s", keys[i], value) >= (int)sizeof(values[i])) {
            errno = EINVAL;
            fail("cadr environment");
            return;
        }
    }
    char *arguments[] = { TTEST_DISPATCH_PYTHON, "-I", "-B", "-c", CADR_BOOTSTRAP,
                          (char *)c->launcher, (char *)c->launcher_hash, (char *)c->role, (char *)c->generation,
                          (char *)c->booking, (char *)c->booking_hash, NULL };
    execve(TTEST_DISPATCH_PYTHON, arguments, environment);
    fail("cadr launcher");
}

static int close_except(const int *keep, int count) {
    unsigned int next = 0;
    for (;;) {
        int lowest = -1;
        for (int i = 0; i < count; ++i)
            if (keep[i] >= (int)next && (lowest < 0 || keep[i] < lowest)) lowest = keep[i];
        if (lowest < 0) return close_range(next, ~0U, 0);
        if ((unsigned int)lowest > next && close_range(next, lowest - 1, 0)) return -1;
        next = lowest + 1;
    }
}

static int interface_index(int fd, const char *device) {
    struct ifreq request = { 0 };
    snprintf(request.ifr_name, sizeof(request.ifr_name), "%s", device);
    return ioctl(fd, SIOCGIFINDEX, &request) ? -1 : request.ifr_ifindex;
}

static int route_device(int fd, const struct sockaddr_in *source, const struct sockaddr_in *destination, const char *device) {
    struct {
        struct nlmsghdr header;
        struct rtmsg route;
        struct rtattr dst;
        struct in_addr dst_addr;
        struct rtattr src;
        struct in_addr src_addr;
    } request = {
        .header = { .nlmsg_len = sizeof(request), .nlmsg_type = RTM_GETROUTE, .nlmsg_flags = NLM_F_REQUEST, .nlmsg_seq = 1 },
        .route = { .rtm_family = AF_INET, .rtm_dst_len = 32, .rtm_src_len = 32 },
        .dst = { .rta_len = RTA_LENGTH(sizeof(struct in_addr)), .rta_type = RTA_DST }, .dst_addr = destination->sin_addr,
        .src = { .rta_len = RTA_LENGTH(sizeof(struct in_addr)), .rta_type = RTA_SRC }, .src_addr = source->sin_addr
    };
    union { struct nlmsghdr align; char bytes[4096]; } reply;
    int index = interface_index(fd, device);
    int netlink = socket(AF_NETLINK, SOCK_RAW | SOCK_CLOEXEC, NETLINK_ROUTE);
    if (index < 0 || netlink < 0) {
        if (netlink >= 0) close(netlink);
        return -1;
    }
    ssize_t n = send(netlink, &request, sizeof(request), 0) == (ssize_t)sizeof(request) ?
                recv(netlink, reply.bytes, sizeof(reply.bytes), 0) : -1;
    int error = errno;
    close(netlink);
    errno = error;
    if (n < 0) return -1;
    struct nlmsghdr *header = &reply.align;
    if (!NLMSG_OK(header, (unsigned int)n) || header->nlmsg_type != RTM_NEWROUTE) { errno = EHOSTUNREACH; return -1; }
    struct rtmsg *route = NLMSG_DATA(header);
    int length = RTM_PAYLOAD(header), oif = -1;
    for (struct rtattr *a = RTM_RTA(route); RTA_OK(a, length); a = RTA_NEXT(a, length))
        if (a->rta_type == RTA_OIF && RTA_PAYLOAD(a) == sizeof(int)) memcpy(&oif, RTA_DATA(a), sizeof(int));
    return oif == index ? 0 : (errno = ENODEV, -1);
}

static int options_clear(int fd) {
    const int names[] = { SO_REUSEADDR, SO_REUSEPORT, SO_BROADCAST };
    for (size_t i = 0; i < sizeof(names) / sizeof(*names); ++i) {
        int value = -1;
        socklen_t length = sizeof(value);
        if (getsockopt(fd, SOL_SOCKET, names[i], &value, &length)) return -1;
        if (value) { errno = EINVAL; return -1; }
    }
    return 0;
}

static int host_socket(const struct cadr *c, int i) {
    int fd = socket(AF_INET, SOCK_DGRAM | SOCK_CLOEXEC, 0), pmtu = IP_PMTUDISC_DO;
    if (fd < 0) return -1;
    struct sockaddr_in name, peer;
    socklen_t name_length = sizeof(name), peer_length = sizeof(peer);
    char device[IFNAMSIZ + 1] = { 0 };
    socklen_t device_length = sizeof(device);
    int result = setsockopt(fd, IPPROTO_IP, IP_MTU_DISCOVER, &pmtu, sizeof(pmtu)) ||
        setsockopt(fd, SOL_SOCKET, SO_BINDTODEVICE, c->device, strlen(c->device) + 1) ||
        bind(fd, (const struct sockaddr *)&c->local[i], sizeof(c->local[i])) ||
        connect(fd, (const struct sockaddr *)&c->bridge, sizeof(c->bridge)) ||
        getsockname(fd, (struct sockaddr *)&name, &name_length) ||
        getsockopt(fd, SOL_SOCKET, SO_BINDTODEVICE, device, &device_length) || options_clear(fd) ? -1 : 0;
    if (!result && (name_length != sizeof(name) || !same_address(&name, &c->local[i]) || strcmp(device, c->device))) {
        errno = EADDRNOTAVAIL;
        result = -1;
    }
    if (!result && (getpeername(fd, (struct sockaddr *)&peer, &peer_length) ||
                    peer_length != sizeof(peer) || !same_address(&peer, &c->bridge))) {
        errno = ENOTCONN;
        result = -1;
    }
    if (!result) result = route_device(fd, &c->local[i], &c->bridge, c->device);
    if (result) {
        int error = errno;
        close(fd);
        errno = error;
        return -1;
    }
    return fd;
}

static int drain(int fd, unsigned long *count) {
    char buffer[2049];
    for (;;) {
        if (recv(fd, buffer, sizeof(buffer), MSG_DONTWAIT) >= 0) ++*count;
        else if (errno == EAGAIN || errno == EWOULDBLOCK) return 0;
        else if (errno != ECONNREFUSED && errno != EINTR) return -1;
    }
}

static int check_inner_socket(int fd, int local, int peer, const struct stat *inner, const struct stat *own) {
    int domain = 0, type = 0;
    socklen_t domain_length = sizeof(domain), type_length = sizeof(type);
    struct sockaddr_in name, other, expected_name = loopback(local), expected_peer = loopback(peer);
    socklen_t name_length = sizeof(name), other_length = sizeof(other);
    if (getsockopt(fd, SOL_SOCKET, SO_DOMAIN, &domain, &domain_length) ||
        getsockopt(fd, SOL_SOCKET, SO_TYPE, &type, &type_length) ||
        getsockname(fd, (struct sockaddr *)&name, &name_length) || getpeername(fd, (struct sockaddr *)&other, &other_length))
        return -1;
    if (domain != AF_INET || type != SOCK_DGRAM || name_length != sizeof(name) || other_length != sizeof(other) ||
        !same_address(&name, &expected_name) || !same_address(&other, &expected_peer)) { errno = EPROTO; return -1; }
    int ns = ioctl(fd, SIOCGSKNS);
    struct stat actual;
    if (ns < 0) return -1;
    int result = fstat(ns, &actual);
    close(ns);
    if (result) return -1;
    if (actual.st_dev != inner->st_dev || actual.st_ino != inner->st_ino ||
        (actual.st_dev == own->st_dev && actual.st_ino == own->st_ino)) { errno = EXDEV; return -1; }
    return 0;
}

static int receive_inner(int pair, pid_t inner, int fds[2]) {
    char tag = 0, path[64];
    struct iovec data = { .iov_base = &tag, .iov_len = 1 };
    union { struct cmsghdr align; char bytes[CMSG_SPACE(2 * sizeof(int))]; } control = { 0 };
    struct msghdr msg = { .msg_iov = &data, .msg_iovlen = 1,
                          .msg_control = control.bytes, .msg_controllen = sizeof(control.bytes) };
    ssize_t n = recvmsg(pair, &msg, MSG_CMSG_CLOEXEC);
    struct cmsghdr *header = CMSG_FIRSTHDR(&msg);
    if (n < 0) return -1;
    if (n != 1 || tag != 'S' || (msg.msg_flags & (MSG_TRUNC | MSG_CTRUNC)) || !header ||
        header->cmsg_level != SOL_SOCKET || header->cmsg_type != SCM_RIGHTS ||
        header->cmsg_len != CMSG_LEN(2 * sizeof(int))) { errno = EPROTO; return -1; }
    memcpy(fds, CMSG_DATA(header), 2 * sizeof(int));
    struct stat expected, own;
    snprintf(path, sizeof(path), "/proc/%ld/ns/net", (long)inner);
    if (stat(path, &expected) || stat("/proc/self/ns/net", &own)) return -1;
    return check_inner_socket(fds[0], R_U, C_U, &expected, &own) || check_inner_socket(fds[1], R_T, C_T, &expected, &own) ? -1 : 0;
}

static void pump(int in, int out, int count, pid_t relay) {
    char buffer[2049];
    if (prctl(PR_SET_NAME, "ttest-cadr-pump") || prctl(PR_SET_PDEATHSIG, SIGKILL) || getppid() != relay ||
        close_except((int[]){ in, out, count }, 3) || confine_pump()) _exit(70);
    for (;;) {
        long n = syscall(SYS_read, in, buffer, sizeof(buffer));
        char mark = n == 0 ? 'e' : n < 0 || n > 2048 ? 'x' : syscall(SYS_write, out, buffer, n) == n ? 'f' : 'x';
        syscall(SYS_write, count, &mark, 1);
    }
}

static char *append(char *p, const char *text) {
    while (*text) *p++ = *text++;
    return p;
}

static char *number(char *p, unsigned long n) {
    char digits[24];
    int i = 0;
    do digits[i++] = (char)('0' + n % 10); while (n /= 10);
    while (i) *p++ = digits[--i];
    return p;
}

static const char *const flows[4] = { "u-out", "u-in", "t-out", "t-in" };

static void put_record(int fd, const char *start, const char *end) {
    syscall(SYS_write, fd, start, end - start);
}

static void count_record(int fd, int flow, unsigned long drained, const unsigned long tally[3]) {
    char line[160], *p = line;
    p = append(p, "count flow=");
    p = append(p, flows[flow]);
    p = number(append(p, " forwarded="), tally[0]);
    p = number(append(p, " drained="), drained);
    p = number(append(p, " empty="), tally[1]);
    p = number(append(p, " error="), tally[2]);
    *p++ = '\n';
    put_record(fd, line, p);
}

static void down_record(int fd, const char *reason, int flow, int value) {
    char line[160], *p = append(line, "down reason=");
    p = append(p, reason);
    if (flow >= 0) p = append(append(p, " flow="), flows[flow]);
    if (value >= 0) p = number(append(p, " value="), (unsigned long)value);
    *p++ = '\n';
    put_record(fd, line, p);
}

static void relay(const struct cadr *c, int pair, pid_t inner, pid_t helper) {
    int status = c->status, host[2] = { -1, -1 }, inside[2] = { -1, -1 }, ends[4][2];
    pid_t pumps[4] = { -1, -1, -1, -1 }, self = getpid();
    unsigned long drained[4] = { 0 }, tally[4][3] = { { 0 } };
    const char *why = "relay-setup";
    if (prctl(PR_SET_NAME, "ttest-cadr-relay") || prctl(PR_SET_PDEATHSIG, SIGKILL) || getppid() != helper ||
        setpgid(0, 0) || close_except((int[]){ pair, status }, 2)) goto down;
    why = "host-socket";
    if ((host[0] = host_socket(c, 0)) < 0 || (host[1] = host_socket(c, 1)) < 0) goto down;
    why = "host-drain";
    if (drain(host[0], &drained[1]) || drain(host[1], &drained[3])) goto down;
    why = "inner-socket";
    if (receive_inner(pair, inner, inside)) goto down;
    why = "inner-drain";
    if (drain(inside[0], &drained[0]) || drain(inside[1], &drained[2])) goto down;
    why = "pump-start";
    int routes[4][2] = { { inside[0], host[0] }, { host[0], inside[0] }, { inside[1], host[1] }, { host[1], inside[1] } };
    for (int k = 0; k < 4; ++k) {
        if (pipe2(ends[k], O_CLOEXEC | O_NONBLOCK)) goto down;
        pumps[k] = fork();
        if (pumps[k] < 0) goto down;
        if (!pumps[k]) pump(routes[k][0], routes[k][1], ends[k][1], self);
        close(ends[k][1]);
    }
    for (int i = 0; i < 2; ++i) { close(host[i]); close(inside[i]); }
    why = "relay-confine";
    char line[64], *p = append(line, c->synthetic ? "ready class=synthetic\n" : "ready class=live\n");
    put_record(status, line, p);
    for (int k = 0; k < 4; ++k) count_record(status, k, drained[k], tally[k]);
    if (fcntl(status, F_SETFL, O_NONBLOCK) || confine_relay()) goto down;
    if (syscall(SYS_write, pair, "R", 1) != 1) {
        down_record(status, "ready-byte", -1, -1);
        for (int k = 0; k < 4; ++k) syscall(SYS_kill, pumps[k], SIGKILL);
        syscall(SYS_exit_group, 1);
    }
    struct pollfd watch[4];
    for (int k = 0; k < 4; ++k) watch[k] = (struct pollfd){ .fd = ends[k][0], .events = POLLIN };
    for (;;) {
        struct timespec interval = { 1, 0 };
        if (syscall(SYS_ppoll, watch, 4, &interval, NULL, 8) <= 0) continue;
        int dead = -1;
        for (int k = 0; k < 4; ++k) {
            if (!watch[k].revents) continue;
            char marks[256];
            long n = syscall(SYS_read, watch[k].fd, marks, sizeof(marks));
            if (n == 0 || (n < 0 && !(watch[k].revents & POLLIN))) { dead = k; continue; }
            for (long i = 0; i < n; ++i) ++tally[k][marks[i] == 'f' ? 0 : marks[i] == 'e' ? 1 : 2];
            if (n > 0) count_record(status, k, drained[k], tally[k]);
        }
        if (dead < 0) continue;
        int code = 0;
        syscall(SYS_wait4, pumps[dead], &code, 0, NULL);
        for (int k = 0; k < 4; ++k) syscall(SYS_kill, pumps[k], SIGKILL);
        down_record(status, WIFSIGNALED(code) ? "pump-signal" : "pump-exit", dead,
                    WIFSIGNALED(code) ? WTERMSIG(code) : WEXITSTATUS(code));
        syscall(SYS_exit_group, 1);
    }
 down:
    down_record(status, why, -1, errno);
    for (int k = 0; k < 4; ++k) if (pumps[k] > 0) kill(pumps[k], SIGKILL);
    _exit(1);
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
    if (genera && masked_view(keeps, uid, GENERA_HOSTS)) return fail("genera view");
    if (genera && private_devices(1)) return fail("genera devices");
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
    int delimiter = 0, size_given = 0;
    struct cadr c = { .status = -1 };
    struct keeps keeps = { 0 };
    for (; index < argc; index++) {
        if (!strcmp(argv[index], "--")) { delimiter = 1; index++; break; }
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
        else if (index + 1 < argc && !strcmp(argv[index], "--vault-size")) { size_given = 1; size = argv[++index]; }
        else if (index + 1 < argc && !strcmp(argv[index], "--role") && !c.role) c.role = argv[++index];
        else if (index + 1 < argc && !strcmp(argv[index], "--generation") && !c.generation) c.generation = argv[++index];
        else if (index + 1 < argc && !strcmp(argv[index], "--status-fd") && c.status < 0) {
            c.status = status_pipe(argv[++index]);
            if (c.status < 0) return usage();
        } else return usage();
    }
    if ((probing && selected) || (mode != GENERA_TAP && keeps.count) ||
        (mode == GENERA_TAP && (taps != 1 || strcmp(tap, "tun0")))) return usage();
    if (mode == CADR_UDP) {
        if (delimiter || size_given || tap || !c.role || !c.generation || c.status < 0 ||
            (strcmp(c.role, "canary") && strcmp(c.role, "probe") && strcmp(c.role, "acceptance") && strcmp(c.role, "ladder")) ||
            !*c.generation || strlen(c.generation) > NAME_MAX ||
            c.generation[strspn(c.generation, "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789-_")]) return usage();
    } else if (c.role || c.generation || c.status >= 0 || (probing ? index < argc || tap : index >= argc)) return usage();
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
    int pair[2] = { -1, -1 };
    if (mode == CADR_UDP) {
        status = consume_generation(&c);
        if (status) return status;
        if (socketpair(AF_UNIX, SOCK_SEQPACKET | SOCK_CLOEXEC, 0, pair)) return fail("relay pair");
    }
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
        if (mode == CADR_UDP) {
            close(c.status);
            close(pair[0]);
            if (setpgid(0, 0) || enter_cadr(&c, pair[1], uid, gid)) _exit(70);
            cadr_exec(&c);
            _exit(70);
        }
        if (enter(mode, &keeps, tap, size, uid, gid)) _exit(70);
        execvp(argv[index], argv + index);
        _exit(127);
    }
    child_pid = child;
    pid_t relay_pid = -1;
    if (mode == CADR_UDP) {
        if (child > 0) relay_pid = fork();
        if (!relay_pid) {
            signal(SIGTERM, SIG_DFL);
            signal(SIGINT, SIG_DFL);
            signal(SIGHUP, SIG_DFL);
            sigprocmask(SIG_SETMASK, &previous, NULL);
            relay(&c, pair[0], child, helper);
        }
        close(pair[0]);
        close(pair[1]);
        close(c.status);
        if (child > 0 && relay_pid < 0) {
            kill(-child, SIGKILL);
            kill(child, SIGKILL);
        }
    }
    sigprocmask(SIG_SETMASK, &previous, NULL);
    char inner[32];
    snprintf(inner, sizeof(inner), "%ld", (long)child);
    int failed = child < 0 || (mode == CADR_UDP && relay_pid < 0);
    while (child > 0) {
        pid_t reaped = waitpid(child, &status, WNOHANG);
        if (reaped == child) break;
        if (reaped < 0 && errno != EINTR) { failed = 1; break; }
        if (relay_pid > 0 && waitpid(relay_pid, NULL, WNOHANG) == relay_pid) {
            relay_pid = -1;
            failed = 1;
            kill(-child, SIGKILL);
            kill(child, SIGKILL);
            continue;
        }
        if (failed) {
            struct timespec pause = { 0, 10000000L };
            nanosleep(&pause, NULL);
            continue;
        }
        struct pollfd ready = { .fd = verifier, .events = POLLIN };
        if (poll(&ready, 1, 100) <= 0) continue;
        int connection = accept4(verifier, NULL, NULL, SOCK_CLOEXEC);
        if (connection < 0) continue;
        run_dispatcher("--verify-netns", inner, connection);
        close(connection);
    }
    if (relay_pid > 0) {
        kill(-relay_pid, SIGKILL);
        kill(relay_pid, SIGKILL);
        while (waitpid(relay_pid, NULL, 0) < 0 && errno == EINTR);
    }
    close(verifier);
    if (unlink(address.sun_path)) failed = 1;
    if (failed) return 70;
    return WIFEXITED(status) ? WEXITSTATUS(status) : 128 + WTERMSIG(status);
}
