(in-package #:ttest/tests)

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
   (row :initform 1 :accessor fake-row)
   (col :initform 1 :accessor fake-col)
   (top :accessor fake-top)
   (bottom :accessor fake-bottom)
   (origin-mode :initform nil :accessor fake-origin-mode)
   (autowrap :initform t :accessor fake-autowrap)
   (pending-wrap :initform nil :accessor fake-pending-wrap)
   (parser :initform (t::make-reply-parser) :reader fake-parser)
   (received :initform '() :accessor fake-received)))

(defmethod initialize-instance :after ((fake fake-terminal) &key)
  (setf (fake-top fake) 1
        (fake-bottom fake) (fake-rows fake)))

(defun make-fake-terminal (&rest initargs)
  (apply #'make-instance 'fake-terminal initargs))

(defun fake-clamp (value low high)
  (max low (min high value)))

(defun fake-param (control index default)
  (let ((value (nth index (t::control-params control))))
    (if (and (integerp value) (plusp value)) value default)))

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

(defun fake-print (fake)
  (when (and (fake-pending-wrap fake) (fake-autowrap fake))
    (setf (fake-col fake) 1
          (fake-pending-wrap fake) nil)
    (fake-line-feed fake))
  (if (< (fake-col fake) (fake-cols fake))
      (incf (fake-col fake))
      (setf (fake-pending-wrap fake) (fake-autowrap fake))))

(defun fake-set-margins (fake control)
  (let ((top (fake-param control 0 1))
        (bottom (fake-param control 1 (fake-rows fake))))
    (when (< top bottom (1+ (fake-rows fake)))
      (setf (fake-top fake) top
            (fake-bottom fake) bottom)
      (fake-move-to fake (fake-home-row fake) 1))))

(defun fake-set-mode (fake control value)
  (dolist (mode (t::control-params control))
    (case mode
      (6 (setf (fake-origin-mode fake) value)
       (fake-move-to fake (fake-home-row fake) 1))
      (7 (setf (fake-autowrap fake) value)
       (unless value
         (setf (fake-pending-wrap fake) nil))))))

(defun fake-soft-reset (fake)
  (setf (fake-origin-mode fake) nil
        (fake-autowrap fake) nil
        (fake-pending-wrap fake) nil
        (fake-top fake) 1
        (fake-bottom fake) (fake-rows fake)))

(defun fake-csi-reply (body)
  (t::encode-form (list :csi (subseq body 0 (1- (length body))) (char body (1- (length body))))))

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

(defun fake-csi (fake control)
  (let ((private (t::control-private control))
        (intermediate (t::control-intermediate control)))
    (cond ((string/= intermediate "")
           (when (and (string= intermediate "!") (eql (t::control-final control) #\p))
             (fake-soft-reset fake))
           nil)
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
             (#\H (fake-cup fake control) nil)
             (#\f (fake-cup fake control) nil)
             (#\A (fake-cursor-up fake (fake-param control 0 1)) nil)
             (#\B (fake-cursor-down fake (fake-param control 0 1)) nil)
             (#\C (fake-move-to fake (fake-row fake) (+ (fake-col fake) (fake-param control 0 1))) nil)
             (#\D (fake-move-to fake (fake-row fake) (- (fake-col fake) (fake-param control 0 1))) nil)
             (#\r (fake-set-margins fake control) nil)
             (#\c (when (fake-da-request-p control "") (fake-csi-reply (fake-da1 fake))))
             (#\n (case (fake-param control 0 0)
                    (5 (fake-csi-reply "0n"))
                    (6 (fake-cpr-reply fake))))
             (#\t (when (and (eql (fake-param control 0 0) 18) (fake-answers-window-size fake))
                    (fake-csi-reply (format nil "8;~D;~Dt" (fake-rows fake) (fake-cols fake))))))))))

(defun fake-c0 (fake control)
  (case (t::control-payload control)
    (:cr (fake-move-to fake (fake-row fake) 1))
    (:bs (fake-move-to fake (fake-row fake) (1- (fake-col fake))))
    ((:lf :vt :ff) (setf (fake-pending-wrap fake) nil)
     (fake-line-feed fake)))
  nil)

(defun fake-handle (fake control)
  (case (t::control-kind control)
    (:csi (fake-csi fake control))
    (:c0 (fake-c0 fake control))
    (:text (loop repeat (length (t::control-payload control))
                 do (fake-print fake))
     nil)))

(defun fake-respond (fake octets)
  (push octets (fake-received fake))
  (let ((replies (remove nil (mapcar (lambda (control) (fake-handle fake control))
                                     (t::feed-parser (fake-parser fake) octets)))))
    (if (fake-silent fake)
        (t::empty-octets)
        (t::join-octets replies))))

(defun fake-responder (fake)
  (lambda (octets) (fake-respond fake octets)))

(defun make-fake-session (&rest initargs &key (timeout 0.05) chunk-size &allow-other-keys)
  (let* ((fake (apply #'make-fake-terminal
                      (loop for (key value) on initargs by #'cddr
                            unless (member key '(:timeout :chunk-size))
                              append (list key value))))
         (transport (make-instance 't::scripted-transport :responder (fake-responder fake)
                                                          :chunk-size chunk-size)))
    (t::transport-open transport)
    (values (make-instance 't::session :transport transport :timeout timeout)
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
