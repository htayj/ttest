#!/usr/bin/env bash
set -euo pipefail
root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
fixture= out= group=classic
while (( $# )); do
    case $1 in
        --fixture) fixture=$2; shift 2 ;;
        --out) out=$2; shift 2 ;;
        --group) group=$2; shift 2 ;;
        *) exit 64 ;;
    esac
done
case $fixture in
    publication-faults)
        [[ $out == /* && ! -e $out ]] || exit 64
        : "${XDG_CACHE_HOME:?task-specific cache required}"
        : "${TTEST_E2E_DISPLAY_MIN:?assigned display range required}"
        : "${TTEST_E2E_DISPLAY_MAX:?assigned display range required}"
        exec python3 -I "$root/tests/e2e-public-faults.py" --publication-matrix "$root" "$out" ;;
    resource-faults)
        [[ $out == /* && ! -e $out ]] || exit 64
        exec python3 -I "$root/tests/e2e-resource-faults.py" "$root" "$out" classic ;;
    route-smoke) ;;
    geometry-transitions)
        [[ $out == /* && ! -e $out ]] || exit 64
        : "${TTEST_E2E_FONTCONFIG:?pinned font configuration required}"
        : "${XDG_CACHE_HOME:?task-specific cache required}"
        mkdir -p "$out"
        printf '%q ' "$0" --fixture "$fixture" --out "$out" > "$out/command.txt"
        printf '\n' >> "$out/command.txt"
        printf '(:fixture :geometry-transitions :status :partial :reason "Required native matrix has not completed")\n' > "$out/result.lisp"
        export TTEST_G_ROOT=$root TTEST_G_OUT=$out
        python3 -I - "$out" <<'PY'
import pathlib, sys
root = pathlib.Path(sys.argv[1])
for route in ('deccolm', 'decscpp', 'decsnls', 'unsolicited', 'destroyed', 'restore', 'receiver-failure'):
    catalog = root / route / 'catalog'
    (catalog / 'standards/geometry/behaviours').mkdir(parents=True)
    (catalog / 'subjects').mkdir()
    (catalog / 'standards/index.lisp').write_text('(standard :id :geometry :kind :spec :status :draft :name "Native geometry fixture")\n')
    (catalog / 'standards/sources.lisp').write_text('(source :id :fixture :title "Local native geometry fixture" :url "https://example.invalid/fixture" :edition "1" :retrieved "2026-11-16")\n')
    (catalog / 'subjects/xterm.lisp').write_text('(subject :id :xterm :program "xterm" :version "fixture" :declared-claims (:geometry) :config (:backend :tty :e2e-adapter :xterm) :plain-title "Disposable xterm" :explain "A fresh window for native geometry checks.")\n')
    expand, restore, edge = {
        'deccolm': ('(:csi "?3" #\\h)', '(:csi "?3" #\\l)', '24 132'),
        'decscpp': ('(:csi "132$" #\\|)', '(:csi "80$" #\\|)', '24 132'),
        'decsnls': ('(:csi "30*" #\\|)', '(:csi "24*" #\\|)', '30 80'),
    }.get(route, ('(:csi "?3" #\\h)', '(:csi "?3" #\\l)', '24 132'))
    steps = f'''(:send {expand} (:csi "999;999" #\\H)) (:expect-cursor {edge})
        (:send (:csi "2;1" #\\H) (:text "EXPANDED {route}")) (:snapshot :name "expanded")'''
    if route in ('deccolm', 'decscpp', 'decsnls'):
        steps += f'''(:send {restore} (:csi "999;999" #\\H)) (:expect-cursor 24 80)
        (:send {expand} {restore} (:csi "999;999" #\\H)) (:expect-cursor 24 80)
        (:send (:csi "2;1" #\\H) (:text "RESTORED {route}")) (:snapshot :name "restored")'''
    text = f'''(behaviour :id geometry/native/transition :origin :geometry :status :draft
 :title "Native {route} transitions" :description "Observe requested changes and startup restoration."
 :plain-title "Changing the window size" :explain "The window grows and shows its transition name on the second row."
 :you-should-see "EXPANDED {route} in the enlarged window, then RESTORED {route} at the ordinary size on successful routes. Fault routes deliberately stop at the expanded window."
 :sequences ({expand}) :sources ((:doc :fixture))
 :exemplar (:system :xterm :caveat "Local harness fixture, not a standards exemplar.")
 :area :geometry :observability (:cursor) :encoding-axis :any :detection :none
 :tests ((test :slug :transition :kind :cursor :steps ({steps}))))
'''
    if route in ('unsolicited', 'destroyed', 'restore'):
        text += '''(behaviour :id geometry/native/next :origin :geometry :status :draft
 :title "Must not run after abort" :description "A scheduler guard."
 :plain-title "Unreachable second window" :explain "No second window should start after the fault."
 :you-should-see "Nothing: the failed first window stops the generation."
 :assumes (geometry/native/transition) :sequences ((:csi "1;1" #\\H)) :sources ((:doc :fixture))
 :exemplar (:system :xterm :caveat "Local harness fixture.") :area :geometry :observability (:cursor)
 :encoding-axis :any :detection :none :tests ((test :slug :next :kind :cursor :steps ((:expect-cursor 1 1) (:snapshot)))))
'''
    (catalog / 'standards/geometry/behaviours/cases.lisp').write_text(text)
PY
        cat > "$out/cli.lisp" <<'LISP'
(require :asdf)
(asdf:load-asd (merge-pathnames "ttest.asd" (uiop:ensure-directory-pathname (uiop:getenv "TTEST_G_ROOT"))))
(asdf:load-system :ttest/e2e)
(in-package :ttest)
(defmethod e2e-action :around ((adapter (eql :xterm)) context action)
  (let ((route (uiop:getenv "TTEST_G_ROUTE")))
    (when (and (e2e-context-value context :admitted)
               (eq :finish-case (getf action :kind))
               (not (e2e-context-value context :geometry-fixture-fired)))
      (setf (e2e-context-value context :geometry-fixture-fired) t)
      (let ((work (e2e-context-value context :work-directory)))
        (assert (e2e-context-value context :xgeometry-process))
        (let ((old (e2e-context-value context :display-width 1920)))
          (unwind-protect
               (progn
                 (setf (e2e-context-value context :display-width) 1280)
                 (assert (handler-case (progn (e2e-check-display-fit context 24 132) nil)
                           (protocol-error () t)))
                 (write-data-forms '((:display-width 1280 :requested (24 132) :rejected t))
                                   (merge-pathnames "fit-rejection.lisp" work)))
            (setf (e2e-context-value context :display-width) old)))
        (when (member route '("unsolicited" "destroyed" "restore") :test #'equal)
          (assert (equal '(24 132) (e2e-context-value context :geometry)))
          (write-data-forms (list (list :route route :admitted t :before '(24 132) :requested-restore '(24 80)))
                            (merge-pathnames "fault.lisp" work))
          (write-data-forms (list (reverse (e2e-context-value context :xgeometry-records)))
                            (merge-pathnames "fault-events.lisp" work))
          (let ((id (getf (e2e-context-value context :window) :id)))
            (cond
              ((equal route "unsolicited")
               (let ((rect (e2e-context-value context :text-rectangle)))
                 (e2e-x11-command (list "xdotool" "windowsize" id
                                       (princ-to-string (* 81 (getf rect :cell-width)))
                                       (princ-to-string (* 24 (getf rect :cell-height))))))
               (unwind-protect (e2e-xgeometry-boundary context nil)
                 (write-data-forms (list (reverse (e2e-context-value context :xgeometry-records)))
                                   (merge-pathnames "fault-events.lisp" work))))
              ((equal route "destroyed")
               (e2e-x11-command (list "xdotool" "windowkill" id)))
              (t
               (let ((original (symbol-function 'e2e-x11-resize)))
                 (unwind-protect
                      (progn
                        (setf (symbol-function 'e2e-x11-resize)
                              (lambda (owned rows cols)
                                (assert (eq owned context))
                                (assert (equal (list rows cols) '(24 80)))
                                (write-data-forms '((:restoration-entered t :requested (24 80) :fault :destroy-window))
                                                  (merge-pathnames "restore-attempt.lisp" work))
                                (e2e-x11-command (list "xdotool" "windowkill" id))
                                (funcall original owned rows cols)))
                        (return-from e2e-action (call-next-method)))
                   (setf (symbol-function 'e2e-x11-resize) original)))))))))
    (call-next-method)))
(when (equal "receiver-failure" (uiop:getenv "TTEST_G_ROUTE"))
  (let ((resize (symbol-function 'e2e-x11-resize)))
    (setf (symbol-function 'e2e-x11-resize)
          (lambda (context rows cols)
            (when (and (e2e-context-value context :xinput-owner) (= cols 80))
              (control-fail "Injected receiver calibration failure after first resize"))
            (funcall resize context rows cols)))))
(let ((original (symbol-function 'call-with-e2e-display)))
  (setf (symbol-function 'call-with-e2e-display)
        (lambda (context command &rest options)
          (assert (equal (third command) (namestring (merge-pathnames "bin/ttest" (system-root)))))
          (apply original context
                 (append (subseq command 0 2)
                         (list "sbcl" "--script" (namestring (merge-pathnames "cli.lisp"
                                                    (uiop:ensure-directory-pathname (uiop:getenv "TTEST_G_OUT")))))
                         (nthcdr 3 command))
                 options))))
(uiop:quit (script-main (rest sb-ext:*posix-argv*)))
LISP
        partial=0
        for route in deccolm decscpp decsnls unsolicited destroyed restore receiver-failure; do
            code=0
            TTEST_G_ROUTE=$route sbcl --script "$out/cli.lisp" e2e --terminal xterm --standard geometry --include-draft \
                --catalog-root "$out/$route/catalog" --repeat-captures 2 --work-dir "$out/$route/work" \
                --out "$out/$route/public.lisp" > "$out/$route/control.log" 2>&1 || code=$?
            printf '%s\t%s\n' "$route" "$code" >> "$out/status.tsv"
            case $route in
                deccolm|decscpp|decsnls) [[ $code == 0 ]] || partial=1 ;;
                *) [[ $code != 0 ]] || partial=1 ;;
            esac
        done
        cat > "$out/check.lisp" <<'LISP'
(require :asdf)
(asdf:load-asd (merge-pathnames "ttest.asd" (uiop:ensure-directory-pathname (uiop:getenv "TTEST_G_ROOT"))))
(asdf:load-system :ttest/e2e)
(in-package :ttest)
(defun receiver-trace (work)
  (loop for record in (e2e-read-object (merge-pathnames "receiver/geometry-events.lisp" work))
        for type = (getf record :type)
        collect (append (list type (getf record :boundary) (getf record :sequence))
                        (when (eq type :configure)
                          (assert (not (getf record :synthetic)))
                          (list (getf record :width) (getf record :height))))))
(let ((root (uiop:ensure-directory-pathname (uiop:getenv "TTEST_G_OUT"))))
  (let* ((base (merge-pathnames "receiver-failure/" root))
         (work (merge-pathnames "work/instances/1/1/" base)))
    (assert (search "Injected receiver calibration failure after first resize"
                    (uiop:read-file-string (merge-pathnames "work/failure.lisp" base))))
    (assert (not (probe-file (merge-pathnames "public.lisp" base))))
    (assert (eq :verified (getf (e2e-read-object (merge-pathnames "cleanup.lisp" work)) :cleanup)))
    (assert (equal '((:fence 0 0) (:fence 1 0) (:configure 1 1 810 456) (:fence 0 1) (:fence 0 1))
                   (receiver-trace work))))
  (dolist (route '("deccolm" "decscpp" "decsnls"))
    (let* ((base (merge-pathnames (format nil "~A/" route) root))
           (receipts (e2e-read-object (merge-pathnames "work/receipts.lisp" base))))
      (assert (= 2 (length receipts)))
      (assert (getf (run-e2e (read-run (merge-pathnames "public.lisp" base))) :admitted))
      (dolist (receipt receipts)
        (assert (getf receipt :admitted))
        (assert (eq :verified (getf receipt :cleanup)))
        (assert (eq :pass (getf receipt :outcome))))
      (dolist (replay '(1 2))
        (let* ((work (merge-pathnames (format nil "work/instances/~D/1/" replay) base))
               (records (e2e-read-object (merge-pathnames "geometry-events.lisp" work)))
               (all-events (remove-if-not (lambda (r) (eq :configure (getf r :type))) records))
               (events (nthcdr 2 all-events))
               (heights (string= route "decsnls"))
               (sizes (mapcar (lambda (r) (getf r (if heights :height :width))) events)))
          (assert (equal (if (= replay 1)
                             '((:fence 0 0) (:fence 1 0) (:configure 1 1 810 456)
                               (:fence 0 1) (:fence 2 1) (:configure 2 2 800 456) (:fence 0 2) (:fence 0 2))
                             '((:fence 0 0) (:fence 0 0)))
                         (receiver-trace work)))
          (let ((proof (getf (getf (getf (e2e-read-object (merge-pathnames "admission.lisp" work)) :admission) :calibration)
                             :display-proof))
                (record (merge-pathnames "work/display-admission/base.lisp" base)))
            (assert (equal (getf proof :base-sha256) (media-sha256 record)))
            (assert (eq (= replay 1) (eql 0 (getf proof :receiver-log-start))))
            (assert (equal '(810 800) (mapcar (lambda (event) (getf (rest event) :width))
                                              (getf (getf (e2e-read-object record) :proofs) :resize)))))
          (assert (getf (e2e-read-object (merge-pathnames "fit-rejection.lisp" work)) :rejected))
          (let* ((shard (read-unpublished-run (merge-pathnames "shard.lisp" work)))
                 (captures (mapcar (lambda (item) (getf item :capture))
                                   (result-evidence (first (run-results shard))))))
            (assert (equal '(3 6) (mapcar (lambda (item) (getf item :geometry-epoch)) captures)))
            (assert (equal (list (if heights '(0 0 800 570) '(0 0 1320 456)) '(0 0 800 456))
                           (mapcar (lambda (item) (getf item :crop)) captures))))
          (assert (= 6 (length all-events)))
          (assert (equal '(1000 800) (mapcar (lambda (r) (getf r :width)) (subseq all-events 0 2))))
          (assert (equal '(570 456) (mapcar (lambda (r) (getf r :height)) (subseq all-events 0 2))))
          (assert (= 4 (length events)))
          (assert (equal sizes (if heights '(570 456 570 456) '(1320 800 1320 800))))
          (assert (every (lambda (r) (and (plusp (getf r :boundary)) (not (getf r :synthetic)))) events))
          (assert (= (getf (third events) :boundary) (getf (fourth events) :boundary)))
          (dolist (event events)
            (assert (find-if (lambda (r) (and (eq :fence (getf r :type))
                                             (= (getf r :boundary) (getf event :boundary))
                                             (< (getf r :ns) (getf event :ns)))) records))
            (assert (find-if (lambda (r) (and (eq :fence (getf r :type))
                                             (= 0 (getf r :boundary))
                                             (>= (getf r :sequence) (getf event :sequence))
                                             (>= (getf r :ns) (getf event :ns)))) records)))))))
  (dolist (route '("unsolicited" "destroyed" "restore"))
    (let* ((base (merge-pathnames (format nil "~A/" route) root))
           (work (merge-pathnames "work/instances/1/1/" base)))
      (assert (getf (e2e-read-object (merge-pathnames "fault.lisp" work)) :admitted))
      (assert (probe-file (merge-pathnames "work/failure.lisp" base)))
      (assert (eq :verified (getf (e2e-read-object (merge-pathnames "cleanup.lisp" work)) :cleanup)))
      (assert (not (probe-file (merge-pathnames "public.lisp" base))))
      (assert (not (probe-file (merge-pathnames "public.lisp.complete.lisp" base))))
      (assert (not (probe-file (merge-pathnames "work/aggregate.lisp" base))))
      (assert (not (probe-file (merge-pathnames "work/instances/1/2/plan.lisp" base))))
      (assert (not (probe-file (merge-pathnames "work/instances/2/1/plan.lisp" base))))
      (let* ((records (e2e-read-object (merge-pathnames "fault-events.lisp" work)))
             (events (remove-if-not (lambda (r) (eq :configure (getf r :type))) records)))
        (assert (>= (length events) 3))
        (assert (= 1320 (getf (third events) :width)))
        (assert (plusp (getf (third events) :boundary)))
        (assert (not (getf (third events) :synthetic))))
      (when (string= route "restore")
        (assert (getf (e2e-read-object (merge-pathnames "restore-attempt.lisp" work)) :restoration-entered)))
      (when (string= route "unsolicited")
        (let* ((records (e2e-read-object (merge-pathnames "fault-events.lisp" work)))
               (last (car (last records))))
          (assert (eq :configure (getf last :type)))
          (assert (= 0 (getf last :boundary)))
          (assert (= 810 (getf last :width)))))))
  (format t "~&Native geometry routes verified.~%"))
LISP
        sbcl --script "$out/check.lisp" > "$out/verification.log" 2>&1 || partial=1
        cat "$out"/*/control.log > "$out/control.log"
        python3 -I "$root/tests/e2e-fixture-receipts.py" geometry-write "$out" >> "$out/verification.log" 2>&1 || partial=1
        python3 -I "$root/tests/e2e-fixture-receipts.py" geometry-verify "$out" >> "$out/verification.log" 2>&1 || partial=1
        (( partial == 0 )) || exit 69
        printf '(:fixture :geometry-transitions :status :done :routes (:deccolm :decscpp :decsnls) :replays 2 :native :xsync-fenced :fit-1280 :rejected :unsolicited :aborted :destroyed-window :aborted :failed-restoration :aborted :receiver-calibration :aborted)\n' > "$out/result.lisp.tmp"
        mv "$out/result.lisp.tmp" "$out/result.lisp"
        exit 0 ;;
    adapter-admission)
        [[ $out == /* && ! -e $out && $group =~ ^(classic|gpu|xterm|common-term)$ ]] || exit 64
        : "${TTEST_E2E_FONTCONFIG:?pinned font configuration required}"
        : "${XDG_CACHE_HOME:?task-specific cache required}"
        mkdir -p "$out"
        printf '%q ' "$0" --fixture "$fixture" --group "$group" --out "$out" > "$out/command.txt"
        printf '\n' >> "$out/command.txt"
        export TTEST_S_ROOT=$root TTEST_S_OUT=$out TTEST_S_GROUP=$group
        if [[ $group == common-term ]]; then
            cat > "$out/admission.lisp" <<'LISP'
(require :asdf)
(asdf:load-asd (merge-pathnames "ttest.asd" (uiop:ensure-directory-pathname (uiop:getenv "TTEST_S_ROOT"))))
(asdf:load-system :ttest/e2e)
(in-package :ttest)
(let* ((root (uiop:ensure-directory-pathname (uiop:getenv "TTEST_S_OUT")))
       (record (handler-case
                   (let* ((production (e2e-admission-generation :common-term (merge-pathnames "common-term-production/" root)))
                          (instances (getf production :instances)))
                     (list :adapter :common-term :status :admitted :production production
                           :semantic-mutations (mapcar #'e2e-semantic-mutation-checks instances)
                           :fail-closed-checks (mapcar #'e2e-admission-negative-checks instances)))
                 (error (condition)
                   (format t "~&ADMISSION COMMON-TERM INCOMPLETE: ~A~%" condition)
                   (list :adapter :common-term :status :partial :reason (princ-to-string condition))))))
  (when (eq :admitted (getf record :status))
    (format t "~&ADMISSION COMMON-TERM: two production selected-case preflights admitted~%"))
  (write-data-forms (list (list :fixture :adapter-admission :route :production-selected-case
                                :status (if (eq :admitted (getf record :status)) :done :partial) :adapters (list record)))
                    (merge-pathnames "result.lisp" root) :if-exists :error)
  (uiop:quit (if (eq :admitted (getf record :status)) 0 69)))
LISP
        else
            cat > "$out/admission.lisp" <<'LISP'
(require :asdf)
(asdf:load-asd (merge-pathnames "ttest.asd" (uiop:ensure-directory-pathname (uiop:getenv "TTEST_S_ROOT"))))
(asdf:load-system :ttest/e2e)
(uiop:quit
 (ttest::e2e-run-admission-fixture
  (uiop:ensure-directory-pathname (uiop:getenv "TTEST_S_OUT"))
  (cond ((string= "gpu" (uiop:getenv "TTEST_S_GROUP")) '(:kitty :ghostty :wezterm))
        ((string= "xterm" (uiop:getenv "TTEST_S_GROUP")) '(:xterm))
        (t '(:xterm :alacritty :urxvt :st)))))
LISP
        fi
        status=0
        bash "$root/scripts/e2e-display.sh" "$out/display" "${TTEST_E2E_DISPLAY_MIN:-180}" "${TTEST_E2E_DISPLAY_MAX:-189}" "$TTEST_E2E_FONTCONFIG" -- \
            sbcl --script "$TTEST_S_OUT/admission.lisp" > "$out/control.log" 2>&1 || status=$?
        if [[ ! -f $out/result.lisp ]]; then
            printf '(:fixture :adapter-admission :status :partial :reason "Display or calibration payload failed")\n' > "$out/result.lisp"
            status=69
        fi
        exit "$status" ;;
    input-lifetimes)
        [[ $out == /* && ! -e $out ]] || exit 64
        : "${TTEST_E2E_FONTCONFIG:?pinned font configuration required}"
        : "${XDG_CACHE_HOME:?task-specific cache required}"
        mkdir -p "$out"
        printf '%q ' "$0" --fixture "$fixture" --out "$out" > "$out/command.txt"
        printf '\n' >> "$out/command.txt"
        export TTEST_R_ROOT=$root TTEST_R_OUT=$out
        status=0
        bash "$root/scripts/e2e-display.sh" "$out/display" "${TTEST_E2E_DISPLAY_MIN:-160}" "${TTEST_E2E_DISPLAY_MAX:-169}" "$TTEST_E2E_FONTCONFIG" -- \
            sbcl --script "$root/tests/e2e-lifetimes.lisp" > "$out/control.log" 2>&1 || status=69
        if [[ ! -f $out/result.lisp ]]; then
            printf '(:fixture :input-lifetimes :status :partial :reason "Display or payload failed")\n' > "$out/result.lisp"
            status=69
        fi
        python3 -I - "$out" "$root" <<'PY' || exit 69
import json, os, pathlib, signal, socket, stat, subprocess, sys
root = pathlib.Path(sys.argv[1]).resolve()
repo = pathlib.Path(sys.argv[2])
controller_deaths = []
for route, expected in [('success', 0), ('error', 23), ('kill', 137)]:
    work = root / ('cleanup-' + route)
    work.mkdir(mode=0o700)
    foreign = root / ('foreign-' + route)
    foreign.mkdir(mode=0o700)
    (foreign / 'marker').write_text('preserve')
    (work / 'foreign-link').symlink_to(foreign, target_is_directory=True)
    fd = os.open(work, os.O_DIRECTORY)
    live = socket.socket(socket.AF_UNIX)
    try:
        live.bind(f'/proc/self/fd/{fd}/live.sock')
        live.listen(10)
        payload = '''import os, signal, socket, sys
fd = os.open(sys.argv[1], os.O_DIRECTORY)
s = socket.socket(socket.AF_UNIX)
s.bind(f'/proc/self/fd/{fd}/controller.sock')
s.listen(1)
if sys.argv[2] == 'kill': os.kill(os.getpid(), signal.SIGKILL)
os._exit(23 if sys.argv[2] == 'error' else 0)
'''
        result = subprocess.run(['bash', str(repo / 'scripts/e2e-display.sh'), str(work),
                                 os.environ.get('TTEST_E2E_DISPLAY_MIN', '160'),
                                 os.environ.get('TTEST_E2E_DISPLAY_MAX', '169'),
                                 os.environ['TTEST_E2E_FONTCONFIG'], '--', 'python3', '-I', '-c',
                                 payload, str(work), route], stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
        (work / 'probe.log').write_bytes(result.stdout)
        assert result.returncode == expected, (route, result.returncode)
        assert not (work / 'controller.sock').exists(), route
        assert (work / 'live.sock').exists(), route
        probe = socket.socket(socket.AF_UNIX)
        try: probe.connect(f'/proc/self/fd/{fd}/live.sock')
        finally: probe.close()
        assert (work / 'foreign-link').is_symlink()
        assert (foreign / 'marker').read_text() == 'preserve'
        controller_deaths.append({'route': route, 'exit': result.returncode, 'status': 'done',
                                  'inactive_removed': True, 'live_preserved': True, 'symlink_preserved': True})
    finally:
        live.close()
        if (work / 'live.sock').exists(): (work / 'live.sock').unlink()
        os.close(fd)
    (root / 'controller-death.json').write_text(json.dumps(controller_deaths, indent=2))
mounts = [line for line in pathlib.Path('/proc/self/mountinfo').read_text().splitlines()
          if len(line.split()) > 5 and (line.split()[4] == str(root) or line.split()[4].startswith(str(root) + '/'))]
sockets = []
if not mounts:
    for directory, _, files in os.walk(root, followlinks=False):
        for name in files:
            path = pathlib.Path(directory) / name
            if stat.S_ISSOCK(path.lstat().st_mode): sockets.append(str(path))
receipt = {'status': 'done' if not mounts and not sockets else 'partial',
           'scope': 'post-supervisor-job-work-root', 'socket_paths': sockets, 'mounts': mounts}
(root / 'socket-cleanup.json').write_text(json.dumps(receipt, indent=2))
assert receipt['status'] == 'done', receipt
PY
        [[ -f $out/media-manifest.lisp ]] || printf '()\n' > "$out/media-manifest.lisp"
        sbcl --script "$root/tests/e2e-lifetimes.lisp" verify > "$out/verification.log" 2>&1 || exit 69
        exit "$status" ;;
    case-isolation) exec bash "$root/tests/e2e-isolation.sh" --fixture "$fixture" --out "$out" --group "$group" ;;
    descendant|killed-child)
        [[ $out == /* && ! -e $out ]] || exit 64
        : "${TTEST_E2E_FONTCONFIG:?pinned font configuration required}"
        : "${XDG_CACHE_HOME:?task-specific cache required}"
        mkdir -p "$out"
        export TTEST_Q_ROOT=$root TTEST_Q_OUT=$out
        cat > "$out/containment.lisp" <<'LISP'
(require :asdf)
(asdf:load-asd (merge-pathnames "ttest.asd" (uiop:ensure-directory-pathname (uiop:getenv "TTEST_Q_ROOT"))))
(asdf:load-system :ttest/e2e)
(in-package :ttest)
(let* ((root (uiop:ensure-directory-pathname (uiop:getenv "TTEST_Q_OUT")))
       (sibling (uiop:launch-program '("sleep" "120") :output nil :error-output nil))
       (records nil))
  (unwind-protect
       (dolist (adapter '(:xterm :kitty))
         (let* ((work (merge-pathnames (format nil "~(~A~)/" adapter) root))
                (context (make-e2e-context :work-directory work :config-directory (merge-pathnames "config/" work)
                                           :window-class (format nil "TtestKilled~A" adapter)))
                (file (merge-pathnames "child.pid" work))
                (grandchild-file (merge-pathnames "grandchild.pid" work))
                (process nil) (child nil) (grandchild nil) (window nil))
           (e2e-owned-environment context)
           (labels ((read-pid (path)
                      (loop with deadline = (deadline-after 10)
                            for text = (and (probe-file path) (uiop:read-file-string path))
                            when (and text (position #\Newline text))
                              return (e2e-process-identity (parse-integer text :junk-allowed t))
                            do (unless (and (uiop:process-alive-p process) (plusp (seconds-until deadline)))
                                 (error "Terminal child did not start: ~A" adapter))
                               (sleep 0.01))))
             (unwind-protect
                  (progn
                    (let ((spec (e2e-launch-spec
                                 adapter nil context
                                 (list "bash" "-c" "trap '' HUP TERM; printf 'owned terminal child\\n'; echo $BASHPID > \"$1\"; bash -c 'trap \"\" HUP TERM; exec sleep 120' & echo $! > \"$2\"; wait"
                                       "child" (namestring file) (namestring grandchild-file)))))
                      (setf process
                            (e2e-launch-owned-program
                             (append '("env") (loop for (key . value) in (getf spec :env)
                                                    collect (format nil "~A=~A" key value))
                                     (getf spec :argv))
                             :context context :output (merge-pathnames "stdout.log" work)
                             :error-output (merge-pathnames "stderr.log" work))))
                    (setf child (read-pid file) grandchild (read-pid grandchild-file))
                    (assert (e2e-process-live-p child))
                    (assert (e2e-process-live-p grandchild))
                    (setf window (getf (e2e-discover-window adapter context) :id))
                    (sleep 0.25)
                    (e2e-x11-command (list "import" "-window" window (namestring (merge-pathnames "before-kill.png" work))))
                    (e2e-signal-process (e2e-process-identity (e2e-context-value context :pid)) sb-posix:sigkill)
                    (e2e-stop-process process)
                    (assert (not (e2e-process-live-p child)))
                    (assert (not (e2e-process-live-p grandchild)))
                    (assert (not (zerop (nth-value 2 (uiop:run-program (list "xwininfo" "-id" window)
                                                       :output nil :error-output nil :ignore-error-status t)))))
                    (assert (uiop:process-alive-p sibling))
                    (push (list :adapter adapter :status :done :terminal-killed t :descendants 0 :windows 0 :sibling-alive t
                                :mounts :absent :input-state (e2e-x11-assert-input-released)) records)
                    (format t "~&KILLED-CHILD ~A PASSED~%" adapter))
               (ignore-errors (e2e-x11-stop context))
               (when process (e2e-stop-process process))
               (when child (e2e-signal-process child sb-posix:sigkill))
               (when grandchild (e2e-signal-process grandchild sb-posix:sigkill))))))
    (e2e-stop-process sibling)
    (with-open-file (stream (merge-pathnames "result.lisp" root) :direction :output :if-exists :supersede)
      (write (list :fixture :killed-child :status (if (= 2 (length records)) :done :partial)
                   :instances (reverse records)) :stream stream))))
LISP
        if ! bash "$root/scripts/e2e-display.sh" "$out/display" "${TTEST_E2E_DISPLAY_MIN:-170}" "${TTEST_E2E_DISPLAY_MAX:-179}" "$TTEST_E2E_FONTCONFIG" -- \
            sbcl --script "$out/containment.lisp" > "$out/control.log" 2>&1; then
            [[ -f $out/result.lisp ]] || printf '(:fixture :killed-child :status :partial :reason "Display or payload failed")\n' > "$out/result.lisp"
            exit 69
        fi
        exit 0 ;;
    *) exit 64 ;;
esac
[[ $out == /* && ! -e $out && $group =~ ^(classic|gpu|xterm)$ ]] || exit 64
: "${TTEST_E2E_FONT_DIR:?directory containing the four pinned DejaVuSansMono faces required}"
: "${XDG_CACHE_HOME:?task-specific cache required}"
mkdir -p "$out"/{fonts,display}
printf '%q ' "$0" --fixture "$fixture" --out "$out" --group "$group" > "$out/command.txt"
printf '\n' >> "$out/command.txt"
for face in DejaVuSansMono.ttf DejaVuSansMono-Bold.ttf DejaVuSansMono-Oblique.ttf DejaVuSansMono-BoldOblique.ttf; do
    cp "$TTEST_E2E_FONT_DIR/$face" "$out/fonts/$face"
done
cat > "$out/fonts.conf" <<EOF
<?xml version="1.0"?><!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd"><fontconfig><dir>$out/fonts</dir><cachedir>$out/font-cache</cachedir><match target="pattern"><edit name="dpi" mode="assign"><double>96</double></edit></match></fontconfig>
EOF
export TTEST_DE_ROOT=$root TTEST_DE_OUT=$out TTEST_DE_FIXTURE=$fixture TTEST_DE_GROUP=$group
cat > "$out/load.lisp" <<'LISP'
(require :asdf)
(asdf:load-asd (merge-pathnames "ttest.asd" (uiop:ensure-directory-pathname (uiop:getenv "TTEST_DE_ROOT"))))
(asdf:load-system :ttest/e2e)
LISP
cat > "$out/child.lisp" <<'LISP'
(in-package :ttest)
(let* ((root (uiop:ensure-directory-pathname (uiop:getenv "TTEST_DE_INSTANCE")))
       (adapter (intern (string-upcase (uiop:getenv "TTEST_DE_TERMINAL")) :keyword))
       (controller (open-control (uiop:getenv "TTEST_DE_SOCKET") (uiop:getenv "TTEST_DE_RUN") '(24 80)))
       (checks nil))
  (unwind-protect
       (with-transport (transport (make-instance 'tty-transport))
         (let ((session (make-instance 'session :transport transport :controller controller)))
           (let* ((size (if (eq adapter :st)
                            (progn (session-send session '(:csi "?6" #\l))
                                   (session-send session '(:csi "" #\r))
                                   (session-send session '(:csi "999;999" #\H))
                                   (probe-size-by-cpr session))
                            (probe-window-size session)))
                  (winsize (transport-dimensions transport)))
             (assert (equal size '(24 80)))
             (assert (equal (list (getf winsize :rows) (getf winsize :cols)) size))
             (push (list :preflight size :winsize winsize :geometry-source
                         (if (eq adapter :st) :cpr-and-winsize :18t)) checks))
           (when (eq adapter :kitty)
             (let ((da (query-first-match session '(:csi "" #\c) '(:csi :private "?" :final #\c))))
               (assert (equal (control-params da) '(62 52 nil)))
               (push (list :da1 (control-params da)) checks)))
           (when (eq adapter :ghostty)
             (let ((probe (session-probe session)))
               (assert (getf probe :decrqcra))
               (assert (getf (getf probe :decrqcra) :calibrated))
               (push (list :checksum (getf probe :decrqcra)) checks)))
           (session-send session '(:csi "2" #\J))
           (session-send session '(:csi "" #\H))
           (session-send session '(:csi "2 " #\q))
           (flet ((input (actions expected)
                    (let ((transaction (session-input-begin session)))
                      (unwind-protect
                           (progn
                             (dolist (action actions)
                               (when (member (getf action :kind) '(:press :mouse))
                                 (setf action (list* :mods (getf action :mods) action)))
                               (let ((ack (session-input-action transaction action)))
                                 (assert (eq :ok (getf ack :status)) () "Input action ~S failed (~S): ~A"
                                         action (getf ack :status) (getf ack :reason))))
                             (let ((observation (session-input-expect transaction expected 3000 100 65536)))
                               (assert (eq :pass (getf observation :outcome)))
                               (push (list :actions actions :outcome :pass :actual (getf observation :actual)) checks)))
                        (assert (eq :pass (getf (session-input-end transaction) :outcome)))))))
             (input '((:kind :press :key :a :event :tap)) '(:bytes 97))
             (input '((:kind :press :key :c :mods (:control) :event :tap)) '(:bytes 3))
             (input '((:kind :press :key :a :event :down) (:kind :press :key :a :event :up)) '(:bytes 97))
             (session-send session '(:csi "?2004" #\h))
             (input '((:kind :paste :text "PASTE-test" :selection :primary))
                    (list :utf8 (format nil "~C[200~~PASTE-test~C[201~~" #\Esc #\Esc)))
             (session-send session '(:csi "?2004" #\l))
             (session-send session '(:csi "?1000;1006" #\h))
             (input '((:kind :mouse :event :click :button :left :at (:cell 2 4)))
                    (list :utf8 (format nil "~C[<0;4;2M~C[<0;4;2m" #\Esc #\Esc)))
             (input '((:kind :mouse :event :click :button :left :at (:pixel 35 28)))
                    (list :utf8 (format nil "~C[<0;4;2M~C[<0;4;2m" #\Esc #\Esc)))
             (session-send session '(:csi "?1000;1006" #\l))
             (if (and (eq adapter :ghostty) (string= (uiop:getenv "TTEST_DE_FIXTURE") "route-smoke"))
                 (multiple-value-bind (replies seen) (session-query session '((:csi "?1004" #\h)))
                   (assert (and seen (<= (length replies) 1)
                                (every (lambda (reply) (match-reply '(:csi :final #\I) reply)) replies)))
                   (push (list :focus-enable (mapcar (lambda (reply) (coerce (control-raw reply) 'list)) replies)) checks))
                 (session-send session '(:csi "?1004" #\h)))
             (input '((:kind :focus :target :sink)) (list :utf8 (format nil "~C[O" #\Esc)))
             (input '((:kind :focus :target :terminal)) (list :utf8 (format nil "~C[I" #\Esc)))
             (session-send session '(:csi "?1004" #\l)))
           (let ((ack (control-request controller :resize '(:rows 30 :cols 100))))
             (assert (eq :ok (getf ack :status)))
             (let ((deadline (deadline-after 5)))
               (loop until (equal (list (getf (transport-dimensions transport) :rows)
                                        (getf (transport-dimensions transport) :cols)) '(30 100))
                     do (assert (plusp (seconds-until deadline))) (sleep 0.01))))
           (assert (eq :ok (getf (control-request controller :resize '(:rows 24 :cols 80)) :status)))
           (let ((deadline (deadline-after 5)))
             (loop until (equal (list (getf (transport-dimensions transport) :rows)
                                      (getf (transport-dimensions transport) :cols)) '(24 80))
                   do (assert (plusp (seconds-until deadline))) (sleep 0.01)))
           (setf (session-geometry-epoch session) (controller-geometry-epoch controller))
           (when (and (eq adapter :xterm) (string= (uiop:getenv "TTEST_DE_FIXTURE") "geometry-transitions"))
             (dolist (entry '(((:csi "?3" #\h) (24 132)) ((:csi "?3" #\l) (24 80))
                              ((:csi "132$" #\|) (24 132)) ((:csi "80$" #\|) (24 80))
                              ((:csi "30*" #\|) (30 80)) ((:csi "24*" #\|) (24 80))))
               (session-send session (first entry))
               (assert (equal (probe-window-size session) (second entry)))
               (push (list :transition (first entry) :geometry (second entry) :epoch (session-geometry-epoch session)) checks))
             (let ((before (session-geometry-epoch session)))
               (session-send session '(:csi "?3" #\h) '(:csi "?3" #\l))
               (assert (equal (probe-window-size session) '(24 80)))
               (assert (>= (session-geometry-epoch session) (+ before 2)))
               (push (list :two-transitions-one-send :pass :epoch (session-geometry-epoch session)) checks)))
           (when (eq adapter :xterm)
             (let* ((mark (control-request controller :printer-mark nil))
                    (offset (getf (getf mark :observed) :offset)))
               (session-send session '(:csi "5" #\i))
               (session-send session (list :text (format nil "PRINTER-raw~C~C" #\Return #\Newline)))
               (session-send session '(:csi "4" #\i))
               (session-send session '(:text "DISPLAY-only"))
               (let* ((read (control-request controller :printer-read (list :offset offset :timeout-ms 1000 :max-bytes 65536)))
                      (bytes (getf (getf read :observed) :bytes)))
                 (assert (equalp bytes (sb-ext:string-to-octets (format nil "PRINTER-raw~C~C" #\Return #\Newline) :external-format :utf-8)))
                 (push (list :printer :mc5-mc4 :bytes bytes) checks)))
             (session-send session '(:csi "2" #\J))
             (session-send session '(:csi "" #\H))
             (session-send session '(:text "SCREEN-line"))
             (assert (session-cpr session))
             (let* ((mark (control-request controller :printer-mark nil))
                    (offset (getf (getf mark :observed) :offset)))
               (session-send session '(:csi "0" #\i))
               (let* ((read (control-request controller :printer-read (list :offset offset :timeout-ms 1000 :max-bytes 65536)))
                      (bytes (getf (getf read :observed) :bytes))
                      (expected (sb-ext:string-to-octets
                                  (with-output-to-string (out)
                                    (format out "~C#5~C[0mSCREEN-line~C[0m" #\Esc #\Esc #\Esc)
                                    (dotimes (row 24) (format out "~C~C" #\Return #\Newline)))
                                  :external-format :utf-8)))
                 (assert (equalp bytes expected))
                 (push (list :printer :mc0 :bytes bytes) checks))))
           (session-send session '(:csi "2" #\J))
           (session-send session '(:csi "" #\H))
           (session-send session '(:csi "?25" #\l))
           (session-send session '(:text "M3 adapter calibration"))
           (session-send session (list :text (format nil "~C[2;1H~C[31mRED ~C[32mGREEN ~C[34mBLUE~C[0m" #\Esc #\Esc #\Esc #\Esc #\Esc)))
           (assert (probe-size-by-cpr session))
           (let ((capture (control-request controller :screenshot
                                           (list :name "fixture" :settle "stable" :geometry-epoch
                                                 (session-geometry-epoch session) :animation nil))))
             (assert (eq :ok (getf capture :status)))
             (push (list :capture (getf capture :observed)) checks))
           (assert (eq :ok (getf (control-request controller :finish-case nil) :status))))
         (with-open-file (out (merge-pathnames "result.lisp" root) :direction :output :if-exists :error)
           (write (list :adapter adapter :run (uiop:getenv "TTEST_DE_RUN") :checks (reverse checks)) :stream out))
         (control-finished controller 0 "result.lisp"))
    (close-control controller)))
LISP
cat > "$out/server.lisp" <<'LISP'
(in-package :ttest)
(let* ((root (uiop:ensure-directory-pathname (uiop:getenv "TTEST_DE_OUT")))
       (terminals (if (string= (uiop:getenv "TTEST_DE_GROUP") "gpu") '(:kitty :ghostty :wezterm)
                      (if (or (string= (uiop:getenv "TTEST_DE_GROUP") "xterm")
                              (string= (uiop:getenv "TTEST_DE_FIXTURE") "geometry-transitions")) '(:xterm)
                          '(:xterm :alacritty :urxvt :st))))
       (records nil))
  (dolist (adapter terminals)
    (let ((hashes nil))
      (dotimes (replay 2)
        (let* ((instance (format nil "~(~A~)-~D" adapter replay))
               (work (merge-pathnames (concatenate 'string instance "/") root))
               (name (format nil "Ttest~A~D" adapter replay))
               (context (make-e2e-context :work-directory work :config-directory (merge-pathnames "config/" work)
                                         :window-class name :run-id instance :render-profile :m3-static))
               (listener (progn (e2e-owned-environment context) (make-e2e-listener work instance)))
               (process nil) (controller nil) (sink nil) (sink-context nil))
          (unwind-protect
               (progn
                 (sb-posix:setenv "TTEST_DE_INSTANCE" (namestring work) 1)
                 (sb-posix:setenv "TTEST_DE_TERMINAL" (string-downcase (symbol-name adapter)) 1)
                 (sb-posix:setenv "TTEST_DE_RUN" instance 1)
                 (sb-posix:setenv "TTEST_DE_SOCKET" (e2e-listener-address listener) 1)
                 (sb-posix:setenv "TTEST_CONTROL_NONCE" (e2e-listener-nonce listener) 1)
                 (let ((spec (e2e-launch-spec adapter nil context
                                            (list "bash" (namestring (merge-pathnames "scripts/e2e-child.sh" (system-root)))
                                                  (namestring (merge-pathnames "exit" work))
                                                  (namestring (merge-pathnames "child.stderr" work)) "--"
                                                  "sbcl" "--non-interactive" "--load" (namestring (merge-pathnames "load.lisp" root))
                                                  "--load" (namestring (merge-pathnames "child.lisp" root))))))
                   (with-open-file (out (merge-pathnames "launch.lisp" work) :direction :output :if-exists :error)
                     (write spec :stream out))
                   (setf process (uiop:launch-program
                                  (append '("env")
                                          (loop for (key . value) in (getf spec :env) collect (format nil "~A=~A" key value))
                                          (getf spec :argv))
                                  :output (merge-pathnames "stdout.log" work)
                                  :error-output (merge-pathnames "stderr.log" work))))
                 (sb-posix:unsetenv "TTEST_CONTROL_NONCE")
                 (setf (e2e-context-value context :pid) (uiop:process-info-pid process))
                 (e2e-discover-window adapter context)
                 (e2e-x11-start-record context)
                 (e2e-x11-check-keyboard-baseline context)
                 (let* ((probe (list :geometry '(24 80))) (rect (e2e-text-rectangle adapter context probe)))
                   (setf (e2e-context-value context :text-rectangle) rect
                         (e2e-context-value context :geometry) '(24 80)
                         (e2e-context-value context :startup-geometry) '(24 80)
                         (e2e-context-value context :geometry-epoch) 0))
                 (when (string= (uiop:getenv "TTEST_DE_FIXTURE") "geometry-transitions")
                   (let* ((fault (make-e2e-context :window-class (concatenate 'string name "RestoreFault")))
                          (fault-process (e2e-launch-owned-program
                                          (list "xterm" "-class" (concatenate 'string name "RestoreFault")
                                                "-b" "0" "-geometry" "80x24" "-e" "sleep" "120")
                                          :context fault :output nil :error-output nil)))
                     (unwind-protect
                          (progn
                            (e2e-x11-discover fault)
                            (setf (e2e-context-value fault :text-rectangle)
                                  (e2e-x11-text-rectangle fault '(:geometry (24 80)))
                                  (e2e-context-value fault :geometry) '(24 80)
                                  (e2e-context-value fault :startup-geometry) '(24 80))
                            (e2e-x11-resize fault 24 132)
                            (e2e-x11-command (list "xdotool" "windowkill" (getf (e2e-context-value fault :window) :id)))
                            (let ((result (e2e-x11-action :xterm fault '(:kind :finish-case))))
                              (assert (eq :error (getf result :status)))
                              (with-open-file (out (merge-pathnames "restore-failure.lisp" work)
                                                   :direction :output :if-exists :error)
                                (write (list :fault :destroyed-window :before '(24 132)
                                             :requested-restore '(24 80) :result result) :stream out))))
                       (ignore-errors (e2e-x11-stop fault))
                       (e2e-stop-process fault-process)))
                   (setf (e2e-context-value context :display-width) 1280)
                   (assert (handler-case (progn (e2e-check-display-fit context 24 132) nil)
                             (protocol-error () t)))
                   (setf (e2e-context-value context :display-width) 1920)
                   (let* ((rect (e2e-context-value context :text-rectangle))
                          (id (getf (e2e-context-value context :window) :id)))
                     (e2e-x11-command (list "xdotool" "windowsize" id
                                           (princ-to-string (* 81 (getf rect :cell-width)))
                                           (princ-to-string (* 24 (getf rect :cell-height)))))
                     (let ((deadline (deadline-after 2)))
                       (assert (loop when (handler-case (progn (e2e-x11-observe-events context) nil)
                                             (protocol-error () t)) return t
                                     while (plusp (seconds-until deadline)) do (sleep 0.01)))))
                   (e2e-x11-resize context 24 80)
                   (setf (e2e-context-value context :geometry-epoch) 0))
                 (setf sink (uiop:launch-program (list "xterm" "-class" (concatenate 'string name "Sink")
                                                       "-geometry" "1x1+1850+0" "-e" "sleep" "120")
                                                :output nil :error-output nil)
                       sink-context (make-e2e-context :pid (uiop:process-info-pid sink)
                                                      :window-class (concatenate 'string name "Sink")))
                 (setf (e2e-context-value context :x11-focus-sink) (getf (e2e-x11-discover sink-context) :id))
                 (e2e-x11-command (list "xdotool" "windowfocus" "--sync" (getf (e2e-context-value context :window) :id)))
                 (setf controller
                       (e2e-accept-control listener
                                           (append '(:key t :paste-primary t :mouse t :mouse-pixel t
                                                     :focus t :resize t :screenshot t)
                                                   (when (eq adapter :xterm) '(:printer t)))
                                           :timeout 15))
                 (e2e-serve-control controller adapter context :timeout 120
                                    :finished-validator (lambda (file code)
                                                          (assert (zerop code)) (assert (string= file "result.lisp"))
                                                          (let ((*read-eval* nil))
                                                            (with-open-file (in (merge-pathnames file work))
                                                              (push (read in) records)))))
                 (when (and (eq adapter :xterm) (zerop replay))
                   (let ((id (getf (e2e-context-value sink-context :window) :id))
                         (locks (e2e-x11-command '("ttest-e2e-xevent" "--locks"))))
                     (assert (= (uiop:process-info-pid sink) (e2e-x11-window-pid sink-context id)))
                     (e2e-x11-command (list "xdotool" "windowkill" id))
                     (with-input-from-string (input (format nil "winpid ~A~%locks~%class ~A Sink~%" id id))
                       (multiple-value-bind (output errors status)
                           (uiop:run-program '("timeout" "5" "ttest-e2e-xinput") :input input
                                             :output :string :error-output :string :ignore-error-status t)
                         (assert (equal (format nil "0~%~A" locks) output))
                         (assert (= 1 status))
                         (assert (search "BadWindow" errors))
                         (assert (search "X_GetProperty" errors))))))
                 (push (e2e-sha256-file (merge-pathnames "captures/fixture.png" work)) hashes)
                 (format t "~&ADAPTER ~A replay ~D PASSED~%" adapter replay))
            (ignore-errors (e2e-x11-stop context))
            (when sink-context (ignore-errors (e2e-x11-stop sink-context)))
            (e2e-stop-process sink)
            (when controller (close-control controller))
            (e2e-stop-process process)
            (close-e2e-listener listener))))
      (assert (apply #'equal hashes))))
  (with-open-file (out (merge-pathnames "result.lisp" root) :direction :output :if-exists :error)
    (write (list :fixture (uiop:getenv "TTEST_DE_FIXTURE") :status :partial :route-checks :passed :instances (reverse records)
                 :limitations '("No 1001 feedback/timeout matrix" "No full bin/ttest e2e bridge"
                                 "No independent XTEST calibration event window" "Semantic configuration is incomplete")) :stream out)))
LISP
bash "$root/scripts/e2e-display.sh" "$out/display" "${TTEST_E2E_DISPLAY_MIN:-177}" "${TTEST_E2E_DISPLAY_MAX:-179}" "$out/fonts.conf" -- \
    bash -c 'set -e; if [[ $TTEST_DE_GROUP != xterm ]]; then glxinfo -B > "$TTEST_DE_OUT/renderer.txt"; readlink -f /run/opengl-driver > "$TTEST_DE_OUT/driver-store.txt"; else printf "Xterm Xft (no GL renderer)\n" > "$TTEST_DE_OUT/renderer.txt"; fi; fc-list -f "%{file}\\n" > "$TTEST_DE_OUT/font-files.txt"; exec sbcl --non-interactive --load "$TTEST_DE_OUT/load.lisp" --load "$TTEST_DE_OUT/server.lisp"' > "$out/control.log" 2>&1
sha256sum "$out"/*/captures/*.png > "$out/media-manifest.txt"
if [[ $fixture != route-smoke ]]; then
    echo "$fixture: route checks passed; required admission coverage remains partial (see result.lisp)" >&2
    exit 69
fi
