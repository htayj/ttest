(in-package #:ttest)

(deftype octet () '(unsigned-byte 8))

(deftype octet-vector () '(simple-array (unsigned-byte 8) (*)))

(defun make-octet-buffer ()
  (make-array 16 :element-type 'octet :adjustable t :fill-pointer 0))

(defun octet-buffer-contents (buffer)
  (coerce buffer 'octet-vector))

(defun append-octets (octets buffer)
  (loop for octet across octets do (vector-push-extend octet buffer)))

(defun utf8-octets (string)
  (sb-ext:string-to-octets string :external-format :utf-8))

(defparameter *c0-control-names*
  #(:nul :soh :stx :etx :eot :enq :ack :bel :bs :ht :lf :vt :ff :cr :so :si
    :dle :dc1 :dc2 :dc3 :dc4 :nak :syn :etb :can :em :sub :esc :fs :gs :rs :us))

(defconstant +del+ #x7f)

(defconstant +escape+ #x1b)

(defun c0-name (code)
  (if (= code +del+)
      :del
      (aref *c0-control-names* code)))

(defun c0-code (name)
  (if (eq name :del)
      +del+
      (position name *c0-control-names*)))

(defun protocol-fail (format-control &rest arguments)
  (error 'protocol-error :message (apply #'format nil format-control arguments)))

(defun well-formed-list-p (object)
  (and (listp object)
       (handler-case (integerp (list-length object))
         (type-error () nil))))

(defun name-designator-p (object)
  (or (stringp object)
      (and (symbolp object) object t)))

(defparameter *named-form-arities*
  '((:csi . 2) (:esc . 1) (:dcs . 1) (:osc . 1) (:apc . 1)))

(defun check-form-shape (form)
  (unless (and (consp form) (keywordp (first form)) (well-formed-list-p form))
    (protocol-fail "Malformed sequence form ~S" form)))

(defun named-form-arguments (form)
  (let* ((arity (cdr (assoc (first form) *named-form-arities*)))
         (arguments (rest form))
         (options (nthcdr arity arguments)))
    (unless (and (>= (length arguments) arity)
                 (or (null options)
                     (and (= (length options) 2)
                          (eq (first options) :name)
                          (name-designator-p (second options)))))
      (protocol-fail "Malformed ~S form ~S" (first form) form))
    (values (subseq arguments 0 arity) (second options))))

(defun csi-final-p (object)
  (and (characterp object) (<= #x40 (char-code object) #x7e)))

(defun write-escape-introducer (character buffer)
  (vector-push-extend +escape+ buffer)
  (vector-push-extend (char-code character) buffer))

(defun write-csi-form (form buffer)
  (destructuring-bind (params final) (named-form-arguments form)
    (unless (and (stringp params) (csi-final-p final))
      (protocol-fail "CSI form needs a parameter string and a final character in @..~~: ~S" form))
    (write-escape-introducer #\[ buffer)
    (append-octets (utf8-octets params) buffer)
    (vector-push-extend (char-code final) buffer)))

(defun write-esc-form (form buffer)
  (destructuring-bind (body) (named-form-arguments form)
    (unless (typep body '(or string character))
      (protocol-fail "ESC form needs a string or character: ~S" form))
    (vector-push-extend +escape+ buffer)
    (append-octets (utf8-octets (string body)) buffer)))

(defun write-control-string-form (introducer form buffer)
  (destructuring-bind (body) (named-form-arguments form)
    (unless (stringp body)
      (protocol-fail "~S form needs a string: ~S" (first form) form))
    (write-escape-introducer introducer buffer)
    (append-octets (utf8-octets body) buffer)
    (write-escape-introducer #\\ buffer)))

(defun write-text-form (form buffer)
  (unless (and (= (length form) 2) (stringp (second form)))
    (protocol-fail "TEXT form needs one string: ~S" form))
  (append-octets (utf8-octets (second form)) buffer))

(defun variadic-form-arguments (form)
  (let* ((arguments (rest form))
         (position (position :name arguments))
         (options (and position (nthcdr position arguments))))
    (when position
      (unless (and (= (length options) 2)
                   (name-designator-p (second options))
                   (if (eq (first form) :c0) (= position 1) (plusp position)))
        (protocol-fail "Malformed ~S form ~S" (first form) form)))
    (values (if position (subseq arguments 0 position) arguments) (second options))))

(defun write-c0-form (form buffer)
  (dolist (name (variadic-form-arguments form))
    (let ((code (and (keywordp name) (c0-code name))))
      (unless code
        (protocol-fail "Unknown C0 name ~S in ~S" name form))
      (vector-push-extend code buffer))))

(defun write-bytes-form (form buffer)
  (dolist (octet (variadic-form-arguments form))
    (unless (typep octet 'octet)
      (protocol-fail "BYTES form needs octets 0..255: ~S" form))
    (vector-push-extend octet buffer)))

(defun repeat-form-parts (form)
  (unless (and (>= (length form) 2) (typep (second form) '(integer 0)))
    (protocol-fail "REPEAT form needs a non-negative count: ~S" form))
  (values (second form) (cddr form)))

(defun write-repeat-form (form buffer)
  (multiple-value-bind (count forms) (repeat-form-parts form)
    (loop repeat count
          do (dolist (inner forms)
               (write-form inner buffer)))))

(defun decscl-form-p (form)
  (and (consp form)
       (eq (first form) :decscl)
       (equal (rest form) '(:probed))))

(defun write-decscl-form (form)
  (if (decscl-form-p form)
      (protocol-fail "~S is encoded by a session at send time: it needs the probe's level" form)
      (protocol-fail "DECSCL form must be (:decscl :probed): ~S" form)))

(defun write-form (form buffer)
  (check-form-shape form)
  (case (first form)
    (:csi (write-csi-form form buffer))
    (:esc (write-esc-form form buffer))
    (:dcs (write-control-string-form #\P form buffer))
    (:osc (write-control-string-form #\] form buffer))
    (:apc (write-control-string-form #\_ form buffer))
    (:text (write-text-form form buffer))
    (:c0 (write-c0-form form buffer))
    (:bytes (write-bytes-form form buffer))
    (:repeat (write-repeat-form form buffer))
    (:decscl (write-decscl-form form))
    (otherwise (protocol-fail "Unknown sequence form ~S" form))))

(defun encode-form (form)
  (let ((buffer (make-octet-buffer)))
    (write-form form buffer)
    (octet-buffer-contents buffer)))

(defun encode-forms (forms)
  (unless (well-formed-list-p forms)
    (protocol-fail "Sequence forms must be a list: ~S" forms))
  (let ((buffer (make-octet-buffer)))
    (dolist (form forms)
      (write-form form buffer))
    (octet-buffer-contents buffer)))

(defun form-names (form)
  (check-form-shape form)
  (case (first form)
    ((:csi :esc :dcs :osc :apc)
     (let ((name (nth-value 1 (named-form-arguments form))))
       (and name (list (string-upcase (string name))))))
    (:repeat
     (mapcan #'form-names (nth-value 1 (repeat-form-parts form))))
    ((:c0 :bytes)
     (let ((name (nth-value 1 (variadic-form-arguments form))))
       (and name (list (string-upcase (string name))))))
    (:text '())
    (:decscl (if (decscl-form-p form)
                 '()
                 (write-decscl-form form)))
    (otherwise (protocol-fail "Unknown sequence form ~S" form))))

(defun sequence-names (forms)
  (unless (well-formed-list-p forms)
    (protocol-fail "Sequence forms must be a list: ~S" forms))
  (remove-duplicates (mapcan #'form-names forms) :test #'string= :from-end t))
