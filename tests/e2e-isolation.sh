#!/usr/bin/env bash
set -euo pipefail
root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
fixture= out=
while (( $# )); do
    case $1 in
        --fixture) fixture=$2; shift 2 ;;
        --out) out=$2; shift 2 ;;
        --group) shift 2 ;;
        *) exit 64 ;;
    esac
done
[[ $fixture == case-isolation && $out == /* && ! -e $out ]] || exit 64
: "${XDG_CACHE_HOME:?task-specific cache required}"
mkdir -p "$out/catalog/standards/isolation/behaviours" "$out/catalog/standards/wcwidth-spec" "$out/catalog/subjects"
cp "$root/standards/wcwidth-spec/samples.lisp" "$out/catalog/standards/wcwidth-spec/"
printf '%q ' "$0" --fixture "$fixture" --out "$out" > "$out/command.txt"
printf '\n' >> "$out/command.txt"
cat > "$out/catalog/standards/index.lisp" <<'LISP'
(standard :id :isolation :kind :spec :status :draft :name "Case isolation fixture")
LISP
cat > "$out/catalog/standards/sources.lisp" <<'LISP'
(source :id :fixture :title "Local process-isolation fixture" :url "https://example.invalid/fixture"
 :edition "1" :retrieved "2026-11-16")
LISP
for terminal in xterm urxvt; do
    cat > "$out/catalog/subjects/$terminal.lisp" <<LISP
(subject :id :$terminal :program "$terminal" :version "fixture" :declared-claims (:isolation)
 :config (:backend :tty :e2e-adapter :$terminal)
 :plain-title "Isolated terminal fixture" :explain "A disposable terminal for the isolation test.")
LISP
done
cat > "$out/catalog/standards/isolation/behaviours/cases.lisp" <<'LISP'
(behaviour :id isolation/tabs/mutate :origin :isolation :status :draft
 :title "Clear tab stops" :description "Clear all tab stops and verify the next tab reaches the right edge."
 :plain-title "Removing tab stops" :explain "The first window removes every tab stop."
 :you-should-see "The words TAB STOPS CLEARED on the second row, with the cursor at the right edge of the first row."
 :sequences ((:csi "3" #\g :name "TBC")) :sources ((:doc :fixture))
 :exemplar (:system :xterm :caveat "Synthetic isolation fixture, not a standards exemplar.")
 :area :cursor :observability (:cursor) :encoding-axis :any :detection :none
 :tests ((test :slug :mutate :kind :cursor
          :steps ((:send (:csi "3" #\g) (:csi "1;1" #\H) (:c0 :ht)) (:expect-cursor 1 80)
                  (:send (:csi "2;1" #\H) (:text "TAB STOPS CLEARED") (:csi "1;80" #\H)) (:snapshot)))))
(behaviour :id isolation/tabs/fresh :origin :isolation :status :draft
 :title "Fresh tab stops" :description "Verify a fresh process has the default first tab stop."
 :plain-title "Fresh default tab stops" :explain "The second window starts with ordinary tab stops."
 :you-should-see "The words FRESH TAB STOPS on the second row, with the cursor at column nine of the first row."
 :sequences ((:c0 :ht :name "HT")) :sources ((:doc :fixture))
 :assumes (isolation/tabs/mutate)
 :exemplar (:system :xterm :caveat "Synthetic isolation fixture, not a standards exemplar.")
 :area :cursor :observability (:cursor) :encoding-axis :any :detection :none
 :tests ((test :slug :fresh :kind :cursor
          :steps ((:send (:csi "1;1" #\H) (:c0 :ht)) (:expect-cursor 1 9)
                  (:send (:csi "2;1" #\H) (:text "FRESH TAB STOPS") (:csi "1;9" #\H)) (:snapshot)))))
(behaviour :id isolation/width/samples :origin :isolation :status :draft
 :title "Measure sample width" :description "Check cursor advance for narrow and wide samples."
 :plain-title "Single- and double-cell text" :explain "The cursor advances by the width of each sample."
 :you-should-see "The width ruler and sample label, with matching expected and observed advances."
 :sequences ((:csi "?2027" #\l :name "?2027")) :sources ((:doc :fixture))
 :exemplar (:system :xterm :caveat "Synthetic isolation fixture, not a standards exemplar.")
 :area :rendering :observability (:cursor :mode) :encoding-axis :utf-8 :detection :none
 :tests ((test :slug :narrow :kind :cursor :geometry (24 80)
          :steps ((:expect-width :sample :u000021)))
         (test :slug :wide :kind :cursor :geometry (24 80)
          :steps ((:expect-width :sample :u00ff05)))
         (test :slug :demo :kind :cursor :geometry (24 80)
          :steps ((:expect-width :sample :u00ff05) (:snapshot)))))
LISP
fresh=isolation/tabs/fresh#fresh
mutate=isolation/tabs/mutate#mutate
mixed=(--case "$fresh" --case isolation/width/samples#wide --case "$mutate"
       --case isolation/width/samples#narrow --case "$fresh")
partial=0
for terminal in xterm urxvt; do
    code=0
    selection=(--case "$fresh")
    [[ $terminal != xterm ]] || selection=("${mixed[@]}")
    "$root/bin/ttest" e2e --terminal "$terminal" --standard isolation --include-draft \
        "${selection[@]}" --catalog-root "$out/catalog" --repeat-captures 2 --work-dir "$out/$terminal-work" \
        --out "$out/$terminal.lisp" > "$out/$terminal.log" 2>&1 || code=$?
    [[ $code == 0 || $code == 69 ]] || { cat "$out/$terminal.log"; exit "$code"; }
    printf '%d\n' "$code" > "$out/$terminal-work/cli-exit"
    [[ $code == 0 ]] || partial=1
done
cat > "$out/check.lisp" <<'LISP'
(require :asdf)
(asdf:load-asd (merge-pathnames "ttest.asd" (uiop:ensure-directory-pathname (uiop:getenv "TTEST_ISOLATION_ROOT"))))
(asdf:load-system :ttest/e2e)
(in-package :ttest)
(let ((root (uiop:ensure-directory-pathname (uiop:getenv "TTEST_ISOLATION_OUT"))))
  (dolist (terminal '("xterm" "urxvt"))
    (let* ((work (merge-pathnames (format nil "~A-work/" terminal) root))
           (receipts (e2e-read-object (merge-pathnames "receipts.lisp" work)))
           (cases (append '("isolation/tabs/mutate#mutate" "isolation/tabs/fresh#fresh")
                          (when (equal terminal "xterm")
                            '("isolation/width/samples#wide" "isolation/width/samples#narrow"))))
           (count (* 2 (length cases))))
      (assert (equal (append cases cases) (mapcar (lambda (r) (getf r :case)) receipts)))
      (assert (= count (length (remove-duplicates receipts :test #'equal :key (lambda (r) (getf r :instance))))))
      (assert (equal (loop for replay from 1 to 2 append (make-list (length cases) :initial-element replay))
                     (mapcar (lambda (r) (getf r :replay)) receipts)))
      (let ((admitted (every (lambda (receipt) (getf receipt :admitted)) receipts)))
        (assert (= (if admitted 0 69) (e2e-read-object (merge-pathnames "cli-exit" work))))
        (dolist (suffix '(".lisp" ".lisp.repeat.lisp"))
          (let ((path (merge-pathnames (concatenate 'string terminal suffix) root)))
            (if admitted
                (assert (equal cases (mapcar #'result-test-id (run-results (read-run path)))))
                (assert (not (or (probe-file path) (probe-file (sibling-pathname path ".complete.lisp")))))))))
      (dolist (receipt receipts)
        (assert (eq :verified (getf receipt :cleanup)))
        (assert (eq :pass (getf receipt :outcome)))
        (read-run (getf receipt :file)))
      (dolist (replay '(1 2))
        (let* ((plan (e2e-read-object (merge-pathnames (format nil "instances/~D/2/plan.lisp" replay) work)))
               (prerequisite (first (getf plan :prerequisites))))
          (assert (= 1 (length (getf plan :prerequisites))))
          (assert (= replay (getf prerequisite :replay)))
          (assert (equal (getf prerequisite :case) "isolation/tabs/mutate#mutate")))))))
LISP
export TTEST_ISOLATION_ROOT=$root TTEST_ISOLATION_OUT=$out
sbcl --non-interactive --load "$out/check.lisp" > "$out/verification.log" 2>&1
"$root/bin/ttest" e2e --terminal xterm --standard isolation --include-draft \
    "${mixed[@]}" --catalog-root "$out/catalog" --work-dir "$out/killed-work" --out "$out/killed.lisp" \
    > "$out/killed.log" 2>&1 &
job=$!
python3 -I - "$out/killed-work/instances/1/1/terminal.pid" "$job" <<'PY'
import os, signal, sys, time
path, job = sys.argv[1], int(sys.argv[2])
end = time.monotonic() + 40
while time.monotonic() < end:
    try:
        with open(path) as stream:
            pid = int(stream.read().strip())
        os.kill(pid, signal.SIGKILL)
        break
    except (FileNotFoundError, ValueError):
        time.sleep(.005)
else:
    os.kill(job, signal.SIGTERM)
    raise SystemExit('first terminal PID was not recorded')
PY
code=0
wait "$job" || code=$?
[[ $code != 0 && ! -e $out/killed.lisp && ! -e $out/killed.lisp.complete.lisp ]]
[[ ! -e $out/killed-work/instances/1/2/plan.lisp && -s $out/killed.lisp.error.txt ]]
[[ -s $out/killed-work/failure.lisp && -s $out/killed-work/instances/1/1/cleanup.lisp ]]
cp -R "$out/catalog" "$out/edited-catalog"
"$root/bin/ttest" e2e --terminal xterm --standard isolation --include-draft \
    "${mixed[@]}" --catalog-root "$out/edited-catalog" --work-dir "$out/edited-work" --out "$out/edited.lisp" \
    > "$out/edited.log" 2>&1 &
job=$!
python3 -I - "$out/edited-work/instances/1/1/plan.lisp" "$out/edited-catalog/standards/sources.lisp" "$job" <<'PY'
import os, signal, sys, time
plan, catalog, job = sys.argv[1], sys.argv[2], int(sys.argv[3])
end = time.monotonic() + 40
while time.monotonic() < end:
    if os.path.exists(plan):
        with open(catalog, 'a') as stream:
            stream.write('\n')
        break
    time.sleep(.005)
else:
    os.kill(job, signal.SIGTERM)
    raise SystemExit('first plan was not written')
PY
code=0
wait "$job" || code=$?
[[ $code != 0 && ! -e $out/edited.lisp && ! -e $out/edited.lisp.complete.lisp ]]
[[ ! -e $out/edited-work/instances/1/2/plan.lisp && -s $out/edited.lisp.error.txt ]]
refused=$out/edited-work/instances/1/1
[[ -s $out/edited-work/failure.lisp && ! -e $refused/shard.lisp && ! -e $out/edited-work/receipts.lisp ]]
[[ $(<"$refused/cleanup.lisp") == *":cleanup :verified"* ]]
[[ $(<"$refused/child-timing.lisp") == *":stage :catalog-loaded"*":stage :failure"*"Selected-case plan does not match catalog"* ]]
cat "$out"/xterm.log "$out"/urxvt.log "$out"/killed.log "$out"/edited.log > "$out/control.log"
printf '()\n' > "$out/media-manifest.lisp"
if (( partial )); then
    printf '(:fixture :case-isolation :status :partial :isolation :passed :replays 2 :killed-child :aborted :publication :blocked :reason "Adapter admission is incomplete")\n' > "$out/result.lisp"
    exit 69
fi
printf '(:fixture :case-isolation :status :passed :replays 2 :killed-child :aborted)\n' > "$out/result.lisp"
