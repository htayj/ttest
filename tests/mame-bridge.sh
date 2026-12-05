#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
source "$root/scripts/mame-bridge.sh"
python3 -I "$root/scripts/e2e-dispatch.py" --check-netns
[[ ${TTEST_VAULT:?} == /dev/shm && ! ${DISPLAY:-} ]]
receipt=$(mktemp "$TTEST_VAULT/f4-bridge.XXXXXX")

exercise() (
  local bios=$1
  mame_bridge_start fixture
  mkdir "$work"/{inputs,cfg,nvram}
  printf 'F4 synthetic screen input\n' >"$work/inputs/screen.fixture"
  printf 'F4 synthetic wire input\n' >"$work/inputs/wire.fixture"
  python3 -IB "$root/tests/fake-mame-ttest.py" fixture-firmware -bios "$bios" -rompath "$work/inputs" \
    -fixture-serial null_modem -bitb "socket.127.0.0.1:$port" -cfg_directory "$work/cfg" \
    -nvram_directory "$work/nvram" --fixture-display "$work/display" &
  machine_pid=$!
  exec 3<>"$work/pty"
  python3 -I - "$bios" <<'PY'
import os, select, sys, termios, time

wire = sys.argv[1] == 'wire'
assert os.isatty(3) and not termios.tcgetattr(3)[3] & (termios.ECHO | termios.ICANON)
request = bytes(range(256)) if wire else b'\x1d\x1c !A\x1f !\x1e$'
expected = request if wire else b'\x1fA\x1e$'
assert os.write(3, request) == len(request)
received = b''
deadline = time.monotonic() + 5
while len(received) < len(expected):
    assert select.select([3], [], [], max(0, deadline - time.monotonic()))[0], (received, expected)
    chunk = os.read(3, 4096)
    assert chunk, 'unexpected PTY EOF'
    received += chunk
assert received == expected, (received, expected)
assert not select.select([3], [], [], .2)[0], 'unexpected trailing PTY bytes'
PY
  kill -0 "$machine_pid" "$bridge_pid"
  if [[ $bios == wire ]]; then kill -STOP "$machine_pid"; fi
  printf '%s %s %s\n' "$machine_pid" "$bridge_pid" "$work" >"$receipt"
)

for bios in wire screen; do
  exercise "$bios"
  read -r peer relay dir <"$receipt"
  [[ ! -e /proc/$peer && ! -e /proc/$relay && ! -L $dir/pty && ! -e $dir/display ]]
  printf 'F4 bridge %s: exact PTY reply, no extra echo, peer and relay reaped\n' "$bios"
done
