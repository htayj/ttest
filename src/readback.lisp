(in-package #:ttest)

(defparameter *checksum-batch-size* 64)

(defparameter *xterm-default-calibration*
  '(:negated t :erased 0 :space 32
    :attributes (:reverse #x20 :underline #x10 :bold #x80)
    :protected #x04 :pid-echo t))

(defparameter *calibration-attributes*
  '((:reverse "7" #x20)
    (:underline "4" #x10)
    (:bold "1" #x80)
    (:blink "5" #x40)
    (:invisible "8" #x08)))

(defun mode-designator-p (mode)
  (and (consp mode)
       (member (first mode) '(:dec :ansi))
       (consp (rest mode))
       (typep (second mode) '(integer 0))
       (null (cddr mode))))

(defun check-mode-designator (mode)
  (unless (mode-designator-p mode)
    (protocol-fail "A mode is (:dec N) or (:ansi N), not ~S" mode)))

(defun mode-private-marker (mode)
  (if (eq (first mode) :dec) "?" ""))

(defun mode-request-form (mode)
  (check-mode-designator mode)
  (list :csi (format nil "~A~D$" (mode-private-marker mode) (second mode)) #\p))

(defun mode-reply-pattern (mode)
  (list :csi :private (mode-private-marker mode)
             :params (list (second mode) :int)
             :intermediate "$"
             :final #\y))

(defun query-mode (session mode)
  (multiple-value-bind (control bindings)
      (query-first-match session (mode-request-form mode) (mode-reply-pattern mode))
    (if control
        (values (first bindings) control)
        (values nil nil))))

(defparameter *status-reply-pattern* '(:dcs :intermediate "$" :final #\r))

(defun query-status (session selector)
  (unless (stringp selector)
    (protocol-fail "A DECRQSS selector is a string, not ~S" selector))
  (let ((control (query-first-match session
                                    (list :dcs (concatenate 'string "$q" selector))
                                    *status-reply-pattern*)))
    (if control
        (let ((validity (first (control-params control))))
          (values (or (control-payload control) "")
                  (and (integerp validity) validity)
                  control))
        (values nil nil nil))))

(defun readback-split (string separator)
  (loop for start = 0 then (1+ end)
        for end = (position separator string :start start)
        collect (subseq string start end)
        while end))

(defun decimal-field (field)
  (cond ((string= field "") nil)
        ((every #'digit-char-p field) (parse-integer field))
        (t (error 'protocol-error :message (format nil "not a number: ~S" field)))))

(defun character-field (field)
  (unless (and (= 1 (length field)) (<= #x40 (char-code (char field 0)) #x7f))
    (error 'protocol-error :message (format nil "not a DECCIR flag character: ~S" field)))
  (- (char-code (char field 0)) #x40))

(defun parse-deccir (payload)
  (let ((fields (readback-split payload #\;)))
    (when (< (length fields) 10)
      (error 'protocol-error :message (format nil "DECCIR has ~D fields, not 10" (length fields))))
    (destructuring-bind (row col page rendition attributes flags gl gr sizes &rest designators) fields
      (list :row (decimal-field row)
            :col (decimal-field col)
            :page (decimal-field page)
            :rendition (character-field rendition)
            :attributes (character-field attributes)
            :flags (character-field flags)
            :gl (decimal-field gl)
            :gr (decimal-field gr)
            :sizes (character-field sizes)
            :designators (format nil "~{~A~^;~}" designators)))))

(defun parse-dectabsr (payload)
  (if (string= payload "")
      '()
      (mapcar (lambda (field)
                (or (decimal-field field)
                    (error 'protocol-error :message "empty DECTABSR field")))
              (readback-split payload #\/))))

(defun query-presentation (session n)
  (unless (member n '(1 2))
    (protocol-fail "DECRQPSR takes 1 (DECCIR) or 2 (DECTABSR), not ~S" n))
  (let ((control (query-first-match session
                                    (list :csi (format nil "~D$" n) #\w)
                                    (list :dcs :params (list n) :intermediate "$" :final #\u))))
    (if control
        (values (handler-case (funcall (if (= n 1) #'parse-deccir #'parse-dectabsr)
                                       (or (control-payload control) ""))
                  (protocol-error () nil))
                control)
        (values nil nil))))

(defun decrqcra-form (pid page rect)
  (unless (and (well-formed-list-p rect) (= 4 (length rect)) (every #'integerp rect))
    (protocol-fail "A checksum rectangle is (TOP LEFT BOTTOM RIGHT) integers, not ~S" rect))
  (destructuring-bind (top left bottom right) rect
    (list :csi (format nil "~D;~D;~D;~D;~D;~D*" pid page top left bottom right) #\y)))

(defparameter *checksum-reply-pattern* '(:dcs :intermediate "!" :final #\~))

(defun checksum-reply-value (control)
  (let ((payload (control-payload control)))
    (when (and (match-reply *checksum-reply-pattern* control)
               (stringp payload)
               (<= 1 (length payload) 4)
               (every (lambda (character) (digit-char-p character 16)) payload))
      (parse-integer payload :radix 16))))

(defun checksum-replies (controls)
  (loop for control in controls
        for value = (checksum-reply-value control)
        when value
          collect (list (first (control-params control)) value control)))

(defun query-checksum (session rect &key (pid 1) (page 1))
  (let* ((replies (checksum-replies (session-query session (list (decrqcra-form pid page rect)))))
         (reply (or (find pid replies :key #'first) (first replies))))
    (if reply
        (destructuring-bind (reply-pid value control) reply
          (values value reply-pid control))
        (values nil nil nil))))

(defun cell-rectangle (cell)
  (destructuring-bind (row col) cell
    (list row col row col)))

(defun query-cell-batch (session cells)
  (let* ((forms (loop for cell in cells
                      for pid from 1
                      collect (decrqcra-form pid 1 (cell-rectangle cell))))
         (replies (checksum-replies (session-query session forms))))
    (loop for pid from 1 to (length cells)
          collect (second (find pid replies :key #'first)))))

(defun query-cell-checksums (session cells pid-echo)
  (if pid-echo
      (loop for start from 0 below (length cells) by *checksum-batch-size*
            append (query-cell-batch session
                                     (subseq cells start (min (length cells)
                                                              (+ start *checksum-batch-size*)))))
      (loop for cell in cells
            collect (query-checksum session (cell-rectangle cell)))))

(defun checksum-normalise (raw negated)
  (if negated
      (logand (- raw) #xffff)
      raw))

(defun calibration-bits (calibration)
  (append (getf calibration :attributes)
          (let ((protected (getf calibration :protected)))
            (and protected (list :protected protected)))))

(defun attribute-sum (attributes bits)
  (loop for attribute in attributes
        for bit = (getf bits attribute)
        unless bit
          do (return nil)
        sum bit))

(defun bit-subsets (bits)
  (if (null bits)
      (list '())
      (let ((rest (bit-subsets (cddr bits))))
        (append rest
                (mapcar (lambda (subset) (list* (first bits) (second bits) subset)) rest)))))

(defun printable-octet-p (code)
  (or (<= #x20 code #x7e) (<= #xa0 code #xff)))

(defun subset-attributes (subset)
  (loop for (attribute) on subset by #'cddr collect attribute))

(defun subset-sum (subset)
  (loop for (nil bit) on subset by #'cddr sum bit))

(defun generic-cell-decoding (value bits)
  (let* ((candidates (loop for subset in (bit-subsets bits)
                           for code = (- value (subset-sum subset))
                           when (printable-octet-p code)
                             collect (cons code (subset-attributes subset))))
         (fewest (and candidates (reduce #'min candidates :key (lambda (candidate)
                                                                 (length (cdr candidate))))))
         (best (remove-if-not (lambda (candidate) (= fewest (length (cdr candidate)))) candidates)))
    (if (= 1 (length best))
        (values (string (code-char (car (first best)))) (cdr (first best)))
        (values (format nil "#x~4,'0X" value) '()))))

(defun expected-cell-attributes (value code bits)
  (let ((matches (remove-if-not (lambda (subset) (= value (+ code (subset-sum subset))))
                                (bit-subsets bits))))
    (when matches
      (subset-attributes (reduce (lambda (left right)
                                   (if (<= (length left) (length right)) left right))
                                 matches)))))

(defun single-character-code (text)
  (and (stringp text) (= 1 (length text)) (char-code (char text 0))))

(defun decode-cell (value calibration expected-text expected-attributes)
  (let* ((bits (calibration-bits calibration))
         (expected-code (single-character-code expected-text))
         (expected-sum (and expected-code (attribute-sum expected-attributes bits))))
    (cond ((and expected-sum (= value (+ expected-code expected-sum)))
           (values expected-text (copy-list expected-attributes)))
          ((or (zerop value) (eql value (getf calibration :erased)))
           (values " " '()))
          (t
           (multiple-value-bind (text attributes) (generic-cell-decoding value bits)
             (if (and (null expected-attributes) (equal text expected-text))
                 (values (format nil "#x~4,'0X" value) '())
                 (values text attributes)))))))

(defun cell-alternative-reading (value calibration expected-text expected-attributes)
  (let ((code (single-character-code expected-text)))
    (when code
      (let ((attributes (expected-cell-attributes value code (calibration-bits calibration))))
        (when (and attributes
                   (or (set-difference attributes expected-attributes)
                       (set-difference expected-attributes attributes)))
          attributes)))))

(defun grid-clause-cells (clause columns)
  (destructuring-bind (kind row &rest arguments) clause
    (ecase kind
      (:cell (destructuring-bind (col text &key attrs) arguments
               (list (list row col text attrs))))
      (:row (let ((text (string-right-trim " " (first arguments))))
              (loop for col from 1 to (1+ (length text))
                    while (or (null columns) (<= col columns))
                    collect (list row col
                                  (if (<= col (length text)) (string (char text (1- col))) " ")
                                  '()))))
      (:cursor '()))))

(defun merge-grid-cells (cells)
  (let ((merged '()))
    (dolist (cell cells (nreverse merged))
      (let ((existing (find-if (lambda (other)
                                 (and (= (first other) (first cell)) (= (second other) (second cell))))
                               merged)))
        (cond ((null existing) (push (copy-list cell) merged))
              ((and (null (fourth existing)) (fourth cell))
               (setf (third existing) (third cell)
                     (fourth existing) (fourth cell))))))))

(defun build-partial-grid (decoded cursor)
  (let* ((rows (reduce #'max decoded :key #'first :initial-value 0))
         (cols (reduce #'max decoded :key #'second :initial-value 0))
         (grid-rows (coerce (loop repeat rows collect (make-array cols :initial-element nil))
                            'simple-vector)))
    (dolist (cell decoded)
      (destructuring-bind (row col text &rest attributes) cell
        (declare (ignore attributes))
        (setf (svref (svref grid-rows (1- row)) (1- col)) text)))
    (make-grid :rows grid-rows :cursor cursor)))

(defun status-integers (payload final)
  (when (and (stringp payload)
             (plusp (length payload))
             (char= final (char payload (1- (length payload)))))
    (handler-case (let ((numbers (mapcar #'decimal-field
                                         (readback-split (subseq payload 0 (1- (length payload))) #\;))))
                    (and (every #'integerp numbers) numbers))
      (protocol-error () nil))))

(defun origin-region (session)
  (when (and (eq :answered (getf (session-probe-result session) :decrqm))
             (eql 1 (query-mode session '(:dec 6))))
    (let ((rows (status-integers (query-status session "r") #\r))
          (columns (if (eql 1 (query-mode session '(:dec 69)))
                       (status-integers (query-status session "s") #\s)
                       (list 1 most-positive-fixnum))))
      (if (and (= 2 (length rows)) (= 2 (length columns)))
          (list :top (first rows) :bottom (second rows) :left (first columns) :right (second columns))
          :unknown))))

(defun origin-relative-cell (cell region)
  (destructuring-bind (row col) cell
    (destructuring-bind (&key top bottom left right) region
      (when (and (<= top row bottom) (<= left col right))
        (list (1+ (- row top)) (1+ (- col left)))))))

(defun addressed-cells (cells region)
  (let ((absolute (mapcar (lambda (cell) (subseq cell 0 2)) cells)))
    (cond ((null region) absolute)
          ((eq region :unknown) (values nil (list :margins-unknown)))
          (t (let ((outside (find-if-not (lambda (cell) (origin-relative-cell cell region)) absolute)))
               (if outside
                   (values nil (list :outside-origin-region :cell outside :region region))
                   (mapcar (lambda (cell) (origin-relative-cell cell region)) absolute)))))))

(defun checksum-grid (session clauses calibration)
  (let* ((columns (second (getf (session-probe-result session) :geometry)))
         (cells (merge-grid-cells (loop for clause in clauses
                                        append (grid-clause-cells clause columns))))
         (cursor-wanted (find :cursor clauses :key #'first)))
    (multiple-value-bind (addresses address-problem)
        (addressed-cells cells (and cells (origin-region session)))
      (let* ((raw-values (and addresses
                              (query-cell-checksums session addresses (getf calibration :pid-echo))))
             (cursor (when (and cursor-wanted (not address-problem) (notany #'null raw-values))
                       (multiple-value-bind (row col) (session-cpr session)
                         (and row (list row col))))))
        (cond (address-problem (values nil nil address-problem))
              ((member nil raw-values) (values nil nil (list :unanswered :request "DECRQCRA")))
              ((and cursor-wanted (null cursor)) (values nil nil (list :unanswered :request "CPR")))
              (t
               (let ((decoded '())
                     (alternatives '()))
                 (loop for (row col text attributes) in cells
                       for raw in raw-values
                       for value = (checksum-normalise raw (getf calibration :negated))
                       do (multiple-value-bind (observed observed-attributes)
                              (decode-cell value calibration text attributes)
                            (push (list row col observed observed-attributes) decoded)
                            (unless (equal observed text)
                              (let ((reading (cell-alternative-reading value calibration text attributes)))
                                (when reading
                                  (push (list row col value text reading) alternatives))))))
                 (setf decoded (nreverse decoded))
                 (values (build-partial-grid decoded cursor)
                         (mapcar (lambda (cell) (cons (subseq cell 0 2) (fourth cell))) decoded)
                         nil
                         (nreverse alternatives)))))))))

(defun checksum-grid-problem-text (problem)
  (destructuring-bind (kind &key cell region request) problem
    (ecase kind
      (:margins-unknown
       "origin mode is set and DECRQSS did not report the margins, so DECRQCRA cannot address the cells")
      (:outside-origin-region
       (format nil "cell (~D,~D) is outside the origin-mode region (rows ~D-~D), so DECRQCRA cannot address it"
               (first cell) (second cell) (getf region :top) (getf region :bottom)))
      (:unanswered (format nil "~A not answered" request)))))

(defun checksum-alternative-text (alternative)
  (destructuring-bind (row col value text attributes) alternative
    (format nil "cell (~D,~D) sums to #x~4,'0X, which is also ~S with ~{~(~A~)~^ and ~}; a checksum cannot tell them apart"
            row col value text attributes)))

(defun checksum-unreadable-character (string)
  (find-if (lambda (character) (> (char-code character) #xff)) string))

(defun checksum-readable-text-p (string)
  (null (checksum-unreadable-character string)))

(defun decrqcra-state (probe)
  (let ((value (getf probe :decrqcra)))
    (cond ((consp value) (first value))
          ((member value '(:unanswered :refused)) value)
          (t :unanswered))))

(defun decrqcra-calibration (probe)
  (let ((value (getf probe :decrqcra)))
    (when (and (consp value) (eq (first value) :calibrated))
      (rest value))))

(defun osc-reply-text (session request number)
  (let ((prefix (format nil "~D" number)))
    (dolist (control (session-query session (list request)))
      (let ((payload (control-payload control)))
        (when (and (eq (control-kind control) :osc) (stringp payload))
          (cond ((string= payload prefix) (return ""))
                ((and (> (length payload) (length prefix))
                      (string= prefix payload :end2 (length prefix))
                      (char= #\; (char payload (length prefix))))
                 (return (subseq payload (1+ (length prefix)))))))))))

(defun comma-list (text)
  (remove "" (readback-split text #\,) :test #'string=))

(defun probe-policy (session)
  (let ((allowed (osc-reply-text session '(:osc "60") 60)))
    (when allowed
      (let ((disallowed (osc-reply-text session '(:osc "61;allowWindowOps") 61)))
        (append (list :allowed (comma-list allowed))
                (when disallowed
                  (list :disallowed-window-ops (comma-list disallowed))))))))

(defun policy-refuses-checksum-p (policy)
  (and policy
       (not (member "allowWindowOps" (getf policy :allowed) :test #'string=))
       (member "GetChecksum" (getf policy :disallowed-window-ops) :test #'string=)
       t))

(defun calibration-cells ()
  (append '((1 2) (1 3))
          (loop for col from 4 repeat (length *calibration-attributes*)
                collect (list 1 col))
          (list (list 1 (+ 4 (length *calibration-attributes*))))))

(defun draw-calibration-cells (session)
  (session-send session '(:csi "1;3" #\H) '(:text " "))
  (loop for (nil sgr) in *calibration-attributes*
        for col from 4
        do (session-send session
                         (list :csi (format nil "1;~D" col) #\H)
                         (list :csi sgr #\m) '(:text "A") '(:csi "0" #\m)))
  (session-send session
                (list :csi (format nil "1;~D" (+ 4 (length *calibration-attributes*))) #\H)
                '(:csi "1\"" #\q) '(:text "A") '(:csi "0\"" #\q)))

(defun calibration-attribute-bits (attribute-values)
  (loop for (attribute nil bit) in *calibration-attributes*
        for value in attribute-values
        when (eql value (+ #x41 bit))
          append (list attribute bit)))

(defun finish-calibration (session result)
  (session-send session '(:csi "0" #\m) '(:csi "0\"" #\q) '(:csi "2" #\J) '(:csi "1;1" #\H))
  result)

(defun calibrate-from-first-cell (session raw pid-echo)
  (let ((negated (cond ((= raw #x41) nil)
                       ((= raw (- #x10000 #x41)) t)
                       (t :neither))))
    (if (eq negated :neither)
        (list :uncalibrated :observed raw)
        (progn
          (draw-calibration-cells session)
          (let ((raw-values (query-cell-checksums session (calibration-cells) pid-echo)))
            (if (member nil raw-values)
                (list :uncalibrated :observed "a calibration cell went unanswered")
                (destructuring-bind (erased space &rest attribute-values)
                    (mapcar (lambda (value) (checksum-normalise value negated)) raw-values)
                  (if (not (member erased '(0 #x20)))
                      (list :uncalibrated :observed erased)
                      (let ((protected (car (last attribute-values))))
                        (list :calibrated
                              :negated negated
                              :erased erased
                              :space space
                              :attributes (calibration-attribute-bits (butlast attribute-values))
                              :protected (and (eql protected (+ #x41 #x04)) #x04)
                              :pid-echo pid-echo))))))))))

(defun calibrate-decrqcra (session &key policy)
  (session-send session '(:csi "0" #\m) '(:csi "2" #\J) '(:csi "1;1" #\H) '(:text "A") '(:csi "1;1" #\H))
  (multiple-value-bind (raw reply-pid) (query-checksum session '(1 1 1 1) :pid 7)
    (finish-calibration
     session
     (cond (raw (calibrate-from-first-cell session raw (eql reply-pid 7)))
           ((policy-refuses-checksum-p policy) :refused)
           (t :unanswered)))))

(defun da1-level (pp)
  (case pp
    ((1 6 12) 1)
    (62 2)
    (63 3)
    (64 4)
    (65 5)))

(defun xterm-version-p (xtversion)
  (and (stringp xtversion)
       (>= (length xtversion) 6)
       (string= "XTerm(" xtversion :end2 6)))

(defun calibration-matches-xterm-p (calibration)
  (and (loop for key in '(:negated :erased :space :protected :pid-echo)
             always (eql (getf calibration key) (getf *xterm-default-calibration* key)))
       (loop for (attribute bit) on (getf *xterm-default-calibration* :attributes) by #'cddr
             always (eql bit (getf (getf calibration :attributes) attribute)))))

(defun xterm-calibration-error (probe decrqcra)
  (when (and (xterm-version-p (getf probe :xtversion))
             (let ((pp (getf probe :da1-pp))) (and pp (>= pp 64)))
             (getf probe :policy)
             (not (policy-refuses-checksum-p (getf probe :policy)))
             (not (and (consp decrqcra)
                       (eq (first decrqcra) :calibrated)
                       (calibration-matches-xterm-p (rest decrqcra)))))
    (let ((*print-pretty* nil))
      (format nil "DECRQCRA calibration on ~A gave ~S, not xterm's documented default ~S; ~
                   the checksumExtension or allowWindowOps resources are not what the subject declares"
              (getf probe :xtversion) decrqcra (cons :calibrated *xterm-default-calibration*)))))

(defun control-strings-allowed-p (probe)
  (let ((level (getf probe :level)))
    (or (and level (>= level 2))
        (getf probe :xtversion))))

(defun answered-state (value)
  (if value :answered :unanswered))

(defun probe-routes (session probe)
  (let* ((strings-p (control-strings-allowed-p probe))
         (decrqm (answered-state (query-mode session '(:dec 7))))
         (decrqss (answered-state (and strings-p (query-status session "r"))))
         (decrqpsr (answered-state (nth-value 1 (query-presentation session 1))))
         (policy (and strings-p (probe-policy session)))
         (pp (getf probe :da1-pp))
         (level-four-p (and pp (>= pp 64)))
         (decrqcra (if (or level-four-p (getf probe :xtversion))
                       (calibrate-decrqcra session :policy (and level-four-p policy))
                       :unanswered))
         (routes (list :decrqm decrqm :decrqss decrqss :decrqpsr decrqpsr
                       :policy policy :decrqcra decrqcra))
         (calibration-error (xterm-calibration-error (append probe routes) decrqcra)))
    (if calibration-error
        (append routes (list :error calibration-error))
        routes)))
