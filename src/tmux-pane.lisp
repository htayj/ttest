(in-package #:ttest)

(declaim (ftype function attribute-set))

(define-condition grid-readback-error (error)
  ((message :initarg :message :reader grid-readback-error-message))
  (:report (lambda (condition stream) (write-string (grid-readback-error-message condition) stream))))

(defun grid-readback-fail (control &rest arguments)
  (error 'grid-readback-error :message (apply #'format nil control arguments)))

(defgeneric session-grid-reading (transport session))

(defmethod session-grid-reading (transport session)
  (declare (ignore session))
  (values (transport-grid transport) nil))

(defun session-read-grid (session)
  (session-grid-reading (session-transport session) session))

(defgeneric grid-draws-capture-p (transport))

(defmethod grid-draws-capture-p (transport)
  (declare (ignore transport))
  t)

(defgeneric transport-grid-routes (transport probe))

(defmethod transport-grid-routes (transport probe)
  (declare (ignore probe))
  (let ((grid (transport-grid transport)))
    (when grid (if (grid-attributes grid) '(:grid :grid-attributes) '(:grid)))))

(defgeneric transport-grid-refusal (transport clauses))

(defmethod transport-grid-refusal (transport clauses)
  (declare (ignore transport clauses))
  nil)

(defparameter *pane-command-seconds* 5)

(defparameter *pane-sgr-attributes*
  '((1 :bold) (4 :underline) (5 :blink) (7 :reverse) (8 :invisible)))

(defparameter *pane-sgr-clears*
  '((24 :underline) (25 :blink) (27 :reverse) (28 :invisible)))

(defparameter *pane-sgr-ignored*
  '(2 3 9 21 23 29 39 49 53 55 59))

(defclass tmux-pane-mixin ()
  ((program :initarg :program :initform nil :accessor tmux-pane-program)
   (socket :initarg :socket :initform nil :accessor tmux-pane-socket)
   (pane :initarg :pane :initform nil :accessor tmux-pane-id)
   (server-pid :initarg :server-pid :initform nil :accessor tmux-pane-server-pid)
   (owner-pid :initarg :owner-pid :initform nil :accessor tmux-pane-owner-pid)))

(defclass tmux-pane-transport (tmux-pane-mixin tty-transport) ())

(defun tmux-pane-split-environment (value)
  (let* ((last (position #\, value :from-end t))
         (middle (and last (position #\, value :from-end t :end last))))
    (when (and middle (plusp middle) (< (1+ last) (length value)))
      (list (subseq value 0 middle)
            (parse-integer value :start (1+ middle) :end last :junk-allowed t)
            (subseq value (1+ last))))))

(defun tmux-pane-environment ()
  (let* ((tmux (uiop:getenv "TMUX")) (pane (uiop:getenv "TMUX_PANE"))
         (parts (and tmux (plusp (length tmux)) (tmux-pane-split-environment tmux))))
    (unless (and parts (second parts) pane (plusp (length pane)))
      (transport-failure "Not running inside a tmux pane: TMUX and TMUX_PANE are required"))
    (list :socket (first parts) :server-pid (second parts) :pane pane)))

(defun tmux-pane-server-program (pid)
  (handler-case (namestring (truename (format nil "/proc/~D/exe" pid)))
    (error () (transport-failure "Cannot find the tmux server program of process ~D" pid))))

(defun make-tmux-pane-transport (&rest initargs)
  (apply #'make-instance 'tmux-pane-transport initargs))

(defmethod transport-open :before ((transport tmux-pane-mixin))
  (unless (tmux-pane-socket transport)
    (let ((environment (tmux-pane-environment)))
      (setf (tmux-pane-socket transport) (getf environment :socket)
            (tmux-pane-server-pid transport) (getf environment :server-pid)
            (tmux-pane-id transport) (getf environment :pane))))
  (unless (tmux-pane-program transport)
    (setf (tmux-pane-program transport) (tmux-pane-server-program (tmux-pane-server-pid transport))))
  (unless (tmux-pane-owner-pid transport)
    (setf (tmux-pane-owner-pid transport) (sb-posix:getpid))))

(defmethod transport-grid-label ((transport tmux-pane-mixin))
  "Screen contents read from tmux's own copy of the screen with capture-pane; drawn by ttest.")

(defmethod grid-draws-capture-p ((transport tmux-pane-mixin))
  nil)

(defgeneric tmux-pane-run (transport arguments))

(defmethod tmux-pane-run ((transport tmux-pane-mixin) arguments)
  (let ((output (merge-pathnames (format nil "ttest-pane-~D-~D.out" (sb-posix:getpid) (random (expt 2 32)))
                                 (uiop:temporary-directory)))
        (deadline (deadline-after *pane-command-seconds*)))
    (unwind-protect
         (let ((process (handler-case
                            (sb-ext:run-program (tmux-pane-program transport)
                                                (list* "-S" (tmux-pane-socket transport) arguments)
                                                :input nil :output output :if-output-exists :supersede :error nil
                                                :external-format :latin-1 :wait nil)
                          (error (condition)
                            (grid-readback-fail "cannot run tmux: ~A" condition)))))
           (loop while (and (sb-ext:process-alive-p process) (plusp (seconds-until deadline)))
                 do (sleep 0.005))
           (when (sb-ext:process-alive-p process)
             (ignore-errors (sb-ext:process-kill process 9))
             (sb-ext:process-wait process)
             (sb-ext:process-close process)
             (grid-readback-fail "tmux did not answer within ~D seconds" *pane-command-seconds*))
           (let ((code (sb-ext:process-exit-code process)))
             (sb-ext:process-close process)
             (unless (eql code 0)
               (grid-readback-fail "tmux exited with status ~A" code)))
           (with-open-file (stream output :external-format :latin-1)
             (let ((text (make-string (file-length stream))))
               (subseq text 0 (read-sequence text stream)))))
      (ignore-errors (delete-file output)))))

(defun tmux-pane-capture (transport)
  (tmux-pane-run transport (list "capture-pane" "-p" "-e" "-t" (tmux-pane-id transport))))

(defparameter *pane-info-format*
  "#{pane_id} #{pane_pid} #{pid} #{pane_height} #{pane_width} #{cursor_y} #{cursor_x} #{pane_in_mode} #{socket_path}")

(defgeneric tmux-pane-process-chain (transport))

(defun process-parent-pid (pid)
  (handler-case
      (let* ((stat (uiop:read-file-string (format nil "/proc/~D/stat" pid)))
             (fields (readback-split (subseq stat (1+ (position #\) stat :from-end t))) #\Space)))
        (parse-integer (third fields)))
    (error () nil)))

(defmethod tmux-pane-process-chain ((transport tmux-pane-mixin))
  (loop with pid = (tmux-pane-owner-pid transport)
        while (and pid (> pid 1))
        collect pid
        do (setf pid (process-parent-pid pid))))

(defun tmux-pane-info (transport)
  (let* ((text (string-right-trim '(#\Newline)
                                  (tmux-pane-run transport (list "display-message" "-p" "-t" (tmux-pane-id transport)
                                                                 *pane-info-format*))))
         (fields (readback-split text #\Space)))
    (unless (= 9 (length fields))
      (grid-readback-fail "tmux answered the pane query with ~D fields instead of 9" (length fields)))
    (destructuring-bind (pane pane-pid server-pid height width cursor-y cursor-x mode socket) fields
      (flet ((number (value)
               (or (and (plusp (length value)) (every #'digit-char-p value) (parse-integer value))
                   (grid-readback-fail "tmux answered the pane query with a malformed number ~S" value))))
        (let ((info (list :pane pane :pane-pid (number pane-pid) :server-pid (number server-pid)
                          :rows (number height) :cols (number width)
                          :cursor (list (1+ (number cursor-y)) (1+ (number cursor-x)))
                          :mode (number mode) :socket socket)))
          (unless (equal pane (tmux-pane-id transport))
            (grid-readback-fail "the capture came from pane ~A, not ~A" pane (tmux-pane-id transport)))
          (unless (member (getf info :pane-pid) (tmux-pane-process-chain transport))
            (grid-readback-fail "pane ~A belongs to process ~D, which is neither this runner (~D) nor one of its parents"
                                pane (getf info :pane-pid) (tmux-pane-owner-pid transport)))
          (unless (eql (getf info :server-pid) (tmux-pane-server-pid transport))
            (grid-readback-fail "the answering tmux server is process ~D, not ~D"
                                (getf info :server-pid) (tmux-pane-server-pid transport)))
          (unless (equal socket (tmux-pane-socket transport))
            (grid-readback-fail "the answering tmux server listens on ~A, not ~A" socket (tmux-pane-socket transport)))
          (unless (zerop (getf info :mode))
            (grid-readback-fail "the pane is in a mode (copy or view) and does not show the screen"))
          info)))))

(defun pane-sgr-number (token)
  (if (and (plusp (length token)) (every #'digit-char-p token))
      (parse-integer token)
      (grid-readback-fail "unrecognised SGR parameter ~S in the capture" token)))

(defun pane-sgr-colour (kind tokens)
  (let ((value (and tokens (pane-sgr-number (first tokens)))))
    (case value
      (5 (unless (= 2 (min 2 (length tokens))) (grid-readback-fail "truncated colour in the capture"))
       (nthcdr 2 tokens))
      (2 (when (< (length tokens) 4) (grid-readback-fail "truncated colour in the capture"))
       (nthcdr 4 tokens))
      (t (grid-readback-fail "unrecognised ~D colour form in the capture" kind)))))

(defun pane-sgr-action (value)
  (cond ((zerop value) '(:reset))
        ((= value 22) '(:clear :bold))
        ((assoc value *pane-sgr-attributes*) (list :set (second (assoc value *pane-sgr-attributes*))))
        ((assoc value *pane-sgr-clears*) (list :clear (second (assoc value *pane-sgr-clears*))))
        ((or (member value *pane-sgr-ignored*) (<= 30 value 37) (<= 40 value 47) (<= 90 value 97) (<= 100 value 107))
         '(:ignore))
        (t (grid-readback-fail "unrecognised SGR code ~D in the capture" value))))

(defun pane-sgr-codes (parameters)
  (let ((tokens (readback-split parameters #\;)) (actions '()))
    (loop while tokens
          do (let ((token (pop tokens)))
               (if (find #\: token)
                   (let ((head (readback-split token #\:)))
                     (push (case (pane-sgr-number (first head))
                             (4 (if (equal (rest head) '("0")) '(:clear :underline) '(:set :underline)))
                             ((38 48 58) '(:ignore))
                             (t (grid-readback-fail "unrecognised SGR parameter ~S in the capture" token)))
                           actions))
                   (let ((value (if (string= token "") 0 (pane-sgr-number token))))
                     (if (member value '(38 48 58))
                         (setf tokens (pane-sgr-colour value tokens)
                               actions (cons '(:ignore) actions))
                         (push (pane-sgr-action value) actions))))))
    (nreverse actions)))

(defun parse-pane-line (line cols row)
  (let ((texts (make-array cols :initial-element " "))
        (styles (make-array cols :initial-element '()))
        (state '()) (column 0) (index 0) (size (length line)))
    (loop while (< index size)
          do (let* ((char (char line index)) (code (char-code char)))
               (cond ((= code 27)
                      (let ((stop (and (< (1+ index) size) (char= #\[ (char line (1+ index)))
                                       (position #\m line :start index))))
                        (unless (and stop (every (lambda (c) (or (digit-char-p c) (find c ";:")))
                                                 (subseq line (+ index 2) stop)))
                          (grid-readback-fail "row ~D holds an escape sequence other than SGR" row))
                        (dolist (action (pane-sgr-codes (subseq line (+ index 2) stop)))
                          (ecase (first action)
                            (:reset (setf state '()))
                            (:ignore nil)
                            (:set (pushnew (second action) state))
                            (:clear (setf state (remove (second action) state)))))
                        (setf index (1+ stop))))
                     ((<= 32 code 126)
                      (when (>= column cols)
                        (grid-readback-fail "row ~D is wider than the ~D-column pane" row cols))
                      (setf (svref texts column) (string char)
                            (svref styles column) (copy-list state))
                      (incf column)
                      (incf index))
                     (t (grid-readback-fail "row ~D holds a character outside printable ASCII (code ~D)" row code)))))
    (when state
      (grid-readback-fail "row ~D ends with an open attribute" row))
    (values texts styles)))

(defun parse-pane-capture (text rows cols)
  (unless (and (plusp (length text)) (char= #\Newline (char text (1- (length text)))))
    (grid-readback-fail "the capture does not end with a line feed"))
  (let ((lines (readback-split (subseq text 0 (1- (length text))) #\Newline)))
    (unless (= rows (length lines))
      (grid-readback-fail "the capture has ~D rows instead of ~D" (length lines) rows))
    (let ((texts (make-array rows)) (styles (make-array rows)))
      (loop for line in lines for row from 1
            do (multiple-value-bind (row-texts row-styles) (parse-pane-line line cols row)
                 (setf (svref texts (1- row)) row-texts (svref styles (1- row)) row-styles)))
      (values texts styles))))

(defun tmux-pane-grid-reading (transport)
  (let* ((before (tmux-pane-capture transport))
         (info (tmux-pane-info transport))
         (after (tmux-pane-capture transport)))
    (unless (string= before after)
      (grid-readback-fail "the screen changed while it was being read"))
    (multiple-value-bind (texts styles) (parse-pane-capture before (getf info :rows) (getf info :cols))
      (values (make-grid :rows texts :attributes styles :cursor (getf info :cursor))
              (list :pane-capture (getf info :pane) :server (getf info :server-pid) :cursor (getf info :cursor)
                    :bytes (map 'octet-vector #'char-code before))))))

(defmethod session-grid-reading ((transport tmux-pane-mixin) session)
  (multiple-value-bind (replies seen) (session-query session '())
    (declare (ignore replies))
    (if (not seen)
        (values nil "tmux capture refused: the sentinel before the capture was not answered")
        (handler-case
            (multiple-value-bind (grid record) (tmux-pane-grid-reading transport)
              (session-observe-io session :control :data record (session-cleaning-p session))
              (values grid nil))
          (grid-readback-error (condition)
            (values nil (format nil "tmux capture failed: ~A" (grid-readback-error-message condition))))))))

(defmethod transport-grid-routes ((transport tmux-pane-mixin) probe)
  (and (pane-calibration probe) '(:grid :grid-attributes)))

(defun pane-clause-text (clause)
  (case (first clause)
    (:row (third clause))
    (:cell (fourth clause))))

(defun pane-unreadable-character (clauses)
  (dolist (clause clauses)
    (let ((text (pane-clause-text clause)))
      (when (stringp text)
        (let ((found (find-if (lambda (char) (not (<= 32 (char-code char) 126))) text)))
          (when found (return found)))))))

(defmethod transport-grid-refusal ((transport tmux-pane-mixin) clauses)
  (let ((unreadable (pane-unreadable-character clauses)))
    (cond ((some (lambda (clause) (and (eq :cell (first clause)) (= 6 (length clause)) (eq :attrs (fifth clause))
                                       (member :protected (sixth clause))))
                 clauses)
           "tmux capture cannot show the protected attribute: tmux keeps no such attribute")
          (unreadable
           (format nil "tmux capture cannot read U+~4,'0X: the capture holds printable ASCII only" (char-code unreadable))))))

(defun pane-calibration (probe)
  (let ((value (getf probe :pane)))
    (when (and (consp value) (eq (first value) :calibrated))
      (rest value))))

(defun pane-calibration-expected (cell-table rows cols)
  (let ((texts (make-array (list rows cols) :initial-element " "))
        (styles (make-array (list rows cols) :initial-element '())))
    (loop for (text sgr) in cell-table for col from 0
          do (setf (aref texts 0 col) text
                   (aref styles 0 col) (attribute-set
                                        (loop for token in (and sgr (readback-split sgr #\;))
                                              collect (second (assoc (parse-integer token) *pane-sgr-attributes*))))))
    (setf (aref texts 0 19) "J" (aref texts (1- rows) (- cols 2)) "Y" (aref texts (1- rows) (1- cols)) "Z")
    (values texts styles)))

(defun pane-grid-differences (grid texts styles)
  (let ((differences '()))
    (loop for row from 1 to (length (grid-rows grid))
          do (loop for col from 1 to (length (svref (grid-rows grid) (1- row)))
                   unless (and (equal (grid-cell grid row col) (aref texts (1- row) (1- col)))
                               (equal (attribute-set (svref (svref (grid-attributes grid) (1- row)) (1- col)))
                                      (aref styles (1- row) (1- col))))
                     do (push (list row col) differences)))
    (nreverse differences)))

(defparameter *pane-calibration-cells*
  '(("A" nil) ("B" "1") ("C" nil) ("D" "4") ("E" "5") ("F" "7") ("G" "8") ("H" "1;4;5;7") ("I" nil)))

(defun pane-calibration-draw (session geometry)
  (destructuring-bind (rows cols) geometry
    (session-send session '(:csi "0" #\m) '(:csi "2" #\J) '(:csi "1;1" #\H))
    (loop for (text sgr) in *pane-calibration-cells*
          do (apply #'session-send session
                    (append (and sgr (list (list :csi sgr #\m))) (list (list :text text))
                            (and sgr (list '(:csi "0" #\m))))))
    (session-send session '(:csi "1;20" #\H) '(:text "J")
                  (list :csi (format nil "~D;~D" rows (1- cols)) #\H) '(:text "YZ") '(:csi "1;1" #\H))))

(defmethod calibrate-pane ((transport tmux-pane-mixin) session probe)
  (let ((geometry (getf probe :geometry)))
    (unless (and (consp geometry) (= 2 (length geometry)) (every #'integerp geometry)
                 (>= (first geometry) 2) (>= (second geometry) 21))
      (return-from calibrate-pane '(:uncalibrated :reason "the probe found no usable geometry")))
    (flet ((fail (reason)
             (return-from calibrate-pane
               (progn (session-send session '(:csi "0" #\m) '(:csi "2" #\J) '(:csi "1;1" #\H))
                      (list :uncalibrated :reason reason))))
           (read-grid ()
             (multiple-value-bind (grid problem) (session-read-grid session)
               (values grid problem))))
      (pane-calibration-draw session geometry)
      (multiple-value-bind (first-grid problem) (read-grid)
        (when problem (fail problem))
        (unless (and (= (first geometry) (length (grid-rows first-grid)))
                     (= (second geometry) (length (svref (grid-rows first-grid) 0))))
          (fail "the capture size differs from the probe geometry"))
        (multiple-value-bind (texts styles) (pane-calibration-expected *pane-calibration-cells* (first geometry) (second geometry))
          (when (pane-grid-differences first-grid texts styles)
            (fail "the calibration capture did not reproduce the drawn cells"))
          (session-send session '(:csi "1;3" #\H) '(:csi "1" #\m) '(:text "K") '(:csi "0" #\m) '(:csi "1;1" #\H))
          (multiple-value-bind (second-grid problem) (read-grid)
            (when problem (fail problem))
            (setf (aref texts 0 2) "K" (aref styles 0 2) '(:bold))
            (unless (and (null (pane-grid-differences second-grid texts styles))
                         (equal '((1 3)) (loop for row from 1 to (first geometry)
                                               append (loop for col from 1 to (second geometry)
                                                            unless (and (equal (grid-cell first-grid row col)
                                                                               (grid-cell second-grid row col))
                                                                        (equal (svref (svref (grid-attributes first-grid) (1- row)) (1- col))
                                                                               (svref (svref (grid-attributes second-grid) (1- row)) (1- col))))
                                                              collect (list row col)))))
              (fail "the negative control capture did not change exactly the changed cell"))
            (session-send session '(:csi "0" #\m) '(:csi "2" #\J) '(:csi "1;1" #\H))
            (list :calibrated :rows (first geometry) :cols (second geometry)
                  :attributes (mapcar #'second *pane-sgr-attributes*)
                  :pane (tmux-pane-id transport) :server (tmux-pane-server-pid transport))))))))
