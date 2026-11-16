(in-package #:ttest)

(defun e2e-wayland-environment (context)
  (append (remove-if (lambda (pair)
                       (member (car pair) '("DISPLAY" "WAYLAND_DISPLAY" "SWAYSOCK" "DBUS_SESSION_BUS_ADDRESS"
                                            "XAUTHORITY" "FONTCONFIG_PATH") :test #'equal))
                     (e2e-context-value context :environment))
          (e2e-owned-environment context)
          (e2e-context-value context :wayland-environment)))

(defun e2e-wayland-command (context arguments)
  (append '("env" "-u" "DISPLAY" "-u" "WAYLAND_DISPLAY" "-u" "SWAYSOCK"
            "-u" "DBUS_SESSION_BUS_ADDRESS" "-u" "XAUTHORITY" "-u" "FONTCONFIG_PATH"
            "-u" "FOOT_CLIENT_PID" "-u" "KITTY_LISTEN_ON" "-u" "GHOSTTY_RESOURCES_DIR")
          (loop for (key . value) in (e2e-wayland-environment context)
                collect (format nil "~A=~A" key value))
          arguments))

(defun e2e-wayland-run (context arguments &key input)
  (uiop:run-program (e2e-supervised-command (e2e-wayland-command context (append '("timeout" "5") arguments)))
                    :input input :output :string :error-output :string))

(defun e2e-wayland-json (context arguments)
  (com.inuoe.jzon:parse (e2e-wayland-run context arguments)))

(defun e2e-wayland-sway (context command)
  (let ((reply (e2e-wayland-json context (list "swaymsg" "-r" command))))
    (unless (and (plusp (length reply))
                 (every (lambda (item) (gethash "success" item)) reply))
      (control-fail "Owned compositor rejected a window action"))
    reply))

(defun e2e-wayland-nodes (node)
  (cons node (loop for field in '("nodes" "floating_nodes")
                   append (loop for child across (gethash field node #())
                                append (e2e-wayland-nodes child)))))

(defun e2e-wayland-tree (context)
  (e2e-wayland-nodes (e2e-wayland-json context '("swaymsg" "-r" "-t" "get_tree"))))

(defun e2e-wayland-rectangle (object)
  (loop for key in '("x" "y" "width" "height") collect (gethash key object)))

(defun e2e-start-wayland (context)
  (when (e2e-context-value context :wayland-process)
    (control-fail "Context already owns a compositor"))
  (let* ((work (uiop:ensure-directory-pathname (e2e-context-value context :work-directory)))
         (runtime (merge-pathnames "runtime/" work))
         (config (merge-pathnames "config/sway.conf" work))
         (fonts (e2e-context-value context :fontconfig))
         (fd nil))
    (e2e-owned-environment context)
    (unless (and fonts (probe-file fonts)) (control-fail "Pinned fontconfig is required"))
    (when (probe-file config) (control-fail "Wayland work directory must be fresh"))
    (setf fd (sb-posix:open (namestring runtime) sb-posix:o-rdonly)
          (e2e-context-value context :wayland-runtime-fd) fd)
    (let ((alias (format nil "/proc/~D/fd/~D" (sb-posix:getpid) fd)))
      (setf (e2e-context-value context :wayland-environment)
            (list (cons "XDG_RUNTIME_DIR" alias)
                  (cons "FONTCONFIG_FILE" (namestring fonts))
                  (cons "WLR_BACKENDS" "headless") (cons "WLR_RENDERER" "pixman")
                  (cons "WLR_LIBINPUT_NO_DEVICES" "1")))
      (with-open-file (stream config :direction :output :if-exists :error)
        (format stream "output HEADLESS-1 mode 1920x1200@60Hz~%output HEADLESS-1 scale 1~%default_border none~%default_floating_border none~%focus_follows_mouse no~%input * xkb_layout us~%input * repeat_delay 0~%seat seat0 hide_cursor 0~%font pango:DejaVu Sans Mono 12~%xwayland disable~%for_window [app_id=\"^ttest-.*\"] floating enable~%"))
      (handler-case
          (let ((process (e2e-launch-owned-program
                          (e2e-wayland-command context
                            (list "sway" "--unsupported-gpu" "-c" (namestring config)))
                          :input nil :output (merge-pathnames "logs/sway.log" work)
                          :error-output :output :if-output-exists :supersede))
                (deadline (deadline-after 10)))
            (setf (e2e-context-value context :wayland-process) process)
            (loop
              (unless (uiop:process-alive-p process) (control-fail "Owned sway exited during startup"))
              (let ((wayland (remove-if (lambda (path) (string= (or (pathname-type path) "") "lock"))
                                       (directory (merge-pathnames "wayland-*" runtime))))
                    (ipc (directory (merge-pathnames "sway-ipc.*.sock" runtime))))
                (when (and (= (length wayland) 1) (= (length ipc) 1))
                  (setf (e2e-context-value context :wayland-environment)
                        (append (e2e-context-value context :wayland-environment)
                                (list (cons "WAYLAND_DISPLAY" (file-namestring (first wayland)))
                                      (cons "SWAYSOCK" (format nil "~A/~A" alias (file-namestring (first ipc)))))))
                  (setf (e2e-context-value context :wayland-keyboard-process)
                        (e2e-launch-owned-program (e2e-wayland-command context '("wtype" "-s" "1800000"))
                                             :input nil :output nil :error-output nil))
                  (return context)))
              (unless (plusp (seconds-until deadline)) (control-fail "Owned sway startup timed out"))
              (sleep 0.02)))
        (error (condition) (e2e-stop-wayland context) (error condition))))))

(defun e2e-stop-wayland (context)
  (let ((process (e2e-context-value context :wayland-process))
        (fd (e2e-context-value context :wayland-runtime-fd)))
    (unwind-protect
         (progn
           (e2e-stop-process (e2e-context-value context :wayland-keyboard-process))
           (setf (e2e-context-value context :wayland-keyboard-process) nil)
           (when process (e2e-stop-process process)))
      (when fd (sb-posix:close fd))
      (setf (e2e-context-value context :wayland-process) nil
            (e2e-context-value context :wayland-runtime-fd) nil
            (e2e-context-value context :wayland-environment) nil)))
  t)

(defun call-with-e2e-wayland (context function)
  (unwind-protect (progn (e2e-start-wayland context) (funcall function context))
    (e2e-stop-wayland context)))
