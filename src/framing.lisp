(in-package #:ttest)

(define-condition frame-fault (run-aborted) ())

(defclass stream-framer ()
  ((limit :initarg :limit :reader frame-limit)
   (pending :reader frame-pending)
   (state :initform :open :accessor frame-state)))

(defmethod initialize-instance :after ((framer stream-framer) &key)
  (let ((limit (frame-limit framer)))
    (check-type limit (integer 1 (#.array-dimension-limit)))
    (setf (slot-value framer 'pending)
          (make-array limit :element-type 'octet :fill-pointer 0))))

(defgeneric make-framer (codec &key &allow-other-keys)
  (:documentation "Register a codec with an EQL-specialized method. Return fresh per-peer state with a codec-defined wire-frame limit."))

(defun frame-fail (framer control &rest arguments)
  (setf (frame-state framer) :faulted)
  (error 'frame-fault :message (apply #'format nil control arguments)))

(defun call-latching-faults (framer function)
  (let ((returned nil))
    (unwind-protect (multiple-value-prog1 (funcall function) (setf returned t))
      (unless returned (setf (frame-state framer) :faulted)))))

(defgeneric frame-step (framer prefix)
  (:documentation "Inspect the borrowed prefix after one new octet. Return completion and a list of owned events in wire order; an incomplete prefix emits nothing. Any non-local exit faults the framer."))

(defgeneric frame-feed (framer octets)
  (:documentation "Consume a vector of octets. Return complete events and the number of bytes consumed, including those retained in a partial frame."))

(defmethod frame-feed ((framer stream-framer) octets)
  (unless (eq (frame-state framer) :open)
    (frame-fail framer "Cannot feed a ~A decoder" (frame-state framer)))
  (call-latching-faults
   framer
   (lambda ()
     (let ((pending (frame-pending framer)) (events nil))
       (loop for byte across octets do
         (unless (typep byte 'octet) (frame-fail framer "Non-octet input: ~S" byte))
         (vector-push byte pending)
         (multiple-value-bind (complete decoded) (frame-step framer pending)
           (cond (complete
                  (dolist (event decoded) (push event events))
                  (setf (fill-pointer pending) 0))
                 (decoded (frame-fail framer "Incomplete frame produced events"))
                 ((= (length pending) (frame-limit framer))
                  (frame-fail framer "Incomplete frame at the ~D-byte limit" (frame-limit framer))))))
       (values (nreverse events) (length octets))))))

(defgeneric frame-finish (framer)
  (:documentation "Signal end of input, not merely an empty read. An incomplete frame aborts the run."))

(defmethod frame-finish ((framer stream-framer))
  (when (eq (frame-state framer) :faulted) (frame-fail framer "Decoder already faulted"))
  (unless (zerop (length (frame-pending framer))) (frame-fail framer "EOF inside a frame"))
  (setf (frame-state framer) :eof))

(defgeneric frame-write-event (framer event emit)
  (:documentation "Encode one event, calling EMIT with each wire octet. No partial output is published on fault."))

(defgeneric frame-encode (framer event))

(defmethod frame-encode ((framer stream-framer) event)
  (when (eq (frame-state framer) :faulted) (frame-fail framer "Encoder already faulted"))
  (let ((output (make-array (frame-limit framer) :element-type 'octet :fill-pointer 0)))
    (call-latching-faults
     framer
     (lambda ()
       (frame-write-event framer event
                          (lambda (byte)
                            (unless (typep byte 'octet) (frame-fail framer "Non-octet output: ~S" byte))
                            (unless (vector-push byte output)
                              (frame-fail framer "Encoded event exceeds the ~D-byte limit" (frame-limit framer)))))))
    (subseq output 0)))
