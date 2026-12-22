(in-package #:ttest)

(defgeneric e2e-extended-key-mapped-p (adapter key modifiers))

(defmethod e2e-extended-key-mapped-p (adapter key modifiers)
  (declare (ignore adapter key modifiers))
  nil)

(defmethod e2e-press-problem (adapter action)
  (cond ((not (e2e-extended-key-mapped-p adapter (getf action :key) (getf action :mods)))
         "no admitted stimulus on this adapter")
        ((and (member (getf action :event) '(:hold-on :hold-off))
              (not (e2e-escape-hold-p adapter '(:escape-hold t))))
         "no independent held Escape calibration")
        ;; A local shortcut with verified cleanup is still measurable.
        (t (nth-value 1 (e2e-shortcut-restore adapter action)))))

(defun e2e-key-stimulus-problems (adapter cases)
  (loop for case in cases append
    ;; Current selectors include every key with its lock state and event.
    ;; Older selections carried only the extended keys and modifiers.
    (loop for (key modifiers locks event) in (or (getf case :key-stimuli)
                                                (getf case :extended-key-stimuli))
          for action = (list :kind :press :key key :mods modifiers :locks locks :event (or event :tap))
          for problem = (e2e-press-problem adapter action)
          when problem
            collect (list :status :not-executed :case (getf case :id) :adapter adapter
                          :reason problem :key key :modifiers modifiers))))

(defun e2e-check-key-stimuli (adapter cases work &key record-gaps)
  (let ((problems (e2e-key-stimulus-problems adapter cases)))
    (when problems
      ;; VT adapters report :unavailable at the action itself. Preserve
      ;; that real result and the rest of the selection in an acquisition.
      ;; A warm check that needs the complete stimulus set still refuses it.
      (when (and record-gaps (eq :vt (getf (find-e2e-adapter adapter) :admission-policy)))
        (write-data-forms problems (merge-pathnames "unavailable-stimuli.lisp" work) :if-exists :error)
        (return-from e2e-check-key-stimuli problems))
      (write-data-forms (list (list :status :not-executed :stimuli problems))
                        (merge-pathnames "status.lisp" work) :if-exists :error)
      (control-fail "~A: ~S for ~A (~S)" (getf (first problems) :reason) (getf (first problems) :key)
                    (getf (first problems) :case) adapter))))

(defparameter *e2e-keyboard-terminfo*
  '((:kitty "xterm-kitty") (:alacritty "alacritty" "alacritty-direct")
    (:ghostty "xterm-ghostty" (:ncurses "xterm-256color"))
    (:foot "foot" "foot-direct") (:wezterm (:ncurses "xterm-256color") "wezterm")
    (:rio "xterm-rio" "rio") (:contour "contour")
    (:xterm (:ncurses "xterm") (:ncurses "xterm-256color"))
    (:tmux (:ncurses "tmux-256color") (:ncurses "tmux"))
    ;; The simulator sets TERM=vt100 before starting the PTY child.
    (:vt100 (:ncurses "vt100"))
    (:urxvt "rxvt-unicode" "rxvt-unicode-256color")
    (:st (:ncurses "st") (:ncurses "st-256color"))))

(defun e2e-terminfo-providers (adapter)
  (remove-duplicates
   (loop for spec in (rest (assoc adapter *e2e-keyboard-terminfo*))
         collect (if (consp spec) (first spec) adapter))))

(defun e2e-terminfo-capability-names ()
  (remove-duplicates
   (append '("kbs" "smkx" "rmkx")
           (loop for (key normal nil application) in *kitty-legacy-functional* append
             (cons (or application normal)
                   (loop for chord from 1 to 6 for cap = (kitty-modified-capability key chord)
                         when cap collect cap))))
   :test #'equal))

(defun e2e-terminfo-capability-result (capability output errors status)
  (cond ((and (zerop status) (zerop (length errors))) (cons capability (map 'list #'char-code output)))
        ((and (zerop (length output))
              (or (and (= status 1) (zerop (length errors)))
                  (and (= status 4) (equal errors (format nil "tput: unknown terminfo capability '~A'~%" capability))))) nil)
        (t (control-fail "Could not read terminfo capability ~A (exit ~D): ~A" capability status errors))))

(defun e2e-read-terminfo-capability (tput root term capability)
  (multiple-value-bind (output errors status)
      (uiop:run-program (list "env" "-u" "TERMCAP" (format nil "TERMINFO=~A" root)
                              (format nil "TERMINFO_DIRS=~A" root) "HOME=/nonexistent" "LC_ALL=C"
                              tput "-T" term capability)
                        :output :string :error-output :string :external-format :latin-1 :ignore-error-status t)
    (e2e-terminfo-capability-result capability output errors status)))

(defun e2e-same-terminfo-p (previous adapter term provider file digest tput)
  ;; Only a receipt from an earlier child of this replay can reach here.
  ;; The lookup table is a property of the immutable entry and reader.
  (and (eql +keyboard-terminfo-schema+ (getf previous :schema)) (eq :captured (getf previous :status))
       (eq adapter (getf previous :adapter)) (equal term (getf previous :term))
       (eq provider (getf previous :provider))
       (uiop:string-prefix-p "/nix/store/" file) (uiop:string-prefix-p "/nix/store/" tput)
       (equal file (getf previous :entry)) (equal digest (getf previous :sha256))
       (equal tput (getf previous :tput))))

(defun e2e-read-keyboard-terminfo (adapter term tput roots &optional previous)
  (let* ((entry (find term (cdr (assoc adapter *e2e-keyboard-terminfo*))
                      :key (lambda (entry) (if (consp entry) (second entry) entry)) :test #'equal))
         (provider (if (consp entry) (first entry) adapter))
         (root (cdr (assoc provider roots)))
         (file (when (and entry root (probe-file root))
                 (let ((dir (uiop:ensure-directory-pathname root)))
                   (or (probe-file (merge-pathnames (format nil "~C/~A" (char term 0) term) dir))
                       (probe-file (merge-pathnames (format nil "~(~2,'0X~)/~A" (char-code (char term 0)) term) dir)))))))
    (unless (and file tput (probe-file tput))
      (return-from e2e-read-keyboard-terminfo
        (list :schema +keyboard-terminfo-schema+ :adapter adapter :term term :status :unavailable
              :reason "No pinned terminfo entry for the terminal's TERM")))
    (let* ((digest (e2e-sha256-file file))
           (path (namestring (truename file))) (reader (namestring (truename tput)))
           (capabilities
             (if (e2e-same-terminfo-p previous adapter term provider path digest reader)
                 (getf previous :capabilities)
                 (remove nil (mapcar (lambda (cap) (e2e-read-terminfo-capability tput root term cap))
                                     (e2e-terminfo-capability-names))))))
      (unless (equal digest (e2e-sha256-file file)) (control-fail "Terminfo entry changed during capture"))
      (list :schema +keyboard-terminfo-schema+ :adapter adapter :term term :status :captured :provider provider
            :entry path :sha256 digest :tput reader :capabilities capabilities))))

(defun e2e-keyboard-terminfo-receipt (adapter case-id &optional previous)
  (when (and (assoc adapter *e2e-keyboard-terminfo*) (uiop:string-prefix-p "kitty-keyboard-protocol/" case-id))
    (e2e-read-keyboard-terminfo adapter (uiop:getenv "TERM") (uiop:getenv "TTEST_TERMINFO_TPUT")
                               (loop for provider in (e2e-terminfo-providers adapter)
                                     collect (cons provider (uiop:getenv (format nil "TTEST_TERMINFO_~A" provider))))
                               previous)))
