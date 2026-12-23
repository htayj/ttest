#define _GNU_SOURCE
#include <errno.h>
#include <linux/input-event-codes.h>
#include <signal.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <time.h>
#include <unistd.h>
#include <wayland-client.h>
#include <xkbcommon/xkbcommon.h>
#include "virtual-keyboard-client-protocol.h"
#include "wlr-virtual-pointer-unstable-v1-client-protocol.h"

static struct wl_seat *seat;
static struct wl_output *output;
static struct zwlr_virtual_pointer_manager_v1 *manager;
static struct zwlr_virtual_pointer_v1 *pointer;
static struct zwp_virtual_keyboard_manager_v1 *key_manager;
static struct zwp_virtual_keyboard_v1 *keyboard;
static struct xkb_keymap *keymap;
static uint32_t manager_version;
static uint32_t output_count;
static uint32_t seat_count;
static int32_t output_width;
static int32_t output_height;
static int32_t output_scale = 1;
static char output_name[64];
static volatile sig_atomic_t stop_requested;

static const uint32_t button_codes[3] = { BTN_LEFT, BTN_MIDDLE, BTN_RIGHT };
static bool held_buttons[3];
static bool held_escape;
static int32_t last_x = -1;
static int32_t last_y = -1;

static void handle_signal(int sig)
{
    (void)sig;
    stop_requested = 1;
}

static uint32_t now_ms(void)
{
    struct timespec ts;
    if (clock_gettime(CLOCK_MONOTONIC, &ts) != 0) exit(70);
    return (uint32_t)((uint64_t)ts.tv_sec * 1000u + (uint64_t)(ts.tv_nsec / 1000000L));
}

static bool parse_u32(const char *text, uint32_t min_val, uint32_t max_val, uint32_t *out)
{
    if (!text || !*text || strspn(text, "0123456789") != strlen(text) || strlen(text) > 10) return false;
    errno = 0;
    unsigned long value = strtoul(text, NULL, 10);
    if (errno || value < min_val || value > max_val) return false;
    *out = (uint32_t)value;
    return true;
}

static void output_geometry(void *data, struct wl_output *object, int32_t x, int32_t y,
                            int32_t phys_w, int32_t phys_h, int32_t subpixel,
                            const char *make, const char *model, int32_t transform)
{
    (void)data; (void)object; (void)x; (void)y; (void)phys_w; (void)phys_h;
    (void)subpixel; (void)make; (void)model; (void)transform;
}

static void output_mode(void *data, struct wl_output *object, uint32_t flags,
                        int32_t width, int32_t height, int32_t refresh)
{
    (void)data; (void)object; (void)refresh;
    if (flags & WL_OUTPUT_MODE_CURRENT) {
        output_width = width;
        output_height = height;
    }
}

static void output_done(void *data, struct wl_output *object)
{ (void)data; (void)object; }

static void output_scale_cb(void *data, struct wl_output *object, int32_t factor)
{ (void)data; (void)object; output_scale = factor; }

static void output_name_cb(void *data, struct wl_output *object, const char *name)
{
    (void)data; (void)object;
    snprintf(output_name, sizeof(output_name), "%s", name ? name : "");
}

static void output_description_cb(void *data, struct wl_output *object, const char *desc)
{ (void)data; (void)object; (void)desc; }

static const struct wl_output_listener output_listener = {
    .geometry = output_geometry,
    .mode = output_mode,
    .done = output_done,
    .scale = output_scale_cb,
    .name = output_name_cb,
    .description = output_description_cb
};

static void registry_global(void *data, struct wl_registry *registry, uint32_t name,
                            const char *interface, uint32_t version)
{
    (void)data;
    if (!strcmp(interface, "wl_seat")) {
        seat_count++;
        if (seat_count == 1) {
            seat = wl_registry_bind(registry, name, &wl_seat_interface, version < 5 ? version : 5);
        }
    } else if (!strcmp(interface, "wl_output")) {
        output_count++;
        if (output_count == 1) {
            output = wl_registry_bind(registry, name, &wl_output_interface, version < 4 ? version : 4);
            wl_output_add_listener(output, &output_listener, NULL);
        }
    } else if (!strcmp(interface, zwlr_virtual_pointer_manager_v1_interface.name)) {
        manager_version = version < 2 ? version : 2;
        manager = wl_registry_bind(registry, name, &zwlr_virtual_pointer_manager_v1_interface, manager_version);
    } else if (!strcmp(interface, zwp_virtual_keyboard_manager_v1_interface.name)) {
        key_manager = wl_registry_bind(registry, name, &zwp_virtual_keyboard_manager_v1_interface, 1);
    }
}

static void registry_remove(void *data, struct wl_registry *registry, uint32_t name)
{ (void)data; (void)registry; (void)name; }

static const struct wl_registry_listener registry_listener = {
    .global = registry_global,
    .global_remove = registry_remove
};

static bool verify_isolated_env(void)
{
    const char *harness = getenv("TTEST_E2E_WAYLAND_HARNESS");
    const char *backends = getenv("WLR_BACKENDS");
    const char *no_devices = getenv("WLR_LIBINPUT_NO_DEVICES");
    const char *xdg_runtime = getenv("XDG_RUNTIME_DIR");
    const char *wayland_display = getenv("WAYLAND_DISPLAY");
    const char *swaysock = getenv("SWAYSOCK");
    if (!harness || strcmp(harness, "1") != 0) {
        fprintf(stderr, "Refused: TTEST_E2E_WAYLAND_HARNESS=1 is required\n");
        return false;
    }
    if (getenv("DISPLAY") || getenv("WAYLAND_SOCKET")) {
        fprintf(stderr, "Refused: unexpected external display or inherited Wayland socket\n");
        return false;
    }
    if (!backends || strcmp(backends, "headless") != 0 ||
        !no_devices || strcmp(no_devices, "1") != 0) {
        fprintf(stderr, "Refused: isolated headless Sway environment required\n");
        return false;
    }
    if (!xdg_runtime || !*xdg_runtime || !wayland_display || !*wayland_display ||
        !swaysock || !*swaysock || strchr(wayland_display, '/') != NULL ||
        strcmp(wayland_display, ".") == 0 || strcmp(wayland_display, "..") == 0) {
        fprintf(stderr, "Refused: private Wayland runtime variables are missing or unsafe\n");
        return false;
    }
    uid_t uid = getuid();
    struct stat st;
    if (stat(xdg_runtime, &st) != 0 || !S_ISDIR(st.st_mode) ||
        st.st_uid != uid || (st.st_mode & 0777) != 0700) {
        fprintf(stderr, "Refused: XDG_RUNTIME_DIR must be a uid-owned 0700 directory\n");
        return false;
    }
    char socket_path[4096];
    int written = snprintf(socket_path, sizeof(socket_path), "%s/%s", xdg_runtime, wayland_display);
    if (written <= 0 || (size_t)written >= sizeof(socket_path)) {
        fprintf(stderr, "Refused: Wayland socket path overflow\n");
        return false;
    }
    if (lstat(socket_path, &st) != 0 || !S_ISSOCK(st.st_mode) || st.st_uid != uid) {
        fprintf(stderr, "Refused: Wayland display socket is not uid-owned\n");
        return false;
    }
    size_t root_len = strlen(xdg_runtime);
    if (strncmp(swaysock, xdg_runtime, root_len) || swaysock[root_len] != '/' ||
        strchr(swaysock + root_len + 1, '/') || lstat(swaysock, &st) != 0 ||
        !S_ISSOCK(st.st_mode) || st.st_uid != uid) {
        fprintf(stderr, "Refused: SWAYSOCK is not a uid-owned socket\n");
        return false;
    }
    return true;
}

static unsigned int held_mask(void)
{
    unsigned int mask = 0;
    for (int i = 0; i < 3; i++) {
        if (held_buttons[i]) mask |= (1u << i);
    }
    return mask;
}

static int release_all_buttons(struct wl_display *display)
{
    int released = 0;
    if (held_escape && keyboard) {
        zwp_virtual_keyboard_v1_key(keyboard, now_ms(), KEY_ESC,
                                    WL_KEYBOARD_KEY_STATE_RELEASED);
        zwp_virtual_keyboard_v1_modifiers(keyboard, 0, 0, 0, 0);
        held_escape = false;
        released++;
    }
    if (!pointer) {
        if (released > 0 && display) wl_display_roundtrip(display);
        return released;
    }
    for (int i = 0; i < 3; i++) {
        if (held_buttons[i]) {
            zwlr_virtual_pointer_v1_button(pointer, now_ms(), button_codes[i],
                                           WL_POINTER_BUTTON_STATE_RELEASED);
            zwlr_virtual_pointer_v1_frame(pointer);
            held_buttons[i] = false;
            released++;
        }
    }
    if (released > 0 && display) wl_display_roundtrip(display);
    return released;
}

static int button_index(const char *name)
{
    if (!strcmp(name, "left")) return 0;
    if (!strcmp(name, "middle")) return 1;
    if (!strcmp(name, "right")) return 2;
    return -1;
}

/* Keep both layouts in one XKB map. Key names refer to physical positions
 * in group zero, even with the German group selected. The two spare keys
 * restore Super_R and Menu, whose positions hyper_meta uses for Hyper_R
 * and Meta_R. No desktop keyboard configuration is inherited. */
static bool load_keymap(void)
{
    struct xkb_context *ctx = xkb_context_new(XKB_CONTEXT_NO_DEFAULT_INCLUDES |
                                               XKB_CONTEXT_NO_ENVIRONMENT_NAMES);
    if (!ctx) return false;
    if (xkb_context_include_path_append(ctx, FIXTURE_ROOT) &&
        xkb_context_include_path_append(ctx, XKB_ROOT))
        keymap = xkb_keymap_new_from_string(ctx,
            "xkb_keymap {"
            " xkb_keycodes { include \"evdev+aliases(qwerty)\" };"
            " xkb_types { include \"complete\" };"
            " xkb_compat { include \"complete\" };"
            " xkb_symbols {"
            "   include \"ttest(hyper_meta)+us+de:2+inet(evdev)+ttest(extended_keys)\""
            "   replace key <I252> { [ Super_R ] }; modifier_map Mod4 { <I252> };"
            "   replace key <I253> { [ Menu ] };"
            "   replace key <LVL3> { [ ISO_Level3_Shift ] }; modifier_map Mod5 { <LVL3> };"
            "   replace key <LVL5> { [ ISO_Level5_Shift ] }; modifier_map Mod3 { <LVL5> };"
            " }; };", XKB_KEYMAP_FORMAT_TEXT_V1, XKB_KEYMAP_COMPILE_NO_FLAGS);
    xkb_context_unref(ctx);
    return keymap && xkb_keymap_num_layouts(keymap) == 2;
}

static bool start_keyboard(struct wl_display *display)
{
    if (!key_manager || !load_keymap()) return false;
    char *text = xkb_keymap_get_as_string(keymap, XKB_KEYMAP_FORMAT_TEXT_V1);
    if (!text) return false;
    size_t size = strlen(text) + 1;
    int fd = memfd_create("ttest-keymap", MFD_CLOEXEC);
    bool ok = fd >= 0 && write(fd, text, size) == (ssize_t)size;
    free(text);
    if (ok) {
        keyboard = zwp_virtual_keyboard_manager_v1_create_virtual_keyboard(key_manager, seat);
        if (keyboard)
            zwp_virtual_keyboard_v1_keymap(keyboard, WL_KEYBOARD_KEYMAP_FORMAT_XKB_V1, fd, size);
    }
    if (fd >= 0) close(fd);
    return keyboard && wl_display_roundtrip(display) >= 0;
}

static xkb_keycode_t keycode(const char *name)
{
    xkb_keysym_t sym = xkb_keysym_from_name(name, XKB_KEYSYM_NO_FLAGS);
    if (sym == XKB_KEY_NoSymbol) return XKB_KEYCODE_INVALID;
    for (xkb_keycode_t k = xkb_keymap_min_keycode(keymap); k <= xkb_keymap_max_keycode(keymap); ++k) {
        const xkb_keysym_t *syms;
        if (xkb_keymap_key_get_syms_by_level(keymap, k, 0, 0, &syms) == 1 && syms[0] == sym)
            return k;
    }
    return XKB_KEYCODE_INVALID;
}

/* Validate the complete down/up sequence before sending a single event.
 * The virtual keyboard protocol requires the injecting client to track
 * the actual XKB state and send changes to locks, modifiers and group. */
static bool gesture(struct wl_display *display, char *line)
{
    struct { xkb_keycode_t code; bool down; } events[32];
    size_t count = 0;
    char *rest = NULL;
    uint32_t group;
    if (!parse_u32(strtok_r(line, " ", &rest), 0, 1, &group)) return false;
    for (char *tok; (tok = strtok_r(NULL, " ", &rest)); ) {
        if (count == 32 || (*tok != '+' && *tok != '-')) return false;
        xkb_keycode_t code = keycode(tok + 1);
        if (code == XKB_KEYCODE_INVALID || code < 8) return false;
        bool held = false;
        for (size_t i = 0; i < count; i++)
            if (events[i].code == code) held = events[i].down;
        if (held == (*tok == '+')) return false;
        events[count].code = code;
        events[count++].down = !held;
    }
    if (!count) return false;
    for (size_t i = 0; i < count; i++) {
        if (!events[i].down) continue;
        size_t j = i + 1;
        while (j < count && events[j].code != events[i].code) j++;
        if (j == count) return false;
    }
    struct xkb_state *state = xkb_state_new(keymap);
    if (!state) return false;
    xkb_state_update_mask(state, 0, 0, 0, 0, 0, group);
    zwp_virtual_keyboard_v1_modifiers(keyboard, 0, 0, 0, group);
    for (size_t i = 0; i < count; i++) {
        zwp_virtual_keyboard_v1_key(keyboard, now_ms(), events[i].code - 8,
                                    events[i].down ? WL_KEYBOARD_KEY_STATE_PRESSED : WL_KEYBOARD_KEY_STATE_RELEASED);
        if (xkb_state_update_key(state, events[i].code, events[i].down ? XKB_KEY_DOWN : XKB_KEY_UP))
            zwp_virtual_keyboard_v1_modifiers(keyboard,
                xkb_state_serialize_mods(state, XKB_STATE_MODS_DEPRESSED),
                xkb_state_serialize_mods(state, XKB_STATE_MODS_LATCHED),
                xkb_state_serialize_mods(state, XKB_STATE_MODS_LOCKED),
                xkb_state_serialize_layout(state, XKB_STATE_LAYOUT_EFFECTIVE));
    }
    xkb_state_unref(state);
    zwp_virtual_keyboard_v1_modifiers(keyboard, 0, 0, 0, 0);
    return wl_display_roundtrip(display) >= 0;
}

static int hold_escape(struct wl_display *display, uint32_t hold_ms)
{
    if (!keyboard || keycode("Escape") != KEY_ESC + 8 || held_escape || held_mask() != 0)
        return -1;
    zwp_virtual_keyboard_v1_modifiers(keyboard, 0, 0, 0, 0);
    zwp_virtual_keyboard_v1_key(keyboard, now_ms(), KEY_ESC, WL_KEYBOARD_KEY_STATE_PRESSED);
    held_escape = true;
    if (wl_display_roundtrip(display) < 0) return -2;
    struct timespec start, now, step;
    if (clock_gettime(CLOCK_MONOTONIC, &start) != 0) return -2;
    uint64_t deadline_ns = (uint64_t)start.tv_sec * 1000000000ULL +
                           (uint64_t)start.tv_nsec + (uint64_t)hold_ms * 1000000ULL;
    while (!stop_requested) {
        if (clock_gettime(CLOCK_MONOTONIC, &now) != 0) return -2;
        uint64_t cur_ns = (uint64_t)now.tv_sec * 1000000000ULL + (uint64_t)now.tv_nsec;
        if (cur_ns >= deadline_ns) break;
        uint64_t rem_ns = deadline_ns - cur_ns;
        if (rem_ns > 20000000ULL) rem_ns = 20000000ULL;
        step.tv_sec = (time_t)(rem_ns / 1000000000ULL);
        step.tv_nsec = (long)(rem_ns % 1000000000ULL);
        nanosleep(&step, NULL);
    }
    zwp_virtual_keyboard_v1_key(keyboard, now_ms(), KEY_ESC, WL_KEYBOARD_KEY_STATE_RELEASED);
    zwp_virtual_keyboard_v1_modifiers(keyboard, 0, 0, 0, 0);
    held_escape = false;
    if (wl_display_roundtrip(display) < 0) return -2;
    return stop_requested ? -2 : 0;
}

int main(int argc, char **argv)
{
    if (argc == 2 && !strcmp(argv[1], "--check-keymap")) {
        /* Offline inventory. Never opens a display. */
        if (!load_keymap()) return 1;
        char name[128];
        int missing = 0;
        while (scanf("%127s", name) == 1) {
            xkb_keycode_t code = keycode(name);
            if (code == XKB_KEYCODE_INVALID) { fprintf(stderr, "Missing %s\n", name); missing++; }
            else printf("%s %u\n", name, code);
        }
        xkb_keymap_unref(keymap);
        return missing != 0;
    }
    uint32_t expected_w = 0, expected_h = 0;
    if (argc != 4 || strcmp(argv[1], "--isolated-headless-sway") != 0 ||
        !parse_u32(argv[2], 1, 4096, &expected_w) ||
        !parse_u32(argv[3], 1, 4096, &expected_h)) {
        fprintf(stderr, "Usage: %s --isolated-headless-sway <width> <height>\n", argv[0]);
        return 64;
    }
    if (!verify_isolated_env()) return 78;

    struct sigaction sa;
    memset(&sa, 0, sizeof(sa));
    sa.sa_handler = handle_signal;
    sigaction(SIGTERM, &sa, NULL);
    sigaction(SIGINT, &sa, NULL);
    sigaction(SIGHUP, &sa, NULL);

    struct wl_display *display = wl_display_connect(NULL);
    if (!display) {
        fprintf(stderr, "Failed to connect to isolated Wayland display\n");
        return 1;
    }
    struct wl_registry *registry = wl_display_get_registry(display);
    wl_registry_add_listener(registry, &registry_listener, NULL);
    if (wl_display_roundtrip(display) < 0 || wl_display_roundtrip(display) < 0) {
        wl_display_disconnect(display);
        return 1;
    }
    if (output_count != 1 || !output || seat_count != 1 || !seat || !manager ||
        strncmp(output_name, "HEADLESS-", 9) != 0 ||
        output_width != (int32_t)expected_w || output_height != (int32_t)expected_h ||
        output_scale != 1) {
        fprintf(stderr,
                "Refused: compositor is not a single-output HEADLESS %ux%u@1x Sway (%u outputs, name=%s, %dx%d@%dx)\n",
                expected_w, expected_h, output_count, output_name, output_width, output_height, output_scale);
        wl_display_disconnect(display);
        return 78;
    }

    if (manager_version >= 2) {
        pointer = zwlr_virtual_pointer_manager_v1_create_virtual_pointer_with_output(manager, seat, output);
    } else {
        pointer = zwlr_virtual_pointer_manager_v1_create_virtual_pointer(manager, seat);
    }
    if (!pointer || !start_keyboard(display)) {
        fprintf(stderr, "Failed to create the virtual pointer and keyboard\n");
        wl_display_disconnect(display);
        return 1;
    }

    puts("ready");
    fflush(stdout);

    char line[768];
    int status = 0;
    while (!stop_requested && fgets(line, sizeof(line), stdin) != NULL) {
        size_t len = strlen(line);
        if (len == 0) continue;
        if (line[len - 1] != '\n' && !feof(stdin)) {
            puts("err line-too-long");
            fflush(stdout);
            status = 65;
            break;
        }
        while (len > 0 && (line[len - 1] == '\n' || line[len - 1] == '\r')) line[--len] = '\0';
        if (len == 0) continue;

        char cmd[32] = {0}, a1[32] = {0}, a2[32] = {0}, extra[8] = {0};
        int fields = sscanf(line, "%31s %31s %31s %7s", cmd, a1, a2, extra);
        if (fields <= 0) continue;

        if (!strncmp(line, "keys ", 5)) {
            if (!gesture(display, line + 5)) { puts("err invalid-gesture"); fflush(stdout); status = 65; break; }
            puts("ok");
        } else if (!strcmp(cmd, "hold-escape") && fields == 2) {
            uint32_t hold_ms = 0;
            if (!parse_u32(a1, 700, 2000, &hold_ms)) {
                puts("err invalid-hold-ms");
            } else {
                int rc = hold_escape(display, hold_ms);
                if (rc == -2) { status = 1; break; }
                puts(rc == 0 ? "ok" : "err hold-failed");
            }
        } else if (!strcmp(cmd, "move") && fields == 3) {
            uint32_t x = 0, y = 0;
            if (!parse_u32(a1, 0, expected_w - 1, &x) || !parse_u32(a2, 0, expected_h - 1, &y)) {
                puts("err invalid-coordinates");
            } else {
                /* Offset +0.25 px so floor, trunc, wl_fixed_to_int and round all map to exact (x, y). */
                zwlr_virtual_pointer_v1_motion_absolute(pointer, now_ms(),
                                                        x * 4u + 1u, y * 4u + 1u,
                                                        expected_w * 4u, expected_h * 4u);
                zwlr_virtual_pointer_v1_frame(pointer);
                if (wl_display_roundtrip(display) < 0) { status = 1; break; }
                last_x = (int32_t)x;
                last_y = (int32_t)y;
                puts("ok");
            }
        } else if (!strcmp(cmd, "button") && fields == 3) {
            int idx = button_index(a2);
            bool down = !strcmp(a1, "down");
            bool up = !strcmp(a1, "up");
            if (idx < 0 || (!down && !up)) {
                puts("err invalid-button");
            } else {
                zwlr_virtual_pointer_v1_button(pointer, now_ms(), button_codes[idx],
                                               down ? WL_POINTER_BUTTON_STATE_PRESSED
                                                    : WL_POINTER_BUTTON_STATE_RELEASED);
                zwlr_virtual_pointer_v1_frame(pointer);
                if (wl_display_roundtrip(display) < 0) { status = 1; break; }
                held_buttons[idx] = down;
                puts("ok");
            }
        } else if (!strcmp(cmd, "wheel") && fields == 2 && (!strcmp(a1, "up") || !strcmp(a1, "down"))) {
            int32_t step = !strcmp(a1, "up") ? -1 : 1;
            zwlr_virtual_pointer_v1_axis_source(pointer, WL_POINTER_AXIS_SOURCE_WHEEL);
            zwlr_virtual_pointer_v1_axis_discrete(pointer, now_ms(), WL_POINTER_AXIS_VERTICAL_SCROLL,
                                                  wl_fixed_from_int(step * 15), step);
            zwlr_virtual_pointer_v1_frame(pointer);
            if (wl_display_roundtrip(display) < 0) { status = 1; break; }
            puts("ok");
        } else if (!strcmp(cmd, "release-all") && fields == 1) {
            int released = release_all_buttons(display);
            if (wl_display_roundtrip(display) < 0) { status = 1; break; }
            printf("ok %d\n", released);
        } else if (!strcmp(cmd, "state") && fields == 1) {
            if (wl_display_roundtrip(display) < 0) { status = 1; break; }
            printf("state %d %d %u\n", last_x, last_y, held_mask());
        } else if (!strcmp(cmd, "quit") && fields == 1) {
            release_all_buttons(display);
            puts("ok");
            fflush(stdout);
            break;
        } else {
            puts("err unknown-command");
        }
        fflush(stdout);
    }

    release_all_buttons(display);
    zwp_virtual_keyboard_v1_destroy(keyboard);
    zwp_virtual_keyboard_manager_v1_destroy(key_manager);
    xkb_keymap_unref(keymap);
    zwlr_virtual_pointer_v1_destroy(pointer);
    pointer = NULL;
    wl_display_roundtrip(display);
    zwlr_virtual_pointer_manager_v1_destroy(manager);
    wl_output_destroy(output);
    wl_seat_destroy(seat);
    wl_registry_destroy(registry);
    wl_display_disconnect(display);
    return status;
}
