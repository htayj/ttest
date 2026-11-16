#include <errno.h>
#include <stdint.h>
#include <poll.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <unistd.h>
#include <wayland-client.h>
#include "wlr-virtual-pointer-unstable-v1-client-protocol.h"

static struct zwlr_virtual_pointer_manager_v1 *manager;

static void global(void *data, struct wl_registry *registry, uint32_t name,
                   const char *interface, uint32_t version)
{
    (void)data;
    if (strcmp(interface, zwlr_virtual_pointer_manager_v1_interface.name) == 0)
        manager = wl_registry_bind(registry, name,
                                   &zwlr_virtual_pointer_manager_v1_interface,
                                   version < 2 ? version : 2);
}

static void removed(void *data, struct wl_registry *registry, uint32_t name)
{
    (void)data;
    (void)registry;
    (void)name;
}

static const struct wl_registry_listener listener = {global, removed};

int main(int argc, char **argv)
{
    if (argc != 3) return 2;
    char *end;
    errno = 0;
    unsigned long x = strtoul(argv[1], &end, 10);
    if (errno || *end || x >= 1920) return 2;
    unsigned long y = strtoul(argv[2], &end, 10);
    if (errno || *end || y >= 1200) return 2;
    struct wl_display *display = wl_display_connect(NULL);
    if (!display) return 1;
    struct wl_registry *registry = wl_display_get_registry(display);
    wl_registry_add_listener(registry, &listener, NULL);
    if (wl_display_roundtrip(display) < 0 || !manager) return 1;
    struct zwlr_virtual_pointer_v1 *pointer =
        zwlr_virtual_pointer_manager_v1_create_virtual_pointer(manager, NULL);
    if (wl_display_roundtrip(display) < 0) return 1;
    usleep(100000);
    zwlr_virtual_pointer_v1_motion_absolute(pointer, 0, x, y, 1920, 1200);
    zwlr_virtual_pointer_v1_frame(pointer);
    if (wl_display_roundtrip(display) < 0) return 1;
    usleep(100000);
    zwlr_virtual_pointer_v1_button(pointer, 0, 0x110, WL_POINTER_BUTTON_STATE_PRESSED);
    zwlr_virtual_pointer_v1_frame(pointer);
    zwlr_virtual_pointer_v1_button(pointer, 0, 0x110, WL_POINTER_BUTTON_STATE_RELEASED);
    zwlr_virtual_pointer_v1_frame(pointer);
    if (wl_display_roundtrip(display) < 0) return 1;
    puts("dispatched; device remains alive until stdin closes");
    fflush(stdout);
    struct pollfd descriptors[] = {
        { .fd = STDIN_FILENO, .events = POLLIN },
        { .fd = wl_display_get_fd(display), .events = POLLIN }
    };
    for (;;) {
        int ready = poll(descriptors, 2, -1);
        if (ready < 0) { if (errno == EINTR) continue; return 1; }
        if (descriptors[1].revents & (POLLERR | POLLHUP | POLLNVAL)) return 1;
        if ((descriptors[1].revents & POLLIN) && wl_display_dispatch(display) < 0) return 1;
        if (descriptors[0].revents & (POLLERR | POLLNVAL)) return 1;
        if (descriptors[0].revents & (POLLIN | POLLHUP)) {
            char byte;
            ssize_t count = read(STDIN_FILENO, &byte, 1);
            if (!count) break;
            if (count < 0 && errno != EINTR) return 1;
        }
    }
    zwlr_virtual_pointer_v1_destroy(pointer);
    zwlr_virtual_pointer_manager_v1_destroy(manager);
    wl_registry_destroy(registry);
    wl_display_disconnect(display);
    return 0;
}
