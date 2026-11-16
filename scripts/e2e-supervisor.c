#define _GNU_SOURCE
#include <errno.h>
#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/prctl.h>
#include <sys/types.h>
#include <sys/wait.h>
#include <time.h>
#include <unistd.h>

static volatile sig_atomic_t stopping;

static void stop(int signal_number) {
    (void)signal_number;
    stopping = 1;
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

int main(int argc, char **argv) {
    int attached = argc > 1 && !strcmp(argv[1], "--attached");
    if (attached) { argc--; argv++; }
    if (argc < 3 || strcmp(argv[1], "--")) return 64;
    pid_t parent = getppid();
    if (prctl(PR_SET_CHILD_SUBREAPER, 1) || prctl(PR_SET_PDEATHSIG, SIGTERM)) return 70;
    struct sigaction action = { .sa_handler = stop };
    sigemptyset(&action.sa_mask);
    if (sigaction(SIGTERM, &action, NULL) || sigaction(SIGINT, &action, NULL) ||
        sigaction(SIGHUP, &action, NULL)) return 70;
    if (getppid() != parent) return 70;
    if (!attached && setsid() < 0 && !(errno == EPERM && getpgrp() == getpid())) return 70;
    pid_t child = fork();
    if (child < 0) return 70;
    if (!child) {
        if (!attached) setpgid(0, 0);
        signal(SIGTERM, SIG_DFL);
        signal(SIGINT, SIG_DFL);
        signal(SIGHUP, SIG_DFL);
        execvp(argv[2], argv + 2);
        _exit(127);
    }
    if (!attached) setpgid(child, child);
    int status = 0, child_status = 0, child_done = 0, failed = 0;
    while (!stopping && !child_done) {
        pid_t reaped = waitpid(-1, &status, WNOHANG);
        if (reaped == child) { child_status = status; child_done = 1; }
        else if (reaped < 0 && errno != EINTR) { failed = 1; break; }
        else if (!reaped) usleep(10000);
    }
    long started = milliseconds();
    if (!attached) kill(-child, SIGTERM);
    for (;;) {
        int signal_number = milliseconds() - started < 250 ? SIGTERM : SIGKILL;
        /* Repeated adoption closes races with double-forks and signal-handler forks. */
        if (signal_children(signal_number) < 0) { failed = 1; break; }
        if (!attached) kill(-child, signal_number);
        pid_t reaped;
        while ((reaped = waitpid(-1, &status, WNOHANG)) > 0)
            if (reaped == child) { child_status = status; child_done = 1; }
        if (reaped < 0 && errno == ECHILD) {
            if (signal_children(0) != 0) failed = 1;
            if (!attached && (kill(-child, 0) == 0 || errno != ESRCH)) failed = 1;
            break;
        }
        if (milliseconds() - started > 3000) { failed = 1; break; }
        usleep(10000);
    }
    if (failed) return 70;
    if (stopping) return 0;
    if (!child_done) return 70;
    return WIFEXITED(child_status) ? WEXITSTATUS(child_status) : 128 + WTERMSIG(child_status);
}
