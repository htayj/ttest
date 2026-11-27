(in-package #:ttest)

(defgeneric e2e-extended-key-mapped-p (adapter key modifiers))

(defmethod e2e-extended-key-mapped-p (adapter key modifiers)
  (declare (ignore adapter key modifiers))
  nil)

(defun e2e-key-stimulus-problems (adapter cases)
  (loop for case in cases append
    (loop for (key modifiers) in (remove-duplicates
                                  (append (getf case :extended-key-stimuli)
                                          (when (and (not (eq adapter :vt100))
                                                     (eq :x11 (getf (gethash adapter *e2e-adapters*) :display)))
                                            (loop for (key mods) in (getf case :key-stimuli) collect (list key mods))))
                                  :test #'equal)
          unless (e2e-extended-key-mapped-p adapter key modifiers)
            collect (list :status :not-executed :case (getf case :id) :adapter adapter
                          :reason "no admitted stimulus on this adapter" :key key :modifiers modifiers))))

(defun e2e-check-key-stimuli (adapter cases work)
  (let ((problems (e2e-key-stimulus-problems adapter cases)))
    (when problems
      (write-data-forms (list (list :status :not-executed :stimuli problems))
                        (merge-pathnames "status.lisp" work) :if-exists :error)
      (control-fail "~A: ~S for ~A (~S)" (getf (first problems) :reason) (getf (first problems) :key)
                    (getf (first problems) :case) adapter))))

(defparameter *e2e-keyboard-terminfo*
  '((:kitty "xterm-kitty") (:alacritty "alacritty" "alacritty-direct")
    (:ghostty "xterm-ghostty" (:ncurses "xterm-256color"))
    (:foot "foot" "foot-direct") (:wezterm (:ncurses "xterm-256color") "wezterm")
    (:rio "xterm-rio" "rio") (:contour "contour")))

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

(defun e2e-read-keyboard-terminfo (adapter term tput roots)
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
    (let ((digest (e2e-sha256-file file))
          (capabilities (remove nil (mapcar (lambda (cap) (e2e-read-terminfo-capability tput root term cap))
                                             (e2e-terminfo-capability-names)))))
      (unless (equal digest (e2e-sha256-file file)) (control-fail "Terminfo entry changed during capture"))
      (list :schema 1 :adapter adapter :term term :status :captured :provider provider
            :entry (namestring (truename file)) :sha256 digest :tput (namestring (truename tput))
            :capabilities capabilities))))

(defun e2e-keyboard-terminfo-receipt (adapter case-id)
  (when (and (assoc adapter *e2e-keyboard-terminfo*) (uiop:string-prefix-p "kitty-keyboard-protocol/" case-id))
    (e2e-read-keyboard-terminfo adapter (uiop:getenv "TERM") (uiop:getenv "TTEST_TERMINFO_TPUT")
                               (loop for provider in '(:kitty :alacritty :ghostty :foot :wezterm :rio :contour :ncurses)
                                     collect (cons provider (uiop:getenv (format nil "TTEST_TERMINFO_~A" provider)))))))
