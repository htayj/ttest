#!/usr/bin/env bash
set -euo pipefail
root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
out=$1
[[ $out == /* && ! -e $out ]] || exit 64
mkdir -p "$out"
printf '<fontconfig><dir>/nonexistent-ttest-fonts</dir></fontconfig>\n' > "$out/hostile.conf"
for caller in absent hostile; do
    status=0
    if [[ $caller == absent ]]; then
        unset FONTCONFIG_FILE FONTCONFIG_PATH
    else
        export FONTCONFIG_FILE="$out/hostile.conf" FONTCONFIG_PATH="$out"
    fi
    bash "$root/tests/e2e-wayland.sh" --fixture adapter-admission --out "$out/$caller" > "$out/$caller.log" 2>&1 || status=$?
    [[ $status == 69 ]] || exit 1
    export TTEST_FONT_RECEIPT="$out/$caller/calibration/result.lisp"
    sbcl --noinform --non-interactive --eval '(require :asdf)' --eval '
      (let* ((*read-eval* nil)
             (record (with-open-file (stream (uiop:getenv "TTEST_FONT_RECEIPT")) (read stream)))
             (adapter (first (getf record :adapters))))
        (assert (eq :partial (getf record :status)))
        (assert (eq :foot (getf adapter :adapter)))
        (assert (getf adapter :equal-semantic))
        (assert (getf adapter :different-raw))
        (assert (getf adapter :equal-pixels))
        (assert (= 2 (length (getf adapter :instances))))
        (dolist (instance (getf adapter :instances))
          (assert (= 4 (length (getf (getf instance :environment) :font-files))))))'
done
printf 'Owned foot font observation passed with absent and hostile caller fontconfig\n'
