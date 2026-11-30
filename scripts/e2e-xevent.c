#define _POSIX_C_SOURCE 200809L
#include <X11/Xatom.h>
#include <X11/Xlib.h>
#include <X11/Xutil.h>
#include <X11/XKBlib.h>
#include <X11/keysym.h>
#include <poll.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <unistd.h>

int main(int argc, char **argv) {
    if (argc < 2 || argc > 4) return 64;
    Display *display = XOpenDisplay(NULL);
    if (!display) return 69;
    if (strcmp(argv[1], "--restore-locks") == 0) {
        if (argc != 4 || !argv[2][0] || !argv[3][0] ||
            strspn(argv[2], "0123456789") != strlen(argv[2]) ||
            strspn(argv[3], "0123456789") != strlen(argv[3])) return 64;
        char *end;
        unsigned long mods = strtoul(argv[2], &end, 10);
        if (*end || mods > 255) return 64;
        unsigned long group = strtoul(argv[3], &end, 10);
        if (*end || group > 3) return 64;
        if (!XkbLockModifiers(display, XkbUseCoreKbd, 255, (unsigned int)mods) ||
            !XkbLockGroup(display, XkbUseCoreKbd, (unsigned int)group)) return 70;
        XSync(display, False);
        XCloseDisplay(display);
        return 0;
    }
    int owned = argc == 3 && strcmp(argv[2], "--until-eof") == 0 && strncmp(argv[1], "--", 2) != 0;
    if (argc != 2 && !owned) return 64;
    if (strcmp(argv[1], "--locks") == 0) {
        XkbStateRec state;
        if (XkbGetState(display, XkbUseCoreKbd, &state) != Success) return 70;
        printf("(:locked-mods %u :locked-group %u)\n", state.locked_mods, state.locked_group);
        XCloseDisplay(display);
        return 0;
    }
    int screen = DefaultScreen(display);
    if (strcmp(argv[1], "--state") == 0) {
        Window root, child;
        int root_x, root_y, x, y;
        unsigned int mask;
        char keys[32];
        if (!XQueryPointer(display, RootWindow(display, screen), &root, &child,
                           &root_x, &root_y, &x, &y, &mask)) return 70;
        XQueryKeymap(display, keys);
        unsigned int held = 0;
        for (unsigned int i = 0; i < sizeof(keys); i++)
            for (unsigned int bit = 0; bit < 8; bit++)
                if ((unsigned char)keys[i] & (1u << bit)) held++;
        printf("(:mask %u :keys-held %u :primary %lu :clipboard %lu)\n", mask, held,
               XGetSelectionOwner(display, XA_PRIMARY),
               XGetSelectionOwner(display, XInternAtom(display, "CLIPBOARD", False)));
        XCloseDisplay(display);
        return 0;
    }
    Window window = XCreateSimpleWindow(display, RootWindow(display, screen),
                                        1000, 650, 800, 456, 0, 0, 0);
    XClassHint hint = {argv[1], argv[1]};
    XSetClassHint(display, window, &hint);
    unsigned long pid = (unsigned long)getpid();
    XChangeProperty(display, window, XInternAtom(display, "_NET_WM_PID", False),
                    XA_CARDINAL, 32, PropModeReplace, (unsigned char *)&pid, 1);
    Atom utf8 = XInternAtom(display, "UTF8_STRING", False);
    Atom property = XInternAtom(display, "TTEST_CALIBRATION", False);
    XSelectInput(display, window, KeyPressMask | KeyReleaseMask | ButtonPressMask |
                 ButtonReleaseMask | PointerMotionMask | FocusChangeMask | StructureNotifyMask);
    XMapWindow(display, window);
    XFlush(display);
    setvbuf(stdout, NULL, _IOLBF, 0);
    printf("(:ready %lu)\n", window);
    struct timespec start;
    if (clock_gettime(CLOCK_MONOTONIC, &start)) return 70;
    for (;;) {
        struct timespec now;
        if (clock_gettime(CLOCK_MONOTONIC, &now)) return 70;
        if (!owned && now.tv_sec - start.tv_sec >= 60) break;
        if (!XPending(display)) {
            struct pollfd fds[2] = {{ConnectionNumber(display), POLLIN, 0}, {STDIN_FILENO, POLLIN, 0}};
            if (poll(fds, owned ? 2 : 1, 100) < 0) break;
            if (owned && fds[1].revents) {
                char byte;
                if (read(STDIN_FILENO, &byte, 1) <= 0) break;
            }
            continue;
        }
        XEvent event;
        XNextEvent(display, &event);
        switch (event.type) {
        case KeyPress:
        case KeyRelease: {
            KeySym key = XLookupKeysym(&event.xkey, 0);
            unsigned int consumed;
            KeySym level = NoSymbol;
            if (!XkbLookupKeySym(display, event.xkey.keycode, event.xkey.state, &consumed, &level)) level = NoSymbol;
            printf("(:key :event %s :keysym %lu :state %u :synthetic %s :keycode %u :level-keysym %lu :time %lu)\n",
                   event.type == KeyPress ? ":down" : ":up", key, event.xkey.state,
                   event.xkey.send_event ? "t" : "nil", event.xkey.keycode, level, event.xkey.time);
            if (event.type == KeyPress && !event.xkey.send_event &&
                key == XK_Insert && (event.xkey.state & ShiftMask))
                XConvertSelection(display, XA_PRIMARY, utf8, property, window, event.xkey.time);
            break;
        }
        case ButtonPress:
        case ButtonRelease:
            printf("(:button :event %s :button %u :x %d :y %d :synthetic %s)\n",
                   event.type == ButtonPress ? ":down" : ":up", event.xbutton.button,
                   event.xbutton.x, event.xbutton.y, event.xbutton.send_event ? "t" : "nil");
            if (event.type == ButtonPress && !event.xbutton.send_event && event.xbutton.button == 2)
                XConvertSelection(display, XA_PRIMARY, utf8, property, window, event.xbutton.time);
            break;
        case MotionNotify:
            printf("(:motion :x %d :y %d :synthetic %s)\n", event.xmotion.x, event.xmotion.y,
                   event.xmotion.send_event ? "t" : "nil");
            break;
        case FocusIn:
        case FocusOut:
            printf("(:focus :event %s :synthetic %s)\n", event.type == FocusIn ? ":in" : ":out",
                   event.xfocus.send_event ? "t" : "nil");
            break;
        case ConfigureNotify:
            printf("(:configure :width %d :height %d :synthetic %s)\n",
                   event.xconfigure.width, event.xconfigure.height,
                   event.xconfigure.send_event ? "t" : "nil");
            break;
        case SelectionNotify: {
            Atom type;
            int format;
            unsigned long count, remaining;
            unsigned char *bytes = NULL;
            if (event.xselection.property == property &&
                XGetWindowProperty(display, window, property, 0, 16384, True, AnyPropertyType,
                                   &type, &format, &count, &remaining, &bytes) == Success &&
                type == utf8 && format == 8 && !remaining) {
                printf("(:selection :hex \"");
                for (unsigned long i = 0; i < count; i++) printf("%02x", bytes[i]);
                printf("\")\n");
            } else {
                printf("(:selection :error t)\n");
            }
            if (bytes) XFree(bytes);
            break;
        }
        }
        XFlush(display);
    }
    XDestroyWindow(display, window);
    XCloseDisplay(display);
    return 0;
}
