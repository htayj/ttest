#define _GNU_SOURCE
#include <arpa/inet.h>
#include <fcntl.h>
#include <linux/if_tun.h>
#include <net/if.h>
#include <net/if_arp.h>
#include <poll.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/socket.h>
#include <time.h>
#include <unistd.h>
#include <X11/Xlib.h>
#include <X11/Xutil.h>
#include <X11/keysym.h>

enum { EARLY = 1, NOREPLY = 2, FLASH = 4, FAIL = 8, SECOND = 16 };
#ifndef VARIANT
#define VARIANT 0
#endif

static const unsigned char guest[6] = {0x40}, host[6] = {2, 0, 0, 0, 0, 0x25}, broadcast[6] = {255, 255, 255, 255, 255, 255};
static const uint32_t self = 0x0a000002, peer = 0x0a000001;
static int tap;
static uint16_t ident;
static Display *d;
static Window w;
static GC gc;
static unsigned keys;
static char line[512];
static size_t used;
static char rows[6][17];
static int nrows, service;

static void put16(unsigned char *p, unsigned v) { p[0] = v >> 8; p[1] = v; }
static void put32(unsigned char *p, uint32_t v) { put16(p, v >> 16); put16(p + 2, v & 0xffff); }
static uint32_t get32(const unsigned char *p) { return (uint32_t)p[0] << 24 | p[1] << 16 | p[2] << 8 | p[3]; }

static uint32_t add(const unsigned char *p, size_t n, uint32_t acc) {
    for (size_t i = 0; i + 1 < n; i += 2) acc += p[i] << 8 | p[i + 1];
    if (n & 1) acc += p[n - 1] << 8;
    return acc;
}

static unsigned fold(uint32_t acc) {
    while (acc >> 16) acc = (acc & 0xffff) + (acc >> 16);
    return ~acc & 0xffff;
}

static void ip_send(const unsigned char *mac, uint32_t dst, int proto, const unsigned char *body, size_t n) {
    unsigned char f[1600] = {0};
    memcpy(f, mac, 6);
    memcpy(f + 6, guest, 6);
    f[12] = 8;
    unsigned char *ip = f + 14;
    ip[0] = 0x45;
    put16(ip + 2, 20 + n);
    put16(ip + 4, ++ident);
    ip[8] = 64;
    ip[9] = proto;
    put32(ip + 12, self);
    put32(ip + 16, dst);
    put16(ip + 10, fold(add(ip, 20, 0)));
    memcpy(ip + 20, body, n);
    if (write(tap, f, 34 + n) != (ssize_t)(34 + n)) _exit(4);
}

static double now(void) {
    struct timespec t;
    clock_gettime(CLOCK_MONOTONIC, &t);
    return t.tv_sec + t.tv_nsec / 1e9;
}

static int frame(unsigned char *f, int timeout) {
    struct pollfd p = {tap, POLLIN, 0};
    if (poll(&p, 1, timeout) != 1) return 0;
    int n = read(tap, f, 2048);
    return n >= 34 && !memcmp(f, guest, 6) && !memcmp(f + 6, host, 6) && f[12] == 8 && !f[13] &&
        get32(f + 26) == peer && get32(f + 30) == self ? n : 0;
}

static int arp(void) {
    struct arpreq req = {0};
    struct sockaddr_in addr = {.sin_family = AF_INET, .sin_addr.s_addr = htonl(self)};
    memcpy(&req.arp_pa, &addr, sizeof(addr));
    req.arp_ha.sa_family = ARPHRD_ETHER;
    memcpy(req.arp_ha.sa_data, guest, 6);
    req.arp_flags = ATF_PERM | ATF_COM;
    strcpy(req.arp_dev, "tun0");
    int s = socket(AF_INET, SOCK_DGRAM | SOCK_CLOEXEC, 0), rc = s < 0 ? -1 : ioctl(s, SIOCSARP, &req);
    if (s >= 0) close(s);
    return rc;
}

static int clock_exchange(void) {
    unsigned char udp[8] = {0}, f[2048];
    put16(udp, 1024);
    put16(udp + 2, 37);
    put16(udp + 4, 8);
    if (VARIANT & NOREPLY) {
        unsigned char g[64] = {0};
        memcpy(g, broadcast, 6);
        memcpy(g + 6, guest, 6);
        g[12] = 8;
        unsigned char *ip = g + 14;
        ip[0] = 0x45; put16(ip + 2, 28); put16(ip + 4, ++ident); ip[8] = 64; ip[9] = 17;
        put32(ip + 12, 0x0a000003);
        put32(ip + 16, 0xffffffff);
        put16(ip + 10, fold(add(ip, 20, 0)));
        memcpy(ip + 20, udp, 8);
        if (write(tap, g, 42) != 42) _exit(4);
    } else {
        ip_send(broadcast, 0xffffffff, 17, udp, 8);
    }
    double end = now() + 3;
    while (now() < end) {
        int n = frame(f, 100);
        if (n >= 46 && f[23] == 17 && f[34] == 0 && f[35] == 37 && f[36] == 4 && !f[37]) return 1;
    }
    return 0;
}

static void title(const char *name) {
    XTextProperty text;
    char *list[] = {(char *)name};
    if (!XStringListToTextProperty(list, 1, &text)) _exit(5);
    XSetWMProperties(d, w, &text, &text, NULL, 0, NULL, NULL, NULL);
    XFree(text.value);
}

static void show(void) {
    w = XCreateSimpleWindow(d, DefaultRootWindow(d), 0, 0, 1200, 900, 0, WhitePixel(d, 0), BlackPixel(d, 0));
    title("Genera on private marker");
    XSelectInput(d, w, KeyPressMask | ExposureMask | StructureNotifyMask);
    gc = XCreateGC(d, w, 0, NULL);
    XSetForeground(d, gc, WhitePixel(d, 0));
    XMapWindow(d, w);
    for (XEvent e;;) {
        XNextEvent(d, &e);
        if (e.type == MapNotify) break;
    }
    XSetInputFocus(d, DefaultRootWindow(d), RevertToParent, CurrentTime);
    XSync(d, False);
}

static void draw(void) {
    XClearWindow(d, w);
    for (int bit = 0; bit < 16; ++bit)
        if (keys >> bit & 1) XFillRectangle(d, w, gc, 20 + bit * 8, 700, 6, 6);
    for (int r = 0; r < nrows; ++r)
        for (int c = 0; rows[r][c]; ++c) {
            int ink = rows[r][c] == '#';
            if ((VARIANT & FAIL) && service == 95 && r == 2 && c == 15) ink = !ink;
            if (ink) XFillRectangle(d, w, gc, 200 + c * 8, 200 + r * 16, 8, 12);
        }
    XFlush(d);
}

static uint32_t snd, rcv;
static uint16_t port = 1025, remote;
static enum { IDLE, SYN_SENT, OPEN, CLOSED } state;

static void tcp(int flags, const unsigned char *data, size_t n) {
    unsigned char seg[1500] = {0}, pseudo[12] = {0};
    put16(seg, port);
    put16(seg + 2, remote);
    put32(seg + 4, snd);
    put32(seg + 8, rcv);
    seg[12] = 5 << 4;
    seg[13] = flags;
    put16(seg + 14, 16384);
    memcpy(seg + 20, data, n);
    put32(pseudo, self);
    put32(pseudo + 4, peer);
    pseudo[9] = 6;
    put16(pseudo + 10, 20 + n);
    put16(seg + 16, fold(add(seg, 20 + n, add(pseudo, 12, 0))));
    ip_send(host, peer, 6, seg, 20 + n);
    snd += n + !!(flags & 3);
}

static void row(void) {
    if (nrows < 6) rows[nrows++][16] = 0;
    draw();
}

static void glyph(int c) {
    if (nrows < 6) {
        size_t k = strlen(rows[nrows]);
        if (k < 16) rows[nrows][k] = c;
    }
}

static enum { DATA, IAC, VERB, SB, SB_IAC } telnet;
static int verb;
static unsigned char sb[64];
static size_t sbn;

static void reply(const unsigned char *bytes, size_t n) { tcp(0x18, bytes, n); }

static void telnet_byte(int b) {
    switch (telnet) {
    case DATA:
        if (b == 255) telnet = IAC;
        else if (b == 13) row();
        else if (b != 10 && b) glyph(b);
        return;
    case IAC:
        if (b >= 251) { verb = b; telnet = VERB; }
        else if (b == 250) { sbn = 0; telnet = SB; }
        else telnet = DATA;
        return;
    case VERB: {
        unsigned char answer[3] = {255, verb == 253 ? (b == 24 ? 251 : 252) : 254, b};
        if (verb == 253 || verb == 251) reply(answer, 3);
        telnet = DATA;
        return;
    }
    case SB:
        if (b == 255) telnet = SB_IAC;
        else if (sbn < sizeof(sb)) sb[sbn++] = b;
        return;
    case SB_IAC:
        telnet = DATA;
        if (b == 240 && sbn == 2 && sb[0] == 24 && sb[1] == 1 && !(VARIANT & FAIL)) {
            static const unsigned char type[] = {255, 250, 24, 0, 'X', '3', '.', '6', '4', 255, 240};
            reply(type, sizeof(type));
        }
        return;
    }
}

static void supdup_byte(int b) {
    if (b == 0207) row();
    else if (b < 0200) glyph(b);
}

static void parameters(void) {
    uint64_t words[6] = {(uint64_t)((1 << 18) - 5) << 18, 7, 040, 24, 79, 1};
    unsigned char block[36];
    for (int i = 0; i < 6; ++i)
        for (int k = 0; k < 6; ++k) block[i * 6 + k] = words[i] >> (30 - 6 * k) & 077;
    reply(block, sizeof(block));
}

static void segment(unsigned char *f, int n) {
    unsigned char *t = f + 14 + (f[14] & 15) * 4;
    int total = f[16] << 8 | f[17];
    if (f[23] != 6 || (t[0] << 8 | t[1]) != remote || (t[2] << 8 | t[3]) != port || 14 + total > n) return;
    int flags = t[13];
    uint32_t seq = get32(t + 4);
    unsigned char *data = t + (t[12] >> 4) * 4;
    int len = f + 14 + total - data;
    if (flags & 4) { state = CLOSED; return; }
    if (state == SYN_SENT && (flags & 0x12) == 0x12) {
        rcv = seq + 1;
        state = OPEN;
        tcp(0x10, NULL, 0);
        if (remote == 95) parameters();
        return;
    }
    if (state != OPEN) return;
    if (seq != rcv) { tcp(0x10, NULL, 0); return; }
    for (int i = 0; i < len; ++i) (remote == 95 ? supdup_byte : telnet_byte)(data[i]);
    rcv += len + !!(flags & 1);
    if (flags & 1) { tcp(0x11, NULL, 0); state = CLOSED; }
    else if (len) tcp(0x10, NULL, 0);
}

static void dial(int to) {
    memset(rows, 0, sizeof(rows));
    nrows = 0;
    service = to;
    telnet = DATA;
    remote = to;
    ++port;
    snd = 1000;
    state = SYN_SENT;
    tcp(2, NULL, 0);
}

static void command(void) {
    line[used] = 0;
    static const char *forms[] = {"10.0.0.1 :Login Protocol ", "TTEST-MG :Login Protocol "};
    for (int i = 0; i < 1 + !!(VARIANT & SECOND); ++i) {
        char *at = strstr(line, forms[i]);
        if (!at) continue;
        at += strlen(forms[i]);
        if (!strcmp(at, "TELNET")) dial(23);
        else if (!strcmp(at, "SUPDUP")) dial(95);
    }
    used = 0;
}

static void key(XKeyEvent *e) {
    char text[8];
    KeySym sym;
    int n = XLookupString(e, text, sizeof(text), &sym, NULL);
    ++keys;
    if (sym == XK_Return) command();
    else if (sym == XK_F1 || sym == XK_KP_Subtract) used = 0;
    else for (int i = 0; i < n && used + 1 < sizeof(line); ++i) line[used++] = text[i];
    draw();
}

int main(void) {
    d = XOpenDisplay(NULL);
    if (!d) return 1;
    fputs("private marker\n", stderr);
    struct ifreq ifr = {0};
    strcpy(ifr.ifr_name, "tun0");
    ifr.ifr_flags = IFF_TAP | IFF_NO_PI;
    tap = open("/dev/net/tun", O_RDWR | O_CLOEXEC);
    if (tap < 0 || ioctl(tap, TUNSETIFF, &ifr)) return 3;
    if (VARIANT & EARLY) {
        show();
        draw();
        sleep(2);
    }
    if (arp()) return 3;
    int replied = clock_exchange();
    if (!replied && !(VARIANT & NOREPLY)) return 3;
    if (!(VARIANT & EARLY)) {
        sleep(2);
        show();
    }
    draw();
    if (VARIANT & FLASH) {
        usleep(600000);
        XDestroyWindow(d, w);
        XSync(d, False);
    }
    if (VARIANT & (EARLY | NOREPLY | FLASH)) {
        sleep(3);
        return 0;
    }
    struct pollfd p[2] = {{ConnectionNumber(d), POLLIN, 0}, {tap, POLLIN, 0}};
    for (double end = now() + 600; now() < end;) {
        while (XPending(d)) {
            XEvent e;
            XNextEvent(d, &e);
            if (e.type == KeyPress) key(&e.xkey);
            else if (e.type == Expose && !e.xexpose.count) draw();
            else if (e.type == MappingNotify) XRefreshKeyboardMapping(&e.xmapping);
        }
        if (poll(p, 2, 100) > 0 && p[1].revents & POLLIN) {
            unsigned char f[2048];
            int n = frame(f, 0);
            if (n) segment(f, n);
        }
    }
    return 2;
}
