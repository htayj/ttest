#!/usr/bin/env bash
set -euo pipefail

package=$1
lock=$2
check_pin=$3
export PATH="$package/bin:$PATH"
bash "$check_pin" "$lock" "$package"
provenance="$package/share/common-term/provenance.json"
deps=$(jq -er .runtime.deps "$provenance")
font="$deps/share/fonts/terminus/ter-u16n.otb"
read -r font_hash _ < <(sha256sum "$font")
jq -e --arg hash "$font_hash" '.runtime.fontSha256 == $hash' "$provenance"
test -d "$(jq -er .nerimuxSource "$provenance")/src"

jq '.nodes[.nodes[.root].inputs["common-term"]].locked.narHash = "wrong"' "$lock" > wrong.lock
if bash "$check_pin" wrong.lock "$package"; then exit 1; fi
cp "$package/bin/common-term" fake-common-term
if bash "$check_pin" "$lock" "$package" ./fake-common-term; then exit 1; fi
if common-term --autolith --help; then exit 1; fi

export HOME="$TMPDIR/home" XDG_CACHE_HOME="$TMPDIR/cache"
mkdir -p "$HOME" "$XDG_CACHE_HOME"
export COMTERM_FONT=/ambient LISPTERM_FONT=/ambient COMTERM_SBCL=/ambient LISPTERM_SBCL=/ambient
export COMTERM_EXTRA=/ambient LISPTERM_EXTRA=/ambient LISPTERM_FONT_EVIDENCE="$TMPDIR/font-evidence"
export MESA_LOADER_DRIVER_OVERRIDE=ambient DRI_PRIME=ambient __EGL_VENDOR_LIBRARY_DIRS=/ambient
export CL_SOURCE_REGISTRY=/ambient ASDF_OUTPUT_TRANSLATIONS=/ambient LD_LIBRARY_PATH=/ambient LD_PRELOAD=''
common-term --help -- --autolith > launcher.stdout 2> launcher.stderr &
pid=$!
trap 'kill "$pid" 2>/dev/null || true; wait "$pid" 2>/dev/null || true' EXIT
observed=0
for ((attempt=0; attempt<500; attempt++)); do
  case "$(readlink "/proc/$pid/exe" || true)" in
    /nix/store/*/bin/sbcl)
      if tr '\0' '\n' < "/proc/$pid/environ" > launcher.env && [ -s launcher.env ]; then
        observed=1
        break
      fi ;;
  esac
  kill -0 "$pid" 2>/dev/null || break
  sleep .01
done
wait "$pid" || { cat launcher.stderr >&2; exit 1; }
trap - EXIT
test "$observed" = 1
test "$(rg -c '^Usage: common-term' launcher.stdout)" = 1
for binding in "COMTERM_FONT=$font" "LISPTERM_FONT=$font" \
    "LISPTERM_XKBCOMMON_LIBRARY=$deps/lib/libxkbcommon.so.0" "LISPTERM_GPU_RUNTIME=$deps" \
    "LISPTERM_FONT_EVIDENCE=$TMPDIR/font-evidence"; do
  rg -Fx -- "$binding" launcher.env
done
if rg '^(COMTERM_(SBCL|EXTRA)|LISPTERM_(SBCL|EXTRA)|MESA_LOADER_DRIVER_OVERRIDE|DRI_PRIME|__EGL_VENDOR_LIBRARY_DIRS|LD_PRELOAD)=' launcher.env; then exit 1; fi
if rg '^(CL_SOURCE_REGISTRY|ASDF_OUTPUT_TRANSLATIONS|LD_LIBRARY_PATH)=.*(/ambient)' launcher.env; then exit 1; fi
