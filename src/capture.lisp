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

(defun evidence-item-p (item)
  (and (consp item) (recognized-plist-p item '(:kind :path :poster :animation))
       (member (getf item :kind) *evidence-kinds*) (stringp (getf item :path))
       (or (not (member :poster item)) (stringp (getf item :poster)))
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

(defun capture-screen (session capture stem video-ms &optional animation)
  (let ((grid (transport-grid (session-transport session)))
        (run-file (capture-run-file capture)))
    (cond (grid
           (values (capture-grid grid run-file stem)
                   (cond (animation "No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.")
                         (video-ms "the backend records stills only; the video was captured as a still"))))
          ((capture-command capture)
           (capture-externally capture stem video-ms animation))
          (t (values nil "snapshot skipped: no capture configured")))))

(defun take-snapshot (session test-id &key name video animation)
  (let ((capture (session-capture session)))
    (if (not (and capture (capture-run-file capture) test-id))
        (values nil "snapshot skipped: no capture configured")
        (let ((flushed (nth-value 1 (session-query session '()))))
          (multiple-value-bind (evidence note)
              (handler-case (capture-screen session capture (evidence-stem test-id name) video animation)
                (error (condition)
                  (values nil (format nil "capture failed: ~A" condition))))
            (values evidence
                    (if flushed
                        note
                        (format nil "the terminal did not answer before the snapshot~@[; ~A~]"
                                note))))))))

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

(defun human-observation (observed)
  (let ((kind (and (consp observed) (first observed))))
    (cond ((eq kind :cursor)
           (format nil "row ~D, column ~D" (second observed) (third observed)))
          ((and (eq kind :reply) (rest observed))
           (format nil "~{~A~^, ~}" (mapcar #'human-reply (rest observed))))
          ((and (eq kind :grid) (rest observed))
           (format nil "~{~A~^; ~}" (mapcar #'human-grid-clause (rest observed))))
          (t "(no answer)"))))
