#define _POSIX_C_SOURCE 200809L
#include <X11/Xlib.h>
#include <X11/Xutil.h>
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

int main(int argc, char **argv) {
    if (argc != 3) return 64;
    char *end;
    Window window = strtoul(argv[1], &end, 0);
    if (*end || !window) return 64;
    Display *display = XOpenDisplay(NULL);
    if (!display) return 69;
    char line[128];
    while (fgets(line, sizeof line, stdin)) {
        int x, y, w, h, endpos = 0;
        if (sscanf(line, "capture %6d %6d %6d %6d%n", &x, &y, &w, &h, &endpos) != 4 ||
            strcmp(line + endpos, "\n")) return 64;
        if (!capture(display, window, x, y, w, h, argv[2])) return 74;
    }
    XCloseDisplay(display);
    return ferror(stdin) ? 74 : 0;
}
