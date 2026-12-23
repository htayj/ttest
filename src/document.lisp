(in-package #:ttest)

(defstruct document
  (title "" :type string)
  (blocks '() :type list)
  (blank-line-at-end nil))

(defparameter *outcome-markers*
  '((:pass . "✅") (:fail . "❌") (:deviant . "⚠️") (:unsupported . "🚫")
    (:refused-by-policy . "🔒") (:unobservable . "❔") (:not-applicable . "➖") (:error . "💥")))

(setf *outcome-markers*
      (append *outcome-markers* '((:needs-interaction . "input needed")
                                  (:visual-match . "unchanged") (:visual-mismatch . "changed")
                                  (:visual-unconfirmed . "incomparable")
                                  (:by-design . "–") (:blocked . "⏸️") (:not-checked-yet . "❔"))))

(defparameter *outcome-labels*
  '((:by-design . "cannot be checked here") (:blocked . "blocked by another check")
    (:not-checked-yet . "not checked yet")))

(defun outcome-marker (outcome)
  (or (cdr (assoc outcome *outcome-markers*)) ""))

(defun outcome-label (outcome)
  (or (cdr (assoc outcome *outcome-labels*)) (string-downcase (princ-to-string outcome))))

(defun markdown-cell (text)
  (with-output-to-string (stream)
    (loop for character across (princ-to-string text)
          do (case character
               (#\| (write-string "\\|" stream))
               (#\Newline (write-char #\Space stream))
               (t (write-char character stream))))))

(defun markdown-text (text &key link-title)
  (with-output-to-string (stream)
    (loop for character across (princ-to-string text)
          do (case character
               ((#\\ #\* #\_ #\[ #\] #\`) (write-char #\\ stream) (write-char character stream))
               (#\< (write-string "&lt;" stream))
               (#\> (write-string "&gt;" stream))
               (#\& (write-string "&amp;" stream))
               (#\" (if link-title (write-string "&quot;" stream) (write-char character stream)))
               ((#\Return #\Newline) (write-char (if link-title #\Space character) stream))
               (t (write-char character stream))))))

(defun markdown-code (text)
  (if text
      (let ((fence (if (find #\` (princ-to-string text)) "``" "`")))
        (format nil "~A~A~A" fence (substitute #\Space #\Newline (princ-to-string text)) fence))
      "—"))

(defun markdown-outcome (outcome)
  (format nil "~@[~A ~]~A" (cdr (assoc outcome *outcome-markers*)) (outcome-label outcome)))

(defun url-path (path)
  (with-output-to-string (stream)
    (loop for octet across (sb-ext:string-to-octets path :external-format :utf-8)
          for character = (code-char octet)
          do (if (or (and (< octet 128) (alphanumericp character)) (find character "-._~/"))
                 (write-char character stream)
                 (format stream "%~2,'0X" octet)))))

(defun parent-steps (depth)
  (format nil "~{~A~}" (make-list depth :initial-element "../")))

(defun page-link (path &optional anchor)
  (format nil "~A~@[#~A~]" (url-path path) anchor))

(defparameter *thumbnail-width* 240)

(defun inline-node-p (thing)
  (and (consp thing) (keywordp (first thing))))

(defun inlines (&rest parts)
  (loop for part in parts
        append (cond ((null part) '())
                     ((or (stringp part) (inline-node-p part)) (list part))
                     (t (copy-list part)))))

(defun join-inlines (items separator)
  (loop for (item . more) on items
        append (inlines item (and more separator))))

(defun split-path (path)
  (loop for start = 0 then (1+ end)
        for end = (position #\/ path :start start)
        for part = (subseq path start end)
        unless (string= part "") collect part
        while end))

(defun relative-href (from-directory path &optional anchor)
  (let* ((parts (split-path path))
         (directories (butlast parts))
         (shared (or (mismatch from-directory directories :test #'string=)
                     (length from-directory))))
    (page-link (format nil "~A~{~A~^/~}"
                       (parent-steps (- (length from-directory) shared))
                       (nthcdr shared parts))
               anchor)))

(defun card-site-path (subject standard)
  (format nil "cards/~A/~A.html" subject standard))

(defun target-path (target flavour)
  (let ((markdown (eq flavour :markdown)))
    (destructuring-bind (kind &rest arguments) target
      (ecase kind
        (:acquisition (format nil (if markdown "results/matrix/~A.md" "cards/matrix/~A.html") (first arguments)))
        (:generation (if markdown (first arguments) (format nil "cards/generations/~A/~A.txt" (second arguments) (third arguments))))
        (:flavoured
         (destructuring-bind (markdown-target html-target) arguments
           (target-path (if markdown markdown-target html-target) flavour)))
        (:acquisition-file (if markdown
                               (first arguments)
                               (error "Acquisition file ~A is published only through the site resolver" (first arguments))))
        (:media (if markdown
                    (error "Site media ~A has no repository path" (first arguments))
                    (format nil "cards/media/~A" (first arguments))))
        (:overview
         (values (if markdown "README.md" "index.html") (first arguments)))
        (:library
         (values (if markdown "library/README.md" "library/index.html") (first arguments)))
        (:standards
         (values (if markdown "library/standards.md" "library/standards.html") (first arguments)))
        (:coverage
         (values (if markdown "library/coverage.md" "library/coverage.html") (first arguments)))
        (:made-of
         (values (if markdown "library/made-of.md" "library/made-of.html") (first arguments)))
        (:gaps
         (values (if markdown "library/gaps.md" "library/gaps.html") (first arguments)))
        (:compare
         (values (format nil "library/compare/~A.~:[html~;md~]" (first arguments) markdown) (second arguments)))
        (:tests
         (destructuring-bind (standard subject &optional anchor) arguments
           (values (format nil "library/compare/~A/~A.~:[html~;md~]" standard subject markdown) anchor)))
        (:by-test
         (destructuring-bind (standard page &optional anchor) arguments
           (values (format nil "library/compare/~A/_tests-~D.~:[html~;md~]" standard page markdown) anchor)))
        (:target
         (destructuring-bind (persona subject &optional anchor) arguments
           (values (format nil "library/targets/~A/~A.~:[html~;md~]" persona subject markdown) anchor)))
        (:behaviour
         (destructuring-bind (id &optional anchor) arguments
           (values (format nil "library/~A/~:[index.html~;README.md~]" id markdown) anchor)))
        (:card
         (destructuring-bind (subject standard markdown-path &optional anchor) arguments
           (values (if markdown markdown-path (card-site-path subject standard)) anchor)))
        (:evidence
         (destructuring-bind (directory path) arguments
           (if markdown
               (concatenate 'string directory path)
               (error "Evidence ~A is published only through the site resolver" path))))
        (:exemplar
         (destructuring-bind (id override-in path) arguments
           (format nil "library/~A/~@[~A/~]~A" id (and override-in (override-anchor override-in)) path)))))))

(defun make-resolver (flavour from-directory)
  (let ((bundled (and (eq flavour :markdown) (markdown-bundle-mapper from-directory))))
    (lambda (target)
      (if (stringp target)
          target
          (multiple-value-bind (path anchor) (target-path target flavour)
            (and path (relative-href from-directory (if bundled (funcall bundled path) path) anchor)))))))

(defun ensure-inlines (content)
  (if (or (stringp content) (inline-node-p content)) (list content) content))

(defun markdown-link-title (items)
  ;; Markdown drops spans. Preserve the title of a span that labels the
  ;; entire link, so a mark identifies its terminal even far from the header.
  (let ((span (first items)))
    (when (and (null (rest items)) (consp span) (eq :span (first span)))
      (let ((title (getf (second span) :title)))
        (when title (markdown-text title :link-title t))))))

(defun render-markdown-inlines (content resolver)
  (with-output-to-string (stream)
    (dolist (node (ensure-inlines content))
      (if (stringp node)
          (write-string (markdown-text node) stream)
          (destructuring-bind (kind &rest arguments) node
            (flet ((inner (items) (render-markdown-inlines items resolver)))
              (ecase kind
                (:verbatim (write-string (first arguments) stream))
                (:strong (format stream "**~A**" (inner arguments)))
                (:em (format stream "*~A*" (inner arguments)))
                (:code (write-string (markdown-code (first arguments)) stream))
                (:sub (format stream "<sub>~A</sub>" (inner arguments)))
                (:span (write-string (inner (rest arguments)) stream))
                (:anchor (format stream "<a id=\"~A\"></a>" (html-escape (first arguments))))
                (:br (write-string "<br>" stream))
                (:marker (write-string (outcome-marker (first arguments)) stream))
                (:outcome (write-string (markdown-outcome (first arguments)) stream))
                (:thumbnail (destructuring-bind (target alt &optional link) arguments
                              (let ((image (format nil "<img src=\"~A\" alt=\"~A\" width=\"~D\">"
                                                   (html-escape (funcall resolver target)) (html-escape alt)
                                                   *thumbnail-width*))
                                    (href (and link (funcall resolver link))))
                                (if href
                                    (format stream "<a href=\"~A\">~A</a>" (html-escape href) image)
                                    (write-string image stream)))))
                (:link (let ((href (funcall resolver (first arguments)))
                             (text (inner (rest arguments))))
                         (if href
                             (format stream "[~A](~A~@[ \"~A\"~])" text href
                                     (markdown-link-title (rest arguments)))
                             (write-string text stream)))))))))))

(defun inline-text (content)
  (format nil "~{~A~}" (loop for node in (ensure-inlines content)
                             collect (if (stringp node) node
                                         (inline-text (remove-if-not (lambda (part) (or (stringp part) (inline-node-p part)))
                                                                     (if (eq :span (first node)) (cddr node) (rest node))))))))

(defun code-fence (text)
  (if (search "```" text) "````" "```"))

(defun fresh-line-text (text)
  (if (or (string= text "") (char= #\Newline (char text (1- (length text)))))
      text
      (format nil "~A~%" text)))

(defun markdown-table-row (cells resolver)
  (format nil "| ~{~A~^ | ~} |~%"
          (mapcar (lambda (cell) (markdown-cell (render-markdown-inlines cell resolver))) cells)))

(defun render-markdown-block (block resolver)
  (destructuring-bind (kind &rest arguments) block
    (flet ((text (content) (render-markdown-inlines content resolver)))
      (ecase kind
        (:heading
         (destructuring-bind (level content &key id) arguments
           (format nil "~@[<a id=\"~A\"></a>~%~%~]~A ~A~%"
                   id (make-string level :initial-element #\#) (text content))))
        (:paragraph
         (destructuring-bind (content &key id) arguments
           (format nil "~@[<a id=\"~A\"></a>~%~%~]~A~%" id (text content))))
        (:gallery
         (destructuring-bind (summary thumbnails) arguments
           (format nil "~A ~A~%" (text summary) (text (join-inlines thumbnails " ")))))
        (:table
         (destructuring-bind (header rows &key align class row-headers repeat-header) arguments
           (declare (ignore class row-headers))
           (let ((columns (length (or header (first rows)))))
             (with-output-to-string (stream)
               ;; Repository viewers cannot pin the column labels on scroll.
               (flet ((start-table ()
                        (if header
                            (write-string (markdown-table-row header resolver) stream)
                            (format stream "|~{~A~}~%" (make-list columns :initial-element " |")))
                        (format stream "|~{~:[---~;--:~]|~}~%"
                                (loop for index below columns
                                      collect (eq :right (nth index align))))))
                 (start-table)
                 (loop for row in rows for n from 0
                       when (and repeat-header (plusp n) (zerop (mod n repeat-header)))
                         do (terpri stream) (start-table)
                       do (write-string (markdown-table-row row resolver) stream)))))))
        (:image
         (destructuring-bind (target alt &key caption poster size enlarge) arguments
           (declare (ignore poster size enlarge))
           (format nil "![~A](~A)~%~@[~%*~A*~%~]"
                   (markdown-text alt) (funcall resolver target)
                   (and caption (text caption)))))
        (:video
         (destructuring-bind (target label) arguments
           (format nil "[~A](~A)~%" (markdown-text label) (funcall resolver target))))
        (:details
         (destructuring-bind (summary body) arguments
           (let ((fence (code-fence body)))
             (format nil "<details><summary>~A</summary>~%~%~A~%~A~A~%~%</details>~%"
                     (text summary) fence (fresh-line-text body) fence))))
        (:list
         (format nil "~{- ~A~%~}" (mapcar #'text (first arguments))))
        (:about
         (destructuring-bind (summary items) arguments
           (format nil "<details><summary>~A</summary>~%~%~{- ~A~%~}~%</details>~%"
                   (text summary) (mapcar #'text items))))
        (:disclosure
         (destructuring-bind (summary blocks &key id site-heading) arguments
           (declare (ignore site-heading))
           ;; Some repository viewers cannot navigate to a hidden anchor.
           (format nil "~@[<a id=\"~A\"></a>~%~%~]<details><summary>~A</summary>~%~%~{~A~^~%~}~%</details>~%"
                   id (text summary) (mapcar (lambda (child) (render-markdown-block child resolver)) blocks))))
        (:navigation
         (destructuring-bind (label links &key context) arguments
           (declare (ignore label context))
           (format nil "~A~%" (text (join-inlines links " · ")))))
        (:screen
         (destructuring-bind (rows caption) arguments
           (let ((body (format nil "~{~A~^~%~}" (mapcar #'inline-text rows))))
             (format nil "~A~%~A~A~%~%~A~%" (code-fence body) (fresh-line-text body) (code-fence body) (text caption)))))
        (:exchange
         (destructuring-bind (rows caption) arguments
           (format nil "~:{~D. **~A** ~A~%~}~%~A~%"
                   (loop for row in rows for number from 1
                         collect (list number (first row) (text (exchange-row-inlines row))))
                   (text caption))))
        (:code-block
         (let* ((body (first arguments))
                (fence (code-fence body)))
           (format nil "~A~%~A~A~%" fence (fresh-line-text body) fence)))))))

(defun render-markdown (document from-directory)
  (let ((resolver (make-resolver :markdown from-directory)))
    (format nil "~{~A~^~%~}~:[~;~%~]"
            (mapcar (lambda (block) (render-markdown-block block resolver))
                    (document-blocks document))
            (document-blank-line-at-end document))))

(defun html-escape (text)
  (with-output-to-string (stream)
    (loop for character across (princ-to-string text)
          do (case character
               (#\& (write-string "&amp;" stream))
               (#\< (write-string "&lt;" stream))
               (#\> (write-string "&gt;" stream))
               (#\" (write-string "&quot;" stream))
               (#\' (write-string "&#39;" stream))
               (t (write-char character stream))))))

(defun html-outcome-badge (outcome &optional title)
  (format nil "<span class=\"outcome outcome-~(~A~)\"~@[ title=\"~A\"~]>~@[~A ~]~A</span>"
          (html-escape (string-downcase (princ-to-string outcome)))
          (and title (html-escape title))
          (cdr (assoc outcome *outcome-markers*))
          (html-escape (outcome-label outcome))))

(defun render-html-inlines (content resolver)
  (with-output-to-string (stream)
    (dolist (node (ensure-inlines content))
      (if (stringp node)
          (write-string (html-escape node) stream)
          (destructuring-bind (kind &rest arguments) node
            (flet ((inner (items) (render-html-inlines items resolver)))
              (ecase kind
                (:verbatim (write-string (html-escape (first arguments)) stream))
                (:strong (format stream "<strong>~A</strong>" (inner arguments)))
                (:em (format stream "<em>~A</em>" (inner arguments)))
                (:code (if (first arguments)
                           (format stream "<code>~A</code>" (html-escape (first arguments)))
                           (write-string "—" stream)))
                (:sub (format stream "<small>~A</small>" (inner arguments)))
                (:span (destructuring-bind ((&key class title label) &rest content) arguments
                         (format stream "<span~@[ class=\"~A\"~]~@[ title=\"~A\"~]~@[ role=\"group\" aria-label=\"~A\"~]>~A</span>"
                                 (and class (html-escape class)) (and title (html-escape title))
                                 (and label (html-escape label)) (inner content))))
                (:anchor (format stream "<a id=\"~A\"></a>" (html-escape (first arguments))))
                (:br (write-string "<br>" stream))
                ((:marker :outcome) (write-string (html-outcome-badge (first arguments) (second arguments)) stream))
                (:thumbnail (destructuring-bind (target alt &optional link) arguments
                              (let ((source (html-escape (funcall resolver target)))
                                    (href (and link (funcall resolver link))))
                                (if href
                                    (format stream "<a class=\"thumbnail\" href=\"~A\"><img src=\"~A\" alt=\"~A\" width=\"~D\" loading=\"lazy\"></a>"
                                            (html-escape href) source (html-escape alt) *thumbnail-width*)
                                    (format stream "<img class=\"thumbnail\" src=\"~A\" alt=\"~A\" width=\"~D\" loading=\"lazy\">"
                                            source (html-escape alt) *thumbnail-width*)))))
                (:link (let ((href (funcall resolver (first arguments)))
                             (text (inner (rest arguments))))
                         (if href
                             (format stream "<a href=\"~A\">~A</a>" (html-escape href) text)
                             (write-string text stream)))))))))))

(defun html-id-attribute (id)
  (if id (format nil " id=\"~A\"" (html-escape id)) ""))

(defun render-html-table (header rows align resolver &key class row-headers)
  (flet ((cells (tag cells &optional row-header)
           (format nil "~{~A~}"
                   (loop for cell in cells
                         for index from 0
                         for cell-tag = (if (and row-header (zerop index)) "th" tag)
                         collect (format nil "<~A~:[~; class=\"num\"~]~@[ scope=\"~A\"~]>~A</~A>"
                                         cell-tag (eq :right (nth index align))
                                         (cond ((string= tag "th") "col")
                                               ((string= cell-tag "th") "row"))
                                         (render-html-inlines cell resolver) cell-tag)))))
    (with-output-to-string (stream)
      (format stream "<div class=\"table-wrap~@[ ~A-wrap~]\" tabindex=\"0\"><table~@[ class=\"~A\"~]>~%"
              (and class (html-escape class)) (and class (html-escape class)))
      (when header
        (format stream "<thead><tr>~A</tr></thead>~%" (cells "th" header)))
      (format stream "<tbody>~%")
      (dolist (row rows)
        (format stream "<tr>~A</tr>~%" (cells "td" row row-headers)))
      (format stream "</tbody></table></div>~%"))))

(defun wrap-words (text width lines)
  "Break TEXT into at most LINES lines of WIDTH characters."
  (let ((rows '()) (row ""))
    (dolist (word (loop for word in (uiop:split-string text :separator '(#\Space))
                        append (loop for start from 0 below (max 1 (length word)) by width
                                     collect (subseq word start (min (length word) (+ start width))))))
      (cond ((string= row "") (setf row word))
            ((<= (+ (length row) 1 (length word)) width) (setf row (format nil "~A ~A" row word)))
            (t (push row rows) (setf row word))))
    (setf rows (nreverse (cons row rows)))
    (if (> (length rows) lines)
        (append (subseq rows 0 (1- lines))
                (list (let ((last (nth (1- lines) rows)))
                        (concatenate 'string (subseq last 0 (min (length last) (1- width))) "…"))))
        rows)))

(defun exchange-route (who)
  "The lanes an arrow joins. Lane 0 is the person, 1 the terminal and 2 the program."
  (flet ((starts (prefix) (uiop:string-prefix-p prefix who)))
    (cond ((starts "Person") (values 0 1))
          ((starts "Client receives") (values 1 1))
          ((or (starts "Program") (starts "Server sends")) (values 2 1))
          ((starts "Server reads") (values 2 2))
          ((or (starts "Terminal") (starts "Client")) (values 1 2))
          (t (values 1 1)))))

(defun compact-parameter-digits (text)
  ;; Spaces delimit bytes in the printed CSI notation, including digits
  ;; within a parameter. Never join hex octets or literal input text.
  (if (uiop:string-prefix-p "ESC [ " text)
      (with-output-to-string (out)
        (loop for ch across text for i from 0
              unless (and (char= ch #\Space) (< 0 i (1- (length text)))
                          (digit-char-p (char text (1- i))) (digit-char-p (char text (1+ i))))
                do (write-char ch out)))
      text))

(defun exchange-svg (rows)
  (let* ((routes (mapcar (lambda (row) (multiple-value-list (exchange-route (first row)))) rows))
         (network (some (lambda (row) (or (search "Client" (first row)) (search "Server" (first row)))) rows))
         (person (find 0 routes :key #'first))
         (width 360)
         (lanes (if person '(45 180 315) '(nil 90 270)))
         (y 44)
         (body (make-string-output-stream)))
    (loop for row in rows
          for number from 1
          for (from to) in routes
          for x1 = (nth from lanes)
          for x2 = (nth to lanes)
          for state = (= from to)
          ;; Keep every state centred on its actor. Group digits in long
          ;; commands for the drawing. The list keeps the individual bytes.
          for label = (or (second row) (third row) "")
          for room = (if state
                         (floor (- (* 2 (min x1 (- width x1))) 18) 8.5)
                         (if person 20 32))
          for lines = (wrap-words (if (and (second row) (> (length label) room))
                                      (compact-parameter-digits label)
                                      label)
                                  room 5)
          for box = (+ 14 (* 8.5 (reduce #'max lines :key #'length)))
          for middle = (/ (+ x1 x2) 2)
          for top = y
          do (incf y (* 17 (length lines)))
             (when (or state (= from 0))
               (format body "<rect class=\"~:[key~;state~]\" x=\"~,1F\" y=\"~D\" width=\"~,1F\" height=\"~D\" rx=\"5\"/>"
                       state (- middle (/ box 2)) (- top 2) box (+ 8 (* 17 (length lines)))))
             (loop for line in lines for offset from 1
                   do (format body "<text x=\"~,1F\" y=\"~D\">~A</text>" middle (- (+ top (* 17 offset)) 2) (html-escape line)))
             ;; Match the numbers in the step list even when the step
             ;; shows local data on one lane and has no outgoing arrow.
             (incf y (if state 19 14))
             (unless state
               (let ((tip (if (< x1 x2) (- x2 2) (+ x2 2))) (back (if (< x1 x2) (- x2 11) (+ x2 11))))
                 (format body "<line class=\"arrow\" x1=\"~D\" y1=\"~D\" x2=\"~D\" y2=\"~D\"/><path class=\"head\" d=\"M~D ~D L~D ~D L~D ~D Z\"/>"
                         x1 y back y tip y back (- y 5) back (+ y 5))))
             (format body "<circle cx=\"~D\" cy=\"~D\" r=\"9\"/><text class=\"number\" x=\"~D\" y=\"~D\">~D</text>"
                     x1 y x1 (+ y 4) number)
             (incf y 26))
    (with-output-to-string (stream)
      (format stream "<svg viewBox=\"0 0 ~D ~D\" aria-hidden=\"true\">" width y)
      (loop for x in lanes
            for name in (if network '("Person" "Client" "Server") '("Person" "Terminal" "Program"))
            when x
              do (format stream "<line class=\"lane\" x1=\"~D\" y1=\"28\" x2=\"~D\" y2=\"~D\"/><rect class=\"actor\" x=\"~D\" y=\"2\" width=\"84\" height=\"26\" rx=\"5\"/><text class=\"name\" x=\"~D\" y=\"19\">~A</text>"
                         x x y (- x 42) x name))
      (write-string (get-output-stream-string body) stream)
      (write-string "</svg>" stream))))

(defun exchange-row-inlines (row &key html)
  (destructuring-bind (who bytes meaning) row
    (declare (ignore who))
    (if (and html bytes meaning)
        (inlines (list :code bytes) " " (list :span '(:class "meaning") meaning))
        (inlines (and bytes (list :code bytes)) (and bytes meaning ". ") meaning))))

(defun render-html-image (resolver target alt &key caption poster size enlarge)
  (let ((source (html-escape (funcall resolver target)))
        (label (html-escape alt))
        (description (and caption (render-html-inlines caption resolver))))
    (with-output-to-string (stream)
      (flet ((image (url &optional class)
               (format stream "<img~@[ class=\"~A\"~] src=\"~A\" alt=\"~A\"~@[ width=\"~D\"~]~@[ height=\"~D\"~] loading=\"lazy\">"
                       class url label (first size) (second size))))
        ;; Keep the control above the frame so enlarging a capture leaves the
        ;; switch in place. Only the frame scrolls, even in a long guide.
        (if enlarge
            (format stream "<figure class=\"capture\"><figcaption>~@[<span>~A</span>~]<label><input type=\"checkbox\"> Enlarge image</label></figcaption><div class=\"capture-frame\">"
                    description)
            (write-string "<figure>" stream))
        (if poster
            (progn
              (image source "motion")
              (image (html-escape (funcall resolver poster)) "motion-poster")
              (write-string "<details class=\"motion-play\"><summary>Play the animation</summary>" stream)
              (image source)
              (write-string "</details>" stream))
            (image source))
        (if enlarge
            (write-string "</div>" stream)
            (when description (format stream "<figcaption>~A</figcaption>" description)))
        (format stream "</figure>~%")))))

(defun render-html-block (block resolver)
  (destructuring-bind (kind &rest arguments) block
    (flet ((text (content) (render-html-inlines content resolver)))
      (ecase kind
        (:heading
         (destructuring-bind (level content &key id) arguments
           (format nil "<h~D~A>~A</h~D>~%" level (html-id-attribute id) (text content) level)))
        (:paragraph
         (destructuring-bind (content &key id) arguments
           (format nil "<p~A>~A</p>~%" (html-id-attribute id) (text content))))
        (:gallery
         (destructuring-bind (summary thumbnails) arguments
           (with-output-to-string (stream)
             (format stream "<details class=\"gallery\"><summary>~A <small>(~D image~:P)</small></summary>~%<div>~%"
                     (text summary) (length thumbnails))
             (loop for thumbnail in thumbnails for number from 1
                   do (format stream "<figure>~A<figcaption>~D. ~A</figcaption></figure>~%"
                              (text thumbnail) number (html-escape (third thumbnail))))
             (format stream "</div></details>~%"))))
        (:table
         (destructuring-bind (header rows &key align class row-headers repeat-header) arguments
           (declare (ignore repeat-header))
           (render-html-table header rows align resolver :class class :row-headers row-headers)))
        (:image (apply #'render-html-image resolver arguments))
        (:video
         (destructuring-bind (target label) arguments
           (format nil "<figure><video controls preload=\"metadata\" src=\"~A\" aria-label=\"~A\"></video><figcaption>~A</figcaption></figure>~%"
                   (html-escape (funcall resolver target)) (html-escape label) (html-escape label))))
        (:details
         (destructuring-bind (summary body) arguments
           (format nil "<details><summary>~A</summary><pre class=\"screen\">~A</pre></details>~%"
                   (text summary) (html-escape body))))
        (:list
         (format nil "<ul>~%~{<li>~A</li>~%~}</ul>~%" (mapcar #'text (first arguments))))
        (:about
         (destructuring-bind (summary items) arguments
           (format nil "<details class=\"about\"><summary>~A</summary>~%<ul>~%~{<li>~A</li>~%~}</ul>~%</details>~%"
                   (text summary) (mapcar #'text items))))
        (:disclosure
         (destructuring-bind (summary blocks &key id site-heading) arguments
           (let ((body (mapcar (lambda (child) (render-html-block child resolver)) blocks)))
             (if site-heading
                 (format nil "<h3~A>~A</h3>~%~{~A~}" (html-id-attribute id) (text site-heading) body)
                 (format nil "<details~A><summary>~A</summary>~%~{~A~}</details>~%"
                         (html-id-attribute id)
                         (if id (format nil "<h3>~A</h3>" (text summary)) (text summary))
                         body)))))
        (:navigation
         (destructuring-bind (label links &key context) arguments
           (format nil "<nav class=\"page-nav\" aria-label=\"~A\">~@[<strong>~A</strong>~]<ul>~{<li>~A</li>~}</ul></nav>~%"
                   (html-escape label) (and context (html-escape context)) (mapcar #'text links))))
        (:screen
         (destructuring-bind (rows caption) arguments
           (format nil "<figure class=\"illustration\"><pre class=\"screen\" tabindex=\"0\">~{~A~%~}</pre><figcaption>~A</figcaption></figure>~%"
                   (mapcar #'text rows) (text caption))))
        (:exchange
         (destructuring-bind (rows caption) arguments
           (format nil "<figure class=\"illustration\"><div class=\"exchange\">~A<ol>~:{<li><strong>~A</strong> ~A</li>~}</ol></div><figcaption>~A</figcaption></figure>~%"
                   (exchange-svg rows)
                   (loop for row in rows collect (list (html-escape (first row)) (text (exchange-row-inlines row :html t))))
                   (text caption))))
        (:code-block
         (format nil "<pre><code>~A</code></pre>~%" (html-escape (first arguments))))))))

(defun render-html-body (document from-directory)
  (let ((resolver (make-resolver :html from-directory)))
    (format nil "~{~A~}"
            (mapcar (lambda (block) (render-html-block block resolver))
                    (document-blocks document)))))
