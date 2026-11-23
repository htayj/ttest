#include <errno.h>
#include <signal.h>
#include <sys/types.h>
#include <unistd.h>

int __real_kill(pid_t pid, int sig);

int __wrap_kill(pid_t pid, int sig) {
    static int forwarded;
    int status = __real_kill(pid, sig);
    if (!status && !forwarded && pid < 0 && sig == SIGTERM) {
        forwarded = 1;
        char release;
        while (read(STDIN_FILENO, &release, 1) < 0 && errno == EINTR) {}
    }
    return status;
}
