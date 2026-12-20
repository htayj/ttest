#define _POSIX_C_SOURCE 200809L
#include <X11/Xlib.h>
#include <X11/Xproto.h>
#include <X11/extensions/record.h>
#include <X11/extensions/XI2proto.h>
#include <errno.h>
#include <poll.h>
#include <signal.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

static volatile sig_atomic_t stop;
static Display *control;
static int xi_opcode = -1;
static int started;
static int failed;

static void on_signal(int signal) { (void)signal; stop = 1; }

static int ignore_errors(Display *display, XErrorEvent *error) {
    (void)display;
    (void)error;
    return 0;
}

static uint32_t u32(const unsigned char *p) {
    uint32_t v;
    memcpy(&v, p, 4);
    return v;
}

static uint16_t u16(const unsigned char *p) {
    uint16_t v;
    memcpy(&v, p, 2);
    return v;
}

static unsigned long toplevel(Window window) {
    Window root, parent, *children = NULL;
    unsigned int count;
    XErrorHandler previous = XSetErrorHandler(ignore_errors);
    for (int depth = 0; depth < 64; depth++) {
        if (!XQueryTree(control, window, &root, &parent, &children, &count)) {
            XSetErrorHandler(previous);
            return 0;
        }
        if (children) XFree(children);
        children = NULL;
        if (parent == root || parent == None) {
            XSetErrorHandler(previous);
            return window;
        }
        window = parent;
    }
    XSetErrorHandler(previous);
    return 0;
}

static long long monotonic_ms(void) {
    struct timespec now;
    clock_gettime(CLOCK_MONOTONIC, &now);
    return (long long)now.tv_sec * 1000 + now.tv_nsec / 1000000;
}

static void device_event(XPointer closure, XRecordInterceptData *data) {
    (void)closure;
    if (data->category == XRecordStartOfData) {
        started++;
    } else if (data->category == XRecordFromServer && data->data_len >= 8 && !data->client_swapped) {
        const unsigned char *p = data->data;
        int type = p[0] & 0x7f;
        if (type == KeyPress || type == KeyRelease) {
            unsigned int state = u16(p + 28);
            printf("(:device :event %s :keycode %u :time %lu :state %u :group %u :monotonic-ms %lld)\n",
                   type == KeyPress ? ":down" : ":up", p[1], (unsigned long)u32(p + 4), state & 0xff,
                   (state >> 13) & 3, monotonic_ms());
        }
    } else if (data->category == XRecordFromServer) {
        failed = 1;
    }
    XRecordFreeData(data);
}

static void delivered_event(XPointer closure, XRecordInterceptData *data) {
    (void)closure;
    if (data->category == XRecordStartOfData) {
        started++;
    } else if (data->category == XRecordFromServer && data->data_len >= 8 && !data->client_swapped) {
        const unsigned char *p = data->data;
        int type = p[0] & 0x7f;
        if (type == KeyPress || type == KeyRelease) {
            unsigned long window = u32(p + 12);
            unsigned int state = u16(p + 28);
            printf("(:delivered :route :core :event %s :keycode %u :time %lu :window %lu :top %lu :state %u :group %u"
                   " :synthetic %s :client %lu :owner-client %lu :monotonic-ms %lld)\n",
                   type == KeyPress ? ":down" : ":up", p[1], (unsigned long)u32(p + 4), window, toplevel(window),
                   state & 0xff, (state >> 13) & 3, (p[0] & 0x80) ? "t" : "nil", (unsigned long)data->id_base,
                   window & XRecordIdBaseMask(control), monotonic_ms());
        } else if (type == GenericEvent && p[1] == xi_opcode && data->data_len * 4 >= sizeof(xXIDeviceEvent)) {
            const xXIDeviceEvent *xi = (const xXIDeviceEvent *)p;
            if (xi->evtype == XI_KeyPress || xi->evtype == XI_KeyRelease)
                printf("(:delivered :route :xi2 :event %s :keycode %u :time %lu :window %lu :top %lu :state %u :group %u"
                       " :locked-mods %u :locked-group %u :repeat %s :device %u :source %u :synthetic %s :client %lu :owner-client %lu"
                       " :monotonic-ms %lld)\n",
                       xi->evtype == XI_KeyPress ? ":down" : ":up", (unsigned)xi->detail, (unsigned long)xi->time,
                       (unsigned long)xi->event, toplevel(xi->event), (unsigned)(xi->mods.effective_mods & 0xff),
                       (unsigned)xi->group.effective_group, (unsigned)(xi->mods.locked_mods & 0xff),
                       (unsigned)xi->group.locked_group, (xi->flags & XIKeyRepeat) ? "t" : "nil",
                       (unsigned)xi->deviceid, (unsigned)xi->sourceid, (p[0] & 0x80) ? "t" : "nil",
                       (unsigned long)data->id_base, xi->event & XRecordIdBaseMask(control), monotonic_ms());
        } else if (type == GenericEvent && p[1] == xi_opcode) {
            unsigned int evtype = u16(p + 8);
            unsigned long window = u32(p + 24);
            if (evtype == XI_KeyPress || evtype == XI_KeyRelease)
                printf("(:delivered :route :xi2-header :event %s :keycode %u :time %lu :window %lu :top %lu"
                       " :device %u :synthetic %s :client %lu :owner-client %lu :monotonic-ms %lld)\n",
                       evtype == XI_KeyPress ? ":down" : ":up", (unsigned)u32(p + 16), (unsigned long)u32(p + 12),
                       window, toplevel(window), (unsigned)u16(p + 10), (p[0] & 0x80) ? "t" : "nil",
                       (unsigned long)data->id_base, window & XRecordIdBaseMask(control), monotonic_ms());
        }
    } else if (data->category == XRecordFromServer) {
        failed = 1;
    }
    XRecordFreeData(data);
}

int main(int argc, char **argv) {
    if (argc != 2 || !argv[1][0] || strspn(argv[1], "0123456789") != strlen(argv[1]) || strlen(argv[1]) > 5)
        return 64;
    long lifetime = strtol(argv[1], NULL, 10);
    if (lifetime < 1 || lifetime > 7200) return 64;
    struct sigaction action = {0};
    action.sa_handler = on_signal;
    sigaction(SIGTERM, &action, NULL);
    sigaction(SIGINT, &action, NULL);
    setvbuf(stdout, NULL, _IOLBF, 0);
    control = XOpenDisplay(NULL);
    Display *devices = XOpenDisplay(NULL);
    Display *core_deliveries = XOpenDisplay(NULL);
    Display *xi_deliveries = XOpenDisplay(NULL);
    if (!control || !devices || !core_deliveries || !xi_deliveries) return 69;
    int major, minor, event, error;
    if (!XRecordQueryVersion(control, &major, &minor)) return 69;
    if (!XQueryExtension(control, "XInputExtension", &xi_opcode, &event, &error)) xi_opcode = -1;
    XRecordClientSpec clients = XRecordAllClients;
    XRecordRange *device_range = XRecordAllocRange();
    XRecordRange *core_range = XRecordAllocRange();
    XRecordRange *generic_range = XRecordAllocRange();
    if (!device_range || !core_range || !generic_range) return 70;
    device_range->device_events.first = KeyPress;
    device_range->device_events.last = KeyRelease;
    core_range->delivered_events.first = KeyPress;
    core_range->delivered_events.last = KeyRelease;
    generic_range->delivered_events.first = GenericEvent;
    generic_range->delivered_events.last = GenericEvent;
    /* xorg-server RecordCreateSet picks BitVector when nintervals > 1 and max <= 255,
       whose LP64 BitVectorIsMemberOfSet truncates (1UL << 35) to 32-bit int 0 and drops
       GenericEvent (35). Single-range contexts force IntervalList and preserve XI2 headers. */
    XRecordContext device_context = XRecordCreateContext(control, 0, &clients, 1, &device_range, 1);
    XRecordContext core_context = XRecordCreateContext(control, 0, &clients, 1, &core_range, 1);
    XRecordContext xi_context = XRecordCreateContext(control, 0, &clients, 1, &generic_range, 1);
    if (!device_context || !core_context || !xi_context) return 70;
    XSync(control, False);
    if (!XRecordEnableContextAsync(devices, device_context, device_event, NULL) ||
        !XRecordEnableContextAsync(core_deliveries, core_context, delivered_event, NULL) ||
        !XRecordEnableContextAsync(xi_deliveries, xi_context, delivered_event, NULL)) return 70;
    long long deadline = monotonic_ms() + lifetime * 1000;
    int announced = 0;
    while (!stop && !failed && monotonic_ms() < deadline) {
        XRecordProcessReplies(devices);
        XRecordProcessReplies(core_deliveries);
        XRecordProcessReplies(xi_deliveries);
        if (!announced && started == 3) {
            printf("(:ready :record (%d %d) :xi-opcode %d)\n", major, minor, xi_opcode);
            announced = 1;
        }
        struct pollfd fds[3] = {
            {ConnectionNumber(devices), POLLIN, 0},
            {ConnectionNumber(core_deliveries), POLLIN, 0},
            {ConnectionNumber(xi_deliveries), POLLIN, 0},
        };
        if (poll(fds, 3, 50) < 0 && errno != EINTR) break;
        if ((fds[0].revents | fds[1].revents | fds[2].revents) & (POLLERR | POLLHUP)) break;
    }
    XRecordDisableContext(control, device_context);
    XRecordDisableContext(control, core_context);
    XRecordDisableContext(control, xi_context);
    XRecordFreeContext(control, device_context);
    XRecordFreeContext(control, core_context);
    XRecordFreeContext(control, xi_context);
    XSync(control, False);
    if (failed) puts("(:error :reason \"unexpected record data\")");
    return failed ? 70 : 0;
}
