(require :asdf)

(defpackage #:ttest-engine-child
  (:use #:cl)
  (:export #:load-engine #:serve #:main #:write-engine-version))

(in-package #:ttest-engine-child)

(defparameter *protocol-version* 1)
(defvar *source-root* nil)
(defvar *engine-version* nil)

(defun hex (octets)
  (with-output-to-string (stream)
    (loop for octet across octets do (format stream "~(~2,'0X~)" octet))))

(defun unhex (string)
  (unless (evenp (length string)) (error "odd-length hex payload"))
  (let ((octets (make-array (floor (length string) 2) :element-type '(unsigned-byte 8))))
    (dotimes (index (length octets) octets)
      (setf (aref octets index) (parse-integer string :start (* 2 index) :end (+ 2 (* 2 index)) :radix 16)))))

(defun utf8 (string)
  (sb-ext:string-to-octets string :external-format :utf-8))

(defun engine-function (name)
  (let* ((package (or (find-package "COMMON-TERM.ENGINE") (error "common-term.engine is not loaded")))
         (symbol (or (find-symbol name package) (error "common-term.engine has no ~A" name))))
    (fdefinition symbol)))

(defun terminal-symbol (name)
  (let ((package (or (find-package "NERIMUX/TERMINAL") (error "nerimux/terminal is not loaded"))))
    (or (find-symbol name package) (error "nerimux/terminal has no ~A" name))))

(defun call (name &rest arguments)
  (apply (engine-function name) arguments))

(defun slot-reader (name)
  (fdefinition (terminal-symbol name)))

(defun slot-clearer (name)
  (compile nil `(lambda (screen) (setf (,(terminal-symbol name) screen) nil))))

(defun load-engine (root)
  (let ((root (uiop:ensure-directory-pathname root))
        (*standard-output* *error-output*))
    (load (merge-pathnames "scripts/bootstrap.lisp" root))
    (asdf:load-system (if (asdf:find-system "common-term/engine" nil) "common-term/engine" "lispterm/engine"))
    (setf *source-root* (namestring root)
          *engine-version* (uiop:symbol-call "COMMON-TERM.ENGINE.COMPAT" "VERSION-STRING"))))

(defun send (stream control &rest arguments)
  (apply #'format stream control arguments)
  (terpri stream)
  (finish-output stream))

(defun cell-text (cell)
  (let ((combining (funcall (slot-reader "CELL-COMBINING") cell)))
    (if (zerop (call "CELL-WIDTH" cell))
        "-"
        (hex (utf8 (coerce (cons (call "CELL-CHARACTER" cell) combining) 'string))))))

(defun send-grid (stream screen)
  (let ((rows (call "ROWS" screen)) (columns (call "COLUMNS" screen)))
    (send stream "GRID ~D ~D ~D ~D" rows columns
          (1+ (call "CURSOR-ROW" screen)) (min columns (1+ (call "CURSOR-COLUMN" screen))))
    (dotimes (row rows)
      (send stream "ROW~{ ~A~}" (loop for column below columns
                                     collect (cell-text (call "CELL-AT" screen row column)))))))

(defun drain-replies (screen take clear-replies side-queues)
  (let ((replies (reverse (funcall take screen))))
    (funcall clear-replies screen)
    (mapc (lambda (clear) (funcall clear screen)) side-queues)
    (apply #'concatenate '(vector (unsigned-byte 8)) (mapcar #'utf8 replies))))

(defun split-request (line)
  (let ((space (position #\Space line)))
    (values (subseq line 0 space) (if space (subseq line (1+ space)) ""))))

(defun serve (input output)
  (let ((screen nil)
        (take (slot-reader "SCREEN-RESPONSE-QUEUE"))
        (clear-replies (slot-clearer "SCREEN-RESPONSE-QUEUE"))
        (side-queues (mapcar #'slot-clearer '("SCREEN-PASSTHROUGH-QUEUE" "SCREEN-CLIPBOARD-QUEUE"
                                              "SCREEN-NOTIFICATION-QUEUE"))))
    (send output "HELLO ~D ~A ~A" *protocol-version* (hex (utf8 *engine-version*)) (hex (utf8 *source-root*)))
    (loop for line = (read-line input nil nil)
          while line
          do (multiple-value-bind (verb argument) (split-request line)
               (handler-case
                   (cond ((string= verb "OPEN")
                          (destructuring-bind (rows columns)
                              (mapcar #'parse-integer (uiop:split-string argument :separator " "))
                            (setf screen (call "MAKE-SCREEN" :rows rows :columns columns))
                            (send output "OK")))
                         ((string= verb "QUIT") (send output "BYE") (return))
                         ((null screen) (send output "ERROR ~A" (hex (utf8 "no screen is open"))))
                         ((string= verb "FEED")
                          (call "FEED" screen (unhex argument))
                          (send output "OK ~A" (hex (drain-replies screen take clear-replies side-queues))))
                         ((string= verb "GRID") (send-grid output screen))
                         (t (send output "ERROR ~A" (hex (utf8 (format nil "unknown request ~A" verb))))))
                 (error (condition)
                   (send output "ERROR ~A" (hex (utf8 (princ-to-string condition))))))))))

(defun protocol-streams ()
  (values (sb-sys:make-fd-stream 0 :input t :external-format :latin-1 :buffering :full)
          (sb-sys:make-fd-stream 1 :output t :external-format :latin-1 :buffering :full)))

(defun fatal (output condition)
  (ignore-errors (send output "FATAL ~A" (hex (utf8 (princ-to-string condition)))))
  (sb-ext:exit :code 3 :abort t))

(defun run-loop (input output)
  (let ((*standard-output* *error-output*))
    (handler-case (serve input output)
      (error (condition) (fatal output condition))))
  (sb-ext:exit :code 0))

(defun write-engine-version (root file)
  (load-engine root)
  (with-open-file (stream file :direction :output :if-exists :supersede)
    (write-string *engine-version* stream)))

(defun main (root)
  (multiple-value-bind (input output) (protocol-streams)
    (handler-case (load-engine root)
      (error (condition) (fatal output condition)))
    (run-loop input output)))
