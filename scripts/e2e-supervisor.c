#define _GNU_SOURCE
#include <errno.h>
#include <dirent.h>
#include <fcntl.h>
#include <limits.h>
#include <sys/socket.h>
#include <sys/stat.h>
#include <sys/un.h>
#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/prctl.h>
#include <sys/select.h>
#include <sys/types.h>
#include <sys/wait.h>
#include <time.h>
#include <unistd.h>

static volatile sig_atomic_t stopping;
static sigset_t waking;

static void stop(int signal_number) {
    (void)signal_number;
    stopping = 1;
}

static void child_changed(int signal_number) {
    (void)signal_number;
}

static int await_signal(long timeout) {
    struct timespec interval = { timeout / 1000, (timeout % 1000) * 1000000L };
    int result = pselect(0, NULL, NULL, NULL, timeout < 0 ? NULL : &interval, &waking);
    return result >= 0 || errno == EINTR ? 0 : -1;
}

static long milliseconds(void) {
    struct timespec now;
    if (clock_gettime(CLOCK_MONOTONIC, &now)) exit(70);
    return now.tv_sec * 1000L + now.tv_nsec / 1000000;
}

static int signal_children(int signal_number) {
    char path[128];
    snprintf(path, sizeof(path), "/proc/%ld/task/%ld/children", (long)getpid(), (long)getpid());
    FILE *children = fopen(path, "r");
    if (!children) return -1;
    long pid;
    int count = 0;
    while (fscanf(children, "%ld", &pid) == 1) {
        if (kill((pid_t)pid, signal_number) && errno != ESRCH) {
            fclose(children);
            return -1;
        }
        count++;
    }
    fclose(children);
    return count;
}

static int mount_identity(int fd, unsigned long long *identity) {
    struct statx attributes;
    if (statx(fd, "", AT_EMPTY_PATH | AT_SYMLINK_NOFOLLOW, STATX_MNT_ID, &attributes) ||
        !(attributes.stx_mask & STATX_MNT_ID)) return -1;
    *identity = attributes.stx_mnt_id;
    return 0;
}

static int open_root(const char *path) {
    if (!path || path[0] != '/' || strlen(path) >= PATH_MAX) return -1;
    char copy[PATH_MAX];
    strcpy(copy, path);
    int fd = open("/", O_RDONLY | O_DIRECTORY | O_CLOEXEC);
    if (fd < 0) return -1;
    char *save, *part = strtok_r(copy, "/", &save);
    while (part) {
        if (!strcmp(part, ".") || !strcmp(part, "..")) { close(fd); return -1; }
        int next = openat(fd, part, O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC);
        close(fd);
        if (next < 0) return -1;
        fd = next;
        part = strtok_r(NULL, "/", &save);
    }
    struct stat attributes;
    if (fstat(fd, &attributes) || attributes.st_uid != getuid() ||
        (attributes.st_mode & 022)) { close(fd); return -1; }
    return fd;
}

static int inactive_socket(int directory, const char *name) {
    struct sockaddr_un address = { .sun_family = AF_UNIX };
    if (snprintf(address.sun_path, sizeof(address.sun_path), "/proc/self/fd/%d/%s", directory, name)
        >= (int)sizeof(address.sun_path)) return -1;
    int types[] = { SOCK_STREAM, SOCK_DGRAM, SOCK_SEQPACKET };
    for (unsigned i = 0; i < sizeof(types) / sizeof(types[0]); i++) {
        int fd = socket(AF_UNIX, types[i] | SOCK_NONBLOCK | SOCK_CLOEXEC, 0);
        if (fd < 0) return -1;
        int result = connect(fd, (struct sockaddr *)&address, sizeof(address));
        int error = errno;
        close(fd);
        if (!result || error == EINPROGRESS || error == EAGAIN) return 0;
        if (error == ECONNREFUSED) return 1;
        if (error != EPROTOTYPE) return -1;
    }
    return -1;
}

static int clean_sockets(int fd, unsigned long long mount, unsigned depth) {
    if (depth > 64) return -1;
    DIR *directory = fdopendir(dup(fd));
    if (!directory) return -1;
    struct dirent *entry;
    int failed = 0;
    for (;;) {
        errno = 0;
        entry = readdir(directory);
        if (!entry) { if (errno) failed = 1; break; }
        if (!strcmp(entry->d_name, ".") || !strcmp(entry->d_name, "..")) continue;
        struct stat before, after;
        struct statx attributes;
        if (fstatat(fd, entry->d_name, &before, AT_SYMLINK_NOFOLLOW) ||
            statx(fd, entry->d_name, AT_SYMLINK_NOFOLLOW, STATX_MNT_ID, &attributes) ||
            !(attributes.stx_mask & STATX_MNT_ID) || attributes.stx_mnt_id != mount) {
            failed = 1;
            continue;
        }
        if (S_ISDIR(before.st_mode)) {
            int child = openat(fd, entry->d_name, O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC);
            unsigned long long child_mount;
            if (child < 0) { failed = 1; continue; }
            if (mount_identity(child, &child_mount) || child_mount != mount || before.st_uid != getuid())
                failed = 1;
            else if (clean_sockets(child, mount, depth + 1)) failed = 1;
            close(child);
        } else if (S_ISSOCK(before.st_mode)) {
            int inactive = inactive_socket(fd, entry->d_name);
            if (before.st_uid != getuid() || inactive < 0) { failed = 1; continue; }
            if (!inactive) continue;
            if (fstatat(fd, entry->d_name, &after, AT_SYMLINK_NOFOLLOW) ||
                before.st_dev != after.st_dev || before.st_ino != after.st_ino ||
                !S_ISSOCK(after.st_mode) || unlinkat(fd, entry->d_name, 0)) failed = 1;
        }
    }
    closedir(directory);
    return failed ? -1 : 0;
}

struct display_artifacts {
    int temporary, sockets, lock;
    char lock_name[32], socket_name[32];
    struct stat lock_identity, socket_identity;
};

static void capture_display(struct display_artifacts *display, pid_t child) {
    if (display->temporary < 0 || display->lock >= 0) return;
    if (display->sockets < 0) {
        display->sockets = openat(display->temporary, ".X11-unix", O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC);
        if (display->sockets < 0) return;
    }
    int lock = openat(display->temporary, display->lock_name, O_RDONLY | O_NOFOLLOW | O_NONBLOCK | O_CLOEXEC);
    if (lock < 0) return;
    struct stat identity, socket_identity;
    char text[128], path[128], command[128], state;
    long server, parent, process;
    ssize_t length = read(lock, text, sizeof(text) - 1);
    if (length <= 0) { close(lock); return; }
    text[length] = 0;
    if (fstat(lock, &identity) || !S_ISREG(identity.st_mode) || identity.st_uid != getuid() ||
        identity.st_nlink != 1 || identity.st_size > 64 || sscanf(text, "%ld", &server) != 1 || server <= 0) {
        close(lock); return;
    }
    snprintf(path, sizeof(path), "/proc/%ld/stat", server);
    FILE *stat = fopen(path, "r");
    int owned = stat && fscanf(stat, "%ld %127s %c %ld", &process, command, &state, &parent) == 4 &&
                process == server && parent == child && !strcmp(command, "(Xvfb)");
    if (stat) fclose(stat);
    if (!owned ||
        fstatat(display->sockets, display->socket_name, &socket_identity, AT_SYMLINK_NOFOLLOW) ||
        !S_ISSOCK(socket_identity.st_mode) || socket_identity.st_uid != getuid()) { close(lock); return; }
    display->lock = lock;
    display->lock_identity = identity;
    display->socket_identity = socket_identity;
}

static int remove_display_artifact(int directory, const char *name, const struct stat *identity, int socket) {
    struct stat current;
    if (fstatat(directory, name, &current, AT_SYMLINK_NOFOLLOW)) return errno == ENOENT ? 0 : -1;
    if (current.st_dev != identity->st_dev || current.st_ino != identity->st_ino ||
        current.st_mode != identity->st_mode || current.st_uid != getuid()) return -1;
    if (socket && inactive_socket(directory, name) != 1) return -1;
    if (fstatat(directory, name, &current, AT_SYMLINK_NOFOLLOW) ||
        current.st_dev != identity->st_dev || current.st_ino != identity->st_ino ||
        current.st_mode != identity->st_mode || current.st_uid != getuid()) return -1;
    return unlinkat(directory, name, 0);
}

static int clean_display(struct display_artifacts *display) {
    int failed = 0;
    if (display->lock >= 0) {
        if (remove_display_artifact(display->sockets, display->socket_name, &display->socket_identity, 1)) failed = 1;
        else if (remove_display_artifact(display->temporary, display->lock_name, &display->lock_identity, 0)) failed = 1;
        close(display->lock);
    }
    if (display->sockets >= 0) close(display->sockets);
    if (display->temporary >= 0) close(display->temporary);
    return failed ? -1 : 0;
}

static int display_number(const char *text) {
    size_t length = strlen(text);
    if (!length || length > 5 || strspn(text, "0123456789") != length) return -1;
    int number = atoi(text);
    return number >= 140 && number <= 65535 ? number : -1;
}

static int leased_display(int argc, char **argv, int minimum, int maximum, const char **work) {
    if (argc < 9 || strcmp(argv[3], "-a") || strcmp(argv[4], "-n")) return -1;
    int number = display_number(argv[5]);
    if (number < minimum || number > maximum) return -1;
    int i = 6;
    while (i + 1 < argc && (!strcmp(argv[i], "-f") || !strcmp(argv[i], "-e") ||
                            !strcmp(argv[i], "-s") || !strcmp(argv[i], "-w"))) i += 2;
    if (i + 4 >= argc || strcmp(argv[i], "bash") || strcmp(argv[i + 2], "--inside") ||
        strcmp(argv[i + 3], argv[5])) return -1;
    *work = argv[i + 4];
    return number;
}

int main(int argc, char **argv) {
    pid_t parent = getppid();
    if (argc > 2 && !strcmp(argv[1], "--parent")) {
        char expected[32];
        snprintf(expected, sizeof(expected), "%ld", (long)parent);
        if (strcmp(argv[2], expected)) return 70;
        argc -= 2;
        argv += 2;
    }
    int attached = argc > 1 && !strcmp(argv[1], "--attached");
    if (attached) { argc--; argv++; }
    const char *cleanup_root = NULL;
    int minimum = -1, maximum = -1;
    if (argc > 4 && !strcmp(argv[1], "--display-range")) {
        minimum = display_number(argv[2]);
        maximum = display_number(argv[3]);
        if (attached || minimum < 0 || maximum < minimum) return 64;
        argc -= 3;
        argv += 3;
    } else if (argc > 3 && !strcmp(argv[1], "--cleanup-root")) {
        if (attached) return 64;
        cleanup_root = argv[2];
        argc -= 2;
        argv += 2;
    }
    if (argc < 3 || strcmp(argv[1], "--")) return 64;
    const char *program = strrchr(argv[2], '/');
    int xvfb = !strcmp(program ? program + 1 : argv[2], "xvfb-run");
    if (xvfb != (minimum >= 0)) return 64;
    struct display_artifacts display = { .temporary = -1, .sockets = -1, .lock = -1 };
    if (xvfb) {
        int number = leased_display(argc, argv, minimum, maximum, &cleanup_root);
        const char *auto_display = getenv("AUTO_DISPLAY");
        if (number < 0 || (auto_display && *auto_display)) return 64;
        snprintf(display.lock_name, sizeof(display.lock_name), ".X%d-lock", number);
        snprintf(display.socket_name, sizeof(display.socket_name), "X%d", number);
        display.temporary = open("/tmp", O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC);
        if (display.temporary < 0) return 70;
        const char *temporary = getenv("TMPDIR");
        char expected[PATH_MAX];
        if (snprintf(expected, sizeof(expected), "%s/runtime", cleanup_root) >= (int)sizeof(expected) ||
            !temporary || strcmp(temporary, expected)) return 70;
    }
    int work_root = cleanup_root ? open_root(cleanup_root) : -2;
    unsigned long long work_mount = 0;
    if (work_root == -1 || (work_root >= 0 && mount_identity(work_root, &work_mount))) return 70;
    if (prctl(PR_SET_CHILD_SUBREAPER, 1) || prctl(PR_SET_PDEATHSIG, SIGTERM)) return 70;
    struct sigaction action = { .sa_handler = stop };
    sigemptyset(&action.sa_mask);
    if (sigaction(SIGTERM, &action, NULL) || sigaction(SIGINT, &action, NULL) ||
        sigaction(SIGHUP, &action, NULL)) return 70;
    struct sigaction original_chld, reap = { .sa_handler = child_changed, .sa_flags = SA_NOCLDSTOP };
    sigemptyset(&reap.sa_mask);
    sigset_t blocked, original;
    if (sigaction(SIGCHLD, &reap, &original_chld) || sigemptyset(&blocked) || sigaddset(&blocked, SIGCHLD) ||
        sigaddset(&blocked, SIGTERM) || sigaddset(&blocked, SIGINT) || sigaddset(&blocked, SIGHUP) ||
        sigprocmask(SIG_BLOCK, &blocked, &original)) return 70;
    waking = original;
    if (sigdelset(&waking, SIGCHLD) || sigdelset(&waking, SIGTERM) || sigdelset(&waking, SIGINT) ||
        sigdelset(&waking, SIGHUP)) return 70;
    if (getppid() != parent) return 70;
    if (!attached && setsid() < 0 && !(errno == EPERM && getpgrp() == getpid())) return 70;
    pid_t child = fork();
    if (child < 0) return 70;
    if (!child) {
        if (!attached) setpgid(0, 0);
        signal(SIGTERM, SIG_DFL);
        signal(SIGINT, SIG_DFL);
        signal(SIGHUP, SIG_DFL);
        if (sigaction(SIGCHLD, &original_chld, NULL) || sigprocmask(SIG_SETMASK, &original, NULL)) _exit(70);
        execvp(argv[2], argv + 2);
        _exit(127);
    }
    if (!attached) setpgid(child, child);
    int status = 0, child_status = 0, child_done = 0, failed = 0, wait_failed = 0;
    for (;;) {
        capture_display(&display, child);
        pid_t reaped;
        while ((reaped = waitpid(-1, &status, WNOHANG)) > 0)
            if (reaped == child) { child_status = status; child_done = 1; }
        if (reaped < 0 && errno == EINTR) continue;
        if (reaped < 0 && !(errno == ECHILD && child_done)) { failed = 1; break; }
        if (stopping || child_done) break;
        if (await_signal(xvfb && display.lock < 0 ? 10 : -1)) { wait_failed = 1; break; }
    }
    long started = milliseconds(), signalled = 0;
    int last_signal = 0;
    if (!attached) kill(-child, SIGTERM);
    for (;;) {
        long now = milliseconds();
        int signal_number = now - started < 250 ? SIGTERM : SIGKILL;
        if (signal_number != last_signal || now - signalled >= 10) {
            /* Repeated adoption closes races with double-forks and signal-handler forks. */
            if (signal_children(signal_number) < 0) { failed = 1; break; }
            if (!attached) kill(-child, signal_number);
            last_signal = signal_number;
            signalled = now;
        }
        pid_t reaped;
        while ((reaped = waitpid(-1, &status, WNOHANG)) > 0)
            if (reaped == child) { child_status = status; child_done = 1; }
        if (reaped < 0 && errno == ECHILD) {
            if (signal_children(0) != 0) failed = 1;
            if (!attached && (kill(-child, 0) == 0 || errno != ESRCH)) failed = 1;
            break;
        }
        if (milliseconds() - started > 3000) { failed = 1; break; }
        if (wait_failed || await_signal(2)) {
            wait_failed = 1;
            struct timespec interval = { .tv_nsec = 2000000L };
            nanosleep(&interval, NULL);
        }
    }
    if (!failed && clean_display(&display)) failed = 1;
    if (!failed && work_root >= 0 && clean_sockets(work_root, work_mount, 0)) failed = 1;
    if (work_root >= 0) close(work_root);
    if (failed || wait_failed) return 70;
    if (stopping) return 0;
    if (!child_done) return 70;
    return WIFEXITED(child_status) ? WEXITSTATUS(child_status) : 128 + WTERMSIG(child_status);
}
