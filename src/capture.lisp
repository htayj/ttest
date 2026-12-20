(in-package #:ttest)

(defparameter *capture-command-variable* "TTEST_CAPTURE_CMD")

(defparameter *capture-settle-variable* "TTEST_CAPTURE_SETTLE_MS")

(defparameter *default-capture-settle-ms* 200)

(defparameter *evidence-kinds* '(:gif :png :mp4 :svg :txt))

(defstruct capture
  run-file
  command
  (settle-ms *default-capture-settle-ms*))

(defun non-empty-environment-value (name)
  (let ((value (uiop:getenv name)))
    (and value (plusp (length value)) value)))

(defun environment-settle-ms ()
  (let* ((text (non-empty-environment-value *capture-settle-variable*))
         (value (and text (ignore-errors (parse-integer text)))))
    (if (and value (>= value 0)) value *default-capture-settle-ms*)))

(defun environment-capture (run-file)
  (make-capture :run-file run-file
                :command (non-empty-environment-value *capture-command-variable*)
                :settle-ms (environment-settle-ms)))

(defun provenance-capture-command (command root)
  (let ((prefix (and root (uiop:native-namestring root))))
    (if (and command prefix (uiop:string-prefix-p prefix command))
        (subseq command (length prefix))
        command)))

(defun file-name-safe (text)
  (map 'string (lambda (character)
                 (if (or (alphanumericp character) (find character "-_."))
                     character
                     #\-))
       text))

(defun evidence-stem (test-id name)
  (let ((hash (position #\# test-id)))
    (format nil "~A--~A~@[-~A~]"
            (subseq test-id 0 hash)
            (file-name-safe (if hash (subseq test-id (1+ hash)) "test"))
            (and name (file-name-safe name)))))

(defun evidence-relative-stem (run-file stem)
  (format nil "~A.evidence/~A" (file-namestring run-file) stem))

(defun evidence-relative-path (run-file stem kind)
  (format nil "~A.~(~A~)" (evidence-relative-stem run-file stem) kind))

(defun evidence-absolute-namestring (run-file relative-path)
  (concatenate 'string (uiop:native-namestring (uiop:pathname-directory-pathname run-file))
               relative-path))

(defun evidence-absolute-path (run-file relative-path)
  (uiop:parse-native-namestring (evidence-absolute-namestring run-file relative-path)))

(defun evidence-item (kind relative-path)
  (list :kind kind :path relative-path))

(defparameter *picture-evidence-kinds* '(:gif :png :svg))

(defun animation-analysis-p (value)
  (and (recognized-plist-p value '(:frames :interval-ms :duration-ms :period-ms :region
                                   :distinct-frames :changed-pixels :window-changed-pixels :status))
       (animation-options-p (loop for key in '(:frames :interval-ms :period-ms :region)
                                 append (list key (getf value key))))
       (typep (getf value :duration-ms) '(integer 1 600000))
       (>= (getf value :duration-ms) (* (1- (getf value :frames)) (getf value :interval-ms)))
       (typep (getf value :distinct-frames) '(integer 1 601))
       (<= (getf value :distinct-frames) (getf value :frames))
       (typep (getf value :changed-pixels) '(integer 0 268435456))
       (<= (getf value :changed-pixels) (* (third (getf value :region)) (fourth (getf value :region))))
       (typep (getf value :window-changed-pixels 0) '(integer 0 268435456))
       (case (getf value :status)
         (:change-seen (and (> (getf value :distinct-frames) 1) (plusp (getf value :changed-pixels))))
         (:no-change (and (= 1 (getf value :distinct-frames)) (zerop (getf value :changed-pixels)))))))

(defun capture-metadata-p (value)
  (and (recognized-plist-p value '(:crop :geometry-epoch :elapsed-ms :retry-count :settle :timestamps-ms
                                   :stability-excluded))
       (or (not (member :crop value))
           (let ((crop (getf value :crop)))
             (and (proper-list-p crop) (= 4 (length crop))
                  (every (lambda (n) (typep n '(integer 0 65536))) crop)
                  (plusp (third crop)) (plusp (fourth crop)))))
       (loop for key in '(:geometry-epoch :elapsed-ms :retry-count)
             always (or (not (member key value)) (typep (getf value key) '(integer 0))))
       (or (not (member :settle value)) (member (getf value :settle) '(:stable :immediate)))
       (or (not (member :stability-excluded value))
           (let ((cells (getf value :stability-excluded)))
             (and (proper-list-p cells) cells (eq :stable (getf value :settle))
                  (every (lambda (cell) (and (proper-list-p cell) (= 2 (length cell))
                                             (typep (first cell) '(integer 0 79)) (typep (second cell) '(integer 0 23))))
                         cells))))
       (or (not (member :timestamps-ms value))
           (let ((times (getf value :timestamps-ms)))
             (and (proper-list-p times) (every (lambda (n) (typep n '(integer 0))) times)
                  (every #'<= times (rest times)))))))

(defun evidence-repeat-p (value)
  (and (recognized-plist-p value '(:run :test :hash :snapshot :source-hash :replay :instance :cold-start))
       (stringp (getf value :run)) (stringp (getf value :test))
       (sha256-string-p (getf value :hash))
       (or (not (member :source-hash value)) (sha256-string-p (getf value :source-hash)))
       (or (not (member :cold-start value)) (member (getf value :cold-start) '(nil t)))
       (or (not (member :replay value)) (typep (getf value :replay) '(integer 1)))
       (loop for key in '(:snapshot :instance)
             always (or (not (member key value)) (stringp (getf value key))))))

(defun evidence-item-p (item)
  (and (consp item)
       (recognized-plist-p item '(:kind :path :poster :animation :sha256 :pixels-sha256 :environment-id
                                 :capture :nondeterministic :repeat :comparison))
       (member (getf item :kind) *evidence-kinds*) (portable-media-path-p (getf item :path))
       (or (not (member :poster item)) (portable-media-path-p (getf item :poster)))
       (loop for key in '(:sha256 :pixels-sha256 :environment-id)
             always (or (not (member key item)) (sha256-string-p (getf item key))))
       (or (not (member :capture item)) (capture-metadata-p (getf item :capture)))
       (or (not (member :repeat item)) (evidence-repeat-p (getf item :repeat)))
       (or (not (member :nondeterministic item)) (member (getf item :nondeterministic) '(nil t)))
       (or (not (member :comparison item)) (member (getf item :comparison) '(:static :animated :not-tested)))
       (or (not (member :animation item))
           (and (eq :gif (getf item :kind)) (animation-analysis-p (getf item :animation))))))

(defun evidence-paths (item)
  (remove nil (list (getf item :path) (getf item :poster))))

(defun verified-animation-p (item)
  (and (evidence-item-p item) (eq :gif (getf item :kind))
       (getf item :poster) (getf item :animation)
       (eq :change-seen (getf (getf item :animation) :status))))

(defun animation-caption (item)
  (let ((analysis (getf item :animation)))
    (if analysis
        (format nil "~A during ~,1F seconds (target region)."
                (if (eq :change-seen (getf analysis :status)) "Change seen" "No change seen")
                (/ (getf analysis :duration-ms) 1000.0))
        "Unverified animation; no trusted motion analysis available.")))

(defun xml-character-allowed-p (character)
  (let ((code (char-code character)))
    (or (member code '(9 10 13))
        (<= #x20 code #xD7FF)
        (<= #xE000 code #xFFFD)
        (<= #x10000 code #x10FFFF))))

(defun xml-escape (text)
  (with-output-to-string (stream)
    (loop for character across text
          do (case character
               (#\& (write-string "&amp;" stream))
               (#\< (write-string "&lt;" stream))
               (#\> (write-string "&gt;" stream))
               (#\" (write-string "&quot;" stream))
               (#\' (write-string "&apos;" stream))
               (t (write-char (if (xml-character-allowed-p character)
                                  character
                                  (code-char #xFFFD))
                              stream))))))

(defun grid-column-count (grid)
  (reduce #'max (grid-rows grid) :key #'length :initial-value 0))

(defun grid-row-line (grid row columns)
  (let ((cells (svref (grid-rows grid) (1- row))))
    (with-output-to-string (stream)
      (dotimes (index columns)
        (write-string (if (< index (length cells)) (svref cells index) " ") stream)))))

(defun write-grid-text (grid stream)
  (let ((rows (length (grid-rows grid)))
        (columns (grid-column-count grid))
        (cursor (grid-cursor grid)))
    (format stream "~D rows x ~D columns; cursor at row ~D, column ~D~%"
            rows columns (first cursor) (second cursor))
    (format stream "+~v,,,'-A+~%" columns "")
    (loop for row from 1 to rows
          do (format stream "|~A|~%" (grid-row-line grid row columns)))
    (format stream "+~v,,,'-A+~%" columns "")))

(defparameter *svg-cell-width* 10)
(defparameter *svg-cell-height* 20)
(defparameter *svg-margin* 8)
(defparameter *svg-font-size* 16)
(defparameter *svg-baseline* 15)
(defparameter *svg-background* "#1d1f21")
(defparameter *svg-foreground* "#e0e0e0")
(defparameter *svg-font-family* "DejaVu Sans Mono, Menlo, Consolas, monospace")
(defvar *grid-svg-label* nil)

(defun svg-cell-x (column)
  (+ *svg-margin* (* (1- column) *svg-cell-width*)))

(defun svg-cell-y (row)
  (+ *svg-margin* (* (1- row) *svg-cell-height*)))

(defun clamp-to (value low high)
  (max low (min high value)))

(defun svg-cursor-cell (grid)
  (destructuring-bind (row column) (grid-cursor grid)
    (list (clamp-to row 1 (max 1 (length (grid-rows grid))))
          (clamp-to column 1 (max 1 (grid-column-count grid))))))

(defun write-grid-svg (grid stream)
  (let* ((rows (length (grid-rows grid)))
         (columns (grid-column-count grid))
         (width (+ (* 2 *svg-margin*) (* columns *svg-cell-width*)))
         (height (+ (* 2 *svg-margin*) (* rows *svg-cell-height*)))
         (cursor (svg-cursor-cell grid)))
    (format stream "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"~D\" height=\"~D\" ~
                    viewBox=\"0 0 ~:*~:*~D ~D\" font-family=\"~A\" font-size=\"~D\">~%"
            width height (xml-escape *svg-font-family*) *svg-font-size*)
    (when *grid-svg-label*
      (format stream "<title>~A</title>~%" (xml-escape *grid-svg-label*)))
    (format stream "<desc>~D rows x ~D columns; cursor at row ~D, column ~D</desc>~%"
            rows columns (first (grid-cursor grid)) (second (grid-cursor grid)))
    (format stream "<rect width=\"~D\" height=\"~D\" fill=\"~A\"/>~%" width height *svg-background*)
    (format stream "<rect x=\"~D\" y=\"~D\" width=\"~D\" height=\"~D\" fill=\"~A\"/>~%"
            (svg-cell-x (second cursor)) (svg-cell-y (first cursor))
            *svg-cell-width* *svg-cell-height* *svg-foreground*)
    (loop for row from 1 to rows
          for cells = (svref (grid-rows grid) (1- row))
          do (loop for column from 1 to (length cells)
                   for text = (svref cells (1- column))
                   unless (string= "" (string-trim " " text))
                     do (format stream "<text x=\"~D\" y=\"~D\" fill=\"~A\" xml:space=\"preserve\">~A</text>~%"
                                (svg-cell-x column)
                                (+ (svg-cell-y row) *svg-baseline*)
                                (if (equal cursor (list row column))
                                    *svg-background*
                                    *svg-foreground*)
                                (xml-escape text))))
    (format stream "</svg>~%")))

(defun write-evidence-file (pathname writer grid)
  (ensure-directories-exist pathname)
  (with-open-file (stream pathname :direction :output :if-exists :supersede
                                   :external-format :utf-8)
    (funcall writer grid stream))
  pathname)

(defun capture-grid (grid run-file stem)
  (loop for (kind writer) in '((:txt write-grid-text) (:svg write-grid-svg))
        for relative = (evidence-relative-path run-file stem kind)
        do (write-evidence-file (evidence-absolute-path run-file relative) writer grid)
        collect (evidence-item kind relative)))

(defun first-line (text)
  (let ((trimmed (string-trim '(#\Newline #\Space #\Return) text)))
    (subseq trimmed 0 (position #\Newline trimmed))))

(defun capture-command-arguments (video-ms stem-path &optional animation)
  (cond (animation
         (append (list "--animation")
                 (loop for key in '(:frames :interval-ms :period-ms)
                       append (list (format nil "--~(~A~)" key) (princ-to-string (getf animation key))))
                 (list "--region" (format nil "~{~D~^,~}" (getf animation :region)) stem-path)))
        (video-ms (list "--video" (princ-to-string video-ms) stem-path))
        (t (list stem-path))))

(defun capture-externally (capture stem video-ms &optional animation)
  (let* ((run-file (capture-run-file capture))
         (kind (cond (animation :gif) (video-ms :mp4) (t :png)))
         (relative (evidence-relative-path run-file stem kind))
         (target (evidence-absolute-path run-file relative))
         (stem-path (evidence-absolute-namestring run-file (evidence-relative-stem run-file stem))))
    (ensure-directories-exist target)
    (when (probe-file target)
      (delete-file target))
    (when animation
      (dolist (suffix '("-poster.png" ".animation.lisp"))
        (let ((file (concatenate 'string stem-path suffix)))
          (when (probe-file file) (delete-file file)))))
    (sleep (/ (capture-settle-ms capture) 1000))
    (multiple-value-bind (output error-output status)
        (uiop:run-program (list* "/bin/sh" "-c" (format nil "~A \"$@\"" (capture-command capture))
                                 "ttest-capture" (capture-command-arguments video-ms stem-path animation))
                          :input nil :output :string :error-output :string
                          :ignore-error-status t)
      (declare (ignore output))
      (cond ((/= 0 status)
             (values nil (format nil "capture failed: the capture command exited ~D~@[: ~A~]"
                                 status (let ((line (first-line error-output)))
                                          (and (plusp (length line)) line)))))
            ((not (probe-file target))
             (values nil (format nil "capture failed: the capture command wrote no ~A" relative)))
            (animation
             (let* ((poster (concatenate 'string (evidence-relative-stem run-file stem) "-poster.png"))
                    (analysis (with-open-file (stream (concatenate 'string stem-path ".animation.lisp"))
                                (let ((*read-eval* nil))
                                  (prog1 (read stream) (unless (eq :eof (read stream nil :eof))
                                                        (error "extra animation metadata"))))))
                    (item (list :kind :gif :path relative :poster poster :animation analysis)))
               (unless (and (evidence-item-p item)
                            (equal (loop for key in '(:frames :interval-ms :period-ms :region)
                                          append (list key (getf animation key)))
                                   (loop for key in '(:frames :interval-ms :period-ms :region)
                                                   append (list key (getf analysis key))))
                            (probe-file (evidence-absolute-path run-file poster)))
                 (error "invalid animation metadata or missing poster"))
               (values (list item) nil)))
            (t (values (list (evidence-item kind relative)) nil))))))

(defun controller-capture-evidence (observed animation settle)
  (let ((item (list :kind (if animation :gif :png) :path (getf observed :path)))
        (metadata (copy-list (getf observed :capture))))
    (loop for (source target) in '((:poster :poster) (:sha256 :sha256) (:rgba-sha256 :pixels-sha256))
          when (getf observed source) do (setf (getf item target) (getf observed source)))
    (let ((crop (or (getf metadata :crop) (getf observed :crop))))
      (when crop (setf (getf metadata :crop) (coerce crop 'list))))
    (when (getf metadata :timestamps-ms)
      (setf (getf metadata :timestamps-ms) (coerce (getf metadata :timestamps-ms) 'list)))
    (when (getf metadata :stability-excluded)
      (setf (getf metadata :stability-excluded)
            (map 'list (lambda (cell) (coerce cell 'list)) (getf metadata :stability-excluded))))
    (when (getf observed :geometry-epoch)
      (setf (getf metadata :geometry-epoch) (getf observed :geometry-epoch)))
    (setf (getf metadata :settle) settle
          (getf item :capture) metadata)
    (when (getf observed :animation)
      (let ((analysis (copy-list (getf observed :animation))))
        (setf (getf analysis :region) (coerce (getf analysis :region) 'list))
        (when (stringp (getf analysis :status))
          (setf (getf analysis :status) (intern (string-upcase (getf analysis :status)) :keyword)))
        (setf (getf item :animation) analysis)))
    (unless (evidence-item-p item) (error "Invalid controller evidence"))
    (when animation
      (let ((analysis (getf item :animation)) (times (getf metadata :timestamps-ms)))
        (unless (and analysis (getf item :poster) (getf metadata :geometry-epoch)
                     (= (length times) (getf animation :frames))
                     (every #'< times (rest times))
                     (= (- (car (last times)) (first times)) (getf analysis :duration-ms))
                     (loop for key in '(:frames :interval-ms :period-ms)
                           always (eql (getf animation key) (getf analysis key)))
                     (equal (coerce (getf animation :region) 'list) (getf analysis :region))
                     (or (not (eq settle :immediate)) (eql 0 (getf metadata :retry-count))))
          (error "Incomplete or mismatched controller animation evidence"))))
    item))

(defgeneric capture-screen (session capture stem video-ms &optional animation settle))

(defmethod capture-screen ((session session) capture stem video-ms &optional animation (settle :stable))
  (multiple-value-bind (grid problem)
      (and (null (session-controller session))
           (or (grid-draws-capture-p (session-transport session)) (null (capture-command capture)))
           (session-read-grid session))
    (let ((run-file (capture-run-file capture)))
      (cond ((session-controller session)
             (if video-ms
                 (values nil "capture failed: controller video capture is unavailable")
                 (let* ((ack (control-request (session-controller session) :screenshot
                                              (list :name (file-name-safe stem) :settle settle
                                                    :geometry-epoch (session-geometry-epoch session)
                                                    :animation animation)))
                        (observed (getf ack :observed)))
                   (if (eq :ok (getf ack :status))
                       (values (list (controller-capture-evidence observed animation settle)) nil)
                       (values nil (format nil "capture failed: ~A" (getf ack :reason)))))))
            (grid
             (values (let ((*grid-svg-label* (transport-grid-label (session-transport session))))
                       (capture-grid grid run-file stem))
                     (cond (animation "No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.")
                           (video-ms "the backend records stills only; the video was captured as a still"))))
            ((capture-command capture)
             (capture-externally capture stem video-ms animation))
            (problem (values nil (format nil "capture failed: ~A" problem)))
            (t (values nil "snapshot skipped: no capture configured"))))))

(defun animation-cell-size (dimensions environment)
  (let ((rows (getf dimensions :rows)) (cols (getf dimensions :cols))
        (width (getf dimensions :pixel-width)) (height (getf dimensions :pixel-height)))
    (unless (and (positive-integer-list-p (list rows cols width height) 4)
                 (zerop (mod width cols)) (zerop (mod height rows)))
      (error "Cell animation requires independently measured text pixels"))
    (if (glyph-vt100-p environment)
        (let ((size (getf environment :cell-size)) (crop (getf environment :crop)))
          (unless (and (eq :vt100 (getf environment :terminal))
                       (equal (list rows cols) (getf environment :geometry))
                       (positive-integer-list-p size 2)
                       (equal (cddr crop) (mapcar #'* (list cols rows) size))
                       (= width (third crop)) (member (fourth crop) (list height (* 2 height))))
            (error "Flat VT100 animation crop disagrees with the measured text geometry"))
          size)
        (list (/ width cols) (/ height rows)))))

(defun resolve-capture-animation (session animation)
  (if (getf animation :region-cells)
      (append (loop for (key value) on animation by #'cddr
                    unless (eq key :region-cells) append (list key value))
              (list :region (cell-region-pixels (cons :cells (getf animation :region-cells))
                                                (animation-cell-size (transport-dimensions (session-transport session))
                                                                     *glyph-environment*))))
      animation))

(defun finish-deferred-snapshot (session)
  ;; A synchronized-output implementation can buffer the parser reply
  ;; itself. Require that exact reply after DECRST, before any new query.
  (let ((deadline (deadline-after (session-timeout session))))
    (unless (= 1 (length (session-outstanding session)))
      (protocol-fail "Missing or ambiguous delayed snapshot barrier"))
    (loop
      (multiple-value-bind (other seen) (take-through-sentinel session)
        (when seen
          (unless (and (null other) (null (session-pending session))
                       (input-parser-complete-p (session-decoder session)))
            (protocol-fail "Unexpected input around delayed snapshot barrier"))
          (return t)))
      (unless (and (plusp (seconds-until deadline))
                   (session-receive session (seconds-until deadline)))
        (protocol-fail "No snapshot barrier reply after synchronized output release")))))

(defun take-snapshot (session test-id &key name video animation (settle :stable) (nonblank t) region
                                      release-next)
  (when (and (session-controller session) (or region (not nonblank)))
    (return-from take-snapshot
      (values nil "capture unavailable: controller does not yet negotiate regional or deliberately blank acquisition")))
  (let ((capture (session-capture session)))
    (if (not (and capture (capture-run-file capture) test-id))
        (values nil "snapshot skipped: no capture configured")
        (let* ((timed-hold (and release-next animation (eq settle :immediate)
                                (session-controller session) (member 2026 (session-input-modes session))
                                (null (session-geometry-token session)) (null (session-outstanding session))))
               (reply (multiple-value-list (session-query session '())))
               (flushed (second reply))
               (deferred (and timed-hold (not flushed) (null (first reply))
                              (= 1 (length (session-outstanding session)))
                              (input-parser-complete-p (session-decoder session)))))
          (when (and (session-controller session) (not flushed) (not deferred))
            (return-from take-snapshot (values nil "capture failed: terminal parser barrier was not answered")))
          (multiple-value-bind (evidence note)
              (handler-case (capture-screen session capture (evidence-stem test-id name) video
                                            (resolve-capture-animation session animation) settle)
                (error (condition)
                  (values nil (format nil "capture failed: ~A" condition))))
            (values evidence
                    (cond (flushed note)
                          (deferred
                           (format nil "Sampled before parser acknowledgement. Frame timing is unconfirmed.~@[ ~A~]" note))
                          (t (format nil "the terminal did not answer before the snapshot~@[; ~A~]" note)))
                    deferred))))))

(defun spelled-character (character)
  (let ((code (char-code character)))
    (cond ((char= character #\Space) "SP")
          ((or (< code #x20) (= code +del+)) (symbol-name (c0-name code)))
          ((<= #x80 code #x9f) (format nil "0x~2,'0X" code))
          (t (string character)))))

(defun spaced-characters (text)
  (format nil "~{~A~^ ~}" (map 'list #'spelled-character text)))

(defparameter *control-string-introducers*
  '(("CSI " "ESC [" nil) ("DCS " "ESC P" "ESC \\") ("OSC " "ESC ]" "ESC \\")
    ("APC " "ESC _" "ESC \\") ("ESC " "ESC" nil)))

(defun human-reply (reply-string)
  (let ((introducer (find-if (lambda (entry)
                               (let ((prefix (first entry)))
                                 (and (>= (length reply-string) (length prefix))
                                      (string= prefix reply-string :end2 (length prefix)))))
                             *control-string-introducers*)))
    (if introducer
        (destructuring-bind (prefix spelled terminator) introducer
          (format nil "~A ~A~@[ ~A~]"
                  spelled (spaced-characters (subseq reply-string (length prefix))) terminator))
        reply-string)))

(defun human-grid-clause (clause)
  (destructuring-bind (kind &rest arguments) clause
    (ecase kind
      (:row (format nil "row ~D reads ~:[nothing~;~:*~S~]" (first arguments) (second arguments)))
      (:cell (format nil "cell at row ~D, column ~D holds ~:[nothing~;~:*~S~]"
                     (first arguments) (second arguments) (third arguments)))
      (:cursor (format nil "cursor at row ~D, column ~D" (first arguments) (second arguments))))))

(defun escaped-input-octets (octets &key compact)
  (with-output-to-string (stream)
    (loop for octet across octets for index from 0
          do (when (plusp index)
               (cond ((and (= octet 27) (< (1+ index) (length octets))
                           (= (aref octets (1+ index)) 91))
                      (write-string " + " stream))
                     ((not compact) (write-char #\Space stream))))
             (cond ((= octet 27) (write-string (if compact "\\x1b" "ESC") stream))
                   ((and (<= 33 octet 126) (/= octet 92)) (write-char (code-char octet) stream))
                   ((and compact (= octet 32)) (write-char #\Space stream))
                   ((= octet 92) (write-string "\\\\" stream))
                   (t (format stream (if compact "\\x~2,'0x" "0x~2,'0X") octet))))))

(defun input-diagnostic-text (reason)
  (let ((text (if (stringp reason) reason "reason unavailable")))
    (with-output-to-string (stream)
      (loop for character across text for index below 160
            for code = (char-code character)
            do (if (<= 32 code 126) (write-char character stream)
                   (format stream "\\x~2,'0X" code)))
      (when (> (length text) 160) (write-string "..." stream)))))

(defun input-octets-p (actual)
  (and (vectorp actual) (not (stringp actual))
       (every (lambda (octet) (typep octet '(unsigned-byte 8))) actual)))

(defun human-input-observation (observed &key hexadecimal include-source)
  (let ((properties (rest observed)))
    (unless (and (well-formed-list-p properties) (evenp (length properties))
                 (loop for (key value) on properties by #'cddr
                       always (keywordp key)))
      (return-from human-input-observation "(malformed input observation)"))
    (let* ((missing (gensym))
           (actual (getf properties :actual missing))
           (outcome (getf properties :outcome))
           (reason (getf properties :reason)))
      (format nil "~A~A~@[ [hex: ~A]~]~@[ (~(~A~))~]"
              (cond ((or (getf properties :unavailable)
                         (member outcome '(:unobservable :needs-interaction :unavailable)))
                     (format nil "(input unavailable: ~A)" (input-diagnostic-text reason)))
                    ((eq actual missing) "(input capture missing :actual)")
                    ((not (input-octets-p actual)) "(malformed input :actual; expected octet vector)")
                    ((zerop (length actual)) "(empty capture)")
                    (t (escaped-input-octets actual
                         :compact (let ((expected (getf properties :expected)))
                                    (and (consp expected) (eq :resize-report (first expected)))))))
              (if (member outcome '(:fail :error))
                  (format nil " (~(~A~)~@[: ~A~])" outcome (and reason (input-diagnostic-text reason)))
                  "")
              (and hexadecimal (input-octets-p actual)
                   (format nil "~{~2,'0X~^ ~}" (coerce actual 'list)))
              (and include-source
                   (case (getf properties :input-source :gui)
                     (:library-api :library-api)
                     (:gui :gui)
                     (t :unknown)))))))

(defun human-observation (observed)
  (let ((kind (and (consp observed) (first observed))))
    (cond ((eq kind :ordered-replies) (escaped-input-octets (getf (rest observed) :bytes)))
          ((eq kind :input) (human-input-observation observed))
          ((eq kind :cursor)
           (format nil "row ~D, column ~D" (second observed) (third observed)))
          ((and (eq kind :reply) (rest observed))
           (format nil "~{~A~^, ~}" (mapcar #'human-reply (rest observed))))
          ((and (eq kind :grid) (rest observed))
           (format nil "~{~A~^; ~}" (mapcar #'human-grid-clause (rest observed))))
          (t "(no answer)"))))

(defun pair-capture-evidence (first second first-directory second-directory
                             &key first-run second-run test snapshot source-hash environment repeat-environment
                                  first-instance second-instance)
  (unless (and (not (equal first-run second-run)) (stringp first-run) (stringp second-run)
               (stringp first-instance) (stringp second-instance) (not (equal first-instance second-instance))
               (stringp test) (stringp snapshot) (sha256-string-p source-hash)
               (eq (getf first :kind) (getf second :kind))
               (member (getf first :kind) '(:png :gif)))
    (error "Capture replay requires independent instance identities and matching source/test"))
  (let* ((environment-id (environment-fingerprint environment))
         (first-path (checked-media-path first-directory (getf first :path) (getf first :sha256)))
         (second-path (checked-media-path second-directory (getf second :path) (getf second :sha256)))
         (animated (eq :gif (getf first :kind)))
         (first-hash (if animated (media-sha256 first-path) (pixels-fingerprint (load-pixel-image first-path))))
         (second-hash (if animated (media-sha256 second-path) (pixels-fingerprint (load-pixel-image second-path)))))
    (unless (equal environment-id (environment-fingerprint repeat-environment))
      (error "Capture replay environments differ"))
    (loop for item in (list first second) for path in (list first-path second-path)
          for own-hash in (list first-hash second-hash) for hash in (list second-hash first-hash)
          for run in (list second-run first-run) for instance in (list second-instance first-instance)
          do (setf (getf item :sha256) (media-sha256 path)
                   (getf item :environment-id) environment-id
                   (getf item :comparison) (if animated :animated :static)
                   (getf item :nondeterministic) (and (not animated) (not (equal first-hash second-hash)))
                   (getf item :repeat) (list :run run :test test :snapshot snapshot :source-hash source-hash
                                            :hash hash :instance instance :cold-start t))
             (unless animated (setf (getf item :pixels-sha256) own-hash))
          collect item into paired
          finally (return (values (first paired) (second paired))))))
