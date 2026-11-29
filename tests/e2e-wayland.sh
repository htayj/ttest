#!/usr/bin/env bash
set -euo pipefail
fixture= out=
while (($#)); do
    case "$1" in
        --fixture) fixture=${2:?}; shift 2 ;;
        --out) out=${2:?}; shift 2 ;;
        *) printf 'Unknown argument: %s\n' "$1" >&2; exit 2 ;;
    esac
done
case "$fixture" in
    resource-faults)
        [[ "$out" == /* && ! -e "$out" ]] || exit 64
        root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
        exec python3 -I "$root/tests/e2e-resource-faults.py" "$root" "$out" wayland ;;
esac
[[ "$fixture" == adapter-admission && "$out" == /* ]] || { echo 'Use --fixture adapter-admission --out ABSOLUTE-DIRECTORY' >&2; exit 2; }
[[ ! -e "$out" ]] || { echo 'Output directory already exists' >&2; exit 2; }
: "${TTEST_E2E_FONT_DIR:?Set to pinned DejaVu share/fonts/truetype directory}"
root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
mkdir -p "$out"/{fonts,cache}
for face in DejaVuSansMono.ttf DejaVuSansMono-Bold.ttf DejaVuSansMono-Oblique.ttf DejaVuSansMono-BoldOblique.ttf; do
    cp -- "$TTEST_E2E_FONT_DIR/$face" "$out/fonts/$face"
done
cat > "$out/fonts.conf" <<EOF
<?xml version="1.0"?><!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
<fontconfig><dir>$out/fonts</dir><cachedir>$out/cache/fontconfig</cachedir><match target="pattern"><edit name="dpi" mode="assign"><double>96</double></edit></match></fontconfig>
EOF
printf '%q ' "$0" --fixture "$fixture" --out "$out" > "$out/command.txt"
printf '\n' >> "$out/command.txt"
cat > "$out/child.py" <<'PY'
import fcntl, json, os, pathlib, select, struct, sys, termios, time, tty
root = pathlib.Path(sys.argv[1])
old = termios.tcgetattr(0)
tty.setraw(0)
(root / 'ready').touch()
try:
    number = 0
    while True:
        path = root / ('request-%d.json' % number)
        deadline = time.monotonic() + 20
        while not path.exists():
            if time.monotonic() > deadline:
                raise TimeoutError('fixture controller disappeared')
            time.sleep(.005)
        command = json.loads(path.read_text())
        os.write(1, bytes.fromhex(command['emit']))
        data = bytearray()
        deadline = time.monotonic() + command['wait']
        while time.monotonic() < deadline:
            if select.select([0], [], [], max(0, deadline-time.monotonic()))[0]:
                data.extend(os.read(0, 65536))
        size = struct.unpack('HHHH', fcntl.ioctl(0, termios.TIOCGWINSZ, b'\0'*8))
        response = root / ('response-%d.json' % number)
        temporary = response.with_suffix('.partial')
        temporary.write_text(json.dumps({'hex': data.hex(), 'winsize': list(size)}))
        temporary.rename(response)
        number += 1
finally:
    termios.tcsetattr(0, termios.TCSANOW, old)
PY
cat > "$out/fixture.lisp" <<'LISP'
(require :asdf)
(asdf:load-asd (merge-pathnames "ttest.asd" (uiop:getenv "TTEST_F_ROOT")))
(asdf:load-system :ttest/e2e)
(in-package #:ttest)
(defvar *fixture-out* (uiop:ensure-directory-pathname (uiop:getenv "TTEST_F_OUT")))
(defvar *checks* 0)
(defun fixture-check (value message)
  (unless value (error "Admission check failed: ~A" message))
  (incf *checks*)
  (format t "~&ok ~D ~A~%" *checks* message))
(defun fixture-wait (function)
  (let ((deadline (deadline-after 10)))
    (loop for value = (funcall function) when value return value
          do (unless (plusp (seconds-until deadline)) (error "Fixture deadline expired")) (sleep 0.01))))
(defun fixture-request (context emit &optional action)
  (let* ((number (e2e-context-value context :foot-fixture-counter 0))
         (work (e2e-context-value context :work-directory))
         (request (merge-pathnames (format nil "request-~D.json" number) work))
         (partial (make-pathname :type "partial" :defaults request))
         (response (merge-pathnames (format nil "response-~D.json" number) work)))
    (incf (gethash :foot-fixture-counter context 0))
    (with-open-file (stream partial :direction :output :if-exists :error)
      (write-string (com.inuoe.jzon:stringify
                     (control-json-object "emit" (ironclad:byte-array-to-hex-string
                                                    (sb-ext:string-to-octets emit :external-format :utf-8))
                                          "wait" (if action 2 0.5))) stream))
    (rename-file partial request)
    (when action (funcall action))
    (fixture-wait (lambda () (probe-file response)))
    (com.inuoe.jzon:parse (uiop:read-file-string response))))
(defun fixture-emit (&rest octets)
  (map 'string #'code-char octets))
(defun fixture-exact (context expected action)
  (fixture-check (equal expected (gethash "hex" (fixture-request context "" action))) expected))
(defun fixture-launch (context argv logfile)
  (uiop:launch-program (e2e-wayland-command context argv) :input nil
                      :output logfile :error-output :output :if-output-exists :supersede))
(defun fixture-replay (ordinal)
  (let* ((work (merge-pathnames (format nil "replay-~D/" ordinal) *fixture-out*))
         (context (make-e2e-context :work-directory work :window-class (format nil "foot-~D" ordinal)
                                   :fontconfig (merge-pathnames "fonts.conf" *fixture-out*)))
         (process nil) (sink nil))
    (unwind-protect
         (progn
           (e2e-start-wayland context)
           (fixture-check (not (assoc "DISPLAY" (e2e-wayland-environment context) :test #'equal)) "no inherited X display")
           (let ((environment (e2e-wayland-environment context)))
             (setf (e2e-context-value context :environment) '(:schema 1 :terminal :foot))
             (fixture-check (equal environment (e2e-wayland-environment context))
                            "admission provenance cannot become a process environment"))
           (let* ((spec (e2e-launch-spec :foot nil context
                           (list "python3" "-I" (namestring (merge-pathnames "child.py" *fixture-out*)) (namestring work))))
                  (config (first (getf spec :config-files))))
             (setf process (fixture-launch context (getf spec :argv) (merge-pathnames "logs/foot.log" work))
                   (e2e-context-value context :pid) (uiop:process-info-pid process))
             (fixture-wait (lambda () (probe-file (merge-pathnames "ready" work))))
             (fixture-wait (lambda () (ignore-errors (e2e-discover-window :foot context))))
             (let* ((response (fixture-request context (fixture-emit 27 91 49 56 116)))
                    (size (gethash "winsize" response))
                    (probe '(:geometry (24 80) :geometry-source :18t))
                    (rectangle (e2e-text-rectangle :foot context probe)))
               (fixture-check (equal (gethash "hex" response) "1b5b383b32343b383074") "18t is 24x80")
               (fixture-check (equalp (subseq size 0 2) #(24 80)) "independent TIOCGWINSZ is 24x80")
               (e2e-admit-geometry :foot context probe
                 (list :rows (aref size 0) :cols (aref size 1)) rectangle
                 (getf (e2e-context-value context :window) :client)))
             (fixture-exact context "61" (lambda () (e2e-action :foot context '(:kind :press :key :a :event :tap))))
             (fixture-exact context "03" (lambda () (e2e-action :foot context '(:kind :press :key :c :mods (:control) :event :tap))))
             (fixture-exact context "1b5b41" (lambda () (e2e-action :foot context '(:kind :press :key :up :event :tap))))
             (fixture-request context (fixture-emit 27 91 63 49 104))
             (fixture-exact context "1b4f41" (lambda () (e2e-action :foot context '(:kind :press :key :up :event :tap))))
             (when (uiop:getenv "TTEST_E2E_POINTER_HELPER")
               (fixture-request context (fixture-emit 27 91 63 49 48 48 48 104 27 91 63 49 48 48 54 104))
               (let ((pointer nil))
                 (unwind-protect
                      (let* ((global (getf (e2e-discover-window :foot context) :global))
                             (response (fixture-request context ""
                               (lambda ()
                                 (setf pointer (uiop:launch-program
                                   (e2e-wayland-command context
                                     (list (uiop:getenv "TTEST_E2E_POINTER_HELPER")
                                           (princ-to-string (+ (first global) 35))
                                           (princ-to-string (+ (second global) 28))))
                                   :input :stream :output nil :error-output nil))))))
                        (with-open-file (stream (merge-pathnames "pointer-observation.lisp" work)
                                                :direction :output :if-exists :error)
                          (write (list :actual-hex (gethash "hex" response)
                                       :device :persistent-virtual-pointer :capability :unavailable
                                       :reason "Independent calibration/event channel has not been admitted") :stream stream)))
                   (when pointer (close (uiop:process-info-input pointer)) (e2e-stop-process pointer))))
               (fixture-request context (fixture-emit 27 91 63 49 48 48 48 108 27 91 63 49 48 48 54 108)))
             (fixture-request context (fixture-emit 27 91 63 49 108 27 91 63 50 48 48 52 104))
             (fixture-exact context "1b5b3230307e70617374652d464f4f541b5b3230317e"
               (lambda () (e2e-action :foot context '(:kind :paste :text "paste-FOOT" :selection :primary))))
             (e2e-action :foot context '(:kind :finish-input))
             (setf sink (fixture-launch context
                          (list "foot" (format nil "--config=~A" config) "--app-id=ttest-owned-focus-sink" "sleep" "60")
                          (merge-pathnames "logs/sink.log" work)))
             (let ((node (fixture-wait (lambda ()
                            (find-if (lambda (node) (and (equal (gethash "app_id" node) "ttest-owned-focus-sink")
                                                         (eql (gethash "pid" node) (uiop:process-info-pid sink))))
                                     (e2e-wayland-tree context))))))
               (setf (e2e-context-value context :foot-focus-sink) (gethash "id" node)
                     (e2e-context-value context :foot-focus-sink-pid) (gethash "pid" node)))
             (e2e-action :foot context '(:kind :focus :target :terminal))
             (fixture-request context (fixture-emit 27 91 63 49 48 48 52 104))
             (fixture-exact context "1b5b4f" (lambda () (e2e-action :foot context '(:kind :focus :target :sink))))
             (e2e-action :foot context '(:kind :finish-input))
             (fixture-check (not (gethash "focused" (foot-e2e-find-node context))) "focus-out persists across block cleanup")
             (fixture-exact context "1b5b49" (lambda () (e2e-action :foot context '(:kind :focus :target :terminal))))
             (fixture-request context (fixture-emit 27 91 63 49 48 48 52 108 27 91 63 50 48 48 52 108))
             (let* ((response (fixture-request context "" (lambda ()
                                (e2e-action :foot context '(:kind :resize :rows 30 :cols 100)))))
                    (size (gethash "winsize" response)))
               (fixture-check (equalp (subseq size 0 2) #(30 100)) "outside resize agrees with tty")
               (fixture-check (equal (getf (foot-e2e-measure-geometry :foot context) :geometry) '(30 100)) "outside resize agrees with compositor"))
             (e2e-action :foot context '(:kind :finish-case))
             (fixture-check (equalp (subseq (gethash "winsize" (fixture-request context "")) 0 2) #(24 80)) "case cleanup restores tty geometry")
             (fixture-request context (concatenate 'string (fixture-emit 27 91 50 74 27 91 72)
                                         "Foot admission: 80 columns, 24 rows" (string #\Return) (string #\Newline)
                                         "Pinned DejaVu Sans Mono / CPU rendering" (string #\Return) (string #\Newline)
                                         "Keys, paste, focus and resize observed" (fixture-emit 27 91 63 50 53 108)))
             (fixture-check (= 2 (e2e-context-value context :geometry-epoch)) "resize and restore advance geometry epoch")
             (e2e-capture :foot context (list :name "admission" :settle :stable
                                               :geometry-epoch (e2e-context-value context :geometry-epoch)))
             (fixture-check (eq :unavailable (getf (e2e-action :foot context '(:kind :mouse)) :status)) "pointer explicitly unavailable")
             (let ((original (symbol-function 'e2e-wayland-run)) (commands nil))
               (unwind-protect
                    (progn
                      (setf (symbol-function 'e2e-wayland-run)
                            (lambda (context argv &key input)
                              (push argv commands)
                              (funcall original context argv :input input)))
                      (e2e-action :foot context '(:kind :finish-case))
                      (fixture-check (and (= 2 (e2e-context-value context :geometry-epoch))
                                          (notany (lambda (argv) (search " resize " (or (third argv) ""))) commands))
                                     "unchanged geometry finishes without a compositor resize")
                      (let* ((node (foot-e2e-find-node context)) (rect (e2e-context-value context :text-rectangle)))
                        (e2e-wayland-sway context (format nil "[con_id=~D] resize set width ~D px height ~D px" (gethash "id" node)
                                                          (* 100 (getf rect :cell-width)) (* 30 (getf rect :cell-height))))
                        (fixture-wait (lambda () (equal '(30 100) (getf (foot-e2e-measure-geometry :foot context) :geometry))))
                        (fixture-check (handler-case (progn (e2e-action :foot context '(:kind :finish-case))
                                                            (e2e-pump-geometry context) nil)
                                         (protocol-error (condition)
                                           (search "Unsolicited terminal geometry change" (princ-to-string condition))))
                                       "unobserved compositor resize fails closed after case cleanup")))
                 (setf (symbol-function 'e2e-wayland-run) original)))
             (e2e-sha256-file (merge-pathnames "captures/admission.png" work))))
      (foot-e2e-release-clipboard context)
      (e2e-stop-process sink) (e2e-stop-process process)
      (e2e-stop-wayland context)
      (fixture-check (and (or (null process) (not (uiop:process-alive-p process)))
                          (or (null sink) (not (uiop:process-alive-p sink)))
                          (null (e2e-context-value context :wayland-process))
                          (null (e2e-context-value context :wayland-runtime-fd))) "owned processes and runtime fd released"))))
(let ((first (fixture-replay 1)) (second (fixture-replay 2)))
  (fixture-check (equal first second) "independent cold-start PNG hashes agree")
  (let ((one (make-e2e-context :work-directory (merge-pathnames "semantic-one/" *fixture-out*) :window-class "one"))
        (two (make-e2e-context :work-directory (merge-pathnames "semantic-two/" *fixture-out*) :window-class "two")))
    (e2e-launch-spec :foot nil one '("true"))
    (e2e-launch-spec :foot nil two '("true"))
    (fixture-check (equal (e2e-context-value one :foot-semantic-config)
                          (e2e-context-value two :foot-semantic-config)) "semantic config excludes work and app identity")
    (fixture-check (not (equal (e2e-sha256-file (merge-pathnames "config/foot.ini" (e2e-context-value one :work-directory)))
                               (e2e-sha256-file (merge-pathnames "config/foot.ini" (e2e-context-value two :work-directory)))))
                   "raw config retains differing app identity")
    (fixture-check (let ((*foot-e2e-palette* (cons "010101" (rest *foot-e2e-palette*))))
                     (not (equal (foot-e2e-semantic-config) (e2e-context-value one :foot-semantic-config))))
                   "palette changes semantic configuration"))
  (with-open-file (stream (merge-pathnames "result.lisp" *fixture-out*) :direction :output :if-exists :error)
    (write (list :fixture :adapter-admission :adapter :foot :status :partial :route-checks :passed :assertions *checks*
                 :capabilities (e2e-capability-records nil)
                 :route-observations '(:key :paste-primary :focus :resize :screenshot)
                 :calibration "calibration/result.lisp"
                 :controller :not-tested :geometry-events :not-tested :sha256 first) :stream stream))
  (with-open-file (stream (merge-pathnames "media-manifest.lisp" *fixture-out*) :direction :output :if-exists :error)
    (write (list (list :path "replay-1/captures/admission.png" :sha256 first)
                 (list :path "replay-2/captures/admission.png" :sha256 second)) :stream stream)))
(e2e-run-admission-fixture (merge-pathnames "calibration/" *fixture-out*) '(:foot))
(let* ((calibration (e2e-calibration-read (merge-pathnames "calibration/result.lisp" *fixture-out*)))
       (pair (first (getf calibration :adapters)))
       (production (getf pair :production))
       (instances (getf production :instances))
       (result (e2e-calibration-read (merge-pathnames "result.lisp" *fixture-out*)))
       (admitted (and (eq :admitted (getf production :status))
                      (= 2 (length instances) (length (getf production :receipts)))
                      (every (lambda (receipt) (and (getf receipt :admitted) (eq :verified (getf receipt :cleanup))))
                             (getf production :receipts))
                      (getf pair :equal-semantic) (getf pair :different-raw) (getf pair :equal-pixels)
                      (every (lambda (record)
                               (let* ((policy (e2e-calibration-read
                                               (merge-pathnames
                                                (format nil "calibration/foot-production/instances/~D/1/render-policy.lisp"
                                                        (1+ (position record instances :test #'eq))) *fixture-out*)))
                                      (context (make-e2e-context :admission record :run-id (getf record :instance)
                                                                 :render-policy (%make-e2e-render-policy policy (semantic-config-fingerprint policy))))
                                      (capabilities (e2e-capabilities-from-records (getf record :capabilities))))
                                 (and (handler-case (progn (e2e-ready-capabilities context) nil) (protocol-error () t))
                                      (equal (canonical-semantic-config policy) (getf record :semantic-config))
                                      (equal (semantic-config-fingerprint policy)
                                             (getf (getf record :environment) :semantic-config-sha256))
                                      capabilities (getf capabilities :key) (getf capabilities :paste-primary)
                                      (getf capabilities :focus) (getf capabilities :resize)
                                      (getf capabilities :screenshot) (not (getf capabilities :mouse))
                                      (not (getf capabilities :mouse-pixel))))) instances))))
  (setf (getf result :status) (if admitted :admitted :partial)
        (getf result :calibration-instances) instances
        (getf result :capabilities) (getf (first instances) :capabilities)
        (getf result :geometry-events) (getf (getf (first instances) :calibration) :geometry-events)
        (getf result :controller) (getf (getf (first instances) :calibration) :controller-preflight))
  (write-data-forms (list result) (merge-pathnames "result.lisp" *fixture-out*) :if-exists :supersede)
  (uiop:quit (if admitted 0 69)))
LISP
export TTEST_F_ROOT="$root/" TTEST_F_OUT="$out/"
status=0
sbcl --non-interactive --load "$out/fixture.lisp" > "$out/control.log" 2>&1 || status=$?
if ((status != 0 && status != 69)); then
    printf '(:fixture :adapter-admission :adapter :foot :status :partial :reason "Controller failed; see control.log")\n' > "$out/result.lisp"
    status=69
fi
cat "$out/result.lisp"
exit "$status"
