(in-package #:ttest)

(defgeneric transport-open (transport))

(defgeneric transport-close (transport))

(defgeneric transport-write (transport octets))

(defgeneric transport-read (transport timeout))

(defgeneric transport-input-capabilities (transport))

(defmethod transport-input-capabilities (transport)
  (declare (ignore transport))
  nil)

(defgeneric transport-inject (transport action))

(defmethod transport-inject (transport action)
  (declare (ignore transport action))
  (list :status :unavailable :reason "input injection is unavailable" :observed nil))

(defgeneric transport-finish-case (transport))

(defmethod transport-finish-case (transport)
  (declare (ignore transport))
  nil)

(defgeneric transport-cell-link (transport row col))

(defmethod transport-cell-link (transport row col)
  (declare (ignore transport row col))
  (values nil nil))

(defgeneric transport-dimensions (transport))

(defmethod transport-dimensions (transport)
  (declare (ignore transport))
  nil)

(defmacro with-transport ((var transport) &body body)
  `(let ((,var ,transport))
     (unwind-protect
          (progn
            (transport-open ,var)
            ,@body)
       (transport-close ,var))))

(defun transport-failure (control &rest arguments)
  (error 'transport-error :message (apply #'format nil control arguments)))

(defun empty-octets ()
  (make-array 0 :element-type '(unsigned-byte 8)))

(defun join-octets (vectors)
  (let ((result (make-array (reduce #'+ vectors :key #'length)
                            :element-type '(unsigned-byte 8)))
        (start 0))
    (dolist (vector vectors result)
      (replace result vector :start1 start)
      (incf start (length vector)))))

(defun deadline-after (seconds)
  (+ (get-internal-real-time)
     (round (* seconds internal-time-units-per-second))))

(defun seconds-until (deadline)
  (max 0 (/ (- deadline (get-internal-real-time))
            internal-time-units-per-second)))

(defclass transcript-transport () ())

(defgeneric transcript-admitted-p (transport))
(defmethod transcript-admitted-p (transport) nil)
(defgeneric transcript-routes (transport))
(defmethod transcript-routes (transport) nil)
(defgeneric transcript-fresh-case (transport))
(defgeneric transcript-observe (transport kind arguments))

(defclass tty-transport ()
  ((path :initarg :path :initform "/dev/tty" :reader tty-transport-path)
   (write-timeout :initarg :write-timeout :initform 5 :reader tty-transport-write-timeout)
   (quiet-period :initarg :quiet-period :initform 0.2 :reader tty-transport-quiet-period)
   (quiet-limit :initarg :quiet-limit :initform 1 :reader tty-transport-quiet-limit)
   (flow-control :initarg :flow-control :initform nil :accessor tty-transport-flow-control)
   (fd :initform nil :accessor tty-transport-fd)
   (saved-termios :initform nil :accessor tty-transport-saved-termios)))

(defun tty-fd-dimensions (fd)
  (let ((size (make-array 8 :element-type '(unsigned-byte 8) :initial-element 0)))
    (sb-sys:with-pinned-objects (size)
      (multiple-value-bind (ok errno)
          (sb-unix:unix-ioctl fd #x5413 (sb-sys:vector-sap size))
        (unless ok
          (transport-failure "TIOCGWINSZ failed: ~A" (sb-int:strerror errno)))))
    (flet ((word (offset) (+ (aref size offset) (ash (aref size (1+ offset)) 8))))
      (list :rows (word 0) :cols (word 2) :pixel-width (word 4) :pixel-height (word 6)))))

(defun make-raw-termios (termios &optional flow-control)
  (setf (sb-posix:termios-lflag termios)
        (logandc2 (sb-posix:termios-lflag termios)
                  (logior sb-posix:icanon sb-posix:echo sb-posix:isig sb-posix:iexten))
        (sb-posix:termios-iflag termios)
        (logandc2 (sb-posix:termios-iflag termios)
                  (logior (if flow-control 0 sb-posix:ixon) sb-posix:icrnl sb-posix:inlcr))
        (sb-posix:termios-oflag termios)
        (logandc2 (sb-posix:termios-oflag termios) sb-posix:opost))
  (let ((control-characters (sb-posix:termios-cc termios)))
    (when flow-control
      (setf (aref control-characters sb-posix:vstart) #x11
            (aref control-characters sb-posix:vstop) #x13
            (sb-posix:termios-iflag termios) (logior sb-posix:ixon (sb-posix:termios-iflag termios))))
    (setf (aref control-characters sb-posix:vmin) 0
          (aref control-characters sb-posix:vtime) 0
          (sb-posix:termios-cc termios) control-characters))
  termios)

(defmethod transport-dimensions ((transport tty-transport))
  (tty-fd-dimensions (tty-open-fd transport)))

(defun tty-open-fd (transport)
  (or (tty-transport-fd transport)
      (transport-failure "~A is not open" (tty-transport-path transport))))

(defmethod transport-open ((transport tty-transport))
  (when (tty-transport-fd transport)
    (transport-failure "~A is already open" (tty-transport-path transport)))
  (let* ((path (tty-transport-path transport))
         (fd (handler-case (sb-posix:open path (logior sb-posix:o-rdwr
                                                       sb-posix:o-noctty
                                                       sb-posix:o-nonblock))
               (sb-posix:syscall-error (condition)
                 (transport-failure "Cannot open ~A: ~A" path condition))))
         (configured nil))
    (setf (tty-transport-fd transport) fd)
    (unwind-protect
         (handler-case
             (progn
               (setf (tty-transport-saved-termios transport) (sb-posix:tcgetattr fd))
               (sb-posix:tcsetattr fd sb-posix:tcsanow (make-raw-termios (sb-posix:tcgetattr fd) (tty-transport-flow-control transport)))
               (setf configured t))
           (sb-posix:syscall-error (condition)
             (transport-failure "Cannot put ~A into raw mode: ~A" path condition)))
      (unless configured
        (transport-close transport)))
    transport))

(defun discard-until-quiet (transport fd)
  (let ((deadline (deadline-after (tty-transport-quiet-limit transport)))
        (path (tty-transport-path transport)))
    (loop while (and (plusp (seconds-until deadline))
                     (sb-sys:wait-until-fd-usable
                      fd :input (min (tty-transport-quiet-period transport) (seconds-until deadline))
                      nil))
          do (drain-fd fd path))))

(defmethod transport-close ((transport tty-transport))
  (let ((fd (tty-transport-fd transport))
        (saved (tty-transport-saved-termios transport)))
    (when fd
      (setf (tty-transport-fd transport) nil
            (tty-transport-saved-termios transport) nil)
      (handler-case
          (unwind-protect
               (when saved
                 (ignore-errors (discard-until-quiet transport fd))
                 (ignore-errors (sb-posix:tcflush fd sb-posix:tciflush))
                 (sb-posix:tcsetattr fd sb-posix:tcsadrain saved))
            (sb-posix:close fd))
        (sb-posix:syscall-error (condition)
          (transport-failure "Cannot restore ~A: ~A" (tty-transport-path transport) condition))))
    transport))

(defmethod transport-write ((transport tty-transport) octets)
  (let ((fd (tty-open-fd transport))
        (buffer (coerce octets '(simple-array (unsigned-byte 8) (*))))
        (deadline (deadline-after (tty-transport-write-timeout transport)))
        (offset 0))
    (loop while (< offset (length buffer))
          do (multiple-value-bind (count errno)
                 (sb-unix:unix-write fd buffer offset (- (length buffer) offset))
               (cond (count
                      (incf offset count))
                     ((= errno sb-posix:eintr))
                     ((= errno sb-posix:eagain)
                      (let ((remaining (seconds-until deadline)))
                        (unless (and (plusp remaining)
                                     (sb-sys:wait-until-fd-usable fd :output remaining nil))
                          (transport-failure "Timed out writing to ~A"
                                             (tty-transport-path transport)))))
                     (t
                      (transport-failure "Write to ~A failed: ~A"
                                         (tty-transport-path transport)
                                         (sb-int:strerror errno))))))
    (length buffer)))

(defun drain-fd (fd path)
  (let ((buffer (make-array 4096 :element-type '(unsigned-byte 8)))
        (chunks '()))
    (loop
      (multiple-value-bind (count errno)
          (sb-sys:with-pinned-objects (buffer)
            (sb-unix:unix-read fd (sb-sys:vector-sap buffer) (length buffer)))
        (cond ((and count (plusp count))
               (push (subseq buffer 0 count) chunks))
              ((and (null count) (= errno sb-posix:eintr)))
              ((or count (= errno sb-posix:eagain))
               (return (join-octets (nreverse chunks))))
              (t
               (transport-failure "Read from ~A failed: ~A" path (sb-int:strerror errno))))))))

(defmethod transport-read ((transport tty-transport) timeout)
  (let ((fd (tty-open-fd transport))
        (path (tty-transport-path transport))
        (deadline (deadline-after timeout)))
    (loop
      (let ((chunk (drain-fd fd path)))
        (when (plusp (length chunk))
          (return chunk)))
      (let ((remaining (seconds-until deadline)))
        (unless (and (plusp remaining)
                     (sb-sys:wait-until-fd-usable fd :input remaining nil))
          (return (empty-octets)))))))

(defclass scripted-transport ()
  ((responder :initarg :responder :reader scripted-transport-responder)
   (chunk-size :initarg :chunk-size :initform nil :reader scripted-transport-chunk-size)
   (open-p :initform nil :accessor scripted-transport-open-p)
   (readable :initform (empty-octets) :accessor scripted-transport-readable)
   (written :initform '() :accessor scripted-transport-written-reversed)))

(defun scripted-transport-written (transport)
  (reverse (scripted-transport-written-reversed transport)))

(defun check-scripted-open (transport)
  (unless (scripted-transport-open-p transport)
    (transport-failure "Scripted transport is not open")))

(defmethod transport-open ((transport scripted-transport))
  (setf (scripted-transport-open-p transport) t)
  transport)

(defmethod transport-close ((transport scripted-transport))
  (setf (scripted-transport-open-p transport) nil)
  transport)

(defmethod transport-write ((transport scripted-transport) octets)
  (check-scripted-open transport)
  (let ((written (coerce octets '(simple-array (unsigned-byte 8) (*)))))
    (push written (scripted-transport-written-reversed transport))
    (let ((response (funcall (scripted-transport-responder transport) written)))
      (when (plusp (length response))
        (setf (scripted-transport-readable transport)
              (join-octets (list (scripted-transport-readable transport)
                                 (coerce response '(simple-array (unsigned-byte 8) (*))))))))
    (length written)))

(defmethod transport-read ((transport scripted-transport) timeout)
  (declare (ignore timeout))
  (check-scripted-open transport)
  (let* ((readable (scripted-transport-readable transport))
         (size (min (length readable)
                    (or (scripted-transport-chunk-size transport) (length readable)))))
    (setf (scripted-transport-readable transport) (subseq readable size))
    (subseq readable 0 size)))

(defstruct grid
  (rows #() :type simple-vector)
  cursor
  attributes)

(defgeneric transport-grid (transport))

(defmethod transport-grid (transport)
  (declare (ignore transport))
  nil)

(defgeneric transport-grid-label (transport))

(defmethod transport-grid-label (transport)
  (declare (ignore transport))
  nil)

(defgeneric transport-provenance (transport))

(defmethod transport-provenance (transport)
  (declare (ignore transport))
  nil)

(defun grid-cell (grid row col)
  (let ((rows (grid-rows grid)))
    (when (and (<= 1 row (length rows))
               (<= 1 col (length (svref rows (1- row)))))
      (svref (svref rows (1- row)) (1- col)))))

(defun grid-row-text (grid row)
  (let ((rows (grid-rows grid)))
    (when (<= 1 row (length rows))
      (string-right-trim " " (apply #'concatenate 'string
                                    (coerce (svref rows (1- row)) 'list))))))

(defgeneric transport-read-chunk (transport timeout))

(defmethod transport-read-chunk (transport timeout)
  (transport-read transport timeout))

(defmethod transport-read-chunk ((transport tty-transport) timeout)
  (let ((buffer (make-array 4096 :element-type 'octet))
        (fd (tty-open-fd transport))
        (deadline (deadline-after timeout)))
    (loop
      (multiple-value-bind (count errno)
          (sb-sys:with-pinned-objects (buffer)
            (sb-unix:unix-read fd (sb-sys:vector-sap buffer) (length buffer)))
        (cond ((and count (plusp count)) (return (subseq buffer 0 count)))
              ((or count (member errno (list sb-posix:eagain sb-posix:eintr)))
               (unless (and (plusp (seconds-until deadline))
                            (sb-sys:wait-until-fd-usable fd :input (seconds-until deadline) nil))
                 (return (empty-octets))))
              (t (transport-failure "Read from ~A failed: ~A" (tty-transport-path transport)
                                    (sb-int:strerror errno))))))))
