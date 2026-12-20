#define _GNU_SOURCE
#include <linux/input-event-codes.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <unistd.h>
#include <wayland-client.h>
#include <xkbcommon/xkbcommon.h>
#include "xdg-shell-client-protocol.h"

static struct wl_compositor *compositor;
static struct wl_shm *shm;
static struct xdg_wm_base *shell;
static struct wl_surface *surface;
static struct wl_keyboard *keyboard;
static struct wl_pointer *pointer;
static struct wl_buffer *buffer;
static int32_t requested_width = 64, requested_height = 64;
static struct xkb_context *xkb;
static struct xkb_keymap *map;
static struct xkb_state *state;

static void keymap(void *data, struct wl_keyboard *object, uint32_t format, int fd, uint32_t size)
{
    (void)data; (void)object;
    if (format != WL_KEYBOARD_KEYMAP_FORMAT_XKB_V1 || !size) { close(fd); return; }
    char *text = mmap(NULL, size, PROT_READ, MAP_PRIVATE, fd, 0);
    if (text == MAP_FAILED || text[size - 1] != '\0') exit(1);
    struct xkb_keymap *next = xkb_keymap_new_from_string(xkb, text, XKB_KEYMAP_FORMAT_TEXT_V1, XKB_KEYMAP_COMPILE_NO_FLAGS);
    munmap(text, size); close(fd);
    if (!next) exit(1);
    if (state) xkb_state_unref(state);
    if (map) xkb_keymap_unref(map);
    map = next; state = xkb_state_new(map);
    if (!state) exit(1);
}
static void enter(void *data, struct wl_keyboard *object, uint32_t serial, struct wl_surface *target, struct wl_array *keys)
{ (void)data; (void)object; (void)serial; (void)target; (void)keys; puts("focus enter"); fflush(stdout); }
static void leave(void *data, struct wl_keyboard *object, uint32_t serial, struct wl_surface *target)
{ (void)data; (void)object; (void)serial; (void)target; puts("focus leave"); fflush(stdout); }
static void key(void *data, struct wl_keyboard *object, uint32_t serial, uint32_t time, uint32_t code, uint32_t pressed)
{
    (void)data; (void)object; (void)serial; (void)time;
    char name[128];
    if (!state || xkb_keysym_get_name(xkb_state_key_get_one_sym(state, code + 8), name, sizeof(name)) < 0) exit(1);
    printf("key %s %u\n", name, pressed); fflush(stdout);
}
static void modifiers(void *data, struct wl_keyboard *object, uint32_t serial, uint32_t depressed, uint32_t latched, uint32_t locked, uint32_t group)
{ (void)data; (void)object; (void)serial; if (state) xkb_state_update_mask(state, depressed, latched, locked, 0, 0, group); printf("mods %u %u %u %u\n", depressed, latched, locked, group); fflush(stdout); }
static void repeat(void *data, struct wl_keyboard *object, int32_t rate, int32_t delay)
{ (void)data; (void)object; (void)rate; (void)delay; }
static const struct wl_keyboard_listener keys = {keymap, enter, leave, key, modifiers, repeat};
static void pointer_enter(void *data, struct wl_pointer *object, uint32_t serial,
                          struct wl_surface *target, wl_fixed_t sx, wl_fixed_t sy)
{ (void)data; (void)object; (void)serial; (void)target; printf("pointer enter %d %d\n", wl_fixed_to_int(sx), wl_fixed_to_int(sy)); fflush(stdout); }
static void pointer_leave(void *data, struct wl_pointer *object, uint32_t serial, struct wl_surface *target)
{ (void)data; (void)object; (void)serial; (void)target; puts("pointer leave"); fflush(stdout); }
static void pointer_motion(void *data, struct wl_pointer *object, uint32_t time, wl_fixed_t sx, wl_fixed_t sy)
{ (void)data; (void)object; (void)time; printf("pointer motion %d %d\n", wl_fixed_to_int(sx), wl_fixed_to_int(sy)); fflush(stdout); }
static void pointer_button(void *data, struct wl_pointer *object, uint32_t serial, uint32_t time, uint32_t button, uint32_t state_val)
{
    (void)data; (void)object; (void)serial; (void)time;
    const char *name = button == BTN_LEFT ? "left" : button == BTN_MIDDLE ? "middle" : button == BTN_RIGHT ? "right" : NULL;
    if (name) printf("pointer button %s %u\n", name, state_val);
    else printf("pointer button %u %u\n", button, state_val);
    fflush(stdout);
}
static void pointer_axis(void *data, struct wl_pointer *object, uint32_t time, uint32_t axis, wl_fixed_t value)
{ (void)data; (void)object; (void)time; (void)axis; (void)value; }
static void pointer_frame(void *data, struct wl_pointer *object)
{ (void)data; (void)object; puts("pointer frame"); fflush(stdout); }
static void pointer_axis_source(void *data, struct wl_pointer *object, uint32_t source)
{ (void)data; (void)object; (void)source; }
static void pointer_axis_stop(void *data, struct wl_pointer *object, uint32_t time, uint32_t axis)
{ (void)data; (void)object; (void)time; (void)axis; }
static void pointer_axis_discrete(void *data, struct wl_pointer *object, uint32_t axis, int32_t discrete)
{ (void)data; (void)object; (void)axis; (void)discrete; }
static const struct wl_pointer_listener pointers = {
    .enter = pointer_enter, .leave = pointer_leave, .motion = pointer_motion,
    .button = pointer_button, .axis = pointer_axis, .frame = pointer_frame,
    .axis_source = pointer_axis_source, .axis_stop = pointer_axis_stop,
    .axis_discrete = pointer_axis_discrete
};
static void capabilities(void *data, struct wl_seat *seat, uint32_t caps)
{
    (void)data;
    if ((caps & WL_SEAT_CAPABILITY_KEYBOARD) && !keyboard) { keyboard = wl_seat_get_keyboard(seat); wl_keyboard_add_listener(keyboard, &keys, NULL); }
    if ((caps & WL_SEAT_CAPABILITY_POINTER) && !pointer) { pointer = wl_seat_get_pointer(seat); wl_pointer_add_listener(pointer, &pointers, NULL); }
}
static void seat_name(void *data, struct wl_seat *seat, const char *name)
{ (void)data; (void)seat; (void)name; }
static const struct wl_seat_listener seats = {capabilities, seat_name};
static void ping(void *data, struct xdg_wm_base *base, uint32_t serial)
{ (void)data; xdg_wm_base_pong(base, serial); }
static const struct xdg_wm_base_listener pings = {ping};
static void output_geometry(void *data, struct wl_output *object, int32_t x, int32_t y, int32_t width, int32_t height, int32_t subpixel, const char *make, const char *model, int32_t transform)
{ (void)data; (void)object; (void)width; (void)height; (void)subpixel; (void)make; (void)model; (void)transform; printf("output position %d %d\n", x, y); fflush(stdout); }
static void output_mode(void *data, struct wl_output *object, uint32_t flags, int32_t width, int32_t height, int32_t refresh)
{ (void)data; (void)object; if (flags & WL_OUTPUT_MODE_CURRENT) { printf("output mode %d %d %d\n", width, height, refresh); fflush(stdout); } }
static void output_done(void *data, struct wl_output *object)
{ (void)data; (void)object; puts("output done"); fflush(stdout); }
static void output_scale(void *data, struct wl_output *object, int32_t scale)
{ (void)data; (void)object; printf("output scale %d\n", scale); fflush(stdout); }
static const struct wl_output_listener outputs = { .geometry = output_geometry, .mode = output_mode, .done = output_done, .scale = output_scale };
static void global(void *data, struct wl_registry *registry, uint32_t name, const char *interface, uint32_t version)
{
    (void)data; (void)version;
    if (!strcmp(interface, "wl_compositor")) compositor = wl_registry_bind(registry, name, &wl_compositor_interface, 1);
    else if (!strcmp(interface, "wl_shm")) shm = wl_registry_bind(registry, name, &wl_shm_interface, 1);
    else if (!strcmp(interface, "wl_output")) { struct wl_output *output = wl_registry_bind(registry, name, &wl_output_interface, version < 2 ? version : 2); wl_output_add_listener(output, &outputs, NULL); }
    else if (!strcmp(interface, "xdg_wm_base")) { shell = wl_registry_bind(registry, name, &xdg_wm_base_interface, 1); xdg_wm_base_add_listener(shell, &pings, NULL); }
    else if (!strcmp(interface, "wl_seat")) { struct wl_seat *seat = wl_registry_bind(registry, name, &wl_seat_interface, 5); wl_seat_add_listener(seat, &seats, NULL); }
}
static void removed(void *data, struct wl_registry *registry, uint32_t name)
{ (void)data; (void)registry; (void)name; }
static const struct wl_registry_listener globals = {global, removed};
static void configure(void *data, struct xdg_surface *xdg, uint32_t serial)
{
    (void)data;
    size_t size = (size_t)requested_width * requested_height * 4;
    int fd = memfd_create("ttest-receiver", MFD_CLOEXEC);
    if (fd < 0 || ftruncate(fd, size)) exit(1);
    uint32_t *pixels = mmap(NULL, size, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
    if (pixels == MAP_FAILED) exit(1);
    for (size_t i = 0; i < size / 4; i++) pixels[i] = 0xff202020;
    struct wl_shm_pool *pool = wl_shm_create_pool(shm, fd, size);
    struct wl_buffer *next = wl_shm_pool_create_buffer(pool, 0, requested_width, requested_height,
                                                      requested_width * 4, WL_SHM_FORMAT_XRGB8888);
    wl_shm_pool_destroy(pool); munmap(pixels, size); close(fd);
    xdg_surface_ack_configure(xdg, serial);
    wl_surface_attach(surface, next, 0, 0);
    wl_surface_damage(surface, 0, 0, requested_width, requested_height);
    wl_surface_commit(surface);
    if (buffer) wl_buffer_destroy(buffer);
    buffer = next;
    printf("committed %d %d\n", requested_width, requested_height); fflush(stdout);
}
static const struct xdg_surface_listener configures = {configure};
static void toplevel_configure(void *data, struct xdg_toplevel *object, int32_t width, int32_t height, struct wl_array *states)
{
    (void)data; (void)object; (void)states;
    if (width < 0 || height < 0 || width > 4096 || height > 4096) exit(1);
    if (width) requested_width = width;
    if (height) requested_height = height;
    printf("configure %d %d\n", width, height); fflush(stdout);
}
static void toplevel_close(void *data, struct xdg_toplevel *object)
{ (void)data; (void)object; exit(0); }
static const struct xdg_toplevel_listener toplevel_events = { .configure = toplevel_configure, .close = toplevel_close };
int main(int argc, char **argv)
{
    if (argc != 2 || strncmp(argv[1], "ttest-", 6)) return 2;
    xkb = xkb_context_new(XKB_CONTEXT_NO_FLAGS);
    if (!xkb) return 1;
    struct wl_display *display = wl_display_connect(NULL);
    if (!display) return 1;
    struct wl_registry *registry = wl_display_get_registry(display);
    wl_registry_add_listener(registry, &globals, NULL);
    if (wl_display_roundtrip(display) < 0 || !compositor || !shm || !shell) return 1;
    surface = wl_compositor_create_surface(compositor);
    struct xdg_surface *xdg = xdg_wm_base_get_xdg_surface(shell, surface);
    xdg_surface_add_listener(xdg, &configures, NULL);
    struct xdg_toplevel *toplevel = xdg_surface_get_toplevel(xdg);
    xdg_toplevel_add_listener(toplevel, &toplevel_events, NULL);
    xdg_toplevel_set_app_id(toplevel, argv[1]);
    xdg_toplevel_set_title(toplevel, "Independent input receiver");
    wl_surface_commit(surface);
    while (wl_display_dispatch(display) >= 0) {}
    wl_display_disconnect(display);
    return 1;
}
