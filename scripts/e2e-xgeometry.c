#define _POSIX_C_SOURCE 200809L
#include <X11/Xlib.h>
#include <errno.h>
#include <poll.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <unistd.h>

static unsigned long boundary, sequence;

static unsigned long long nanoseconds(void) {
    struct timespec now;
    if (clock_gettime(CLOCK_MONOTONIC, &now)) exit(70);
    return (unsigned long long)now.tv_sec * 1000000000ULL + now.tv_nsec;
}

static void drain(Display *display, Window window) {
    while (XPending(display)) {
        XEvent event;
        XNextEvent(display, &event);
        if (event.type == DestroyNotify && event.xdestroywindow.window == window) exit(70);
        if (event.type != ConfigureNotify || event.xconfigure.window != window) continue;
        printf("(:type :configure :boundary %lu :sequence %lu :serial %lu :ns %llu :width %d :height %d :synthetic %s)\n",
               boundary, ++sequence, event.xconfigure.serial, nanoseconds(),
               event.xconfigure.width, event.xconfigure.height,
               event.xconfigure.send_event ? "t" : "nil");
    }
}

int main(int argc, char **argv) {
    if (argc != 2) return 64;
    char *end;
    errno = 0;
    unsigned long id = strtoul(argv[1], &end, 0);
    if (errno || *end || !id) return 64;
    Display *display = XOpenDisplay(NULL);
    if (!display) return 69;
    Window window = (Window)id;
    setvbuf(stdout, NULL, _IOLBF, 0);
    XSelectInput(display, window, StructureNotifyMask);
    XSync(display, False);
    drain(display, window);
    printf("(:type :fence :boundary 0 :sequence %lu :ns %llu)\n", sequence, nanoseconds());
    char command[64];
    size_t used = 0;
    for (;;) {
        drain(display, window);
        struct pollfd fds[] = {{ConnectionNumber(display), POLLIN, 0}, {STDIN_FILENO, POLLIN, 0}};
        int result = poll(fds, 2, -1);
        if (result < 0) { if (errno == EINTR) continue; return 70; }
        if (fds[0].revents & (POLLERR | POLLHUP | POLLNVAL)) return 70;
        if (!(fds[1].revents & (POLLIN | POLLHUP))) continue;
        char byte;
        ssize_t count = read(STDIN_FILENO, &byte, 1);
        if (!count) break;
        if (count < 0) { if (errno == EINTR) continue; return 70; }
        if (byte != '\n') {
            if (used + 1 >= sizeof(command) || byte < '0' || byte > '9') return 64;
            command[used++] = byte;
            continue;
        }
        if (!used) return 64;
        command[used] = 0;
        errno = 0;
        unsigned long next = strtoul(command, &end, 10);
        if (errno || *end) return 64;
        used = 0;
        XSync(display, False);
        drain(display, window);
        boundary = next;
        printf("(:type :fence :boundary %lu :sequence %lu :ns %llu)\n", boundary, sequence, nanoseconds());
    }
    XCloseDisplay(display);
    return used ? 64 : 0;
}
