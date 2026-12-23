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

(defun e2e-isolated-shortcut-key (adapter item)
  ;; A selected case must contain the complete sequence and just
  ;; one known local action. Enter, Escape and F2 have two more taps afterward.
  (let* ((stimuli (getf item :key-stimuli))
         (key (caar stimuli)))
    (when (and (eq adapter :kitty) (member key '(:enter :escape :f2))
               (equal (getf item :id)
                      (ecase key
                        (:enter "kitty-keyboard-protocol/keyboard/legacy-c0-keys#enter")
                        (:escape "kitty-keyboard-protocol/keyboard/legacy-c0-keys#escape")
                        (:f2 "kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f2")))
               (equal stimuli (loop for mods in '(nil (:control) (:alt) (:shift) (:control :shift)
                                                    (:shift :alt) (:control :alt))
                                    collect (list key mods nil))))
      (return-from e2e-isolated-shortcut-key key))
    (when (and (member key (case adapter
                             (:kitty '(:n :t)) (:wezterm '(:m :n :t))
                             (:ghostty '(:e :n :o :t)) (:rio '(:d :r :comma)) (:contour '(:e))))
               (equal (getf item :id)
                      (format nil "kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#~(~A~)" key))
               (equal stimuli
                      (loop for mods in '((:shift) (:alt) (:control) (:shift :alt)
                                          (:control :alt) (:control :shift))
                            collect (list key mods nil))))
      key)))

(defun e2e-shortcut-policy (key)
  (case key
    ((nil) nil)
    ((:comma :f2) :editor-witness)
    (:escape :kitty-shell)
    (:m :check-mapping)
    (otherwise :foreground-witness)))

(defun e2e-isolated-shortcut-job-p (adapter options replays profile ordered)
  (and (eq :m3-static profile) (eql replays 2)
       (not (getf options :session)) (not (getf options :max-level))
       (getf options :case)
       (member (getf options :standard) '("kitty-keyboard-protocol" "kitty-terminal") :test #'equal)
       ;; Every instance in a publishable pair must use the same policy.
       (let ((policy (e2e-shortcut-policy (e2e-isolated-shortcut-key adapter (first ordered)))))
         (and policy (every (lambda (item)
                              (eq policy (e2e-shortcut-policy (e2e-isolated-shortcut-key adapter item))))
                            (rest ordered))))))

(defun e2e-key-stimulus-problems (adapter cases &key isolated-shortcut)
  (loop for case in cases append
    ;; Current selectors include every key with its lock state and event.
    ;; Older selections carried only the extended keys and modifiers.
    (loop for (key modifiers locks event) in (or (getf case :key-stimuli)
                                                (getf case :extended-key-stimuli))
          for action = (list :kind :press :key key :mods modifiers :locks locks :event (or event :tap))
          for problem = (if (and (eq adapter :vt100) (vt100-flow-key-p key modifiers)
                                 (not (eq key (e2e-vt100-serial-key case))))
                            *vt100-serial-refusal*
                            (e2e-press-problem adapter action))
          when (and problem
                    (not (and (member adapter '(:foot :vt100)) (e2e-escape-hold-p adapter case)
                              (member event '(:hold-on :hold-off))))
                    (not (and isolated-shortcut (eq key (e2e-isolated-shortcut-key adapter case))
                              (e2e-x11-shortcut-p action '(:control :shift))
                              (equal problem (nth-value 1 (e2e-shortcut-restore adapter action)))
                              (e2e-extended-key-mapped-p adapter key modifiers))))
            collect (list :status :not-executed :case (getf case :id) :adapter adapter
                          :reason problem :key key :modifiers modifiers))))

(defun e2e-check-key-stimuli (adapter cases work &key record-gaps isolated-shortcut)
  (let ((problems (e2e-key-stimulus-problems adapter cases :isolated-shortcut isolated-shortcut)))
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
