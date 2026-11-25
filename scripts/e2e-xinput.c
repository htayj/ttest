#define _DEFAULT_SOURCE
#define _POSIX_C_SOURCE 200809L
#include <X11/Xlib.h>
#include <X11/Xatom.h>
#include <X11/Xproto.h>
#include <X11/Xutil.h>
#include <X11/XKBlib.h>
#include <X11/extensions/XTest.h>
#include <X11/keysym.h>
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


struct buffer { unsigned char *data; size_t length, capacity; };

static void append(struct buffer *b, const void *bytes, size_t n) {
    if (b->length + n > b->capacity) {
        size_t capacity = b->capacity ? b->capacity : 65536;
        while (capacity < b->length + n) capacity *= 2;
        unsigned char *grown = realloc(b->data, capacity);
        if (!grown) exit(70);
        b->data = grown;
        b->capacity = capacity;
    }
    memcpy(b->data + b->length, bytes, n);
    b->length += n;
}

static void append_u32(struct buffer *b, unsigned long value) {
    unsigned char bytes[4] = {value & 0xff, (value >> 8) & 0xff, (value >> 16) & 0xff, (value >> 24) & 0xff};
    append(b, bytes, 4);
}

static void append_atom(struct buffer *b, Display *d, Atom atom) {
    char *name = atom ? XGetAtomName(d, atom) : NULL;
    size_t n = name ? strlen(name) : 0;
    append_u32(b, n);
    if (name) {
        append(b, name, n);
        XFree(name);
    }
}

static XkbDescPtr keyboard(Display *d) {
    XkbDescPtr xkb = XkbGetMap(d, XkbAllClientInfoMask | XkbAllServerInfoMask, XkbUseCoreKbd);
    if (!xkb) return NULL;
    if (XkbGetControls(d, XkbAllControlsMask, xkb) != Success ||
        XkbGetNames(d, XkbGroupNamesMask | XkbKeyTypeNamesMask, xkb) != Success) {
        XkbFreeKeyboard(xkb, XkbAllComponentsMask, True);
        return NULL;
    }
    return xkb;
}

static int key_selection(Display *d, Window top, long *mask) {
    Window pending[256];
    int count = 1, seen = 0;
    pending[0] = top;
    *mask = 0;
    while (count > 0) {
        Window id = pending[--count], root, parent, *children = NULL;
        unsigned int n;
        XWindowAttributes attr;
        if (++seen > 4096 || !XGetWindowAttributes(d, id, &attr) || !XQueryTree(d, id, &root, &parent, &children, &n))
            return 0;
        *mask |= attr.all_event_masks & (KeyPressMask | KeyReleaseMask);
        for (unsigned int i = 0; i < n; i++) {
            if (count == 256) {
                XFree(children);
                return 0;
            }
            pending[count++] = children[i];
        }
        if (children) XFree(children);
    }
    return 1;
}

static unsigned int num_lock_mask(Display *d) {
    return XkbKeysymToModifiers(d, XK_Num_Lock);
}

static int keyboard_digest(Display *d) {
    XkbDescPtr xkb = keyboard(d);
    if (!xkb) return 0;
    struct buffer b = {0};
    append_u32(&b, xkb->min_key_code);
    append_u32(&b, xkb->max_key_code);
    append_u32(&b, xkb->map->num_types);
    for (int t = 0; t < xkb->map->num_types; t++) {
        XkbKeyTypePtr type = &xkb->map->types[t];
        append_atom(&b, d, type->name);
        append_u32(&b, type->mods.mask);
        append_u32(&b, type->mods.real_mods);
        append_u32(&b, type->mods.vmods);
        append_u32(&b, type->num_levels);
        append_u32(&b, type->map_count);
        for (int m = 0; m < type->map_count; m++) {
            append_u32(&b, type->map[m].active);
            append_u32(&b, type->map[m].level);
            append_u32(&b, type->map[m].mods.mask);
        }
    }
    for (int kc = xkb->min_key_code; kc <= xkb->max_key_code; kc++) {
        append_u32(&b, XkbKeyNumGroups(xkb, kc));
        append_u32(&b, XkbKeyGroupInfo(xkb, kc));
        for (int g = 0; g < XkbNumKbdGroups; g++) append_u32(&b, xkb->map->key_sym_map[kc].kt_index[g]);
        append_u32(&b, XkbKeyGroupsWidth(xkb, kc));
        int count = XkbKeyNumSyms(xkb, kc);
        append_u32(&b, count);
        for (int i = 0; i < count; i++) append_u32(&b, XkbKeySymsPtr(xkb, kc)[i]);
        append_u32(&b, xkb->map->modmap[kc]);
        append_u32(&b, xkb->server->vmodmap[kc]);
        append_u32(&b, xkb->server->explicit[kc]);
        append_u32(&b, xkb->server->behaviors[kc].type);
        append_u32(&b, xkb->server->behaviors[kc].data);
        int actions = XkbKeyHasActions(xkb, kc) ? XkbKeyNumActions(xkb, kc) : 0;
        append_u32(&b, actions);
        for (int i = 0; i < actions; i++) append(&b, &XkbKeyActionsPtr(xkb, kc)[i], sizeof(XkbAction));
    }
    for (int v = 0; v < XkbNumVirtualMods; v++) append_u32(&b, xkb->server->vmods[v]);
    for (int g = 0; g < XkbNumKbdGroups; g++) append_atom(&b, d, xkb->names->groups[g]);
    XkbControlsPtr c = xkb->ctrls;
    append_u32(&b, c->enabled_ctrls);
    append_u32(&b, c->repeat_delay);
    append_u32(&b, c->repeat_interval);
    append(&b, c->per_key_repeat, XkbPerKeyBitArraySize);
    XModifierKeymap *core = XGetModifierMapping(d);
    if (!core) return 0;
    append_u32(&b, core->max_keypermod);
    append(&b, core->modifiermap, 8 * core->max_keypermod);
    XFreeModifiermap(core);
    unsigned char digest[SHA256_DIGEST_LENGTH];
    SHA256(b.data, b.length, digest);
    printf("(:sha256 \"");
    for (size_t i = 0; i < sizeof digest; i++) printf("%02x", digest[i]);
    printf("\" :repeat-keys %s :repeat-delay %u :repeat-interval %u :per-key-repeat \"",
           (c->enabled_ctrls & XkbRepeatKeysMask) ? "t" : "nil", c->repeat_delay, c->repeat_interval);
    for (int i = 0; i < XkbPerKeyBitArraySize; i++) printf("%02x", c->per_key_repeat[i]);
    printf("\" :groups (");
    for (int g = 0; g < XkbNumKbdGroups; g++) {
        char *name = xkb->names->groups[g] ? XGetAtomName(d, xkb->names->groups[g]) : NULL;
        if (name) {
            printf("%s\"", g ? " " : "");
            for (char *p = name; *p; p++) if (*p >= 32 && *p < 127 && *p != '"' && *p != '\\') putchar(*p);
            putchar('"');
            XFree(name);
        }
    }
    printf("))\n");
    free(b.data);
    XkbFreeKeyboard(xkb, XkbAllComponentsMask, True);
    return 1;
}

static void print_keysym(KeySym sym) {
    const char *name = sym == NoSymbol ? NULL : XKeysymToString(sym);
    printf("(%lu \"", (unsigned long)sym);
    if (name) for (const char *p = name; *p; p++) if (*p >= 32 && *p < 127 && *p != '"' && *p != '\\') putchar(*p);
    printf("\")");
}

static int find_keysym(Display *d, const char *name, unsigned group) {
    KeySym target = XStringToKeysym(name);
    if (target == NoSymbol) return 0;
    XkbDescPtr xkb = XkbGetMap(d, XkbAllClientInfoMask, XkbUseCoreKbd);
    if (!xkb) return 0;
    printf("(:keysym %lu :group %u :keycodes (", (unsigned long)target, group);
    int first = 1;
    for (int kc = xkb->min_key_code; kc <= xkb->max_key_code; kc++) {
        unsigned int mods;
        KeySym sym;
        if (XkbTranslateKeyCode(xkb, kc, group << 13, &mods, &sym) && sym == target) {
            printf(first ? "%d" : " %d", kc);
            first = 0;
        }
    }
    printf("))\n");
    XkbFreeKeyboard(xkb, XkbAllComponentsMask, True);
    return 1;
}

static int key_levels(Display *d, unsigned kc, unsigned group) {
    XkbDescPtr xkb = XkbGetMap(d, XkbAllClientInfoMask, XkbUseCoreKbd);
    if (!xkb) return 0;
    if (kc < xkb->min_key_code || kc > xkb->max_key_code) {
        XkbFreeKeyboard(xkb, XkbAllComponentsMask, True);
        return 0;
    }
    unsigned int num = num_lock_mask(d);
    unsigned int states[5] = {0, ShiftMask, LockMask, num, ShiftMask | num};
    printf("(:keycode %u :group %u :modmap %u :num-lock-mask %u :levels (", kc, group, xkb->map->modmap[kc], num);
    for (int i = 0; i < 5; i++) {
        unsigned int mods;
        KeySym sym = NoSymbol;
        if (!XkbTranslateKeyCode(xkb, kc, states[i] | (group << 13), &mods, &sym)) sym = NoSymbol;
        printf("%s(%u ", i ? " " : "", states[i]);
        print_keysym(sym);
        printf(")");
    }
    printf("))\n");
    XkbFreeKeyboard(xkb, XkbAllComponentsMask, True);
    return 1;
}

static int set_repeat(Display *d, unsigned enabled, unsigned delay, unsigned interval, const char *mask) {
    if (strlen(mask) != 2 * XkbPerKeyBitArraySize || strspn(mask, "0123456789abcdef") != strlen(mask) ||
        delay < 1 || delay > 5000 || interval < 1 || interval > 5000) return 0;
    XkbDescPtr xkb = XkbGetMap(d, 0, XkbUseCoreKbd);
    if (!xkb || XkbGetControls(d, XkbAllControlsMask, xkb) != Success) return 0;
    for (int i = 0; i < XkbPerKeyBitArraySize; i++) {
        char pair[3] = {mask[2 * i], mask[2 * i + 1], 0};
        xkb->ctrls->per_key_repeat[i] = (unsigned char)strtoul(pair, NULL, 16);
    }
    xkb->ctrls->repeat_delay = delay;
    xkb->ctrls->repeat_interval = interval;
    if (enabled) xkb->ctrls->enabled_ctrls |= XkbRepeatKeysMask;
    else xkb->ctrls->enabled_ctrls &= ~XkbRepeatKeysMask;
    int ok = XkbSetControls(d, XkbRepeatKeysMask | XkbPerKeyRepeatMask | XkbControlsEnabledMask, xkb);
    XkbFreeKeyboard(xkb, XkbAllComponentsMask, True);
    return ok;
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
    } else if (!strcmp(op, "xkb-state") && n == 1) {
        XkbStateRec state;
        if (XkbGetState(d, XkbUseCoreKbd, &state) != Success) return 0;
        printf("(:mods %u :base-mods %u :latched-mods %u :locked-mods %u :group %u :base-group %u"
               " :latched-group %u :locked-group %u :num-lock-mask %u)\n",
               state.mods, state.base_mods, state.latched_mods, state.locked_mods, state.group,
               state.base_group, state.latched_group, state.locked_group, num_lock_mask(d));
    } else if (!strcmp(op, "xkb-root") && n == 1) {
        puts(TTEST_XKB_ROOT);
    } else if (!strcmp(op, "key-selection") && n == 2) {
        long mask;
        if (!key_selection(d, number(v[1], UINT_MAX), &mask)) return 0;
        puts(mask ? "core" : "none");
    } else if (!strcmp(op, "keyboard-digest") && n == 1) {
        if (!keyboard_digest(d)) return 0;
    } else if (!strcmp(op, "find") && n == 3) {
        if (!find_keysym(d, v[1], number(v[2], 3))) return 0;
    } else if (!strcmp(op, "levels") && n == 3) {
        if (!key_levels(d, number(v[1], 255), number(v[2], 3))) return 0;
    } else if (!strcmp(op, "toplevel") && n == 2) {
        Window root, parent, *children = NULL;
        unsigned int count;
        id = number(v[1], UINT_MAX);
        for (int depth = 0;; depth++) {
            if (depth == 64 || !XQueryTree(d, id, &root, &parent, &children, &count)) return 0;
            if (children) XFree(children);
            if (parent == root || parent == None) break;
            id = parent;
        }
        printf("%lu\n", id);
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
        } else if (!strcmp(op, "keycode") && n == 3) {
            unsigned long code = number(v[2], 255);
            if (code < 8) return 0;
            if (!strcmp(v[1], "down")) {
                if (!XTestFakeKeyEvent(d, code, True, CurrentTime)) return 0;
            } else if (!strcmp(v[1], "up")) {
                if (!XTestFakeKeyEvent(d, code, False, CurrentTime)) return 0;
            } else return 0;
        } else if (!strcmp(op, "repeat-set") && n == 5) {
            if (!set_repeat(d, number(v[1], 1), number(v[2], 5000), number(v[3], 5000), v[4])) return 0;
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
