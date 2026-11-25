(in-package #:ttest)

(defstruct control
  (kind :text :type keyword)
  (private "" :type string)
  (params '() :type list)
  (intermediate "" :type string)
  (final nil :type (or null character))
  (payload nil :type (or null string keyword))
  (raw (make-array 0 :element-type 'octet) :type octet-vector))

(defun make-character-buffer ()
  (make-array 16 :element-type 'character :adjustable t :fill-pointer 0))

(defun octet-vector-of (&rest octets)
  (coerce octets 'octet-vector))

(defconstant +replacement-character+ (code-char #xfffd))

(defstruct (reply-parser (:constructor make-reply-parser ()))
  (state :ground :type keyword)
  (string-escape-p nil :type boolean)
  (header-kind :csi :type keyword)
  (header-phase :entry :type keyword)
  (utf8-remaining 0 :type (integer 0 3))
  (utf8-code 0 :type (integer 0 #x10ffff))
  (utf8-lower #x80 :type octet)
  (utf8-upper #xbf :type octet)
  (utf8-octets (make-octet-buffer))
  (text (make-character-buffer))
  (text-raw (make-octet-buffer))
  (raw (make-octet-buffer))
  (private (make-character-buffer))
  (params (make-character-buffer))
  (intermediate (make-character-buffer))
  (final nil :type (or null character))
  (payload (make-character-buffer))
  (output '() :type list))

(defun feed-parser (parser octets)
  (loop for octet across octets
        do (decode-octet parser octet))
  (flush-parser-text parser)
  (nreverse (shiftf (reply-parser-output parser) '())))

(defun emit-control (parser control)
  (push control (reply-parser-output parser)))

(defun begin-utf8 (parser octet remaining lead-mask lower upper)
  (setf (reply-parser-utf8-remaining parser) remaining
        (reply-parser-utf8-code parser) (logand octet lead-mask)
        (reply-parser-utf8-lower parser) lower
        (reply-parser-utf8-upper parser) upper)
  (vector-push-extend octet (reply-parser-utf8-octets parser)))

(defun take-utf8-octets (parser)
  (let ((pending (reply-parser-utf8-octets parser)))
    (setf (reply-parser-utf8-remaining parser) 0)
    (prog1 (copy-seq pending)
      (setf (fill-pointer pending) 0))))

(defun continue-utf8 (parser octet)
  (vector-push-extend octet (reply-parser-utf8-octets parser))
  (setf (reply-parser-utf8-code parser) (logior (ash (reply-parser-utf8-code parser) 6)
                                                (logand octet #x3f))
        (reply-parser-utf8-lower parser) #x80
        (reply-parser-utf8-upper parser) #xbf)
  (when (zerop (decf (reply-parser-utf8-remaining parser)))
    (let ((character (code-char (reply-parser-utf8-code parser))))
      (handle-character parser character (take-utf8-octets parser)))))

(defun decode-octet (parser octet)
  (cond ((zerop (reply-parser-utf8-remaining parser))
         (start-octet parser octet))
        ((<= (reply-parser-utf8-lower parser) octet (reply-parser-utf8-upper parser))
         (continue-utf8 parser octet))
        (t
         (handle-character parser +replacement-character+ (take-utf8-octets parser))
         (start-octet parser octet))))

(defun start-octet (parser octet)
  (cond ((< octet #xa0) (handle-octet parser octet))
        ((<= #xc2 octet #xdf) (begin-utf8 parser octet 1 #x1f #x80 #xbf))
        ((= octet #xe0) (begin-utf8 parser octet 2 #x0f #xa0 #xbf))
        ((= octet #xed) (begin-utf8 parser octet 2 #x0f #x80 #x9f))
        ((<= #xe1 octet #xef) (begin-utf8 parser octet 2 #x0f #x80 #xbf))
        ((= octet #xf0) (begin-utf8 parser octet 3 #x07 #x90 #xbf))
        ((<= #xf1 octet #xf3) (begin-utf8 parser octet 3 #x07 #x80 #xbf))
        ((= octet #xf4) (begin-utf8 parser octet 3 #x07 #x80 #x8f))
        (t (handle-character parser +replacement-character+ (octet-vector-of octet)))))

(defun string-state-p (state)
  (member state '(:osc-string :apc-string :dcs-passthrough :ignored-string)))

(defun begin-sequence (parser state octet)
  (flush-parser-text parser)
  (dolist (buffer (list (reply-parser-raw parser)
                        (reply-parser-private parser)
                        (reply-parser-params parser)
                        (reply-parser-intermediate parser)
                        (reply-parser-payload parser)))
    (setf (fill-pointer buffer) 0))
  (setf (reply-parser-final parser) nil
        (reply-parser-string-escape-p parser) nil
        (reply-parser-state parser) state)
  (vector-push-extend octet (reply-parser-raw parser)))

(defun enter-header (parser kind)
  (setf (reply-parser-state parser) :header
        (reply-parser-header-kind parser) kind
        (reply-parser-header-phase parser) :entry))

(defun flush-parser-text (parser)
  (let ((text (reply-parser-text parser))
        (text-raw (reply-parser-text-raw parser)))
    (when (plusp (length text-raw))
      (emit-control parser (make-control :kind :text :payload (copy-seq text) :raw (copy-seq text-raw)))
      (setf (fill-pointer text) 0
            (fill-pointer text-raw) 0))))

(defun split-param-text (character string)
  (loop for start = 0 then (1+ end)
        for end = (position character string :start start)
        collect (subseq string start end)
        while end))

(defun parse-param-field (field)
  (if (zerop (length field))
      nil
      (parse-integer field)))

(defun parse-param (text)
  (if (find #\: text)
      (mapcar #'parse-param-field (split-param-text #\: text))
      (parse-param-field text)))

(defun parse-params (text)
  (if (zerop (length text))
      '()
      (mapcar #'parse-param (split-param-text #\; text))))

(defun current-control (parser kind)
  (make-control :kind kind
                :private (copy-seq (reply-parser-private parser))
                :params (parse-params (reply-parser-params parser))
                :intermediate (copy-seq (reply-parser-intermediate parser))
                :final (reply-parser-final parser)
                :payload (and (member kind '(:dcs :osc :apc))
                              (copy-seq (reply-parser-payload parser)))
                :raw (copy-seq (reply-parser-raw parser))))

(defun dispatch-control (parser kind final)
  (setf (reply-parser-final parser) final)
  (emit-control parser (current-control parser kind))
  (setf (reply-parser-state parser) :ground))

(defun emit-c0 (parser octet)
  (flush-parser-text parser)
  (emit-control parser (make-control :kind :c0 :payload (c0-name octet) :raw (octet-vector-of octet))))

(defun finish-string (parser)
  (let ((kind (case (reply-parser-state parser)
                (:osc-string :osc)
                (:apc-string :apc)
                (:dcs-passthrough :dcs))))
    (when kind
      (emit-control parser (current-control parser kind)))
    (setf (reply-parser-state parser) :ground)))

(defun abandon-string-for-escape (parser)
  (begin-sequence parser :escape +escape+))

(defun collect-character (octet buffer)
  (vector-push-extend (code-char octet) buffer))

(defun handle-character (parser character octets)
  (when (reply-parser-string-escape-p parser)
    (abandon-string-for-escape parser))
  (case (reply-parser-state parser)
    (:ground
     (vector-push-extend character (reply-parser-text parser))
     (append-octets octets (reply-parser-text-raw parser)))
    ((:osc-string :apc-string :dcs-passthrough)
     (vector-push-extend character (reply-parser-payload parser))
     (append-octets octets (reply-parser-raw parser)))
    ((:escape :escape-intermediate)
     (setf (reply-parser-state parser) :ground)
     (handle-character parser character octets))
    (:header
     (setf (reply-parser-header-phase parser) :ignore))))

(defun handle-octet (parser octet)
  (when (reply-parser-string-escape-p parser)
    (cond ((= octet (char-code #\\))
           (append-octets (octet-vector-of +escape+ octet) (reply-parser-raw parser))
           (setf (reply-parser-string-escape-p parser) nil)
           (finish-string parser)
           (return-from handle-octet))
          (t (abandon-string-for-escape parser))))
  (let ((state (reply-parser-state parser)))
    (cond ((member octet '(#x18 #x1a))
           (setf (reply-parser-state parser) :ground)
           (emit-c0 parser octet))
          ((= octet +escape+)
           (if (string-state-p state)
               (setf (reply-parser-string-escape-p parser) t)
               (begin-sequence parser :escape octet)))
          ((>= octet #x80) (handle-c1 parser octet))
          ((eq state :ground) (handle-ground-octet parser octet))
          ((member state '(:escape :escape-intermediate)) (handle-escape-octet parser octet))
          ((eq state :header) (handle-header-octet parser octet))
          (t (handle-string-octet parser octet)))))

(defun handle-c1 (parser octet)
  (if (and (= octet #x9c) (string-state-p (reply-parser-state parser)))
      (progn
        (vector-push-extend octet (reply-parser-raw parser))
        (finish-string parser))
      (case octet
        (#x9b (begin-sequence parser :header octet) (enter-header parser :csi))
        (#x90 (begin-sequence parser :header octet) (enter-header parser :dcs))
        (#x9d (begin-sequence parser :osc-string octet))
        (#x9f (begin-sequence parser :apc-string octet))
        ((#x98 #x9e) (begin-sequence parser :ignored-string octet))
        (otherwise
         (begin-sequence parser :escape octet)
         (dispatch-control parser :esc (code-char (- octet #x40)))))))

(defun handle-ground-octet (parser octet)
  (if (or (< octet #x20) (= octet +del+))
      (emit-c0 parser octet)
      (progn
        (vector-push-extend (code-char octet) (reply-parser-text parser))
        (vector-push-extend octet (reply-parser-text-raw parser)))))

(defun intermediate-octet-p (octet)
  (<= #x20 octet #x2f))

(defun final-octet-p (octet)
  (<= #x40 octet #x7e))

(defun private-marker-octet-p (octet)
  (<= #x3c octet #x3f))

(defun handle-escape-octet (parser octet)
  (cond ((< octet #x20) (emit-c0 parser octet))
        ((= octet +del+))
        (t
         (vector-push-extend octet (reply-parser-raw parser))
         (cond ((intermediate-octet-p octet)
                (collect-character octet (reply-parser-intermediate parser))
                (setf (reply-parser-state parser) :escape-intermediate))
               ((eq (reply-parser-state parser) :escape-intermediate)
                (dispatch-control parser :esc (code-char octet)))
               (t
                (case (code-char octet)
                  (#\[ (enter-header parser :csi))
                  (#\P (enter-header parser :dcs))
                  (#\] (setf (reply-parser-state parser) :osc-string))
                  (#\_ (setf (reply-parser-state parser) :apc-string))
                  ((#\X #\^) (setf (reply-parser-state parser) :ignored-string))
                  (otherwise (dispatch-control parser :esc (code-char octet)))))))))

(defun finish-header (parser final)
  (let ((kind (reply-parser-header-kind parser)))
    (cond ((and (eq (reply-parser-header-phase parser) :ignore) (eq kind :csi))
           (setf (reply-parser-state parser) :ground))
          ((eq (reply-parser-header-phase parser) :ignore)
           (setf (reply-parser-state parser) :ignored-string))
          ((eq kind :csi)
           (dispatch-control parser :csi final))
          (t
           (setf (reply-parser-final parser) final
                 (reply-parser-state parser) :dcs-passthrough)))))

(defun handle-header-octet (parser octet)
  (let ((phase (reply-parser-header-phase parser)))
    (flet ((enter-phase (new-phase)
             (setf (reply-parser-header-phase parser) new-phase)))
      (cond ((< octet #x20)
             (when (eq (reply-parser-header-kind parser) :csi)
               (emit-c0 parser octet)))
            (t
             (vector-push-extend octet (reply-parser-raw parser))
             (cond ((= octet +del+))
                   ((final-octet-p octet) (finish-header parser (code-char octet)))
                   ((eq phase :ignore))
                   ((intermediate-octet-p octet)
                    (collect-character octet (reply-parser-intermediate parser))
                    (enter-phase :intermediate))
                   ((eq phase :intermediate) (enter-phase :ignore))
                   ((private-marker-octet-p octet)
                    (if (eq phase :entry)
                        (collect-character octet (reply-parser-private parser))
                        (enter-phase :ignore)))
                   (t
                    (collect-character octet (reply-parser-params parser))
                    (enter-phase :param))))))))

(defun handle-string-octet (parser octet)
  (vector-push-extend octet (reply-parser-raw parser))
  (let ((payload (reply-parser-payload parser)))
    (case (reply-parser-state parser)
      (:osc-string
       (cond ((= octet (c0-code :bel)) (finish-string parser))
             ((<= #x20 octet #x7e) (collect-character octet payload))))
      (:apc-string
       (when (<= #x20 octet #x7e)
         (collect-character octet payload)))
      (:dcs-passthrough
       (unless (= octet +del+)
         (collect-character octet payload))))))

(defun render-param (param)
  (etypecase param
    (null "")
    (integer (princ-to-string param))
    (list (format nil "~{~A~^:~}" (mapcar #'render-param param)))))

(defun render-params (params)
  (format nil "~{~A~^;~}" (mapcar #'render-param params)))

(defun control-string (control)
  (let ((header (format nil "~A~A~A~@[~C~]"
                        (control-private control)
                        (render-params (control-params control))
                        (control-intermediate control)
                        (control-final control)))
        (payload (control-payload control)))
    (ecase (control-kind control)
      (:csi (format nil "CSI ~A" header))
      (:dcs (format nil "DCS ~A~A" header payload))
      (:osc (format nil "OSC ~A" payload))
      (:apc (format nil "APC ~A" payload))
      (:esc (format nil "ESC ~A" header))
      (:c0 (symbol-name payload))
      (:text (prin1-to-string payload)))))

(defun input-parser-complete-p (parser)
  (and (eq (reply-parser-state parser) :ground) (zerop (reply-parser-utf8-remaining parser))))
