#!/usr/bin/env bash
set -euo pipefail
fixture=$(cd -- "$(dirname -- "$0")" && pwd -P)
root=$(cd -- "$fixture/../../.." && pwd -P)
[[ $# -ge 6 && $1 == /* && $2 =~ ^[a-z0-9-]+$ ]] || {
  echo 'usage: run.sh ABSOLUTE-NEW-SCRATCH LABEL ADAPTER SUBJECT PROFILE SLUG...' >&2
  exit 64
}
mkdir -- "$1"
scratch=$(cd -- "$1" && pwd -P)
shift
label=$1 adapter=$2 subject=$3 profile=$4
shift 4
export XDG_CACHE_HOME="$scratch/cache" TMPDIR="$scratch"
python3 -I "$root/scripts/e2e-dispatch.py" --check
export TTEST_CORE=
unset DISPLAY WAYLAND_DISPLAY
mkdir -- "$scratch/catalog"
cp -a -- "$root/standards" "$root/subjects" "$scratch/catalog/"
ln -s -- "$root/goldens" "$scratch/catalog/goldens"
cat "$fixture/cursor.lisp" >> "$scratch/catalog/standards/dec-vt100/behaviours/cursor.lisp"
if [[ -n ${TTEST_GLYPH_DIAGNOSTIC_FAULT:-} ]]; then
  mkdir -- "$scratch/implementation" "$scratch/implementation/bin"
  cp -a -- "$root/src" "$root/scripts" "$root/ttest.asd" "$root/flake.lock" "$scratch/implementation/"
  ln -s -- "$root/third_party" "$scratch/implementation/third_party"
  cp -- "$fixture/faults.lisp" "$scratch/implementation/"
  case $TTEST_GLYPH_DIAGNOSTIC_FAULT in
    force-box)
      sed -i 's/\*forceBoxChars: false/*forceBoxChars: true/' "$scratch/implementation/src/e2e/adapters/xterm.lisp"
      export TTEST_GLYPH_DIAGNOSTIC_VARIANT=$TTEST_GLYPH_DIAGNOSTIC_FAULT
      unset TTEST_GLYPH_DIAGNOSTIC_FAULT ;;
    terminus)
      : "${TTEST_GLYPH_TERMINUS_DIR:?set the absolute Terminus font directory}"
      [[ $TTEST_GLYPH_TERMINUS_DIR == /* && -d $TTEST_GLYPH_TERMINUS_DIR ]]
      [[ $TTEST_GLYPH_TERMINUS_DIR =~ ^/[a-zA-Z0-9/_.-]+$ ]]
      sed -i 's/\*faceName: DejaVu Sans Mono/*faceName: Terminus/' "$scratch/implementation/src/e2e/adapters/xterm.lisp"
      sed "s|</fontconfig>|<dir>$TTEST_GLYPH_TERMINUS_DIR</dir></fontconfig>|" \
        "$TTEST_E2E_GLYPH_FONTCONFIG" > "$scratch/terminus-fontconfig.conf"
      export TTEST_E2E_GLYPH_FONTCONFIG="$scratch/terminus-fontconfig.conf"
      export TTEST_GLYPH_DIAGNOSTIC_VARIANT=$TTEST_GLYPH_DIAGNOSTIC_FAULT
      unset TTEST_GLYPH_DIAGNOSTIC_FAULT ;;
  esac
  python3 -I - "$root/bin/ttest" "$scratch/implementation/bin/ttest" <<'PY'
from pathlib import Path
import sys

source, target = map(Path, sys.argv[1:])
code = '''(let ((root (uiop:pathname-parent-directory-pathname
             (uiop:pathname-directory-pathname *load-truename*))))
  (setf (symbol-value (find-symbol "*CORE-SOURCE-ROOT*" "TTEST")) root)
  (when (uiop:getenv "TTEST_GLYPH_DIAGNOSTIC_VARIANT")
    (asdf:load-system "ttest/e2e")
    (load (merge-pathnames "src/e2e/adapters/xterm.lisp" root)))
  (let ((fault (uiop:getenv "TTEST_GLYPH_DIAGNOSTIC_FAULT")))
    (when (and fault (equal "run" (second sb-ext:*posix-argv*)))
      (load (merge-pathnames "faults.lisp" root))
      (uiop:symbol-call '#:ttest '#:install-glyph-diagnostic-fault (intern (string-upcase fault) :keyword)))))

'''
marker = '(sb-ext:exit :code'
text = source.read_text()
if text.count(marker) != 1:
    raise SystemExit('expected exactly one ttest entry point')
target.write_text(text.replace(marker, code + marker))
target.chmod(0o700)
PY
  root="$scratch/implementation"
fi
cd -- "$root"
args=()
for slug in "$@"; do args+=(--case "dec-vt100/cursor/glyph-diagnostics#$slug"); done
until awk '$1=="full" { exit !(substr($2,7)+0 <= 5) }' /proc/pressure/memory &&
      awk '$1=="MemAvailable:" { exit !($2 >= 4194304) }' /proc/meminfo; do sleep 5; done
exec bin/ttest e2e --catalog-root "$scratch/catalog/" --terminal "$adapter" --subject "$subject" \
  --standard dec-vt100 --include-draft "${args[@]}" --render-profile "$profile" \
  --repeat-captures 2 --display-base "$TTEST_E2E_DISPLAY_MIN" --work-dir "$scratch/work" --out "$scratch/$label.lisp"
