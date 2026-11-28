#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/run-common.sh"
cd "$root"
inside=
if [ "${1:-}" = --inside ]; then
  shift
  inside=1
  python3 -I "$root/scripts/e2e-dispatch.py" --check-netns
else
  require_acquisition_lease
fi

usage="usage: run-mame.sh DRIVER [STANDARD]   (DRIVER: vt52 or vt240; needs TTEST_MAME_ROMPATH and an X display)"
driver=${1:?$usage}
[ $# -le 2 ] || { echo "$usage" >&2; exit 2; }

case "$driver" in
  vt52)  slot=eia;    subject="mame-vt52";  default_standard=dec-vt52 ;;
  vt240) slot=host;   subject="mame-vt240"; default_standard=dec-vt220 ;;
  vt100) slot=rs232;  subject= ;;
  h19)   slot=dte;    subject= ;;
  z29)   slot=dte;    subject= ;;
  tv990) slot=rs232a; subject= ;;
  *) echo "run-mame.sh: unknown driver $driver" >&2; echo "$usage" >&2; exit 2 ;;
esac
if [ -z "$subject" ]; then
  echo "run-mame.sh: $driver is built into mame-ttest (slot -$slot) but has no ttest subject yet" >&2
  exit 2
fi
standard=${2:-$default_standard}

mame_package() {
  if [ -n "${TTEST_MAME:-}" ]; then
    dirname "$(dirname "$TTEST_MAME")"
  elif [ "${1:-}" = --build ]; then
    nix build "$root#mame-ttest" --no-link --print-out-paths
  else
    nix path-info "$root#mame-ttest" 2>/dev/null || true
  fi
}

list_wanted_roms() {
  local package=$1
  echo "ROM files MAME wants for $driver (name, size, checksums), in $driver.zip or a directory named $driver:" >&2
  if [ -n "$package" ]; then
    "$package/bin/mame-ttest" -listroms "$driver" >&2 || true
  else
    echo "  (mame-ttest is not built yet; nix build .#mame-ttest, then rerun to see the list)" >&2
  fi
}

refuse() {
  echo "run-mame.sh: $1" >&2
  list_wanted_roms "$2"
  exit 3
}

check_roms() {
  if [ -z "${TTEST_MAME_ROMPATH:-}" ]; then
    refuse "TTEST_MAME_ROMPATH is not set; point it at a directory of ROM sets you own (never inside this repository)" \
           "$(mame_package)"
  fi
  if [ ! -d "$TTEST_MAME_ROMPATH" ]; then
    refuse "TTEST_MAME_ROMPATH=$TTEST_MAME_ROMPATH is not a directory" "$(mame_package)"
  fi
  case "$(realpath "$TTEST_MAME_ROMPATH")/" in
    "$root"/*) refuse "TTEST_MAME_ROMPATH is inside the repository; keep ROMs outside it" "$(mame_package)" ;;
  esac

  package=$(mame_package "$@")
  mame=$package/bin/mame-ttest
  if ! verify=$("$mame" -rompath "$TTEST_MAME_ROMPATH" -verifyroms "$driver" 2>&1); then
    echo "$verify" >&2
    refuse "the $driver ROM set in $TTEST_MAME_ROMPATH does not verify" "$package"
  fi

  require_owned_display
}

if [ -z "$inside" ]; then
  check_roms --build
  socat=${TTEST_SOCAT:-$(command -v socat || echo "$(nix build --inputs-from "$root" nixpkgs#socat --no-link --print-out-paths)/bin/socat")}
  exec ttest-e2e-netns -- env TTEST_MAME="$mame" TTEST_SOCAT="$socat" \
    bash "$root/scripts/run-mame.sh" --inside "$driver" "$standard"
fi

: "${TTEST_MAME:?}"
check_roms
socat=${TTEST_SOCAT:?}
work=$(mktemp -d "${TTEST_VAULT:?}/ttest-mame-$driver.XXXXXX")
port=${TTEST_MAME_PORT:-$((20000 + RANDOM % 40000))}
pids=()
cleanup() {
  for pid in "${pids[@]}"; do
    kill "$pid" 2>/dev/null || true
  done
  wait 2>/dev/null || true
}
trap cleanup EXIT

mkdir -p "$work/cfg" "$work/nvram"
if [ "$driver" = vt52 ]; then
  cat > "$work/cfg/vt52.cfg" <<'EOF'
<?xml version="1.0"?>
<mameconfig version="10">
    <system name="vt52">
        <input>
            <port tag=":BAUD" type="DIPSWITCH" mask="1009" defvalue="497" value="753" />
        </input>
    </system>
</mameconfig>
EOF
fi

"$socat" "PTY,link=$work/pty,raw,echo=0" "TCP-LISTEN:$port,bind=127.0.0.1,reuseaddr" 2>"$work/socat.stderr" &
pids+=($!)
for _ in $(seq 1 50); do
  [ -e "$work/pty" ] && break
  sleep 0.1
done
[ -e "$work/pty" ] || { echo "run-mame.sh: socat made no pty" >&2; cat "$work/socat.stderr" >&2; exit 2; }

(cd "$work" && exec "$mame" "$driver" \
   -rompath "$TTEST_MAME_ROMPATH" -inipath "$package/share/mame/ini" \
   -cfg_directory "$work/cfg" -nvram_directory "$work/nvram" \
   -"$slot" null_modem -bitb "socket.127.0.0.1:$port" \
   -window -nomax -video soft -sound none -skip_gameinfo) >"$work/mame.stdout" 2>"$work/mame.stderr" &
pids+=($!)

window=
for _ in $(seq 1 200); do
  window=$(xdotool search --name "\\[$driver\\] - MAME" 2>/dev/null | head -n 1 || true)
  [ -n "$window" ] && break
  sleep 0.1
done
if [ -z "$window" ]; then
  echo "run-mame.sh: no MAME window appeared" >&2
  cat "$work/mame.stderr" >&2
  exit 2
fi
export TTEST_CAPTURE_WINDOW=$window
use_x11_capture

xdotool windowfocus --sync "$window" 2>/dev/null || true
for _ in 1 2 3; do
  sleep 1
  xdotool key Shift_L 2>/dev/null || true
done
sleep "${TTEST_MAME_BOOT_SECONDS:-10}"

out=$(run_file_for "$subject")
known=$(known_file_for "$subject")
mkdir -p "$(dirname "$out")"
run_command=("$root/bin/ttest" run --standard "$standard" --subject "$subject" --include-draft
             --tty "$work/pty" --timeout "${TTEST_MAME_TIMEOUT:-5}" --out "$out")
if [ -f "$known" ]; then
  run_command+=(--known "$known")
fi
sh -c "$record_exit" "$out" "${run_command[@]}" || true
finish_run "$out" "$known"
