#!/usr/bin/env bash
set -euo pipefail

if [[ ${1:-} == --inside ]]; then
    shift
    minimum=$1 maximum=$2 work=$3 fonts=$4
    shift 4
    number=${DISPLAY#:}
    number=${number%%.*}
    [[ $number =~ ^[0-9]+$ && $number -ge $minimum && $number -le $maximum ]] || exit 70
    export HOME="$work/home" XDG_CONFIG_HOME="$work/config" XDG_RUNTIME_DIR="$work/runtime"
    export XENVIRONMENT="$work/config/Xresources" XAPPLRESDIR="$work/config"
    export FONTCONFIG_FILE="$fonts" FONTCONFIG_PATH="$work/config"
    export LC_ALL=C.UTF-8 TZ=UTC LIBGL_ALWAYS_SOFTWARE=1 MESA_LOADER_DRIVER_OVERRIDE=llvmpipe
    export WINIT_X11_SCALE_FACTOR=1 GDK_BACKEND=x11 GDK_DPI_SCALE=1
    unset WAYLAND_DISPLAY SWAYSOCK DBUS_SESSION_BUS_ADDRESS KITTY_LISTEN_ON GHOSTTY_RESOURCES_DIR
    unset WEZTERM_UNIX_SOCKET ALACRITTY_SOCKET TTEST_CAPTURE_CMD WINDOWID
    setxkbmap -layout us -option ''
    xset r off
    xset -dpms || true
    xset s off
    printf '%s\n' "$DISPLAY" > "$work/display"
    exec "$@"
fi

[[ $# -ge 6 ]] || { echo 'usage: e2e-display.sh WORK MIN MAX FONTCONFIG -- COMMAND [ARG...]' >&2; exit 64; }
work=$1 minimum=$2 maximum=$3 fonts=$4
shift 4
[[ $1 == -- ]] || exit 64
shift
[[ $work == /* && $fonts == /* && -f $fonts ]] || exit 64
[[ $minimum =~ ^[0-9]+$ && $maximum =~ ^[0-9]+$ ]] || exit 64
(( minimum >= 140 && maximum <= 199 && minimum <= maximum )) || exit 64
: "${XDG_CACHE_HOME:?task-specific cache required}"
umask 077
mkdir -p "$work"/{home,config,runtime,logs,printer,captures}
chmod 700 "$work/runtime"
: > "$work/config/Xresources"
unset DISPLAY WAYLAND_DISPLAY SWAYSOCK DBUS_SESSION_BUS_ADDRESS XAUTHORITY
unset KITTY_LISTEN_ON WEZTERM_UNIX_SOCKET ALACRITTY_SOCKET WINDOWID TTEST_CAPTURE_CMD
export TMPDIR="$work/runtime"
exec xvfb-run -a -n "$minimum" -f "$work/runtime/Xauthority" -e "$work/logs/xvfb.log" \
    -s '-screen 0 1920x1200x24 -dpi 96 -nolisten tcp' \
    bash "${BASH_SOURCE[0]}" --inside "$minimum" "$maximum" "$work" "$fonts" "$@"
