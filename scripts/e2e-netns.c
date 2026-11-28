#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <linux/capability.h>
#include <linux/if.h>
#include <linux/if_tun.h>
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

static int probe(uid_t uid, gid_t gid) {
    int ok = 1, first = 1, fd = -1;
    report("unshare-user", unshare(CLONE_NEWUSER), &ok, &first);
    if (ok) report("identity-map", map_identity(uid, gid), &ok, &first);
    if (ok) report("unshare-net", unshare(CLONE_NEWNET), &ok, &first);
    if (ok) report("loopback-up", link_up("lo"), &ok, &first);
    if (ok) report("tun-open", (fd = open_tun()) < 0, &ok, &first);
    if (ok) report("tap-create", make_tap(fd, "ttestprobe0", uid, gid), &ok, &first);
    if (ok) report("unshare-mount", unshare(CLONE_NEWNS), &ok, &first);
    if (ok) report("private-mounts", private_mounts(), &ok, &first);
    if (ok) report("tmpfs-mount", mount_vault("1m"), &ok, &first);
    if (ok) {
        int file = open(VAULT "/probe", O_WRONLY | O_CREAT | O_EXCL | O_CLOEXEC, 0600);
        int result = file < 0 || write(file, "probe", 5) != 5 ? -1 : 0;
        if (file >= 0) close(file);
        report("tmpfs-write", result, &ok, &first);
    }
    if (ok) report("capabilities-dropped", drop_capabilities(), &ok, &first);
    printf(", \"ok\": %s}\n", ok ? "true" : "false");
    return ok ? 0 : 69;
}

static int usage(void) {
    fprintf(stderr, "usage: ttest-e2e-netns [--parent PID] [--tap NAME] [--vault-size SIZE] -- COMMAND [ARG...]\n"
                    "       ttest-e2e-netns [--parent PID] --probe\n");
    return 64;
}

static int enter(const char *tap, const char *size, uid_t uid, gid_t gid) {
    if (unshare(CLONE_NEWUSER | CLONE_NEWNET | CLONE_NEWNS)) return fail("unshare");
    if (map_identity(uid, gid)) return fail("identity map");
    if (link_up("lo")) return fail("loopback");
    if (tap) {
        int fd = open_tun();
        if (fd < 0 || make_tap(fd, tap, uid, gid)) return fail("tap");
    }
    if (private_mounts() || mount_vault(size)) return fail("vault");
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
    int probing = 0, index = 1;
    for (; index < argc; index++) {
        if (!strcmp(argv[index], "--")) { index++; break; }
        if (!strcmp(argv[index], "--probe")) probing = 1;
        else if (index + 1 < argc && !strcmp(argv[index], "--parent")) expected = argv[++index];
        else if (index + 1 < argc && !strcmp(argv[index], "--tap")) tap = argv[++index];
        else if (index + 1 < argc && !strcmp(argv[index], "--vault-size")) size = argv[++index];
        else return usage();
    }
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
    if (probing) return probe(uid, gid);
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
        if (enter(tap, size, uid, gid)) _exit(70);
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
