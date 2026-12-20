/* Test build only. One private socketpair request arms a single
 * synthetic Escape hold. Count input_repeat calls before encoding,
 * returning only the decimal count on release. No other input is
 * reported. Close the channel on any ambiguity during that hold.
 *
 * The harness checks the PTY independently and never passes this
 * channel or its environment variable to the raw child. */
#pragma once

#include <errno.h>
#include <fcntl.h>
#include <limits.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/socket.h>
#include <sys/stat.h>
#include <sys/un.h>
#include <unistd.h>

static int ttest_repeat_fd = -1;
static bool ttest_repeat_armed = false;
static unsigned int ttest_repeat_count = 0;
static int ttest_repeat_rate;

void
ttest_escape_repeat_fini(void)
{
    if (ttest_repeat_fd >= 0) {
        close(ttest_repeat_fd);
        ttest_repeat_fd = -1;
    }
    ttest_repeat_armed = false;
    ttest_repeat_count = 0;
}

static bool
ttest_escape_repeat_verify_env(void)
{
    const char *harness = getenv("TTEST_E2E_WAYLAND_HARNESS");
    const char *backends = getenv("WLR_BACKENDS");
    const char *no_devices = getenv("WLR_LIBINPUT_NO_DEVICES");
    const char *xdg_runtime = getenv("XDG_RUNTIME_DIR");
    const char *wayland_display = getenv("WAYLAND_DISPLAY");
    const char *swaysock = getenv("SWAYSOCK");

    if (harness == NULL || strcmp(harness, "1") != 0)
        return false;
    if (getenv("DISPLAY") != NULL || getenv("WAYLAND_SOCKET") != NULL)
        return false;
    if (backends == NULL || strcmp(backends, "headless") != 0 ||
        no_devices == NULL || strcmp(no_devices, "1") != 0)
        return false;
    if (xdg_runtime == NULL || xdg_runtime[0] != '/' ||
        wayland_display == NULL || wayland_display[0] == '\0' ||
        strchr(wayland_display, '/') != NULL ||
        strcmp(wayland_display, ".") == 0 ||
        strcmp(wayland_display, "..") == 0)
        return false;

    uid_t uid = getuid();
    struct stat st;
    if (stat(xdg_runtime, &st) != 0 || !S_ISDIR(st.st_mode) ||
        st.st_uid != uid || (st.st_mode & 0777) != 0700)
        return false;

    char socket_path[4096];
    int written = snprintf(
        socket_path, sizeof(socket_path), "%s/%s", xdg_runtime, wayland_display);
    if (written <= 0 || (size_t)written >= sizeof(socket_path))
        return false;
    if (lstat(socket_path, &st) != 0 || !S_ISSOCK(st.st_mode) || st.st_uid != uid)
        return false;

    if (swaysock != NULL) {
        size_t root_len = strlen(xdg_runtime);
        if (strncmp(swaysock, xdg_runtime, root_len) != 0 ||
            swaysock[root_len] != '/' ||
            swaysock[root_len + 1] == '\0' ||
            strchr(swaysock + root_len + 1, '/') != NULL ||
            lstat(swaysock, &st) != 0 ||
            !S_ISSOCK(st.st_mode) || st.st_uid != uid)
            return false;
    }

    return true;
}

void
ttest_escape_repeat_init(void)
{
    const char *env = getenv("TTEST_FOOT_ESCAPE_REPEAT_FD");
    if (env == NULL)
        return;

    char buf[16];
    size_t len = strlen(env);
    bool copy_ok = len > 0 && len < sizeof(buf);
    if (copy_ok)
        memcpy(buf, env, len + 1);
    unsetenv("TTEST_FOOT_ESCAPE_REPEAT_FD");
    if (!copy_ok || strspn(buf, "0123456789") != len)
        return;

    errno = 0;
    unsigned long parsed = strtoul(buf, NULL, 10);
    if (errno != 0 || parsed <= (unsigned long)STDERR_FILENO ||
        parsed > (unsigned long)INT_MAX)
        return;

    int raw_fd = (int)parsed;
    struct stat st;
    if (fstat(raw_fd, &st) != 0 || !S_ISSOCK(st.st_mode))
        return;

    int fd = fcntl(raw_fd, F_DUPFD_CLOEXEC, 3);
    close(raw_fd);
    if (fd < 0)
        return;

    int fl = fcntl(fd, F_GETFL);
    int domain = 0, socktype = 0;
    socklen_t optlen = sizeof(int);
    struct sockaddr_un self_addr, peer_addr;
    socklen_t self_len = sizeof(self_addr), peer_len = sizeof(peer_addr);
    struct ucred cred;
    socklen_t cred_len = sizeof(cred);

    if (fl < 0 || fcntl(fd, F_SETFL, fl | O_NONBLOCK) < 0 ||
        getsockopt(fd, SOL_SOCKET, SO_DOMAIN, &domain, &optlen) != 0 ||
        optlen != sizeof(int) || domain != AF_UNIX ||
        (optlen = sizeof(int),
         getsockopt(fd, SOL_SOCKET, SO_TYPE, &socktype, &optlen) != 0) ||
        optlen != sizeof(int) ||
        socktype != SOCK_SEQPACKET ||
        getsockname(fd, (struct sockaddr *)&self_addr, &self_len) != 0 ||
        getpeername(fd, (struct sockaddr *)&peer_addr, &peer_len) != 0 ||
        self_addr.sun_family != AF_UNIX || peer_addr.sun_family != AF_UNIX ||
        self_len != sizeof(sa_family_t) || peer_len != sizeof(sa_family_t) ||
        getsockopt(fd, SOL_SOCKET, SO_PEERCRED, &cred, &cred_len) != 0 ||
        cred_len != sizeof(cred) ||
        cred.uid != getuid() || cred.pid <= 1 || cred.pid == getpid() ||
        !ttest_escape_repeat_verify_env())
    {
        close(fd);
        return;
    }

    ttest_repeat_fd = fd;
}

static bool
ttest_escape_repeat_compositor_ok(const struct seat *seat)
{
    if (seat == NULL || seat->wayl == NULL || seat->kbd_focus == NULL)
        return false;
    if (seat->kbd.repeat.delay != 250 || seat->kbd.repeat.rate != ttest_repeat_rate)
        return false;
    if (seat->kbd.xkb == NULL || seat->kbd.xkb_keymap == NULL ||
        seat->kbd.xkb_state == NULL)
        return false;
    if (tll_length(seat->wayl->seats) != 1 ||
        tll_length(seat->wayl->monitors) != 1 ||
        tll_length(seat->wayl->terms) != 1)
        return false;

    const struct monitor *mon = &tll_front(seat->wayl->monitors);
    if (mon->name == NULL || strncmp(mon->name, "HEADLESS-", 9) != 0 ||
        mon->scale != 1)
        return false;

    if (xkb_state_serialize_mods(seat->kbd.xkb_state, XKB_STATE_MODS_EFFECTIVE) != 0 ||
        xkb_state_serialize_layout(seat->kbd.xkb_state, XKB_STATE_LAYOUT_EFFECTIVE) != 0)
        return false;

    return true;
}

static void
ttest_escape_repeat_before_key(const struct seat *seat, uint32_t key, uint32_t state)
{
    if (ttest_repeat_fd < 0)
        return;

    char extra = 0;
    if (ttest_repeat_armed) {
        ssize_t m = recv(ttest_repeat_fd, &extra, 1, MSG_DONTWAIT);
        if (!(m < 0 && (errno == EAGAIN || errno == EWOULDBLOCK)) ||
            key != KEY_ESC || state != WL_KEYBOARD_KEY_STATE_RELEASED ||
            seat == NULL || seat->kbd.repeat.dont_re_repeat ||
            !ttest_escape_repeat_compositor_ok(seat))
        {
            ttest_escape_repeat_fini();
        }
        return;
    }

    char req[16];
    ssize_t n = recv(ttest_repeat_fd, req, sizeof(req), MSG_DONTWAIT);
    if (n < 0 && (errno == EAGAIN || errno == EWOULDBLOCK))
        return;

    if (n == 14 && memcmp(req, "ARM-ESCAPE 00\n", 14) == 0)
        ttest_repeat_rate = 0;
    else if (n == 14 && memcmp(req, "ARM-ESCAPE 20\n", 14) == 0)
        ttest_repeat_rate = 20;
    else {
        ttest_escape_repeat_fini();
        return;
    }
    ssize_t m = recv(ttest_repeat_fd, &extra, 1, MSG_DONTWAIT);
    if (!(m < 0 && (errno == EAGAIN || errno == EWOULDBLOCK)) ||
        key != KEY_ESC || state != WL_KEYBOARD_KEY_STATE_PRESSED ||
        seat == NULL || seat->kbd.repeat.dont_re_repeat ||
        !ttest_escape_repeat_compositor_ok(seat))
    {
        ttest_escape_repeat_fini();
        return;
    }

    ttest_repeat_armed = true;
    ttest_repeat_count = 0;
}

static void
ttest_escape_repeat_on_tick(const struct seat *seat, uint32_t xkb_key)
{
    if (!ttest_repeat_armed)
        return;

    if (xkb_key != KEY_ESC + 8 ||
        !ttest_escape_repeat_compositor_ok(seat) ||
        ttest_repeat_count >= 1000u)
    {
        ttest_escape_repeat_fini();
        return;
    }

    ttest_repeat_count++;
}

static void
ttest_escape_repeat_after_key(uint32_t key, uint32_t state)
{
    if (!ttest_repeat_armed || key != KEY_ESC ||
        state != WL_KEYBOARD_KEY_STATE_RELEASED)
        return;

    char out[16];
    int len = snprintf(out, sizeof(out), "%u\n", ttest_repeat_count);
    ttest_repeat_armed = false;
    ttest_repeat_count = 0;
    if (len <= 0 || (size_t)len >= sizeof(out) ||
        send(ttest_repeat_fd, out, (size_t)len, MSG_DONTWAIT | MSG_NOSIGNAL) != (ssize_t)len)
    {
        ttest_escape_repeat_fini();
    }
}

static void
ttest_escape_repeat_on_leave(void)
{
    if (ttest_repeat_armed)
        ttest_escape_repeat_fini();
}

static void
ttest_escape_repeat_on_modifiers(uint32_t depressed, uint32_t latched,
                                 uint32_t locked, uint32_t group)
{
    if (ttest_repeat_armed &&
        (depressed != 0 || latched != 0 || locked != 0 || group != 0))
    {
        ttest_escape_repeat_fini();
    }
}
