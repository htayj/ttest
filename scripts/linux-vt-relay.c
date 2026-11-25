#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <linux/kd.h>
#include <linux/vt.h>
#include <linux/tiocl.h>
#include <poll.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/mount.h>
#include <sys/stat.h>
#include <sys/utsname.h>
#include <termios.h>
#include <unistd.h>

enum {
    HEADER = 24, MAX_GENERATION = 64, MAX_REQUEST = 8192, MAX_REPLY = 1 << 20, DATA_CHUNK = 4096,
    HELLO = 0x01, WRITE = 0x02, MODE = 0x03, IDENTITY = 0x10, WINSIZE = 0x11, VCSA = 0x12, VCSU = 0x13,
    ACTIVE_VT = 0x14, TERMIOS = 0x15, CMAP = 0x16, FONT = 0x17, LINUX_QUERY = 0x18,
    SELECT_SAMPLE = 0x19, PASTE_SELECTION = 0x1a, DATA = 0xa0, FAULT = 0xef
};

static int control = -1, tty = -1;
static char generation[MAX_GENERATION];
static uint8_t generation_length;
static uint32_t expected_request, next_reply;
static struct termios boot_termios;
static uint32_t crc_table[256];

static void crc_init(void)
{
    for (uint32_t n = 0; n < 256; n++) {
        uint32_t c = n;
        for (int k = 0; k < 8; k++) c = c & 1 ? 0xedb88320u ^ (c >> 1) : c >> 1;
        crc_table[n] = c;
    }
}

static uint32_t crc_update(uint32_t crc, const uint8_t *p, size_t n)
{
    while (n--) crc = crc_table[(crc ^ *p++) & 0xff] ^ (crc >> 8);
    return crc;
}

static void put32(uint8_t *p, uint32_t v)
{
    for (int i = 0; i < 4; i++) p[i] = v >> (8 * i);
}

static uint32_t get32(const uint8_t *p)
{
    return p[0] | p[1] << 8 | p[2] << 16 | (uint32_t)p[3] << 24;
}

static void write_all(int fd, const void *buffer, size_t length)
{
    const uint8_t *p = buffer;
    while (length) {
        ssize_t n = write(fd, p, length);
        if (n < 0 && errno == EINTR) continue;
        if (n <= 0) for (;;) pause();
        p += n;
        length -= n;
    }
}

static void send_frame(uint8_t kind, uint32_t ref, const void *payload, uint32_t length)
{
    uint8_t header[HEADER] = { 'T', 'V', 'T', '1', kind, 1, generation_length, 0 };
    put32(header + 8, next_reply++);
    put32(header + 12, ref);
    put32(header + 16, length);
    uint32_t crc = crc_update(0xffffffffu, header, 20);
    crc = crc_update(crc, (const uint8_t *)generation, generation_length);
    crc = crc_update(crc, payload, length);
    put32(header + 20, ~crc);
    write_all(control, header, HEADER);
    write_all(control, generation, generation_length);
    write_all(control, payload, length);
}

static void halt(uint32_t ref, const char *reason)
{
    char text[256];
    int length = snprintf(text, sizeof text, "%s: %s", reason, errno ? strerror(errno) : "protocol");
    send_frame(FAULT, ref, text, length < 0 ? 0 : (uint32_t)length);
    for (;;) pause();
}

static void read_exact(int fd, void *buffer, size_t length)
{
    uint8_t *p = buffer;
    while (length) {
        ssize_t n = read(fd, p, length);
        if (n < 0 && errno == EINTR) continue;
        if (n <= 0) halt(0xffffffffu, "control read");
        p += n;
        length -= n;
    }
}

static uint32_t read_file(const char *path, uint8_t *buffer, uint32_t limit)
{
    int fd = open(path, O_RDONLY | O_CLOEXEC);
    uint32_t total = 0;
    if (fd < 0) return 0xffffffffu;
    for (;;) {
        if (total == limit) { close(fd); return 0xfffffffeu; }
        ssize_t n = read(fd, buffer + total, limit - total);
        if (n < 0 && errno == EINTR) continue;
        if (n < 0) { close(fd); return 0xffffffffu; }
        if (n == 0) break;
        total += n;
    }
    close(fd);
    return total;
}

static uint8_t reply[MAX_REPLY];

static uint32_t field(uint32_t offset, const void *data, uint32_t length)
{
    if (offset + 4 + length > MAX_REPLY) halt(0xffffffffu, "identity overflow");
    put32(reply + offset, length);
    memcpy(reply + offset + 4, data, length);
    return offset + 4 + length;
}

static uint32_t file_field(uint32_t offset, const char *path, uint32_t limit)
{
    if (offset + 4 + limit > MAX_REPLY) halt(0xffffffffu, "identity overflow");
    uint32_t length = read_file(path, reply + offset + 4, limit);
    if (length >= 0xfffffffeu) length = 0;
    put32(reply + offset, length);
    return offset + 4 + length;
}

static void identity(uint32_t ref)
{
    struct utsname name;
    struct vt_stat state;
    char text[4096], path[64];
    uint32_t offset = 0, used = 0;
    if (uname(&name) || ioctl(tty, VT_GETSTATE, &state)) halt(ref, "identity");
    offset = field(offset, name.release, strlen(name.release));
    used = snprintf(text, sizeof text, "%u", state.v_active);
    offset = field(offset, text, used);
    used = 0;
    for (int i = 0; i < 8 && used < sizeof text - 512; i++) {
        uint8_t value[200];
        snprintf(path, sizeof path, "/sys/class/vtconsole/vtcon%d/name", i);
        uint32_t n = read_file(path, value, sizeof value - 1);
        if (n >= 0xfffffffeu) continue;
        while (n && value[n - 1] == '\n') n--;
        used += snprintf(text + used, sizeof text - used, "vtcon%d\t%.*s", i, (int)n, value);
        snprintf(path, sizeof path, "/sys/class/vtconsole/vtcon%d/bind", i);
        n = read_file(path, value, sizeof value - 1);
        if (n >= 0xfffffffeu) n = 0;
        while (n && value[n - 1] == '\n') n--;
        used += snprintf(text + used, sizeof text - used, "\t%.*s\n", (int)n, value);
    }
    offset = field(offset, text, used);
    offset = file_field(offset, "/sys/class/graphics/fb0/name", 256);
    offset = file_field(offset, "/proc/config.gz", 512 * 1024);
    send_frame(IDENTITY | 0x80, ref, reply, offset);
}

static void snapshot(uint8_t kind, uint32_t ref, const char *path)
{
    uint32_t length = read_file(path, reply, MAX_REPLY);
    if (length >= 0xfffffffeu) halt(ref, path);
    send_frame(kind | 0x80, ref, reply, length);
}

static void font(uint32_t ref)
{
    struct console_font_op op = { .op = KD_FONT_OP_GET, .width = 32, .height = 32, .charcount = 512,
                                  .data = reply + 12 };
    if (ioctl(tty, KDFONTOP, &op)) halt(ref, "font");
    put32(reply, op.width);
    put32(reply + 4, op.height);
    put32(reply + 8, op.charcount);
    send_frame(FONT | 0x80, ref, reply, 12 + op.charcount * 32 * ((op.width + 7) / 8));
}

static void linux_query(uint32_t ref, const uint8_t *payload, uint32_t length)
{
    uint8_t answer[10];
    static const uint8_t allowed[] = { 6, 7, 12, 17, 18 };
    if (length != 1 || !memchr(allowed, payload[0], sizeof allowed)) halt(ref, "TIOCLINUX subcode");
    char argument[8] = { (char)payload[0] };
    errno = 0;
    int result = ioctl(tty, TIOCLINUX, argument);
    answer[0] = payload[0];
    put32(answer + 1, (uint32_t)result);
    answer[5] = (uint8_t)argument[0];
    put32(answer + 6, result < 0 ? (uint32_t)errno : 0);
    send_frame(LINUX_QUERY | 0x80, ref, answer, sizeof answer);
}

static void request(const uint8_t *header, const uint8_t *payload)
{
    uint8_t kind = header[4];
    uint32_t seq = get32(header + 8), length = get32(header + 16);
    errno = 0;
    if (kind == WRITE) {
        if (length == 0 || length > DATA_CHUNK) halt(seq, "write length");
        write_all(tty, payload, length);
        return;
    }
    if (kind == MODE) {
        struct termios settings = boot_termios;
        if (length != 1 || payload[0] > 1) halt(seq, "mode");
        if (payload[0] == 0) {
            cfmakeraw(&settings);
            settings.c_cc[VMIN] = 1;
            settings.c_cc[VTIME] = 0;
        }
        if (tcsetattr(tty, TCSANOW, &settings) || tcflush(tty, TCIFLUSH)) halt(seq, "tcsetattr");
        send_frame(MODE | 0x80, seq, payload, 1);
        return;
    }
    if (kind == LINUX_QUERY) {
        linux_query(seq, payload, length);
        return;
    }
    if (length) halt(seq, "unexpected request payload");
    switch (kind) {
    case SELECT_SAMPLE: {
        struct tiocl_selection span = { .xs = 1, .ys = 1, .xe = 8, .ye = 1, .sel_mode = TIOCL_SELCHAR };
        uint8_t arg[1 + sizeof span] = { TIOCL_SETSEL };
        memcpy(arg + 1, &span, sizeof span);
        if (ioctl(tty, TIOCLINUX, arg)) halt(seq, "select sample");
        send_frame(kind | 0x80, seq, NULL, 0);
        break;
    }
    case PASTE_SELECTION: {
        uint8_t arg = TIOCL_PASTESEL;
        if (ioctl(tty, TIOCLINUX, &arg)) halt(seq, "paste selection");
        send_frame(kind | 0x80, seq, NULL, 0);
        break;
    }
    case IDENTITY: identity(seq); break;
    case WINSIZE: {
        struct winsize size;
        if (ioctl(tty, TIOCGWINSZ, &size)) halt(seq, "TIOCGWINSZ");
        send_frame(WINSIZE | 0x80, seq, &size, sizeof size);
        break;
    }
    case VCSA: snapshot(VCSA, seq, "/dev/vcsa1"); break;
    case VCSU: snapshot(VCSU, seq, "/dev/vcsu1"); break;
    case ACTIVE_VT: {
        struct vt_stat state;
        uint8_t active[2];
        if (ioctl(tty, VT_GETSTATE, &state)) halt(seq, "VT_GETSTATE");
        active[0] = state.v_active;
        active[1] = state.v_active >> 8;
        send_frame(ACTIVE_VT | 0x80, seq, active, 2);
        break;
    }
    case TERMIOS: {
        struct termios settings;
        uint8_t data[17 + NCCS];
        if (tcgetattr(tty, &settings)) halt(seq, "tcgetattr");
        put32(data, settings.c_iflag);
        put32(data + 4, settings.c_oflag);
        put32(data + 8, settings.c_cflag);
        put32(data + 12, settings.c_lflag);
        data[16] = settings.c_line;
        memcpy(data + 17, settings.c_cc, NCCS);
        send_frame(TERMIOS | 0x80, seq, data, sizeof data);
        break;
    }
    case CMAP: {
        uint8_t map[48];
        if (ioctl(tty, GIO_CMAP, map)) halt(seq, "GIO_CMAP");
        send_frame(CMAP | 0x80, seq, map, sizeof map);
        break;
    }
    case FONT: font(seq); break;
    default: halt(seq, "unknown request");
    }
}

static void control_frame(void)
{
    static uint8_t payload[MAX_REQUEST];
    uint8_t header[HEADER];
    char gen[MAX_GENERATION];
    read_exact(control, header, HEADER);
    uint8_t length_gen = header[6];
    uint32_t seq = get32(header + 8), length = get32(header + 16);
    errno = 0;
    if (memcmp(header, "TVT1", 4) || header[5] != 1 || header[7] || length_gen == 0 || length_gen > MAX_GENERATION
        || length > MAX_REQUEST || get32(header + 12) != 0xffffffffu)
        halt(seq, "malformed request header");
    read_exact(control, gen, length_gen);
    read_exact(control, payload, length);
    uint32_t crc = crc_update(0xffffffffu, header, 20);
    crc = crc_update(crc, (uint8_t *)gen, length_gen);
    crc = crc_update(crc, payload, length);
    if (~crc != get32(header + 20)) halt(seq, "request checksum");
    if (seq != expected_request) halt(seq, "request sequence");
    expected_request++;
    if (header[4] == HELLO) {
        if (generation_length || seq != 0 || length) halt(seq, "hello");
        memcpy(generation, gen, length_gen);
        generation_length = length_gen;
        static const char banner[] = "ttest-linux-vt-relay 1";
        send_frame(HELLO | 0x80, seq, banner, sizeof banner - 1);
        return;
    }
    if (!generation_length || length_gen != generation_length || memcmp(gen, generation, length_gen))
        halt(seq, "request generation");
    request(header, payload);
}

int main(void)
{
    crc_init();
    mkdir("/dev", 0755);
    mkdir("/proc", 0755);
    mkdir("/sys", 0755);
    mount("devtmpfs", "/dev", "devtmpfs", 0, NULL);
    mount("proc", "/proc", "proc", 0, NULL);
    mount("sysfs", "/sys", "sysfs", 0, NULL);
    control = open("/dev/ttyS1", O_RDWR | O_NOCTTY | O_CLOEXEC);
    tty = open("/dev/tty1", O_RDWR | O_NOCTTY | O_CLOEXEC);
    if (control < 0 || tty < 0) for (;;) pause();
    struct termios line;
    if (tcgetattr(control, &line) == 0) {
        cfmakeraw(&line);
        cfsetspeed(&line, B115200);
        line.c_cflag |= CLOCAL | CREAD;
        line.c_cflag &= ~CRTSCTS;
        tcsetattr(control, TCSANOW, &line);
    }
    if (tcgetattr(tty, &boot_termios)) halt(0xffffffffu, "tty1 termios");
    write_all(control, "TVT1-READY\n", 11);
    for (;;) {
        struct pollfd fds[2] = { { control, POLLIN, 0 }, { tty, POLLIN, 0 } };
        int ready = poll(fds, generation_length ? 2 : 1, -1);
        if (ready < 0 && errno == EINTR) continue;
        if (ready < 0) halt(0xffffffffu, "poll");
        if (fds[0].revents & (POLLERR | POLLHUP | POLLNVAL)) halt(0xffffffffu, "control hangup");
        if (fds[0].revents & POLLIN) control_frame();
        if (generation_length && fds[1].revents) {
            uint8_t data[DATA_CHUNK];
            ssize_t n = read(tty, data, sizeof data);
            if (n < 0 && errno == EINTR) continue;
            if (n <= 0) halt(0xffffffffu, "tty1 read");
            send_frame(DATA, 0xffffffffu, data, n);
        }
    }
}
