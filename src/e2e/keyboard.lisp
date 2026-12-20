(in-package #:ttest)

(defgeneric e2e-extended-key-mapped-p (adapter key modifiers))

(defmethod e2e-extended-key-mapped-p (adapter key modifiers)
  (declare (ignore adapter key modifiers))
  nil)

(defun e2e-planned-key-problem (adapter key modifiers locks event)
  (let ((action (list :kind :press :key key :mods modifiers :locks locks :event (or event :tap))))
    (cond ((eq adapter :foot) (foot-e2e-press-unavailable-reason action))
          ((eq adapter :vt100) (e2e-vt100-press-problem action))
          ((not (e2e-extended-key-mapped-p adapter key modifiers))
           "no admitted stimulus on this adapter")
          ((and (member event '(:hold-on :hold-off))
                (not (e2e-escape-hold-p adapter '(:escape-hold t))))
           "no independent held Escape calibration")
          (t
           ;; Ask the same shortcut policy as the live controller. A
           ;; restorable action is allowed. Only a refusal blocks the key.
           (nth-value 1
             (case adapter
               (:alacritty (alacritty-shortcut-restore action))
               (:contour (contour-shortcut-restore action))
               (:ghostty (ghostty-shortcut-restore action))
               (:kitty (kitty-shortcut-restore action))
               (:rio (rio-shortcut-restore action))
               (:wezterm (wezterm-shortcut-restore action))))))))

(defun e2e-key-stimulus-problems (adapter cases)
  (loop for case in cases append
    ;; Current selectors include every key with its lock state and event.
    ;; Older selections carried only the extended keys and modifiers.
    (loop for (key modifiers locks event) in (or (getf case :key-stimuli)
                                                (getf case :extended-key-stimuli))
          for problem = (e2e-planned-key-problem adapter key modifiers locks event)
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
    (:urxvt "rxvt-unicode" "rxvt-unicode-256color")
    (:st (:ncurses "st") (:ncurses "st-256color"))))

(defun e2e-terminfo-capability-names ()
  (remove-duplicates
   (cons "kbs" (loop for (key normal nil application) in *kitty-legacy-functional* append
                 (remove nil (list* normal application
                                    (loop for chord from 1 to 6 collect (kitty-modified-capability key chord))))))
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
  (and (eql 1 (getf previous :schema)) (eq :captured (getf previous :status))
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
        (list :schema 1 :adapter adapter :term term :status :unavailable
              :reason "No pinned terminfo entry for the terminal's TERM")))
    (let* ((digest (e2e-sha256-file file))
           (path (namestring (truename file))) (reader (namestring (truename tput)))
           (capabilities
             (if (e2e-same-terminfo-p previous adapter term provider path digest reader)
                 (getf previous :capabilities)
                 (remove nil (mapcar (lambda (cap) (e2e-read-terminfo-capability tput root term cap))
                                     (e2e-terminfo-capability-names))))))
      (unless (equal digest (e2e-sha256-file file)) (control-fail "Terminfo entry changed during capture"))
      (list :schema 1 :adapter adapter :term term :status :captured :provider provider
            :entry path :sha256 digest :tput reader :capabilities capabilities))))

(defun e2e-keyboard-terminfo-receipt (adapter case-id &optional previous)
  (when (and (assoc adapter *e2e-keyboard-terminfo*) (uiop:string-prefix-p "kitty-keyboard-protocol/" case-id))
    (e2e-read-keyboard-terminfo adapter (uiop:getenv "TERM") (uiop:getenv "TTEST_TERMINFO_TPUT")
                               (loop for provider in '(:kitty :alacritty :ghostty :foot :wezterm :rio :contour :urxvt :ncurses)
                                     collect (cons provider (uiop:getenv (format nil "TTEST_TERMINFO_~A" provider))))
                               previous)))
