(in-package #:ttest)

(defparameter *checksum-batch-size* 64)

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

(defun checksum-query (session forms)
  (session-query session
                 (if (xterm-version-p (getf (session-probe-result session) :xtversion))
                     (cons '(:csi "16#" #\y) forms)
                     forms)))

(defun query-checksum (session rect &key (pid 1) (page 1) standard-only)
  (let* ((forms (list (decrqcra-form pid page rect)))
         (replies (checksum-replies (if standard-only (session-query session forms) (checksum-query session forms))))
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
         (replies (checksum-replies (checksum-query session forms))))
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
        (list :uncalibrated :observed raw :reason "the plain A checksum has an unexplained recipe")
        (progn
          (draw-calibration-cells session)
          (let ((raw-values (query-cell-checksums session (calibration-cells) pid-echo)))
            (if (member nil raw-values)
                (list :uncalibrated :observed "a calibration cell went unanswered")
                (destructuring-bind (erased space &rest attribute-values)
                    (mapcar (lambda (value) (checksum-normalise value negated)) raw-values)
                  (if (not (member erased '(0 #x20)))
                      (list :uncalibrated :observed erased :reason "the erased cell checksum has an unexplained recipe")
                      (let ((protected (car (last attribute-values))))
                        (list :calibrated
                              :negated negated
                              :erased erased
                              :space space
                              :attributes (calibration-attribute-bits (butlast attribute-values))
                              :protected (and (eql protected (+ #x41 #x04)) #x04)
                              :pid-echo pid-echo))))))))))

(defun calibrate-shift (session calibration)
  (if (not (and (consp calibration) (eq :calibrated (first calibration))))
      calibration
      (progn
        (session-send session '(:csi "0" #\m) '(:csi "0\"" #\q)
                      '(:csi "2;1" #\H) '(:text "AB") '(:csi "2;1" #\H) '(:csi "1" #\@))
        (let ((raw (query-checksum session '(2 2 2 2))))
          (if (and raw (= #x41 (checksum-normalise raw (getf (rest calibration) :negated))))
              calibration
              (list :uncalibrated :observed raw
                    :reason "the checksum did not follow A after ICH shifted AB one cell right"))))))

(defun calibrate-decrqcra (session &key policy)
  (session-send session '(:csi "0" #\m) '(:csi "2" #\J) '(:csi "1;1" #\H) '(:text "A") '(:csi "1;1" #\H))
  (multiple-value-bind (raw reply-pid) (query-checksum session '(1 1 1 1) :pid 7)
    (finish-calibration
     session
     (cond (raw (calibrate-shift session (calibrate-from-first-cell session raw (eql reply-pid 7))))
           ((policy-refuses-checksum-p policy) :refused)
           (t :unanswered)))))

(declaim (ftype function attribute-set clause-attributes clause-attributes-tail-p sha256-octets))

(defparameter *print-attribute-codes*
  '(("1" . :bold) ("4" . :underline) ("5" . :blink) ("7" . :reverse) ("8" . :invisible)))

(defparameter *print-calibration-cells*
  '(("A" nil) ("B" "1") ("C" nil) ("D" "4") ("E" "5") ("F" "7") ("G" "8") ("H" "1;4;5;7") ("I" nil)))

(defparameter *print-relative-cursor-note*
  "cursor clauses skipped on the screen print route: origin mode is not shown to be reset (DECRQM where the terminal has it, otherwise the bytes this case sent), so CPR may be relative to the margins")

(defun print-calibration (probe)
  (let ((value (getf probe :print)))
    (when (and (consp value) (eq (first value) :calibrated))
      (rest value))))

(defun print-nonce ()
  (format nil "~(~{~2,'0X~}~)" (coerce (ironclad:random-data 8) 'list)))

(defun print-bracket-octets (kind nonce)
  (utf8-octets (format nil "ttest-print-~(~A~) ~A~C~C" kind nonce #\Return #\Newline)))

(defun print-route-send (session &rest forms)
  (apply #'session-send session forms)
  (push (1- (length (session-transcript session))) (session-print-entries session)))

(defun print-case-controls (session)
  (let ((parser (make-reply-parser)) (entries (session-print-entries session)))
    (loop for (direction octets) across (session-transcript session)
          for index from 0
          when (and (eq direction :out) (not (member index entries)))
            append (feed-parser parser octets))))

(defun print-case-sent-p (session predicate)
  (some predicate (print-case-controls session)))

(defun media-copy-control-p (control)
  (and (eq :csi (control-kind control)) (eql #\i (control-final control))
       (string= "" (control-intermediate control))))

(defun origin-mode-set-control-p (control)
  (case (control-kind control)
    (:csi (and (string= "" (control-intermediate control))
               (or (and (eql #\h (control-final control)) (string= "?" (control-private control))
                        (member 6 (control-params control)))
                   (and (eql #\u (control-final control)) (string= "" (control-private control))))))
    (:esc (and (eql #\8 (control-final control)) (string= "" (control-intermediate control))))
    (:dcs (and (eql #\t (control-final control)) (string= "$" (control-intermediate control))))))

(defun protection-set-control-p (control)
  (case (control-kind control)
    (:csi (and (eql #\q (control-final control)) (string= "\"" (control-intermediate control))
               (eql 1 (first (control-params control)))))
    (:esc (and (eql #\V (control-final control)) (string= "" (control-intermediate control))))))

(defun non-ascii-text-control-p (control)
  (and (eq :text (control-kind control))
       (find-if (lambda (character) (> (char-code character) 126)) (control-payload control))))

(defun print-route-refusal (session)
  (cond ((or (plusp (hash-table-count (session-printer-marks session)))
             (print-case-sent-p session #'media-copy-control-p))
         "screen print refused: this case uses Media Copy, so the printer is not an independent observer")
        ((and (session-print-lossy-p session) (print-case-sent-p session #'non-ascii-text-control-p))
         "screen print refused: this terminal's print drops combining characters without a trace, and this case wrote characters beyond ASCII")))

(defun print-origin-set-p (session)
  (print-case-sent-p session #'origin-mode-set-control-p))

(defun print-readable-text-p (text)
  (every (lambda (character) (<= #x20 (char-code character) #x7e)) text))

;; The protected reading is scoped to a single calibrated ASCII case.
;; Other prints retain the ordinary interpretation of a bare SGR reset.
(defvar *xterm-protection-candidate* nil)
(defvar *xterm-protection-session* nil)

(defun print-unreadable-note (session clauses calibration)
  (dolist (clause clauses)
    (destructuring-bind (kind &rest arguments) clause
      (let ((text (case kind (:row (second arguments)) (:cell (third arguments))))
            (attributes (clause-attributes clause)))
        (when (and (eq kind :cell) (/= 1 (length text)))
          (return (format nil "screen print cannot read ~:[a multi-character cell~;a wide character's spacer~]"
                          (string= text ""))))
        (when (and text (not (print-readable-text-p text)))
          (return (format nil "screen print cannot read U+~4,'0X"
                          (char-code (find-if-not #'print-readable-text-p text :key #'string)))))
        (when (clause-attributes-tail-p clause)
          (cond ((null (getf calibration :attributes))
                 (return "screen print cannot show attributes on this terminal"))
                ((and *xterm-protection-session* (eq session *xterm-protection-session*)
                      (equal attributes '(:protected)) (not (string= text " "))) nil)
                ((member :protected attributes)
                 (return "screen print cannot show the protected attribute"))
                ((print-case-sent-p session #'protection-set-control-p)
                 (return "screen print cannot show attributes: this case set the protected attribute, which the print hides"))))))))

(defun print-unwrap (bytes begin end)
  (let ((start (length begin)) (size (length bytes)))
    (cond ((zerop size)
           (values nil "screen print failed: the printer sink received nothing"))
          ((not (and (>= size start) (equalp begin (subseq bytes 0 start))))
           (values nil "screen print failed: the sink does not start with this print's own marker"))
          ((not (and (>= (- size start) (length end)) (equalp end (subseq bytes (- size (length end))))))
           (values nil "screen print failed: the dump is truncated or followed by other bytes"))
          (t (values (subseq bytes start (- size (length end))) nil)))))

(defgeneric session-print-screen (session))

(defgeneric session-print-frame (session nonce))

(defgeneric session-print-lossy-p (session))

(defmethod session-print-lossy-p ((session session)) nil)

(defmethod session-print-frame ((session session) nonce)
  (xterm-print-frame nonce))

(defun xterm-print-frame (nonce)
  (let ((begin (print-bracket-octets :begin nonce))
        (end (print-bracket-octets :end nonce)))
    (values (list '(:csi "5" #\i) (cons :bytes (coerce begin 'list)) '(:csi "4" #\i)
                  '(:csi "0" #\i) '(:csi "5" #\i) (cons :bytes (coerce end 'list)) '(:csi "4" #\i))
            begin end)))

(defclass iofile-print-session (session) ())

(defclass pipe-print-session (session) ())

(defun print-string-octets (kind nonce)
  (utf8-octets (format nil "~C^ttest-print-~(~A~) ~A~C\\" #\Escape kind nonce #\Escape)))

(defparameter *print-terminator-octets* (utf8-octets (format nil "~C[4i" #\Escape)))

(defun print-string-frame (nonce terminator)
  (let ((begin (print-string-octets :begin nonce))
        (end (print-string-octets :end nonce)))
    (values (list '(:csi "5" #\i) (cons :bytes (coerce begin 'list)) '(:csi "4" #\i)
                  '(:csi "0" #\i) '(:csi "5" #\i) (cons :bytes (coerce end 'list)) '(:csi "4" #\i))
            (concatenate 'octet-vector begin terminator)
            (concatenate 'octet-vector end terminator))))

(defmethod session-print-frame ((session iofile-print-session) nonce)
  (print-string-frame nonce *print-terminator-octets*))

(defmethod session-print-frame ((session pipe-print-session) nonce)
  (print-string-frame nonce (coerce #() 'octet-vector)))

(defmethod session-print-lossy-p ((session iofile-print-session)) t)

(defmethod session-print-screen ((session session))
  (let* ((mark (session-printer-action session :printer-mark nil))
         (offset (getf (getf mark :observed) :offset)))
    (unless (and (eq :ok (getf mark :status)) (typep offset '(integer 0)))
      (return-from session-print-screen (values nil "screen print failed: the printer sink is unavailable")))
    (let ((nonce (print-nonce)))
      (multiple-value-bind (forms begin end) (session-print-frame session nonce)
        (apply #'print-route-send session forms)
        (multiple-value-bind (replies seen) (session-query session '())
          (cond ((not seen) (values nil "screen print failed: the sentinel after the print was not answered"))
                (replies (values nil "screen print failed: an unexpected reply arrived during the print"))
                (t
                 (let* ((ack (session-printer-action session :printer-read
                                                     (list :offset offset :timeout-ms 1000 :max-bytes 65536)))
                        (observed (getf ack :observed))
                        (bytes (getf observed :bytes)))
                   (case (getf ack :status)
                     (:ok (unless (and (vectorp bytes) (not (stringp bytes)) (<= (length bytes) 65536)
                                       (every (lambda (byte) (typep byte '(unsigned-byte 8))) bytes)
                                       (eql (getf observed :offset) (+ offset (length bytes))))
                            (protocol-fail "Invalid printer suffix observation"))
                          (let ((bytes (coerce bytes 'octet-vector)))
                            (session-observe-io session :control :data
                                                (list :screen-print nonce :offset offset :bytes bytes)
                                                (session-cleaning-p session))
                            (print-unwrap bytes begin end)))
                     (:unavailable (values nil "screen print failed: the printer sink is unavailable"))
                     (t (protocol-fail "Printer read failed: ~A" (getf ack :reason))))))))))))

(defun print-cell-attributes (text pending)
  (cond ((null pending) (if (string= text " ") :unknown '()))
        ((or (null (rest pending))
             (notevery (lambda (token) (assoc token *print-attribute-codes* :test #'string=)) (rest pending)))
         :unknown)
        (t (attribute-set (loop for token in (rest pending)
                                collect (cdr (assoc token *print-attribute-codes* :test #'string=)))))))

(defun print-line-cells (content attributed &optional protection interior-spaces)
  (let ((cells (make-array 0 :adjustable t :fill-pointer 0)) (pending nil) (shifted nil) (index 0)
        (size (length content)))
    (labels ((fail () (return-from print-line-cells (values nil nil t)))
             (unknown (from) (return-from print-line-cells (values cells (max 1 from) nil))))
      (loop while (< index size)
            do (let ((octet (aref content index)))
                 (cond ((and attributed (= octet 27))
                        (let ((stop (position (char-code #\m) content :start index)))
                          (unless (and stop (> stop (1+ index)) (= 91 (aref content (1+ index))) (not pending)
                                       (every (lambda (byte) (or (<= 48 byte 59) (= byte 45)))
                                              (subseq content (+ index 2) stop)))
                            (fail))
                          (let ((tokens (readback-split (map 'string #'code-char (subseq content (+ index 2) stop)) #\;)))
                            (unless (and (string= "0" (first tokens)) (or (not protection) (null (rest tokens))))
                              (fail))
                            (setf pending tokens index (1+ stop)))))
                       ((and attributed (member octet '(14 15)))
                        (setf shifted (= octet 14) index (1+ index)))
                       ((or (< octet 32) (= octet 127)) (fail))
                       (shifted (unknown (1+ (length cells))))
                       ((> octet 126) (unknown (length cells)))
                       (t
                        (let ((text (string (code-char octet))))
                          (vector-push-extend
                           (cons text (cond ((and protection pending (/= octet 32)) '(:protected))
                                            ;; Never infer the style of a trimmed cell.
                                            ((and interior-spaces attributed (not pending) (= octet 32)) '())
                                            (attributed (print-cell-attributes text pending))
                                            (t :unknown)))
                           cells)
                          (setf pending nil index (1+ index)))))))
      (when pending (fail))
      (values cells nil nil))))

(defun print-line-content (line attributed)
  (cond ((not attributed) (and (not (find 13 line)) line))
        ((equalp line #(13)) #())
        ((and (>= (length line) 10) (= 27 (aref line 0)) (= 35 (aref line 1)) (<= 51 (aref line 2) 54)
              (equalp #(27 91 48 109) (subseq line 3 7)) (= 13 (aref line (1- (length line)))))
         (let* ((body (subseq line 7 (1- (length line))))
                (body (if (and (plusp (length body)) (= 15 (aref body (1- (length body)))))
                          (subseq body 0 (1- (length body)))
                          body)))
           (when (and (>= (length body) 4) (equalp #(27 91 48 109) (subseq body (- (length body) 4))))
             (subseq body 0 (- (length body) 4)))))))

(defun parse-print-dump (octets rows format &key protection interior-spaces)
  (let ((attributed (eq format :attributed)) (lines '()) (start 0))
    (when (and interior-spaces
               (or protection (not attributed)
                   (find-if (lambda (b) (not (or (<= 32 b 126) (member b '(10 13 27))))) octets)))
      (return-from parse-print-dump (values nil "screen print failed: space controls need an attributed ASCII page")))
    (when (and protection
               (or (not attributed)
                   (find-if (lambda (b) (not (or (<= 32 b 126) (member b '(10 13 27))))) octets)))
      (return-from parse-print-dump (values nil "screen print failed: protection needs an attributed ASCII page")))
    (unless (and (plusp (length octets)) (= 10 (aref octets (1- (length octets)))))
      (return-from parse-print-dump (values nil "screen print failed: the dump does not end with a line feed")))
    (loop for end = (position 10 octets :start start)
          while end
          do (push (subseq octets start end) lines)
             (setf start (1+ end)))
    (setf lines (nreverse lines))
    (unless (= rows (length lines))
      (return-from parse-print-dump
        (values nil (format nil "screen print failed: the dump has ~D lines, not the ~D rows of the page (print extent)"
                            (length lines) rows))))
    (values (coerce (loop for line in lines
                          for row from 1
                          collect (let ((content (print-line-content line attributed)))
                                    (unless (and content (or (not (or protection interior-spaces)) (equalp line #(13))
                                                              (= 53 (aref line 2))))
                                      (return-from parse-print-dump
                                        (values nil (format nil "screen print failed: row ~D of the dump is malformed" row))))
                                    (multiple-value-bind (cells unknown-from malformed)
                                        (print-line-cells content attributed protection interior-spaces)
                                      (when malformed
                                        (return-from parse-print-dump
                                          (values nil (format nil "screen print failed: row ~D of the dump is malformed" row))))
                                      (list (coerce cells 'simple-vector) unknown-from))))
                    'simple-vector)
            nil)))

(defun print-dump-format (octets)
  (if (search #(27 35) octets) :attributed :text))

(defun print-cell (lines row col)
  (destructuring-bind (cells unknown-from) (svref lines (1- row))
    (cond ((and unknown-from (>= col unknown-from)) nil)
          ((<= col (length cells)) (svref cells (1- col)))
          (t (cons " " :unknown)))))

(defun print-observe-clause (lines clause)
  (destructuring-bind (kind row &rest arguments) clause
    (unless (<= 1 row (length lines))
      (return-from print-observe-clause (values nil (format nil "screen print has no row ~D" row))))
    (ecase kind
      (:row (destructuring-bind (cells unknown-from) (svref lines (1- row))
              (if unknown-from
                  (values nil (format nil "screen print cannot read row ~D from column ~D: a character outside printable ASCII is in or next to those cells"
                                      row unknown-from))
                  (list :row row (string-right-trim " " (format nil "~{~A~}" (map 'list #'car cells)))))))
      (:cell (let* ((col (first arguments)) (cell (print-cell lines row col)))
               (cond ((null cell)
                      (values nil (format nil "screen print cannot read row ~D from column ~D: a character outside printable ASCII is in or next to those cells"
                                          row (second (svref lines (1- row))))))
                     ((not (clause-attributes-tail-p clause)) (list :cell row col (car cell)))
                     ((eq :unknown (cdr cell))
                      (values nil (format nil "screen print cannot show the attributes of ~:[the cell~;the blank cell~] at row ~D, column ~D"
                                          (string= " " (car cell)) row col)
                              (and (string= " " (car cell)) :blank-attributes)))
                     (t (list :cell row col (car cell) :attrs (cdr cell)))))))))

(defun print-grid-clauses (lines clauses &optional session)
  ;; A blank may have no SGR information even on an attributed print.
  ;; Keep testing independent cells in the same dump. An incomplete
  ;; reading can only disprove a conjunction, never confirm it.
  (let ((observed nil) (checked nil) (missing nil))
    (dolist (clause clauses)
      (if (eq :cursor (first clause))
          (multiple-value-bind (row col) (session-cpr session)
            (unless row (return-from print-grid-clauses (values nil "no CPR reply")))
            (push (list :cursor row col) observed)
            (push clause checked))
          (multiple-value-bind (reading note kind) (print-observe-clause lines clause)
            (cond (reading (push reading observed) (push clause checked))
                  ((and (eq kind :blank-attributes)
                        (or (not (assoc :cursor clauses)) (not (string= " " (fourth clause)))))
                   (unless missing (setf missing note))
                   ;; The text is visible even if the flags are not.
                   (unless (string= " " (fourth clause))
                     (push (list :cell (second clause) (third clause) " ") observed)
                     (push (subseq clause 0 4) checked)))
                  (t (return-from print-grid-clauses (values nil note)))))))
    (cond ((not missing) (values (nreverse observed) nil))
          ((equal observed checked) (values nil missing))
          (t (values (nreverse observed) missing (nreverse checked))))))

(defun print-grid (session clauses calibration rows)
  (multiple-value-bind (dump problem) (session-print-screen session)
    (when problem (return-from print-grid (values nil problem)))
    (multiple-value-bind (lines parse-problem)
        (parse-print-dump dump rows (getf calibration :format)
                          :protection (eq session *xterm-protection-session*))
      (when parse-problem (return-from print-grid (values nil parse-problem)))
      (print-grid-clauses lines clauses session))))

(defun print-calibration-draw (session geometry)
  (destructuring-bind (rows cols) geometry
    (session-send session '(:csi "0" #\m) '(:csi "2" #\J) '(:csi "1;1" #\H))
    (loop for (text sgr) in *print-calibration-cells*
          do (apply #'session-send session
                    (append (and sgr (list (list :csi sgr #\m))) (list (list :text text))
                            (and sgr (list '(:csi "0" #\m))))))
    (session-send session '(:csi "1;20" #\H) '(:text "J")
                  (list :csi (format nil "~D;~D" rows (1- cols)) #\H) '(:text "YZ") '(:csi "1;1" #\H))))

(defun print-calibration-expected (geometry attributed)
  (destructuring-bind (rows cols) geometry
    (flet ((cell (text attributes) (cons text (if attributed attributes :unknown)))
           (blank () (cons " " :unknown)))
      (coerce (loop for row from 1 to rows
                    collect (list (coerce (cond ((= row 1)
                                                 (append (loop for (text sgr) in *print-calibration-cells*
                                                               collect (cell text (attribute-set
                                                                                   (loop for token in (and sgr (readback-split sgr #\;))
                                                                                         collect (cdr (assoc token *print-attribute-codes* :test #'string=))))))
                                                         (loop repeat 10 collect (blank))
                                                         (list (cell "J" '()))))
                                                ((= row rows)
                                                 (append (loop repeat (- cols 2) collect (blank))
                                                         (list (cell "Y" '()) (cell "Z" '()))))
                                                (t '()))
                                          'simple-vector)
                                  nil))
              'simple-vector))))

(defun print-lines-equal-p (left right)
  (and (= (length left) (length right))
       (every (lambda (a b) (and (equal (second a) (second b))
                                 (equal (coerce (first a) 'list) (coerce (first b) 'list))))
              left right)))

(defun print-calibration-difference (left right)
  (let ((differences '()))
    (loop for row from 1 to (min (length left) (length right))
          for a = (svref left (1- row)) for b = (svref right (1- row))
          do (unless (equal (second a) (second b)) (push (list row :unknown) differences))
             (loop for col from 1 to (max (length (first a)) (length (first b)))
                   unless (equal (print-cell left row col) (print-cell right row col))
                     do (push (list row col) differences)))
    (nreverse differences)))

(defun calibrate-print (session probe)
  (let ((geometry (getf probe :geometry))
        (mark (session-printer-action session :printer-mark nil)))
    (unless (eq :ok (getf mark :status))
      (return-from calibrate-print nil))
    (unless (and (consp geometry) (= 2 (length geometry)) (every #'integerp geometry)
                 (>= (first geometry) 2) (>= (second geometry) 21))
      (return-from calibrate-print '(:uncalibrated :reason "the probe found no usable geometry")))
    (flet ((dump ()
             (multiple-value-bind (dump problem) (session-print-screen session)
               (if problem
                   (return-from calibrate-print (finish-calibration session (list :uncalibrated :reason problem)))
                   dump))))
      (print-calibration-draw session geometry)
      (let* ((first-dump (dump))
             (dump-format (print-dump-format first-dump))
             (attributed (eq dump-format :attributed))
             (first-lines (parse-print-dump first-dump (first geometry) dump-format)))
        (unless (and first-lines (print-lines-equal-p first-lines (print-calibration-expected geometry attributed)))
          (return-from calibrate-print
            (finish-calibration session '(:uncalibrated :reason "the calibration print did not reproduce the drawn cells"))))
        (session-send session '(:csi "1;3" #\H) '(:csi "1" #\m) '(:text "K") '(:csi "0" #\m) '(:csi "1;1" #\H))
        (let* ((second-dump (dump))
               (second-lines (and (eq dump-format (print-dump-format second-dump))
                                  (parse-print-dump second-dump (first geometry) dump-format))))
          (finish-calibration
           session
           (if (and second-lines
                    (equal '((1 3)) (print-calibration-difference first-lines second-lines))
                    (equal (print-cell second-lines 1 3) (cons "K" (if attributed '(:bold) :unknown))))
               (list :calibrated :format dump-format :attributes (and attributed (mapcar #'cdr *print-attribute-codes*))
                     :rows (first geometry) :dumps (list (sha256-octets first-dump) (sha256-octets second-dump)))
               '(:uncalibrated :reason "the negative control print did not change exactly the changed cell"))))))))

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

(defun control-strings-allowed-p (probe)
  (let ((level (getf probe :level)))
    (or (and level (>= level 2))
        (getf probe :xtversion))))

(defun answered-state (value)
  (if value :answered :unanswered))

(defgeneric calibrate-pane (transport session probe))

(defmethod calibrate-pane (transport session probe)
  (declare (ignore transport session probe))
  nil)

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
         (screen-print (calibrate-print session probe))
         (pane (calibrate-pane (session-transport session) session probe)))
    (append routes (and screen-print (list :print screen-print)) (and pane (list :pane pane)))))

(defstruct glyph-ready
  id path cell-size foreground background blank tofu park fiducial references lookup oracles epoch blink)

(defvar *glyph-environment* nil)
(defvar *glyph-context* nil)
(defvar *glyph-calibration* nil)
(defvar *glyph-calibration-note* nil)

(defun glyph-calibration () *glyph-calibration*)

(defun glyph-window-report-p (session cell-size)
  (let ((reply (query-first-match session '(:csi "16" #\t) '(:csi :params (6 :int :int) :final #\t))))
    (or (null reply) (equal (rest (control-params reply)) (reverse cell-size)))))

(defun glyph-vt100-p (&optional (environment *glyph-environment*))
  (eq :dec-vt100 (getf environment :reference-encoding)))

(defun glyph-text-encoding ()
  (if (glyph-vt100-p) :dec-vt100 :utf-8))

(defparameter *glyph-vt100-calibration-cursor* '(12 41))

(defun glyph-capture-environment (environment semantic-config)
  (when (and (eq :m4-glyph (getf environment :render-profile)) semantic-config
             (eq :m4-glyph (getf semantic-config :render-profile))
             (environment-p environment)
             (equal (getf environment :semantic-config-sha256) (semantic-config-fingerprint semantic-config)))
    (append environment (list :foreground (getf semantic-config :foreground) :background (getf semantic-config :background)
                              :glyph-profile-sha256 (getf semantic-config :glyph-profile-sha256)))))

(defun glyph-subject-oracles (subject environment agrees)
  (let ((box (getf environment :box-drawing)))
    (cond ((or (equal subject "terminal-simulator-vt100") (eq :vt100 (getf environment :terminal))
               (glyph-vt100-p environment))
           (when (and (equal subject "terminal-simulator-vt100") (eq :vt100 (getf environment :terminal))
                      (glyph-vt100-p environment))
             (glyph-admission-oracles :dec-vt100 agrees (getf environment :color-class) box)))
          ((or (glyph-scoring-subject-p subject) (member subject '("st" "urxvt") :test #'equal))
           (glyph-admission-oracles (getf environment :reference-encoding) agrees (getf environment :color-class) box
                                    :require-raster-p t))
          ((and (eq box :builtin)
                (member subject '("kitty" "ghostty" "alacritty" "foot" "wezterm" "wezterm-kitty-keyboard")
                        :test #'equal))
           (glyph-admission-oracles (getf environment :reference-encoding) nil (getf environment :color-class) box)))))

(defun glyph-capture-geometry-p (session geometry environment)
  (destructuring-bind (&key render-profile cell-size crop buffer-scale &allow-other-keys) environment
    (and (eq render-profile :m4-glyph)
         (equal geometry (getf environment :geometry))
         (not (transport-grid (session-transport session)))
         (control-capability-p (session-controller session) :screenshot)
         (session-capture session)
         (positive-integer-list-p geometry 2) (every (lambda (n) (>= n 4)) geometry)
         (positive-integer-list-p cell-size 2) (proper-list-p crop) (= 4 (length crop))
         (equal (cddr crop) (mapcar #'* cell-size (reverse geometry)))
         (or (null buffer-scale) (eql buffer-scale 1)))))

(defun glyph-ready-environment-p (session geometry environment)
  (and (or (eq (getf environment :reference-encoding) :utf-8)
           (and (glyph-vt100-p environment) (eq :vt100 (getf environment :terminal))))
       (glyph-capture-geometry-p session geometry environment)))

(define-condition glyph-evidence-error (ttest-error) ())

(defun glyph-read-frame (path expected-hash name)
  (handler-case
      (let ((image (load-pixel-image path)))
        (unless (equal (pixels-fingerprint image) expected-hash)
          (error "screenshot hash disagrees"))
        image)
    (error (condition)
      (error 'glyph-evidence-error :message (format nil "~A: ~A" name condition)))))

(defun glyph-capture-frame (session test-id name)
  (multiple-value-bind (items note) (take-snapshot session test-id :name name :settle :stable)
    (let* ((item (first items)) (file (capture-run-file (session-capture session)))
           (relative (getf item :path)) (metadata (getf item :capture)))
      (unless (and (not note) (e2e-safe-relative-path-p relative)
                   (equal (getf metadata :crop) (getf *glyph-environment* :crop))
                   (eql (getf metadata :geometry-epoch) (session-geometry-epoch session)))
        (error "~A: ~A" name (or note "capture crop or epoch disagrees")))
      (values (glyph-scaled-capture-mutation
               (glyph-read-frame (evidence-absolute-path file relative) (getf item :pixels-sha256) name) name)
              (getf metadata :geometry-epoch) item))))

(defun glyph-capture-blink-frame (session test-id stem cell phase)
  (let* ((calibration *glyph-calibration*) (size (glyph-ready-cell-size calibration))
         (serial 0) (frames nil))
    (flet ((frame ()
             (multiple-value-bind (image epoch item)
                 (glyph-capture-frame session test-id (format nil "~A-~D" stem (incf serial)))
               (push (list image epoch item) frames)
               image)))
      (multiple-value-bind (dark lit)
          (glyph-blink-frames #'frame cell size (glyph-ready-foreground calibration) (glyph-ready-background calibration)
                              :dark-count 1)
        (unless (= 1 (length (remove-duplicates (mapcar #'second frames))))
          (error "~A: geometry epoch changed between blink phases" stem))
        (destructuring-bind (image epoch item) (find (if (eq phase :dark) dark lit) frames :key #'first)
          (values image epoch item (mapcar #'third (reverse frames))))))))

(defun glyph-park (session cell)
  (session-send session (glyph-cup-form cell))
  (multiple-value-list (session-cpr session)))

(defun glyph-draw-write (session write)
  (let ((bytes (glyph-control-bytes write (glyph-text-encoding))))
    (session-send session (cons :bytes (coerce (subseq bytes 0 (- (length bytes) 4)) 'list)))
    (multiple-value-list (session-cpr session))))

(defun glyph-neutralize (session bytes)
  (session-send session (cons :bytes (coerce bytes 'list)))
  (multiple-value-list (session-cpr session)))

(defun glyph-draw-fiducial (session cell)
  (session-send session (glyph-cup-form cell) '(:csi "7" #\m) '(:text " ") '(:csi "0" #\m))
  (multiple-value-list (session-cpr session)))

(defun glyph-clear (session)
  (unless (glyph-vt100-p) (session-send session '(:csi "?25" #\l)))
  (session-send session '(:csi "0" #\m) '(:c0 :si) '(:esc "(B") '(:esc ")B") '(:csi "2" #\J)))

(defun glyph-blink-frames (frame cell cell-size foreground background &key (dark-count 2) (seconds 15))
  (let ((deadline (deadline-after seconds)) (darks nil) (lit nil) (count 0))
    (loop until (and lit (>= (length darks) dark-count))
          do (unless (and (plusp (seconds-until deadline)) (<= (incf count) 48))
               (error "cursor blink phases were not both observed at ~S" cell))
             (let ((image (funcall frame)))
               (cond ((glyph-window-blank-p image (glyph-cell-window cell) cell-size background) (push image darks))
                     ((glyph-lit-cell-p image cell cell-size foreground background t)
                      (when (and lit (not (pixel-images-equal-p lit image)))
                        (error "frames differ between lit cursor phases"))
                      (setf lit image))
                     (t (error "cursor cell ~S shows neither blink phase" cell)))))
    (unless (every (lambda (image) (pixel-images-equal-p image (first darks))) darks)
      (error "frames differ between dark cursor phases"))
    (unless (glyph-blink-pair-p (first darks) lit cell cell-size foreground background)
      (error "blink phases differ outside the cursor cell ~S" cell))
    (values (first darks) lit)))

(defun glyph-fiducial-addresses (geometry)
  (destructuring-bind (rows cols) geometry
    (remove-duplicates
     (append (loop for col in (remove-if (lambda (n) (> n cols)) (list 1 2 4 7 11 cols))
                   append (list (list 1 col) (list rows col)))
             (loop for row in (remove-if (lambda (n) (> n rows)) '(2 4 7 11))
                   append (list (list row 1) (list row cols)))) :test #'equal)))

(defun glyph-rgba-color (hex)
  (append (loop for i from 0 below 6 by 2 collect (parse-integer hex :start i :end (+ i 2) :radix 16)) '(255)))

(defun glyph-reviewed-lookup (environment)
  (let* ((root (merge-pathnames "glyph-atlas/" (getf *glyph-context* :goldens-directory)))
         (fonts (glyph-atlas-fonts (uiop:ensure-directory-pathname (uiop:getenv "TTEST_E2E_FONT_DIR"))))
         (profile (glyph-atlas-profile fonts))
         (fingerprint (canonical-fingerprint profile))
         (directory (merge-pathnames (format nil "~A/" fingerprint) root))
         (manifest (first (read-data-file (merge-pathnames "atlas.lisp" directory)))))
    (unless (and (equal fonts (getf environment :font-files)) (equal (getf manifest :profile) profile) (equal (getf manifest :fingerprint) fingerprint)
                 (loop for key in '(:cell-size :font-size :dpi :foreground :background :freetype-version
                                    :antialias :hintstyle)
                       always (equal (getf environment key) (getf profile key))))
      (error "atlas profile disagrees with the capture environment"))
    (glyph-atlas-check-review directory)
    (glyph-atlas-lookup directory (getf manifest :entries))))

(defun glyph-vt100-chart-lookup (environment)
  (multiple-value-bind (lookup fingerprint)
      (vt100-chart-lookup (merge-pathnames "vt100-chart/" (getf *glyph-context* :goldens-directory)))
    (unless (equal (getf environment :glyph-profile-sha256)
                   (vt100-glyph-profile-sha256 fingerprint
                                               (media-sha256 (merge-pathnames "nix/terminal-simulator-flat.shader" (system-root)))))
      (error "VT100 chart profile disagrees with the capture environment"))
    lookup))

(defun glyph-calibration-frames (session test-id geometry cell-size fg bg epoch prepare record)
  (let ((serial 0) (vt100 (glyph-vt100-p)))
    (unless (or vt100 (glyph-window-report-p session cell-size)) (error "cell-size report disagrees"))
    (labels ((frame (name)
               (multiple-value-bind (image observed-epoch)
                   (glyph-capture-frame session test-id (format nil "glyph-cal-~D-~A" (incf serial) name))
                 (unless (and (eql epoch observed-epoch) (glyph-grid-image-p image geometry cell-size))
                   (error "~A: geometry changed" name))
                 image))
             (stable (name &optional (cursor *glyph-vt100-calibration-cursor*))
               (if vt100
                   (progn
                     (unless (equal cursor (glyph-park session cursor)) (error "~A: cursor CPR disagrees" name))
                     (glyph-blink-frames (lambda () (frame name)) cursor cell-size fg bg))
                   (let ((first (frame name)))
                     (unless (pixel-images-equal-p first (frame name)) (error "~A: frames differ" name))
                     first)))
             (crop (image cell) (cell-window-pixels image (glyph-cell-window cell) cell-size))
             (sample (text cell)
               (let ((write (glyph-make-write (first cell) (second cell) text geometry)))
                 (unless (equal (glyph-draw-write session write) (glyph-write-cpr write))
                   (error "~S has no width proof" text)))))
      (session-send session '(:csi "?6" #\l) '(:csi "" #\r) '(:csi "?7" #\l))
      (glyph-clear session)
      (let ((blank (stable "blank")) tofu park-picture marker-picture letters)
        (multiple-value-bind (park marker samples) (funcall prepare blank)
          (unless (background-only-p blank bg) (error "blank screen contains ink"))
          (unless park (error "no room for clean controls"))
          (apply #'session-send session
                 (loop for row from 1 to (first geometry) append
                       (loop for col from 1 to (second geometry) when (evenp (+ row col))
                             append (list (glyph-cup-form (list row col)) '(:csi "7" #\m) '(:text " ")))))
          (unless (glyph-ruler-p (stable "ruler") geometry cell-size fg bg :interleave vt100) (error "ruler disagrees"))
          (glyph-clear session)
          (let* ((cells (glyph-fiducial-addresses geometry))
                 (cprs (loop for cell in cells collect
                             (prog1 (glyph-park session cell)
                               (session-send session '(:csi "7" #\m) '(:text " ") '(:csi "0" #\m))))))
            (unless (glyph-addressed-fiducials-p (stable "origin") geometry cell-size cells cprs fg bg :interleave vt100)
              (error "addressed grid origin disagrees")))
          (glyph-clear session)
          (let ((texts (cond (samples samples)
                             (vt100 (list "q" "─" "#" "£"))
                             (t (list "q" "─" "#" "£" (string (code-char #x378)) (string (code-char #xf0000)))))))
            (loop for text in texts for col from 1 do
              (sample text (list 1 col)) (sample text (list 3 (+ col 1))))
            (let* ((frame (stable "invariance"))
                   (pictures (loop for col from 1 to (length texts) collect (crop frame (list 1 col)))))
              (unless (loop for picture in pictures for col from 2
                            always (pixel-images-equal-p picture (crop frame (list 3 col))))
                (error "row or column changes glyph ink"))
              (setf tofu (if (or vt100 samples) :none (nthcdr 4 pictures)))
              (when samples (setf letters (mapcar #'cons texts pictures)))
              (unless (if samples
                          (and (glyph-ink-p pictures bg tofu) (glyph-distinguishable-p pictures))
                          (and (glyph-ink-p (subseq pictures 0 4) bg tofu)
                               (glyph-distinguishable-p (subseq pictures 0 2))
                               (glyph-distinguishable-p (subseq pictures 2 4))))
                (error "calibration glyphs are blank, tofu or indistinguishable"))))
          (glyph-clear session)
          (if vt100
              (setf park-picture (crop (nth-value 1 (stable "park" park)) park))
              (progn
                (unless (equal park (glyph-park session park)) (error "parking CPR disagrees"))
                (session-send session '(:csi "?25" #\h))
                (setf park-picture (crop (stable "park") park))
                (session-send session '(:csi "?25" #\l))))
          (unless (equal (list (first marker) (1+ (second marker))) (glyph-draw-fiducial session marker))
            (error "fiducial CPR disagrees"))
          (setf marker-picture (crop (stable "marker") marker))
          (when (some (lambda (image) (background-only-p image bg)) (list park-picture marker-picture))
            (error "park or fiducial is blank"))
          (let ((recorded (funcall record #'stable blank tofu)))
            (glyph-clear session)
            (glyph-park session '(1 1))
            (unless (pixel-images-equal-p blank (stable "restored")) (error "calibration could not restore blank screen"))
            (values blank tofu park-picture marker-picture recorded letters)))))))

(defun glyph-write-references (session data)
  (let* ((file (capture-run-file (session-capture session)))
         (relative (format nil "glyph-references/~A.lisp" (file-name-safe (pathname-name file))))
         (path (evidence-absolute-path file relative)))
    (write-data-forms (list data) path :if-exists :error)
    (values (media-sha256 path) relative)))

(defun calibrate-glyph (session test-id geometry clauses)
  (let* ((environment *glyph-environment*) (cell-size (getf environment :cell-size))
         (epoch (session-geometry-epoch session)) (vt100 (glyph-vt100-p environment)))
    (unless (glyph-ready-environment-p session geometry environment)
      (return-from calibrate-glyph (values nil "glyph calibration failed: no integral UTF-8 glyph capture profile")))
    (handler-case
        (let ((fg (glyph-rgba-color (getf environment :foreground)))
              (bg (glyph-rgba-color (getf environment :background)))
              (references (make-hash-table :test #'equal))
              plan lookup agrees)
          (unwind-protect
               (multiple-value-bind (blank tofu park-picture marker-picture)
                   (glyph-calibration-frames
                    session test-id geometry cell-size fg bg epoch
                    (lambda (blank)
                      (setf plan (plan-glyph clauses geometry cell-size blank bg)
                            lookup (case (getf environment :box-drawing)
                                     (:font (glyph-reviewed-lookup environment))
                                     (:rom (glyph-vt100-chart-lookup environment)))
                            agrees (not (null lookup)))
                      (when plan (values (glyph-plan-park plan) (glyph-plan-fiducial plan))))
                    (lambda (stable blank tofu)
                      (dolist (block (glyph-plan-blocks plan))
                        (let ((refs nil))
                          (loop for (window . candidate) in (glyph-block-controls block) do
                            (glyph-clear session)
                            (let ((cprs (mapcar (lambda (write) (glyph-draw-write session write))
                                                (glyph-candidate-writes candidate))))
                              (multiple-value-bind (ref gate)
                                  (record-glyph-reference (funcall stable "reference" (glyph-plan-park plan))
                                                          blank window candidate cprs cell-size bg tofu)
                                (unless ref (error "reference ~S: ~A" (glyph-candidate-label candidate) gate))
                                (push ref refs)
                                (setf (gethash (glyph-reference-key window candidate) references) ref)
                                (when agrees
                                  (let ((raster (glyph-atlas-window window candidate cell-size lookup fg bg)))
                                    (unless (and raster (pixel-images-equal-p raster (glyph-reference-window ref)))
                                      (setf agrees nil)))))))
                          (unless (glyph-reference-set-distinct-p refs)
                            (error "clean reference candidates are indistinguishable"))))))
                 (let ((oracles (glyph-subject-oracles (getf *glyph-context* :subject) environment agrees)))
                   (unless oracles (error "no admitted oracle for the subject and its measured render profile"))
                   (multiple-value-bind (id relative)
                       (glyph-write-references
                        session (append
                                 (list :geometry geometry :cell-size cell-size :epoch epoch :oracles oracles
                                       :blank (pixels-fingerprint blank) :park (pixels-fingerprint park-picture)
                                       :fiducial (pixels-fingerprint marker-picture)
                                       :tofu (if (eq tofu :none) :none (mapcar #'pixels-fingerprint tofu))
                                       :references (sort (loop for key being the hash-keys of references using (hash-value ref)
                                                               collect (list key (glyph-reference-evidence ref)))
                                                         #'string< :key #'prin1-to-string))
                                 (when vt100
                                   (list :blink (list :calibration-cursor *glyph-vt100-calibration-cursor*
                                                      :encoding :dec-vt100)))))
                     (make-glyph-ready :id id :path relative :cell-size cell-size :foreground fg :background bg
                                       :blank blank :tofu tofu :park park-picture :fiducial marker-picture
                                       :references references :lookup lookup :epoch epoch :oracles oracles
                                       :blink vt100))))
            (apply #'session-send session (append *reset-forms* (unless vt100 '((:csi "?25" #\h)))))))
      (glyph-evidence-error (condition) (error condition))
      (error (condition) (values nil (format nil "glyph calibration failed: ~A" condition))))))

(defstruct (glyph-scaled-ready (:include glyph-ready)) clause witness timeline plan margin ascii-references)

(defvar *glyph-scaled-calibration* nil)
(defvar *glyph-scaled-absence* nil)
(defvar *glyph-scaled-case-state* nil)
(defvar *delivery-mutation* nil)

(defun glyph-scaled-calibration () *glyph-scaled-calibration*)

(defparameter *glyph-scaled-shifted-frames*
  '((:shifted-crop "glyph-s0" "glyph-k1" "glyph-s1" "glyph-s2") (:shifted-crop-s2 "glyph-s2")))

(defun glyph-scaled-shift-frame (image background)
  (let* ((width (pixel-image-width image)) (rgba (pixel-image-rgba image))
         (shifted (make-array (length rgba) :element-type '(unsigned-byte 8)))
         (pixel (coerce background 'vector)))
    (dotimes (row (pixel-image-height image))
      (let ((start (* 4 width row)))
        (replace shifted rgba :start1 start :start2 (+ start 4) :end2 (+ start (* 4 width)))
        (replace shifted pixel :start1 (+ start (* 4 (1- width))))))
    (make-pixel-image :width width :height (pixel-image-height image) :rgba shifted)))

(defun glyph-scaled-capture-mutation (image name)
  (if (and *glyph-scaled-case-state*
           (member name (rest (assoc *delivery-mutation* *glyph-scaled-shifted-frames*)) :test #'string=))
      (glyph-scaled-shift-frame image (glyph-rgba-color (getf *glyph-environment* :background)))
      image))

(defun glyph-scaled-fixture-mark (record)
  (if *delivery-mutation*
      (append record (list :fixture t :mutation *delivery-mutation*))
      record))

(defun glyph-scaled-reviewed-directory (environment fonts profile)
  (let* ((root (merge-pathnames "glyph-atlas/" (getf *glyph-context* :goldens-directory)))
         (directory (glyph-atlas-directory root profile))
         (manifest (first (read-data-file (merge-pathnames "atlas.lisp" directory)))))
    (unless (and (equal fonts (getf environment :font-files)) (equal (getf manifest :profile) profile)
                 (equal (getf manifest :fingerprint) (canonical-fingerprint profile))
                 (loop for key in '(:cell-size :font-size :dpi :foreground :background :freetype-version
                                    :antialias :hintstyle)
                       always (equal (getf environment key) (getf profile key))))
      (error "scaled atlas profile disagrees with the capture environment"))
    (glyph-atlas-check-review directory)
    (values directory (getf manifest :fingerprint))))

(defun glyph-scaled-reviewed-lookup (environment single)
  (let ((fonts (glyph-atlas-fonts (uiop:ensure-directory-pathname (uiop:getenv "TTEST_E2E_FONT_DIR")))))
    (multiple-value-bind (directory fingerprint)
        (glyph-scaled-reviewed-directory environment fonts (glyph-scaled-atlas-profile fonts))
      (multiple-value-bind (single-directory single-fingerprint)
          (glyph-scaled-reviewed-directory environment fonts (glyph-scaled-single-atlas-profile fonts))
        (values (glyph-scaled-atlas-lookup single directory single-directory) fingerprint single-fingerprint)))))

(defun glyph-scaled-subject-problem (subject environment)
  (cond ((not (glyph-scaled-subject-p subject)) ":glyph-scaled needs a calibrated xterm profile")
        ((glyph-scaled-eight-bit-p subject)
         (unless (and (eq :two-level (getf environment :color-class)) (eq :builtin (getf environment :box-drawing))
                      (eq :8-bit (getf environment :reference-encoding)))
           ":glyph-scaled needs the two-level eight-bit xterm profile"))
        ((not (and (eq :two-level (getf environment :color-class)) (eq :font (getf environment :box-drawing))
                   (eq :utf-8 (getf environment :reference-encoding))))
         ":glyph-scaled needs a two-level subject with raster admission")))

(defun glyph-scaled-gate-record (gate reason)
  (list :route :glyph-scaled :executed nil :report-class :gate-failed :decision :unobservable :gate gate
        :note reason))

(defun glyph-scaled-reference-disagreements (raster band cells cell-size)
  (unless (and raster (pixel-images-equal-p raster band))
    (or (loop for (cluster physical picture) in cells
              for expected = (and raster (cell-window-pixels raster (glyph-cell-window (list 1 physical)) cell-size))
              unless (and expected (pixel-images-equal-p expected picture)) collect cluster)
        (error "scaled glyph reference differs from the raster outside its glyph cells"))))

(defun glyph-scaled-reference-band (stable session row mode spans geometry cell-size background tofu lookup foreground)
  (glyph-clear session)
  (apply #'session-send session (glyph-scaled-row-forms row mode spans))
  (unless (equal (multiple-value-list (session-cpr session)) (glyph-scaled-row-cpr row mode spans))
    (error "reference ~S ~S has no width proof" mode spans))
  (let* ((frame (funcall stable "reference"))
         (columns (second geometry))
         (band (cell-window-pixels frame (glyph-scaled-band row columns) cell-size))
         (cells (loop for (column . cluster) in (glyph-scaled-cells spans)
                      for physical = (if (eq mode :spaced) (1- (* 2 column)) column)
                      collect (list cluster physical
                                    (cell-window-pixels frame (glyph-cell-window (list row physical)) cell-size))))
         (raster (glyph-scaled-render-window (glyph-scaled-band row columns)
                                             (list (list row mode (glyph-scaled-cells spans)))
                                             cell-size lookup foreground background)))
    (unless (and (or (= row 1) (glyph-window-blank-p frame (list :cells 1 1 (1- row) columns) cell-size background))
                 (or (= row (first geometry))
                     (glyph-window-blank-p frame (list :cells (1+ row) 1 (first geometry) columns) cell-size background)))
      (error "reference ~S ~S drew outside its row" mode spans))
    (unless (glyph-ink-p (mapcar #'third cells) background tofu)
      (error "reference ~S ~S is blank or tofu" mode spans))
    (values band
            (glyph-scaled-reference-disagreements raster band cells cell-size)
            (two-level-p band foreground background))))

(defun calibrate-glyph-scaled (session case geometry)
  (let* ((environment *glyph-environment*) (cell-size (getf environment :cell-size))
         (epoch (session-geometry-epoch session)) (subject (getf *glyph-context* :subject))
         clause witness timeline)
    (flet ((absent (control &rest arguments)
             (return-from calibrate-glyph-scaled (values nil (glyph-scaled-absent (apply #'format nil control arguments))))))
      (handler-case
          (multiple-value-setq (clause witness) (glyph-scaled-case-parts case))
        (error (condition) (absent "invalid scaled glyph test: ~A" condition)))
      (handler-case (setf timeline (glyph-scaled-check-payload clause witness geometry (glyph-scaled-case-items case)))
        (error (condition) (absent "invalid scaled glyph test: ~A" condition)))
      (when environment
        (let ((problem (glyph-scaled-subject-problem subject environment)))
          (when problem (absent "~A" problem))))
      (if (glyph-scaled-eight-bit-p subject)
          (unless (glyph-capture-geometry-p session geometry environment)
            (absent ":glyph-scaled needs an integral eight-bit m4-glyph capture profile"))
          (unless (glyph-ready-environment-p session geometry environment)
            (absent ":glyph-scaled needs an integral UTF-8 m4-glyph capture profile")))
      (let ((fg (glyph-rgba-color (getf environment :foreground)))
            (bg (glyph-rgba-color (getf environment :background)))
            single lookup scaled-id single-id)
        (handler-case
            (progn (setf single (glyph-reviewed-lookup environment))
                   (multiple-value-setq (lookup scaled-id single-id) (glyph-scaled-reviewed-lookup environment single)))
          (glyph-evidence-error (condition) (error condition))
          (error (condition) (absent ":glyph-scaled needs the reviewed 1× and 2× atlases: ~A" condition)))
        (let* ((blank-plan (plan-glyph-scaled clause geometry cell-size
                                              (solid-pixel-image (* (second geometry) (first cell-size))
                                                                 (* (first geometry) (second cell-size)) bg)
                                              bg :witness witness))
               (missing (and blank-plan (glyph-scaled-missing-rasters blank-plan lookup))))
          (unless blank-plan (absent ":glyph-scaled has no 24×80 layout for this clause"))
          (when missing
            (absent ":glyph-scaled needs reviewed 1× and 2× rasters for every glyph; missing ~{~{~A ~(~A~)~}~^, ~}"
                    missing)))
        (multiple-value-bind (ok reason margins)
            (glyph-scaled-reachable-gate clause timeline geometry cell-size lookup fg bg :witness witness)
          (unless ok
            (return-from calibrate-glyph-scaled
              (values nil (glyph-scaled-gate-record :reachable-pictures
                                                    (format nil "pictures indistinguishable: ~(~A~)" reason)))))
          (handler-case
              (let ((references (make-hash-table :test #'equal)) (disagreeing nil) (two-level t) plan)
                (unwind-protect
                     (multiple-value-bind (blank tofu park-picture marker-picture recorded ascii)
                         (glyph-calibration-frames
                          session (ttest-case-id case) geometry cell-size fg bg epoch
                          (lambda (blank)
                            (setf plan (plan-glyph-scaled clause geometry cell-size blank bg :witness witness))
                            (when plan
                              (values (glyph-scaled-plan-park plan) (glyph-scaled-plan-fiducial plan)
                                      (when (glyph-scaled-eight-bit-p subject)
                                        (or (glyph-scaled-ascii-letters plan)
                                            (error "eight-bit calibration needs uppercase ASCII letters"))))))
                          (lambda (stable blank tofu)
                            (declare (ignore blank))
                            (let ((row (cdr (first (glyph-scaled-control-band (first (glyph-scaled-plan-controls plan)))))))
                              (dolist (key (glyph-scaled-reference-requests plan))
                                (destructuring-bind (mode spans) key
                                  (multiple-value-bind (band wrong level)
                                      (glyph-scaled-reference-band stable session row mode spans geometry cell-size
                                                                   bg tofu lookup fg)
                                    (setf (gethash key references) band
                                          disagreeing (union disagreeing wrong :test #'equal)
                                          two-level (and two-level level))))))))
                       (declare (ignore recorded))
                       (when (and (glyph-scaled-eight-bit-p subject)
                                  (not (glyph-scaled-ascii-references-p plan ascii lookup fg bg)))
                         (absent ":glyph-scaled needs every letter to match its single-width reference"))
                       (when disagreeing
                         (absent ":glyph-scaled needs 1× raster agreement for every glyph; disagree: ~{~A~^ ~}"
                                 disagreeing))
                       (unless two-level (absent ":glyph-scaled needs a two-level subject with raster admission"))
                       (multiple-value-bind (id relative)
                           (glyph-write-references
                            session (list* :geometry geometry :cell-size cell-size :epoch epoch :oracles '(:in-frame :raster)
                                          :route :glyph-scaled :scaled-atlas scaled-id :single-atlas single-id
                                          :blank (pixels-fingerprint blank) :park (pixels-fingerprint park-picture)
                                          :fiducial (pixels-fingerprint marker-picture)
                                          :tofu (if ascii :none (mapcar #'pixels-fingerprint tofu))
                                          :references (sort (loop for key being the hash-keys of references using (hash-value band)
                                                                  collect (list key (pixels-fingerprint band)))
                                                            #'string< :key #'prin1-to-string)
                                          (when ascii (list :ascii-samples (glyph-scaled-letter-hashes ascii)))))
                         (values (make-glyph-scaled-ready
                                  :id id :path relative :cell-size cell-size :foreground fg :background bg
                                  :blank blank :tofu tofu :park park-picture :fiducial marker-picture
                                  :references references :lookup lookup :epoch epoch :oracles '(:in-frame :raster)
                                  :clause clause :witness witness :timeline timeline :plan plan :margin margins
                                  :ascii-references ascii)
                                 nil)))
                  (apply #'session-send session (append *reset-forms* '((:csi "?25" #\h))))))
            (glyph-evidence-error (condition) (error condition))
            (error (condition) (absent "glyph calibration failed: ~A" condition))))))))
