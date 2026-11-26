#!/usr/bin/env bash
set -euo pipefail

package=$1
lock=$2
check_pin=$3
artefact=$4
cd "$(mktemp -d)"
export PATH="$package/bin:$PATH"
bash "$check_pin" "$lock" "$package"
provenance="$package/share/common-term/provenance.json"
deps=$(jq -er .runtime.deps "$provenance")
jq -e --arg artefact "$artefact" '.runtime.launchArtefact == $artefact' "$provenance"
case "$artefact" in
  core) test -s "$package/lib/common-term/launcher.core" ;;
  fasl) test ! -w "$package/lib/common-term/cache" ;;
  *) exit 1 ;;
esac
font="$deps/share/fonts/terminus/ter-u16n.otb"
read -r font_hash _ < <(sha256sum "$font")
jq -e --arg hash "$font_hash" '.runtime.fontSha256 == $hash' "$provenance"
test -d "$(jq -er .nerimuxSource "$provenance")/src"

jq '.nodes[.nodes[.root].inputs["common-term"]].locked.narHash = "wrong"' "$lock" > wrong.lock
if bash "$check_pin" wrong.lock "$package"; then exit 1; fi
cp "$package/bin/common-term" fake-common-term
if bash "$check_pin" "$lock" "$package" ./fake-common-term; then exit 1; fi
status=0
common-term --autolith --help 2> refusal.stderr || status=$?
test "$status" = 2
rg -Fx -- 'common-term: --autolith is not supported by this wrapper' refusal.stderr

export HOME="$TMPDIR/home" XDG_CACHE_HOME="$TMPDIR/cache"
mkdir -p "$HOME" "$XDG_CACHE_HOME"
export COMTERM_FONT=/ambient LISPTERM_FONT=/ambient COMTERM_SBCL=/ambient LISPTERM_SBCL=/ambient
export COMTERM_EXTRA=/ambient LISPTERM_EXTRA=/ambient LISPTERM_FONT_EVIDENCE="$TMPDIR/font-evidence"
export MESA_LOADER_DRIVER_OVERRIDE=ambient DRI_PRIME=ambient __EGL_VENDOR_LIBRARY_DIRS=/ambient
export CL_SOURCE_REGISTRY=/ambient ASDF_OUTPUT_TRANSLATIONS=/ambient LD_LIBRARY_PATH=/ambient LD_PRELOAD=''
python3 -I - <<'PYTHON'
import fcntl
import os
from pathlib import Path
import subprocess
import time

reader, writer = os.pipe()
with os.fdopen(reader, 'rb') as stdout, os.fdopen(writer, 'wb', buffering=0) as hold:
    padding = fcntl.fcntl(writer, fcntl.F_GETPIPE_SZ)
    assert hold.write(b'\n' * padding) == padding
    with subprocess.Popen(['common-term', '--help', '--', '--autolith'], stdout=hold) as process:
        hold.close()
        try:
            proc = Path(f'/proc/{process.pid}')
            deadline = time.monotonic() + 5
            while time.monotonic() < deadline and process.poll() is None:
                try:
                    if (proc / 'exe').readlink().match('/nix/store/*/bin/sbcl'):
                        environment = (proc / 'environ').read_bytes()
                        if environment:
                            Path('launcher.argv').write_bytes((proc / 'cmdline').read_bytes().replace(b'\0', b'\n'))
                            Path('launcher.env').write_bytes(environment.replace(b'\0', b'\n'))
                            break
                except FileNotFoundError:
                    pass
                time.sleep(.01)
            else:
                raise RuntimeError('launcher did not exec into SBCL')
            Path('launcher.stdout').write_bytes(stdout.read()[padding:])
            assert process.wait(timeout=5) == 0
        finally:
            if process.poll() is None:
                process.kill()
PYTHON
test "$(rg -c '^Usage: common-term' launcher.stdout)" = 1
for binding in "COMTERM_FONT=$font" "LISPTERM_FONT=$font" \
    "LISPTERM_XKBCOMMON_LIBRARY=$deps/lib/libxkbcommon.so.0" "LISPTERM_GPU_RUNTIME=$deps" \
    "LISPTERM_FONT_EVIDENCE=$TMPDIR/font-evidence"; do
  rg -Fx -- "$binding" launcher.env
done
if rg '^(COMTERM_(SBCL|EXTRA)|LISPTERM_(SBCL|EXTRA)|MESA_LOADER_DRIVER_OVERRIDE|DRI_PRIME|__EGL_VENDOR_LIBRARY_DIRS|LD_PRELOAD)=' launcher.env; then exit 1; fi
if [[ $artefact == fasl ]]; then
  cache="$package/lib/common-term/cache"
  rg -Fx -- "$package/share/common-term/scripts/bootstrap.lisp" launcher.argv
  rg -Fx -- "XDG_CACHE_HOME=$cache" launcher.env
  if (
    cd "$package/share/common-term"
    env -i HOME="$HOME" XDG_CACHE_HOME="$cache" "$deps/bin/sbcl" \
      --no-userinit --no-sysinit --non-interactive --load scripts/bootstrap.lisp \
      --eval '(asdf:load-system "lispterm/launcher" :force t)'
  ) > recompile.stdout 2> recompile.stderr; then
    echo 'common-term: forced recompilation unexpectedly succeeded' >&2
    exit 1
  fi
  if ! rg -F -- "$cache/" recompile.stderr || ! rg -i 'read-only file system|permission denied' recompile.stderr; then
    cat recompile.stdout recompile.stderr >&2
    exit 1
  fi
else
  rg -Fx -- "$package/lib/common-term/launcher.core" launcher.argv
  rg -Fx -- "XDG_CACHE_HOME=$TMPDIR/cache" launcher.env
fi
if rg '^(CL_SOURCE_REGISTRY|ASDF_OUTPUT_TRANSLATIONS|LD_LIBRARY_PATH)=.*(/ambient)' launcher.env; then exit 1; fi
