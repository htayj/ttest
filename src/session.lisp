(in-package #:ttest)

(defparameter *da1-request* '(:csi "" #\c))
(defparameter *da1-reply-pattern* '(:csi :private "?" :final #\c))
(defparameter *cpr-request* '(:csi "6" #\n))
(defparameter *cpr-reply-pattern* '(:csi :final #\R))

(defparameter *reset-forms*
  '((:csi "?6" #\l)
    (:csi "" #\r)
    (:csi "0" #\m)
    (:csi "?7" #\h)
    (:csi "1;1" #\H)
    (:csi "2" #\J)
    (:esc #\<)))

(defun make-transcript ()
  (make-array 0 :adjustable t :fill-pointer 0))

(defclass session ()
  ((transport :initarg :transport :reader session-transport)
   (encoding :initarg :encoding :initform (make-instance 'ecma-48-encoding)
             :reader session-encoding)
   (decoder :accessor session-decoder)
   (pending :initform '() :accessor session-pending)
   (unanswered :initform '() :accessor session-unanswered)
   (outstanding :initform '() :accessor session-outstanding)
   (stale-replies :initform '() :accessor session-stale-replies)
   (transcript :initform (make-transcript) :accessor session-transcript)
   (timeout :initarg :timeout :initform 1.0 :accessor session-timeout)
   (probe :initarg :probe :initform nil :accessor session-probe-result)
   (capture :initarg :capture :initform nil :accessor session-capture)))

(defmethod initialize-instance :after ((session session) &key)
  (setf (session-decoder session) (make-decoder (session-encoding session))))

(defun session-clear-transcript (session)
  (setf (session-transcript session) (make-transcript)))

(defun session-transcript-octets (session &optional direction)
  (join-octets (loop for (entry-direction octets) across (session-transcript session)
                     when (or (null direction) (eq direction entry-direction))
                       collect octets)))

(defun record-transcript (session direction octets)
  (vector-push-extend (list direction octets) (session-transcript session)))

(defun session-send (session &rest forms)
  (let ((octets (join-octets (mapcar (lambda (form) (encode (session-encoding session) form))
                                     forms))))
    (when (plusp (length octets))
      (transport-write (session-transport session) octets)
      (record-transcript session :out octets)
      (push octets (session-unanswered session)))
    octets))

(defun session-receive (session timeout)
  (let ((octets (transport-read (session-transport session) timeout)))
    (when (plusp (length octets))
      (record-transcript session :in octets)
      (let ((controls (decode (session-encoding session) (session-decoder session) octets)))
        (when (find :etx controls :key #'control-payload)
          (error 'run-aborted :message "ETX (Ctrl-C) arrived from the terminal; the run was abandoned"))
        (setf (session-pending session) (append (session-pending session) controls)))
      t)))

(defun outstanding-position (session control)
  (position-if (lambda (pattern) (match-reply pattern control))
               (session-outstanding session)))

(defun consume-outstanding (session control)
  (let ((position (outstanding-position session control)))
    (when position
      (prog1 (nth position (session-outstanding session))
        (setf (session-outstanding session)
              (nthcdr (1+ position) (session-outstanding session)))))))

(defun discard-pending (session)
  (dolist (control (shiftf (session-pending session) '()))
    (consume-outstanding session control)))

(defun take-through-sentinel (session)
  (loop
    (let* ((pending (session-pending session))
           (position (position-if (lambda (control) (outstanding-position session control))
                                  pending)))
      (unless position
        (return nil))
      (let ((replies (subseq pending 0 position))
            (pattern (consume-outstanding session (nth position pending))))
        (setf (session-pending session) (nthcdr (1+ position) pending))
        (if (null (session-outstanding session))
            (return (values replies t))
            (setf (session-stale-replies session) (list pattern replies)))))))

(defun timed-out-collect (session sentinel-pattern)
  (destructuring-bind (&optional stale-pattern stale-replies) (session-stale-replies session)
    (if (equal stale-pattern sentinel-pattern)
        (progn
          (setf (session-outstanding session) '())
          (discard-pending session)
          (values stale-replies t))
        (values (shiftf (session-pending session) '()) nil))))

(defun session-collect (session sentinel-pattern sentinel-form
                        &key (timeout (session-timeout session)))
  (discard-pending session)
  (setf (session-stale-replies session) '())
  (let ((deadline (deadline-after timeout)))
    (session-send session sentinel-form)
    (setf (session-unanswered session) '()
          (session-outstanding session)
          (append (session-outstanding session) (list sentinel-pattern)))
    (loop
      (multiple-value-bind (replies found) (take-through-sentinel session)
        (when found
          (return (values replies t))))
      (unless (and (plusp (seconds-until deadline))
                   (session-receive session (seconds-until deadline)))
        (return (timed-out-collect session sentinel-pattern))))))

(defun session-settle (session &key (timeout (session-timeout session)))
  (let ((deadline (deadline-after timeout)))
    (loop
      (discard-pending session)
      (unless (and (session-outstanding session)
                   (plusp (seconds-until deadline))
                   (session-receive session (seconds-until deadline)))
        (return (null (session-outstanding session)))))))

(defun da1-answerable-request-p (control)
  (let ((params (control-params control)))
    (and (eq (control-kind control) :csi)
         (member (control-private control) '("" ">" "=") :test #'string=)
         (string= (control-intermediate control) "")
         (eql (control-final control) #\c)
         (or (null params)
             (and (null (rest params)) (member (first params) '(nil 0)))))))

(defun decid-request-p (control)
  (and (eq (control-kind control) :esc)
       (string= (control-intermediate control) "")
       (eql (control-final control) #\Z)))

(defun dsr-cpr-request-p (control)
  (and (eq (control-kind control) :csi)
       (string= (control-private control) "")
       (string= (control-intermediate control) "")
       (eql (control-final control) #\n)
       (equal (control-params control) '(6))))

(defun choose-sentinel (session)
  (let* ((encoding (session-encoding session))
         (requests (decode encoding (make-decoder encoding)
                           (join-octets (reverse (session-unanswered session)))))
         (asks-da1 (some (lambda (request)
                           (or (da1-answerable-request-p request) (decid-request-p request)))
                         requests))
         (asks-cpr (some #'dsr-cpr-request-p requests)))
    (cond ((and asks-da1 asks-cpr)
           (error 'protocol-error
                  :message "A query containing both DA1 and DSR 6 has no usable sentinel"))
          (asks-da1 :cpr)
          (t :da1))))

(defun pattern-overlaps-p (pattern sentinel-pattern)
  (let ((options (rest pattern))
        (sentinel-options (rest sentinel-pattern)))
    (and (eq (first pattern) (first sentinel-pattern))
         (let ((private (getf options :private "")))
           (or (eq private :any) (equal private (getf sentinel-options :private ""))))
         (let ((final (getf options :final)))
           (or (null final) (eql final (getf sentinel-options :final)))))))

(defun sentinel-avoiding (pattern)
  (let ((like-da1 (pattern-overlaps-p pattern *da1-reply-pattern*))
        (like-cpr (pattern-overlaps-p pattern *cpr-reply-pattern*)))
    (cond ((and like-da1 (not like-cpr)) :cpr)
          ((and like-cpr (not like-da1)) :da1))))

(defun reply-control-p (control)
  (not (member (control-kind control) '(:text :c0))))

(defun session-query (session forms &key sentinel)
  (apply #'session-send session forms)
  (multiple-value-bind (replies seen)
      (ecase (or sentinel (choose-sentinel session))
        (:da1 (session-collect session *da1-reply-pattern* *da1-request*))
        (:cpr (session-collect session *cpr-reply-pattern* *cpr-request*)))
    (values (remove-if-not #'reply-control-p replies) seen)))

(defun first-match (pattern controls)
  (dolist (control controls)
    (multiple-value-bind (matched bindings) (match-reply pattern control)
      (when matched
        (return (values control bindings))))))

(defun cpr-coordinate (value)
  (if (or (null value) (eql value 0)) 1 value))

(defun cpr-position (control)
  (let ((params (control-params control)))
    (when (and (match-reply *cpr-reply-pattern* control)
               (<= (length params) 2)
               (every (lambda (value) (typep value '(or null (integer 0)))) params))
      (list (cpr-coordinate (first params)) (cpr-coordinate (second params))))))

(defun session-cpr (session)
  (let ((position (some #'cpr-position (session-query session (list *cpr-request*)))))
    (when position
      (values (first position) (second position)))))

(defun query-first-match (session request &rest patterns)
  (let ((replies (session-query session (list request))))
    (dolist (pattern patterns)
      (multiple-value-bind (control bindings) (first-match pattern replies)
        (when control
          (return (values control bindings)))))))

(defun csi-reply-body (control)
  (let* ((raw (control-raw control))
         (introducer-length (if (eql (aref raw 0) 27) 2 1)))
    (map 'string #'code-char (subseq raw introducer-length))))

(defun probe-window-size (session)
  (multiple-value-bind (control bindings)
      (query-first-match session '(:csi "18" #\t) '(:csi :params (8 :int :int) :final #\t))
    (when control
      bindings)))

(defun probe-size-by-cpr (session)
  (multiple-value-bind (original-row original-column) (session-cpr session)
    (session-send session '(:csi "999;999" #\H))
    (multiple-value-bind (rows columns) (session-cpr session)
      (when original-row
        (session-send session
                      (list :csi (format nil "~D;~D" original-row original-column) #\H)))
      (when rows
        (list rows columns)))))

(defun session-probe (session)
  (let* ((da1 (query-first-match session *da1-request* *da1-reply-pattern*))
         (da2 (query-first-match session '(:csi ">" #\c) '(:csi :private ">" :final #\c)))
         (xtversion (nth-value 1 (query-first-match
                                  session '(:csi ">" #\q)
                                  '(:dcs :private ">" :final #\| :payload (:str))
                                  '(:dcs :payload (:prefix ">|")))))
         (window-size (probe-window-size session))
         (cpr-size (unless window-size (probe-size-by-cpr session)))
         (da1-pp (when da1 (first (control-params da1))))
         (probe (list :da1 (when da1 (csi-reply-body da1))
                      :da1-control da1
                      :da2 (when da2 (csi-reply-body da2))
                      :xtversion (first xtversion)
                      :geometry (or window-size cpr-size)
                      :geometry-source (cond (window-size :18t) (cpr-size :cpr))
                      :da1-pp (when (integerp da1-pp) da1-pp))))
    (setf (session-probe-result session) probe)))

(defun session-reset (session probe)
  (discard-pending session)
  (setf (session-unanswered session) '())
  (let ((pp (getf probe :da1-pp))
        (geometry (getf probe :geometry)))
    (when (and pp (>= pp 62))
      (session-send session '(:csi "!" #\p)))
    (apply #'session-send session *reset-forms*)
    (if (null geometry)
        (values t "reset not verified: the probe found no geometry")
        (progn
          (session-send session '(:csi "999;999" #\H))
          (multiple-value-bind (row column) (session-cpr session)
            (session-send session '(:csi "1;1" #\H))
            (cond ((null row)
                   (values nil "no CPR reply while verifying the reset"))
                  ((equal (list row column) geometry)
                   (values t nil))
                  (t
                   (values nil (format nil "CPR after CUP 999;999 was ~D;~D, expected ~D;~D"
                                       row column (first geometry) (second geometry))))))))))
