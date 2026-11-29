(in-package #:ttest/tests)

(defparameter *fake-attribute-bits*
  '((:protected . #x04) (:invisible . #x08) (:underline . #x10)
    (:reverse . #x20) (:blink . #x40) (:bold . #x80)))

(defparameter *fake-sgr-bits*
  '((1 :bold t) (4 :underline t) (5 :blink t) (7 :reverse t) (8 :invisible t)
    (22 :bold nil) (24 :underline nil) (25 :blink nil) (27 :reverse nil) (28 :invisible nil)))

(defparameter *fake-recognised-dec-modes* '(1 3 4 5 6 7 8 12 25 47 66 69 1000 1002 1004 1006 1047 1048 1049 2004))

(defparameter *fake-recognised-ansi-modes* '(2 4 12 20))

(defclass fake-terminal ()
  ((rows :initarg :rows :initform 24 :reader fake-rows)
   (cols :initarg :cols :initform 80 :reader fake-cols)
   (da1 :initarg :da1 :initform "?6c" :accessor fake-da1)
   (da2 :initarg :da2 :initform ">41;412;0c" :accessor fake-da2)
   (xtversion :initarg :xtversion :initform nil :accessor fake-xtversion)
   (answers-window-size :initarg :answers-window-size :initform t
                        :accessor fake-answers-window-size)
   (silent :initarg :silent :initform nil :accessor fake-silent)
   (tmux-like :initarg :tmux-like :initform nil :accessor fake-tmux-like)
   (decrqm :initarg :decrqm :initform nil :accessor fake-decrqm)
   (decrqss :initarg :decrqss :initform nil :accessor fake-decrqss)
   (decrqpsr :initarg :decrqpsr :initform nil :accessor fake-decrqpsr)
   (decrqcra :initarg :decrqcra :initform nil :accessor fake-decrqcra)
   (recipe :initarg :recipe :initform 0 :accessor fake-recipe)
   (checksum-offset :initarg :checksum-offset :initform 0 :reader fake-checksum-offset)
   (stale-shifts :initarg :stale-shifts :initform nil :reader fake-stale-shifts)
   (shifted-cells :initform (make-hash-table :test 'equal) :reader fake-shifted-cells)
   (ignore-decstr :initarg :ignore-decstr :initform nil :reader fake-ignore-decstr)
   (g0 :initform #\B :accessor fake-g0)
   (g1 :initform #\B :accessor fake-g1)
   (gl :initform 0 :accessor fake-gl)
   (pid-echo :initarg :pid-echo :initform t :accessor fake-pid-echo)
   (policy :initarg :policy :initform nil :accessor fake-policy)
   (level :initarg :level :initform nil :accessor fake-level)
   (row :initform 1 :accessor fake-row)
   (col :initform 1 :accessor fake-col)
   (top :accessor fake-top)
   (bottom :accessor fake-bottom)
   (origin-mode :initform nil :accessor fake-origin-mode)
   (autowrap :initform t :accessor fake-autowrap)
   (pending-wrap :initform nil :accessor fake-pending-wrap)
   (screen :accessor fake-screen)
   (attributes :initform '() :accessor fake-attributes)
   (protected :initform nil :accessor fake-protected)
   (dec-modes :initform (make-hash-table) :reader fake-dec-modes)
   (ansi-modes :initform (make-hash-table) :reader fake-ansi-modes)
   (tab-stops :accessor fake-tab-stops)
   (parser :initform (t::make-reply-parser) :reader fake-parser)
   (printer-sink :initarg :printer-sink :initform nil :accessor fake-printer-sink)
   (print-format :initarg :print-format :initform :attributed :accessor fake-print-format)
   (print-extent :initarg :print-extent :initform t :accessor fake-print-extent)
   (print-filter :initarg :print-filter :initform nil :accessor fake-print-filter)
   (printer-controller :initarg :printer-controller :initform nil :accessor fake-printer-controller)
   (received :initform '() :accessor fake-received)))

(defun fake-default-tab-stops (cols)
  (loop for col from 9 to cols by 8 collect col))

(defmethod initialize-instance :after ((fake fake-terminal) &key)
  (setf (fake-top fake) 1
        (fake-bottom fake) (fake-rows fake)
        (fake-screen fake) (make-array (list (fake-rows fake) (fake-cols fake)) :initial-element nil)
        (fake-tab-stops fake) (fake-default-tab-stops (fake-cols fake))))

(defun make-fake-terminal (&rest initargs)
  (apply #'make-instance 'fake-terminal initargs))

(defun fake-clamp (value low high)
  (max low (min high value)))

(defun fake-param (control index default)
  (let ((value (nth index (t::control-params control))))
    (if (and (integerp value) (plusp value)) value default)))

(defun fake-raw-param (control index)
  (let ((value (nth index (t::control-params control))))
    (if (integerp value) value 0)))

(defun fake-home-row (fake)
  (if (fake-origin-mode fake) (fake-top fake) 1))

(defun fake-move-to (fake row col)
  (setf (fake-row fake) row
        (fake-col fake) (fake-clamp col 1 (fake-cols fake))
        (fake-pending-wrap fake) nil))

(defun fake-cup (fake control)
  (let ((row (fake-param control 0 1)))
    (fake-move-to fake
                  (if (fake-origin-mode fake)
                      (fake-clamp (+ (fake-top fake) row -1) (fake-top fake) (fake-bottom fake))
                      (fake-clamp row 1 (fake-rows fake)))
                  (fake-param control 1 1))))

(defun fake-vertical-limits (fake)
  (let ((row (fake-row fake)))
    (values (if (>= row (fake-top fake)) (fake-top fake) 1)
            (if (<= row (fake-bottom fake)) (fake-bottom fake) (fake-rows fake)))))

(defun fake-cursor-up (fake count)
  (fake-move-to fake (max (fake-vertical-limits fake) (- (fake-row fake) count)) (fake-col fake)))

(defun fake-cursor-down (fake count)
  (fake-move-to fake
                (min (nth-value 1 (fake-vertical-limits fake)) (+ (fake-row fake) count))
                (fake-col fake)))

(defun fake-line-feed (fake)
  (unless (= (fake-row fake) (fake-bottom fake))
    (setf (fake-row fake) (min (fake-rows fake) (1+ (fake-row fake))))))

(defun fake-cell-bits (fake)
  (+ (loop for attribute in (fake-attributes fake)
           sum (cdr (assoc attribute *fake-attribute-bits*)))
     (if (fake-protected fake) #x04 0)))

(defun fake-cell (fake row col)
  (aref (fake-screen fake) (1- row) (1- col)))

(defun fake-print (fake character)
  (when (and (fake-pending-wrap fake) (fake-autowrap fake))
    (setf (fake-col fake) 1
          (fake-pending-wrap fake) nil)
    (fake-line-feed fake))
  (setf (aref (fake-screen fake) (1- (fake-row fake)) (1- (fake-col fake)))
        (cons character (fake-cell-bits fake)))
  (if (< (fake-col fake) (fake-cols fake))
      (incf (fake-col fake))
      (setf (fake-pending-wrap fake) (fake-autowrap fake))))

(defun fake-clear-cells (fake row from to)
  (loop for col from from to to
        do (setf (aref (fake-screen fake) (1- row) (1- col)) nil)))

(defun fake-insert-characters (fake count)
  (let ((row (1- (fake-row fake)))
        (col (1- (fake-col fake)))
        (screen (fake-screen fake)))
    (loop for index from col below (fake-cols fake)
          do (setf (gethash (list (1+ row) (1+ index)) (fake-shifted-cells fake))
                   (aref screen row index)))
    (loop for index downfrom (1- (fake-cols fake)) to col
          do (setf (aref screen row index)
                   (and (>= (- index count) col) (aref screen row (- index count)))))))

(defun fake-erase-display (fake control)
  (clrhash (fake-shifted-cells fake))
  (let ((row (fake-row fake))
        (cols (fake-cols fake)))
    (case (fake-raw-param control 0)
      (0 (fake-clear-cells fake row (fake-col fake) cols)
       (loop for below from (1+ row) to (fake-rows fake) do (fake-clear-cells fake below 1 cols)))
      (1 (loop for above from 1 below row do (fake-clear-cells fake above 1 cols))
       (fake-clear-cells fake row 1 (fake-col fake)))
      (2 (loop for each from 1 to (fake-rows fake) do (fake-clear-cells fake each 1 cols))))))

(defun fake-erase-line (fake control)
  (let ((row (fake-row fake)))
    (case (fake-raw-param control 0)
      (0 (fake-clear-cells fake row (fake-col fake) (fake-cols fake)))
      (1 (fake-clear-cells fake row 1 (fake-col fake)))
      (2 (fake-clear-cells fake row 1 (fake-cols fake))))))

(defun fake-set-margins (fake control)
  (let ((top (fake-param control 0 1))
        (bottom (fake-param control 1 (fake-rows fake))))
    (when (< top bottom (1+ (fake-rows fake)))
      (setf (fake-top fake) top
            (fake-bottom fake) bottom)
      (fake-move-to fake (fake-home-row fake) 1))))

(defun fake-set-mode (fake control value)
  (dolist (mode (t::control-params control))
    (when (integerp mode)
      (setf (gethash mode (fake-dec-modes fake)) value))
    (case mode
      (6 (setf (fake-origin-mode fake) value)
       (fake-move-to fake (fake-home-row fake) 1))
      (7 (setf (fake-autowrap fake) value)
       (unless value
         (setf (fake-pending-wrap fake) nil))))))

(defun fake-set-ansi-mode (fake control value)
  (dolist (mode (t::control-params control))
    (when (integerp mode)
      (setf (gethash mode (fake-ansi-modes fake)) value))))

(defun fake-sgr (fake control)
  (dolist (parameter (or (t::control-params control) '(0)))
    (let ((entry (assoc parameter *fake-sgr-bits*)))
      (cond ((member parameter '(nil 0))
             (setf (fake-attributes fake) '()))
            (entry
             (destructuring-bind (attribute on) (rest entry)
               (setf (fake-attributes fake)
                     (if on
                         (adjoin attribute (fake-attributes fake))
                         (remove attribute (fake-attributes fake))))))))))

(defun fake-soft-reset (fake)
  (setf (fake-origin-mode fake) nil
        (fake-autowrap fake) nil
        (fake-pending-wrap fake) nil
        (fake-attributes fake) '()
        (fake-protected fake) nil
        (fake-top fake) 1
        (fake-bottom fake) (fake-rows fake)))

(defun fake-operating-level (fake)
  (or (fake-level fake)
      (t::da1-level (parse-integer (fake-da1 fake) :start 1 :junk-allowed t))
      1))

(defun fake-decscl (fake control)
  (let ((requested (fake-raw-param control 0)))
    (when (<= 61 requested 65)
      (fake-soft-reset fake)
      (setf (fake-level fake) (- requested 60)))))

(defun fake-csi-reply (body)
  (t::encode-form (list :csi (subseq body 0 (1- (length body))) (char body (1- (length body))))))

(defun fake-dcs-reply (body)
  (t::encode-form (list :dcs body)))

(defun fake-cpr-reply (fake)
  (let ((row (if (and (fake-origin-mode fake) (not (fake-tmux-like fake)))
                 (1+ (- (fake-row fake) (fake-top fake)))
                 (fake-row fake)))
        (col (if (and (fake-pending-wrap fake) (fake-tmux-like fake))
                 (1+ (fake-cols fake))
                 (fake-col fake))))
    (fake-csi-reply (format nil "~D;~DR" row col))))

(defun fake-da-request-p (control private)
  (let ((params (t::control-params control)))
    (and (string= (t::control-private control) private)
         (or (null params) (and (null (rest params)) (member (first params) '(nil 0)))))))

(defun fake-mode-ps (table recognised mode)
  (multiple-value-bind (value present) (gethash mode table)
    (cond (present (if value 1 2))
          ((member mode recognised) 2)
          (t 0))))

(defun fake-decrqm-reply (fake control dec-p)
  (when (fake-decrqm fake)
    (let ((mode (fake-raw-param control 0)))
      (fake-csi-reply
       (format nil "~:[~;?~]~D;~D$y" dec-p mode
               (if dec-p
                   (case mode
                     (6 (if (fake-origin-mode fake) 1 2))
                     (7 (if (fake-autowrap fake) 1 2))
                     (t (fake-mode-ps (fake-dec-modes fake) *fake-recognised-dec-modes* mode)))
                   (fake-mode-ps (fake-ansi-modes fake) *fake-recognised-ansi-modes* mode)))))))

(defun fake-rendition-code (attributes)
  (+ #x40
     (if (member :reverse attributes) 8 0)
     (if (member :blink attributes) 4 0)
     (if (member :underline attributes) 2 0)
     (if (member :bold attributes) 1 0)))

(defun fake-deccir (fake)
  (format nil "1$u~D;~D;1;~C;~C;~C;0;2;@;BBBB"
          (fake-row fake) (fake-col fake)
          (code-char (fake-rendition-code (fake-attributes fake)))
          (code-char (+ #x40 (if (fake-protected fake) 1 0)))
          (code-char (+ #x40 (if (fake-pending-wrap fake) 8 0) (if (fake-origin-mode fake) 1 0)))))

(defun fake-dectabsr (fake)
  (format nil "2$u~{~D~^/~}" (fake-tab-stops fake)))

(defun fake-decrqpsr-reply (fake control)
  (when (and (fake-decrqpsr fake) (>= (fake-operating-level fake) 3))
    (case (fake-raw-param control 0)
      (1 (fake-dcs-reply (fake-deccir fake)))
      (2 (fake-dcs-reply (fake-dectabsr fake))))))

(defun fake-sgr-report (fake)
  (format nil "0~{;~D~}m"
          (loop for (code attribute on) in *fake-sgr-bits*
                when (and on (member attribute (fake-attributes fake)))
                  collect code)))

(defun fake-status-payload (fake selector)
  (cond ((string= selector "r") (format nil "~D;~Dr" (fake-top fake) (fake-bottom fake)))
        ((string= selector "m") (fake-sgr-report fake))
        ((string= selector "\"q") (format nil "~D\"q" (if (fake-protected fake) 1 0)))
        ((string= selector "\"p") (format nil "~D;1\"p" (+ 60 (fake-operating-level fake))))))

(defun fake-decrqss-reply (fake selector)
  (when (fake-decrqss fake)
    (let ((payload (fake-status-payload fake selector)))
      (fake-dcs-reply (if payload (format nil "1$r~A" payload) "0$r")))))

(defun fake-checksum-allowed-p (fake)
  (let ((policy (fake-policy fake)))
    (and (fake-decrqcra fake)
         (>= (fake-operating-level fake) 4)
         (not (t::policy-refuses-checksum-p policy)))))

(defun fake-recipe-bit-p (fake bit)
  (logtest bit (fake-recipe fake)))

(defun fake-cell-value (fake cell)
  (let ((code (char-code (car cell))))
    (+ (if (fake-recipe-bit-p fake 16) code (logand code #xff))
       (if (fake-recipe-bit-p fake 2) 0 (cdr cell)))))

(defun fake-rectangle-cells (fake top left bottom right)
  (loop for row from top to (min bottom (fake-rows fake))
        collect (loop for col from left to (min right (fake-cols fake))
                      collect (multiple-value-bind (stale present)
                                  (gethash (list row col) (fake-shifted-cells fake))
                                (if (and present (fake-stale-shifts fake)
                                         (not (and (integerp (fake-recipe fake))
                                                   (fake-recipe-bit-p fake 16))))
                                    stale
                                    (fake-cell fake row col))))))

(defun fake-xterm-checksum (fake rows)
  (let ((total 0) (trimmed 0) (embedded 0) (first t)
        (no-trim (fake-recipe-bit-p fake 4))
        (count-undrawn (fake-recipe-bit-p fake 8)))
    (dolist (row rows)
      (dolist (cell row)
        (let ((value (cond (cell (fake-cell-value fake cell))
                           ((or no-trim count-undrawn) 32))))
          (when value
            (cond ((or first cell (/= value 32))
                   (incf trimmed (+ value embedded))
                   (setf embedded 0))
                  (no-trim (incf embedded value)))
            (incf total value)
            (setf first no-trim))))
      (unless no-trim
        (setf embedded 0 first nil)))
    (let ((sum (+ (fake-checksum-offset fake) (if no-trim total trimmed))))
      (if (fake-recipe-bit-p fake 1) sum (- sum)))))

(defun fake-checksum (fake top left bottom right)
  (let ((rows (fake-rectangle-cells fake top left bottom right)))
    (logand #xffff
            (if (functionp (fake-recipe fake))
                (funcall (fake-recipe fake) (reduce #'append rows))
                (fake-xterm-checksum fake rows)))))

(defun fake-decrqcra-reply (fake control)
  (when (fake-checksum-allowed-p fake)
    (let ((pid (fake-raw-param control 0)))
      (fake-dcs-reply
       (format nil "~D!~~~4,'0X"
               (if (fake-pid-echo fake) pid 0)
               (flet ((row (index default)
                        (if (fake-origin-mode fake)
                            (fake-clamp (+ (fake-param control index default) (fake-top fake) -1)
                                        (fake-top fake) (fake-bottom fake))
                            (fake-param control index default))))
                 (fake-checksum fake
                                (row 2 1)
                                (fake-param control 3 1)
                                (row 4 (fake-rows fake))
                                (fake-param control 5 (fake-cols fake)))))))))

(defun fake-intermediate-csi (fake control intermediate private)
  (let ((final (t::control-final control)))
    (cond ((and (string= intermediate "!") (eql final #\p))
           (unless (fake-ignore-decstr fake)
             (fake-soft-reset fake)
             (setf (fake-recipe fake) 0))
           nil)
          ((and (string= intermediate "$") (eql final #\p))
           (fake-decrqm-reply fake control (string= private "?")))
          ((and (string= private "") (string= intermediate "$") (eql final #\w))
           (fake-decrqpsr-reply fake control))
          ((and (string= private "") (string= intermediate "*") (eql final #\y))
           (fake-decrqcra-reply fake control))
          ((and (string= private "") (string= intermediate "\"") (eql final #\q))
           (setf (fake-protected fake) (= 1 (fake-raw-param control 0)))
           nil)
          ((and (string= private "") (string= intermediate "\"") (eql final #\p))
           (fake-decscl fake control)
           nil)
          ((and (string= private "") (string= intermediate "#") (eql final #\y))
           (setf (fake-recipe fake) (fake-raw-param control 0))
           nil))))

(defun fake-csi (fake control)
  (let ((private (t::control-private control))
        (intermediate (t::control-intermediate control)))
    (cond ((string/= intermediate "")
           (fake-intermediate-csi fake control intermediate private))
          ((string= private "?")
           (case (t::control-final control)
             (#\h (fake-set-mode fake control t))
             (#\l (fake-set-mode fake control nil)))
           nil)
          ((string= private ">")
           (case (t::control-final control)
             (#\c (when (fake-da-request-p control ">") (fake-csi-reply (fake-da2 fake))))
             (#\q (when (fake-xtversion fake)
                    (t::encode-form (list :dcs (format nil ">|~A" (fake-xtversion fake))))))))
          ((string/= private "") nil)
          (t
           (case (t::control-final control)
             (#\@ (fake-insert-characters fake (fake-param control 0 1)) nil)
             (#\H (fake-cup fake control) nil)
             (#\f (fake-cup fake control) nil)
             (#\A (fake-cursor-up fake (fake-param control 0 1)) nil)
             (#\B (fake-cursor-down fake (fake-param control 0 1)) nil)
             (#\C (fake-move-to fake (fake-row fake) (+ (fake-col fake) (fake-param control 0 1))) nil)
             (#\D (fake-move-to fake (fake-row fake) (- (fake-col fake) (fake-param control 0 1))) nil)
             (#\J (fake-erase-display fake control) nil)
             (#\K (fake-erase-line fake control) nil)
             (#\m (fake-sgr fake control) nil)
             (#\h (fake-set-ansi-mode fake control t) nil)
             (#\l (fake-set-ansi-mode fake control nil) nil)
             (#\g (case (fake-raw-param control 0)
                    (0 (setf (fake-tab-stops fake) (remove (fake-col fake) (fake-tab-stops fake))))
                    (3 (setf (fake-tab-stops fake) '())))
              nil)
             (#\r (fake-set-margins fake control) nil)
             (#\c (when (fake-da-request-p control "") (fake-csi-reply (fake-da1 fake))))
             (#\n (case (fake-param control 0 0)
                    (5 (fake-csi-reply "0n"))
                    (6 (fake-cpr-reply fake))))
             (#\t (when (and (eql (fake-param control 0 0) 18) (fake-answers-window-size fake))
                    (fake-csi-reply (format nil "8;~D;~Dt" (fake-rows fake) (fake-cols fake))))))))))

(defun fake-dcs (fake control)
  (when (and (string= (t::control-intermediate control) "$")
             (eql (t::control-final control) #\q))
    (fake-decrqss-reply fake (or (t::control-payload control) ""))))

(defun fake-policy-reply (number text)
  (t::encode-form (list :osc (if (string= text "")
                                 (format nil "~D" number)
                                 (format nil "~D;~A" number text)))))

(defun fake-osc (fake control)
  (let ((policy (fake-policy fake))
        (payload (t::control-payload control)))
    (when (and policy (stringp payload))
      (cond ((string= payload "60")
             (fake-policy-reply 60 (format nil "~{~A~^,~}" (getf policy :allowed))))
            ((string= payload "61;allowWindowOps")
             (fake-policy-reply 61 (format nil "~{~A~^,~}"
                                                (getf policy :disallowed-window-ops))))))))

(defun fake-esc (fake control)
  (cond ((string= (t::control-intermediate control) "(")
         (setf (fake-g0 fake) (t::control-final control)))
        ((string= (t::control-intermediate control) ")")
         (setf (fake-g1 fake) (t::control-final control)))
        ((and (string= (t::control-intermediate control) "") (eql #\c (t::control-final control)))
         (fake-soft-reset fake)
         (setf (fake-recipe fake) 0)))
  (when (and (string= (t::control-intermediate control) "")
             (eql (t::control-final control) #\H))
    (setf (fake-tab-stops fake) (sort (adjoin (fake-col fake) (fake-tab-stops fake)) #'<)))
  nil)

(defun fake-tab (fake)
  (let ((stop (find-if (lambda (stop) (> stop (fake-col fake))) (fake-tab-stops fake))))
    (fake-move-to fake (fake-row fake) (or stop (fake-cols fake)))))

(defun fake-c0 (fake control)
  (case (t::control-payload control)
    (:si (setf (fake-gl fake) 0))
    (:so (setf (fake-gl fake) 1))
    (:cr (fake-move-to fake (fake-row fake) 1))
    (:bs (fake-move-to fake (fake-row fake) (1- (fake-col fake))))
    (:ht (fake-tab fake))
    ((:lf :vt :ff) (setf (fake-pending-wrap fake) nil)
     (fake-line-feed fake)))
  nil)

(defun fake-handle (fake control)
  (case (t::control-kind control)
    (:csi (fake-csi fake control))
    (:dcs (fake-dcs fake control))
    (:osc (fake-osc fake control))
    (:esc (fake-esc fake control))
    (:c0 (fake-c0 fake control))
    (:text (loop for character across (t::control-payload control)
                 do (fake-print fake character))
     nil)))

(defun fake-printer-write (fake octets)
  (when (and (fake-printer-sink fake) (plusp (length octets)))
    (with-open-file (out (fake-printer-sink fake) :direction :output :element-type '(unsigned-byte 8)
                                                  :if-exists :append :if-does-not-exist :create)
      (write-sequence octets out))))

(defun fake-print-row (fake row)
  (let* ((cells (loop for col from 1 to (fake-cols fake) collect (fake-cell fake row col)))
         (last (if (eq :st (fake-print-format fake))
                   (position-if (lambda (cell) (and cell (char/= #\Space (car cell)))) cells :from-end t)
                   (position-if #'identity cells :from-end t)))
         (attributed (eq :attributed (fake-print-format fake))))
    (t::utf8-octets
     (with-output-to-string (out)
       (when last
         (when attributed (format out "~C#5~C[0m" #\Esc #\Esc))
         (loop for cell in (subseq cells 0 (1+ last))
               do (let ((bits (if cell (cdr cell) 0)))
                    (when (and attributed (plusp bits))
                      (format out "~C[0~{;~D~}m" #\Esc
                              (loop for (code attribute) in '((1 :bold) (4 :underline) (5 :blink) (7 :reverse) (8 :invisible))
                                    when (logtest bits (cdr (assoc attribute *fake-attribute-bits*))) collect code)))
                    (write-char (if cell (car cell) #\Space) out)))
         (when attributed (format out "~C[0m" #\Esc)))
       (when attributed (write-char #\Return out))
       (write-char #\Newline out)))))

(defun fake-print-screen (fake)
  (let* ((rows (if (fake-print-extent fake)
                   (loop for row from 1 to (fake-rows fake) collect row)
                   (loop for row from (fake-top fake) to (fake-bottom fake) collect row)))
         (dump (t::join-octets (mapcar (lambda (row) (fake-print-row fake row)) rows))))
    (fake-printer-write fake (if (fake-print-filter fake) (funcall (fake-print-filter fake) dump) dump))))

(defun fake-media-copy (fake control)
  (when (and (fake-printer-sink fake) (eq :csi (t::control-kind control))
             (eql #\i (t::control-final control)) (string= "" (t::control-private control))
             (string= "" (t::control-intermediate control)))
    (case (fake-raw-param control 0)
      (5 (setf (fake-printer-controller fake) t))
      (0 (fake-print-screen fake)))
    t))

(defun fake-media-copy-at (octets index)
  (let ((end (min (length octets) (+ index 5))))
    (when (and (< (1+ index) (length octets)) (= 27 (aref octets index)) (= 91 (aref octets (1+ index))))
      (let ((final (position 105 octets :start (+ 2 index) :end end)))
        (when final
          (let ((body (map 'string #'code-char (subseq octets (+ 2 index) final))))
            (when (member body '("" "0" "4" "5" "?4" "?5") :test #'string=)
              (values body (1+ final)))))))))

(defun fake-ris-at-p (octets index)
  (and (< (1+ index) (length octets)) (= 27 (aref octets index)) (= 99 (aref octets (1+ index)))))

(defun fake-raw-printer (fake octets)
  (let ((passed (make-array 0 :element-type '(unsigned-byte 8) :adjustable t :fill-pointer 0))
        (st (eq :st (fake-print-format fake)))
        (index 0))
    (flet ((pass (start end) (loop for i from start below end do (vector-push-extend (aref octets i) passed))))
      (loop while (< index (length octets))
            do (multiple-value-bind (body next) (fake-media-copy-at octets index)
                 (let* ((controller (fake-printer-controller fake))
                        (action (cond ((null body) nil)
                                      (st (string-left-trim "?" body))
                                      (controller (and (member body '("4" "?4") :test #'string=) "4"))
                                      ((uiop:string-prefix-p "?" body) nil)
                                      (t body))))
                   (cond (action
                          (when (and st controller) (fake-printer-write fake (subseq octets index next)))
                          (cond ((string= action "4") (setf (fake-printer-controller fake) nil))
                                ((string= action "5") (setf (fake-printer-controller fake) t))
                                (t (fake-print-screen fake)))
                          (setf index next))
                         ((and st (fake-ris-at-p octets index))
                          (when controller (fake-printer-write fake (subseq octets index (+ 2 index))))
                          (setf (fake-printer-controller fake) nil)
                          (pass index (+ 2 index))
                          (incf index 2))
                         (controller
                          (fake-printer-write fake (subseq octets index (1+ index)))
                          (when st (pass index (1+ index)))
                          (incf index))
                         (t (pass index (1+ index))
                            (incf index)))))))
    (coerce passed 't::octet-vector)))

(defun fake-respond (fake octets)
  (push octets (fake-received fake))
  (when (member (fake-print-format fake) '(:st :urxvt))
    (return-from fake-respond
      (let ((replies (remove nil (mapcar (lambda (control) (fake-handle fake control))
                                         (t::feed-parser (fake-parser fake) (fake-raw-printer fake octets))))))
        (if (fake-silent fake) (t::empty-octets) (t::join-octets replies)))))
  (let ((replies (remove nil (mapcar (lambda (control)
                                       (cond ((fake-printer-controller fake)
                                              (if (and (eq :csi (t::control-kind control))
                                                       (eql #\i (t::control-final control))
                                                       (eql 4 (fake-raw-param control 0)))
                                                  (setf (fake-printer-controller fake) nil)
                                                  (fake-printer-write fake (t::control-raw control)))
                                              nil)
                                             ((fake-media-copy fake control) nil)
                                             (t (fake-handle fake control))))
                                     (t::feed-parser (fake-parser fake) octets)))))
    (if (fake-silent fake)
        (t::empty-octets)
        (t::join-octets replies))))

(defun fake-responder (fake)
  (lambda (octets) (fake-respond fake octets)))

(defun make-fake-session (&rest initargs &key (timeout 0.05) chunk-size (session-class 't::session) &allow-other-keys)
  (let* ((fake (apply #'make-fake-terminal
                      (loop for (key value) on initargs by #'cddr
                            unless (member key '(:timeout :chunk-size :session-class))
                              append (list key value))))
         (transport (make-instance 't::scripted-transport :responder (fake-responder fake)
                                                          :chunk-size chunk-size)))
    (t::transport-open transport)
    (values (make-instance session-class :transport transport :timeout timeout)
            fake)))

(defun make-unreliable-session (&key late lost (timeout 0.05))
  (let* ((fake (make-fake-terminal))
         (respond (fake-responder fake))
         (writes 0)
         (held '())
         (transport
           (make-instance
            't::scripted-transport
            :responder (lambda (octets)
                         (let ((reply (funcall respond octets)))
                           (incf writes)
                           (cond ((member writes lost) (t::empty-octets))
                                 ((member writes late)
                                  (setf held (append held (list reply)))
                                  (t::empty-octets))
                                 (t (t::join-octets (append (shiftf held '()) (list reply))))))))))
    (t::transport-open transport)
    (values (make-instance 't::session :transport transport :timeout timeout)
            fake)))

(defparameter *xterm-420-da1* "?64;1;2;6;9;15;16;17;18;21;22;28;29c")

(defparameter *xterm-policy* '(:allowed ("allowTitleOps" "allowWindowOps")
                               :disallowed-window-ops ("GetChecksum" "SetXprop")))

(defun make-xterm-420-session (&rest initargs)
  (apply #'make-fake-session
         (append initargs
                 (list :da1 *xterm-420-da1* :xtversion "XTerm(412)"
                       :decrqm t :decrqss t :decrqpsr t :decrqcra t :policy *xterm-policy*))))

(defparameter *xterm-calibration* '(:negated t :erased 0 :space 32
                                    :attributes (:reverse #x20 :underline #x10 :bold #x80 :blink #x40
                                                 :invisible #x08)
                                    :protected #x04 :pid-echo t))
