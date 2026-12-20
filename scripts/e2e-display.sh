#!/usr/bin/env bash
set -euo pipefail

python3 -I "$(dirname -- "${BASH_SOURCE[0]}")/e2e-dispatch.py" --check
if [[ ${1:-} == --inside ]]; then
    shift
    number=$1 work=$2 fonts=$3 directory=$4
    shift 4
    [[ $number =~ ^31[0-9]$ && $DISPLAY == ":$number" ]] || exit 70
    export XAUTHORITY="$work/runtime/server.auth"
    timeout 10 bash -c '
        lock=$1 wrapper=$2
        while :; do
            if [[ -e $lock ]] && read -r server < "$lock"; then
                [[ $server =~ ^[1-9][0-9]*$ ]] || exit 70
                children=$(cat "/proc/$wrapper/task/$wrapper/children") || exit 70
                [[ " $children " == *" $server "* ]] && kill -0 "$server" || exit 70
                if timeout --foreground 2 xset q >/dev/null 2>&1; then exit 0; fi
            fi
            sleep .01
        done' _ "/tmp/.X$number-lock" "$PPID"
    export HOME="$work/home" XDG_CONFIG_HOME="$work/config" XDG_RUNTIME_DIR="$work/runtime"
    export XENVIRONMENT="$work/config/Xresources" XAPPLRESDIR="$work/config"
    export FONTCONFIG_FILE="$fonts" FONTCONFIG_PATH="$work/config"
    export LC_ALL=C.UTF-8 TZ=UTC LIBGL_ALWAYS_SOFTWARE=1 MESA_LOADER_DRIVER_OVERRIDE=llvmpipe
    export WINIT_X11_SCALE_FACTOR=1 GDK_BACKEND=x11 GDK_DPI_SCALE=1
    unset WAYLAND_DISPLAY SWAYSOCK DBUS_SESSION_BUS_ADDRESS KITTY_LISTEN_ON GHOSTTY_RESOURCES_DIR
    unset WEZTERM_UNIX_SOCKET ALACRITTY_SOCKET TTEST_CAPTURE_CMD WINDOWID
    setxkbmap -layout us -option '' -option srvrkeys:none
    xset r off
    xset -dpms || true
    xset s off
    printf '%s\n' "$DISPLAY" > "$work/display"
    cd -- "$directory"
    exec bash "$(dirname -- "${BASH_SOURCE[0]}")/e2e-bus.sh" "$work" -- "$@"
fi

[[ $# -ge 6 ]] || { echo 'usage: e2e-display.sh WORK MIN MAX FONTCONFIG [--without-x-resource] -- COMMAND [ARG...]' >&2; exit 64; }
work=$1 minimum=$2 maximum=$3 fonts=$4
shift 4
extension_flags=
if [[ $1 == --without-x-resource ]]; then
    extension_flags=' -extension X-Resource'
    shift
fi
[[ ${1:-} == -- ]] || exit 64
shift
[[ $work == /* && $fonts == /* && -f $fonts ]] || exit 64
[[ $minimum =~ ^[0-9]{1,5}$ && $maximum =~ ^[0-9]{1,5}$ ]] || exit 64
minimum=$((10#$minimum)) maximum=$((10#$maximum))
(( minimum >= 310 && maximum <= 319 && minimum <= maximum )) || exit 64
: "${XDG_CACHE_HOME:?task-specific cache required}"
umask 077
mkdir -p "$work"/{home,config,runtime,logs,printer,captures}
chmod 700 "$work/runtime"
: > "$work/config/Xresources"
unset DISPLAY WAYLAND_DISPLAY SWAYSOCK DBUS_SESSION_BUS_ADDRESS XAUTHORITY
unset KITTY_LISTEN_ON WEZTERM_UNIX_SOCKET ALACRITTY_SOCKET WINDOWID TTEST_CAPTURE_CMD
export TMPDIR="$work/runtime"
lease_root="/tmp/ttest-e2e-displays-$UID"
mkdir -m 700 "$lease_root" 2>/dev/null || true
[[ ! -L $lease_root && $(stat -c '%u:%a' "$lease_root") == "$UID:700" ]] || exit 70
selected=
for ((number=minimum; number<=maximum; number++)); do
    exec 9> "$lease_root/$number"
    if flock -n 9; then
        if [[ ! -e /tmp/.X$number-lock && ! -e /tmp/.X11-unix/X$number ]]; then
            selected=$number
            break
        fi
    fi
    exec 9>&-
done
[[ -n $selected ]] || { echo 'No owned display slot available' >&2; exit 69; }
touch "$work/runtime/server.auth"
xauth -f "$work/runtime/server.auth" add ":$selected" MIT-MAGIC-COOKIE-1 "$(mcookie)"
exec 7< "$work/runtime/server.auth"
authority="/proc/$$/fd/7"
script=$(realpath -- "${BASH_SOURCE[0]}")
directory=$PWD
cd -- "$work/runtime"
# The pinned wrapper evaluates -a immediately; -n keeps allocation inside the leased slot.
exec ttest-e2e-supervisor --display-range "$minimum" "$maximum" -- xvfb-run -a -n "$selected" -w 0 -f "$work/runtime/Xauthority" -e "$work/logs/xvfb.log" \
    -s "-screen 0 1920x1200x24 -dpi 96 -nolisten tcp -noreset -auth $authority$extension_flags" \
    bash "$script" --inside "$selected" "$work" "$fonts" "$directory" "$@"
