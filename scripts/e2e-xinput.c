#define _DEFAULT_SOURCE
#define _POSIX_C_SOURCE 200809L
#include <X11/Xlib.h>
#include <X11/Xatom.h>
#include <X11/Xproto.h>
#include <X11/Xutil.h>
#include <X11/XKBlib.h>
#include <limits.h>
#include <strings.h>
#include <xdo.h>
#include <openssl/sha.h>
#include <png.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static int capture(Display *display, Window window, int x, int y, int w, int h,
                   const char *path) {
    XWindowAttributes attr;
    if (!XGetWindowAttributes(display, window, &attr) || attr.map_state != IsViewable ||
        attr.visual->class != TrueColor || attr.visual->red_mask != 0xff0000 ||
        attr.visual->green_mask != 0xff00 || attr.visual->blue_mask != 0xff ||
        x < 0 || y < 0 || w <= 0 || h <= 0 || w > 1920 || h > 1200 ||
        x > attr.width - w || y > attr.height - h) return 0;
    XImage *image = XGetImage(display, window, x, y, w, h, AllPlanes, ZPixmap);
    if (!image) return 0;
    size_t size = (size_t)w * h * 4;
    unsigned char *rgba = malloc(size);
    if (!rgba) { XDestroyImage(image); return 0; }
    unsigned char *p = rgba;
    for (int row = 0; row < h; row++) {
        for (int col = 0; col < w; col++) {
            unsigned long pixel = XGetPixel(image, col, row);
            *p++ = pixel >> 16;
            *p++ = pixel >> 8;
            *p++ = pixel;
            *p++ = 255;
        }
    }
    XDestroyImage(image);
    png_image png = {.version = PNG_IMAGE_VERSION, .width = w, .height = h,
                     .format = PNG_FORMAT_RGBA, .flags = PNG_IMAGE_FLAG_FAST};
    unsigned char digest[SHA256_DIGEST_LENGTH];
    FILE *out = fopen(path, "wbx");
    int ok = out && png_image_write_to_stdio(&png, out, 0, rgba, 0, NULL);
    if (out && fclose(out)) ok = 0;
    png_image_free(&png);
    if (ok) ok = SHA256(rgba, size, digest) != NULL;
    free(rgba);
    if (!ok) return 0;
    for (size_t i = 0; i < sizeof digest; i++) printf("%02x", digest[i]);
    return puts("") >= 0 && fflush(stdout) == 0;
}

static unsigned long number(const char *s, unsigned long max) {
    if (!*s || strspn(s, "0123456789") != strlen(s) || strlen(s) > 10) exit(64);
    unsigned long n = strtoul(s, NULL, 10);
    if (n > max) exit(64);
    return n;
}

static Window pid_lookup_window;
static XErrorHandler previous_handler;

static int pid_lookup_error(Display *display, XErrorEvent *error) {
    if (error->error_code == BadWindow && error->request_code == X_GetProperty &&
        error->resourceid == pid_lookup_window) return 0;
    return previous_handler(display, error);
}

static int window_pid(Display *display, Window window) {
    static Atom property;
    if (!property) property = XInternAtom(display, "_NET_WM_PID", False);
    Atom type;
    int format;
    unsigned long count, remaining;
    unsigned char *data = NULL;
    pid_lookup_window = window;
    previous_handler = XSetErrorHandler(pid_lookup_error);
    int status = XGetWindowProperty(display, window, property, 0, 1, False, XA_CARDINAL,
                                    &type, &format, &count, &remaining, &data);
    XSetErrorHandler(previous_handler);
    int pid = 0;
    if (status == Success && type == XA_CARDINAL && format == 32 && count == 1 && !remaining && data) {
        unsigned long value = *(unsigned long *)data;
        if (value <= INT_MAX) pid = (int)value;
    }
    XFree(data);
    return pid;
}

static int command(Display *d, xdo_t *xdo, char **v, int n, const char *path, Window *bound) {
    const char *op = v[0];
    Window id;
    int x, y, screen;
    unsigned w, h;
    if (!strcmp(op, "winpid") && n == 2) {
        printf("%d\n", window_pid(d, number(v[1], UINT_MAX)));
    } else if (!strcmp(op, "class") && n == 3) {
        XClassHint hint = {0};
        int match = XGetClassHint(d, number(v[1], UINT_MAX), &hint) &&
            ((hint.res_name && !strcasecmp(hint.res_name, v[2])) ||
             (hint.res_class && !strcasecmp(hint.res_class, v[2])));
        XFree(hint.res_name);
        XFree(hint.res_class);
        puts(match ? "yes" : "no");
    } else if (!strcmp(op, "viewable") && n == 2) {
        XWindowAttributes attr;
        puts(XGetWindowAttributes(d, number(v[1], UINT_MAX), &attr) && attr.map_state == IsViewable ? "yes" : "no");
    } else if (!strcmp(op, "geometry") && n == 2) {
        id = number(v[1], UINT_MAX);
        if (xdo_get_window_location(xdo, id, &x, &y, NULL) || xdo_get_window_size(xdo, id, &w, &h)) return 0;
        printf("%d %d %u %u\n", x, y, w, h);
    } else if (!strcmp(op, "focus-get") && n == 1) {
        if (xdo_get_focused_window_sane(xdo, &id)) return 0;
        printf("%lu\n", id);
    } else if (!strcmp(op, "mouseloc") && n == 1) {
        if (xdo_get_mouse_location(xdo, &x, &y, &screen)) return 0;
        printf("%d %d\n", x, y);
    } else if (!strcmp(op, "locks") && n == 1) {
        XkbStateRec state;
        if (XkbGetState(d, XkbUseCoreKbd, &state) != Success) return 0;
        printf("(:locked-mods %u :locked-group %u)\n", state.locked_mods, state.locked_group);
    } else if (!strcmp(op, "capture") && n == 6 && path) {
        id = number(v[1], UINT_MAX);
        if (!*bound) *bound = id;
        return id == *bound && capture(d, id, number(v[2], INT_MAX), number(v[3], INT_MAX),
                                       number(v[4], INT_MAX), number(v[5], INT_MAX), path);
    } else {
        if (!strcmp(op, "focus-set") && n == 2) {
            id = number(v[1], UINT_MAX);
            if (xdo_focus_window(xdo, id)) return 0;
            XSync(d, False);
            Window focused;
            if (xdo_get_focused_window(xdo, &focused) || focused != id) return 0;
        } else if (!strcmp(op, "key") && n == 3 && XStringToKeysym(v[2]) != NoSymbol) {
            if (!strcmp(v[1], "down")) {
                if (xdo_send_keysequence_window_down(xdo, CURRENTWINDOW, v[2], 12000)) return 0;
            } else if (!strcmp(v[1], "up")) {
                if (xdo_send_keysequence_window_up(xdo, CURRENTWINDOW, v[2], 12000)) return 0;
            } else return 0;
        } else if (!strcmp(op, "button") && n == 3) {
            int button = number(v[2], 5);
            if (!button) return 0;
            if (!strcmp(v[1], "down")) {
                if (xdo_mouse_down(xdo, CURRENTWINDOW, button)) return 0;
            } else if (!strcmp(v[1], "up")) {
                if (xdo_mouse_up(xdo, CURRENTWINDOW, button)) return 0;
            } else return 0;
        } else if (!strcmp(op, "mousemove") && n == 4) {
            if (xdo_move_mouse_relative_to_window(xdo, number(v[1], UINT_MAX), number(v[2], INT_MAX), number(v[3], INT_MAX))) return 0;
        } else if (!strcmp(op, "windowsize") && n == 4) {
            if (xdo_set_window_size(xdo, number(v[1], UINT_MAX), number(v[2], INT_MAX), number(v[3], INT_MAX), 0)) return 0;
        } else if (!strcmp(op, "restore-locks") && n == 3) {
            if (!XkbLockModifiers(d, XkbUseCoreKbd, 255, number(v[1], 255)) ||
                !XkbLockGroup(d, XkbUseCoreKbd, number(v[2], 3))) return 0;
        } else return 0;
        XSync(d, False);
        puts("ok");
    }
    return fflush(stdout) == 0;
}

int main(int argc, char **argv) {
    if (argc > 2) return 64;
    Display *d = XOpenDisplay(NULL);
    if (!d) return 69;
    xdo_t *xdo = xdo_new_with_opened_display(d, NULL, 0);
    if (!xdo) return 69;
    Window bound = None;
    char line[256];
    while (fgets(line, sizeof line, stdin)) {
        if (!strchr(line, '\n')) return 64;
        char *args[6], *save;
        int n = 0;
        for (char *p = strtok_r(line, " \n", &save); p; p = strtok_r(NULL, " \n", &save)) {
            if (n == 6) return 64;
            args[n++] = p;
        }
        if (!n || !command(d, xdo, args, n, argv[1], &bound)) return 74;
    }
    xdo_free(xdo);
    XCloseDisplay(d);
    return ferror(stdin) ? 74 : 0;
}
