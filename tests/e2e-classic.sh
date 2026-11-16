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
    route-smoke|adapter-admission|geometry-transitions|input-lifetimes) ;;
    case-isolation) echo 'case-isolation requires the selected-case CLI bridge; this fixture is not implemented' >&2; exit 69 ;;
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
                               (assert (eq :ok (getf (session-input-action transaction action) :status))))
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
             (session-send session '(:csi "?1004" #\h))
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
                                  (concatenate 'string "SCREEN-line" (make-string 24 :initial-element #\Newline))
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
                 (let* ((probe (list :geometry '(24 80))) (rect (e2e-text-rectangle adapter context probe)))
                   (setf (e2e-context-value context :text-rectangle) rect
                         (e2e-context-value context :geometry) '(24 80)
                         (e2e-context-value context :startup-geometry) '(24 80)
                         (e2e-context-value context :geometry-epoch) 0))
                 (when (string= (uiop:getenv "TTEST_DE_FIXTURE") "geometry-transitions")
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
    bash -c 'set -e; if [[ $TTEST_DE_GROUP != xterm ]]; then glxinfo -B > "$TTEST_DE_OUT/renderer.txt"; readlink -f /run/opengl-driver > "$TTEST_DE_OUT/driver-store.txt"; else printf "Xterm Xft (no GL renderer)\n" > "$TTEST_DE_OUT/renderer.txt"; fi; fc-list -f "%{file}\\n" > "$TTEST_DE_OUT/font-files.txt"; exec dbus-run-session --config-file="$(dirname "$(readlink -f "$(command -v dbus-run-session)")")/../share/dbus-1/session.conf" -- sbcl --non-interactive --load "$TTEST_DE_OUT/load.lisp" --load "$TTEST_DE_OUT/server.lisp"' > "$out/control.log" 2>&1
sha256sum "$out"/*/captures/*.png > "$out/media-manifest.txt"
if [[ $fixture != route-smoke ]]; then
    echo "$fixture: route checks passed; required admission coverage remains partial (see result.lisp)" >&2
    exit 69
fi
