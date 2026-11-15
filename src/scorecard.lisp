(in-package #:ttest)

(defparameter *n-min* 10)

(defparameter *score-sets*
  '((:headline "headline" (:verified))
    (:provisional "provisional" (:verified :verified-provisional :draft))))

(defparameter *tallied-outcomes*
  '(:pass :fail :deviant :unsupported :refused-by-policy :unobservable :error))

(defun ratio-or-nil (numerator denominator)
  (and (plusp denominator) (/ numerator denominator)))

(defun score-row (label entries)
  (let ((counts (make-hash-table))
        (not-applicable 0)
        (determinable 0))
    (loop for (outcome required) in entries
          do (incf (gethash outcome counts 0))
             (case outcome
               ((:pass :fail :deviant) (incf determinable))
               (:unsupported (if (eq required t)
                                 (incf determinable)
                                 (incf not-applicable)))
               (:not-applicable (incf not-applicable))))
    (let ((n (length entries)))
      (append (list :label label
                    :n n
                    :not-applicable not-applicable
                    :determinable determinable
                    :det-score (ratio-or-nil (gethash :pass counts 0) determinable)
                    :coverage (ratio-or-nil determinable (- n not-applicable))
                    :reliable (>= determinable *n-min*))
              (loop for outcome in *tallied-outcomes*
                    append (list outcome (gethash outcome counts 0)))))))

(defun overriding-standards (catalog standard-id)
  (loop for entry in (effective-behaviours catalog standard-id)
        when (resolved-overridden-in entry)
          collect (cons (behaviour-id (resolved-behaviour entry)) (resolved-overridden-in entry))))

(defun find-override (catalog behaviour-id standard-id)
  (and standard-id
       (find behaviour-id (gethash standard-id (catalog-overrides catalog))
             :key #'override-of :test #'string=)))

(defun plain-fields (behaviour override)
  (flet ((pick (override-reader behaviour-reader)
           (or (and override (funcall override-reader override))
               (and behaviour (funcall behaviour-reader behaviour)))))
    (list :plain-title (or (pick #'override-plain-title #'behaviour-plain-title)
                           (and behaviour (behaviour-title behaviour)))
          :explain (or (pick #'override-explain #'behaviour-explain)
                       (pick #'override-description #'behaviour-description))
          :you-should-see (pick #'override-you-should-see #'behaviour-you-should-see)
          :exemplar (pick #'override-exemplar #'behaviour-exemplar))))

(defun behaviour-results (run id)
  (remove id (run-results run) :key #'result-behaviour-id :test-not #'string=))

(defun assumed-plain-title (catalog id overridden)
  (let ((behaviour (gethash id (catalog-behaviours catalog))))
    (getf (plain-fields behaviour
                        (find-override catalog id (cdr (assoc id overridden :test #'string=))))
          :plain-title)))

(defun unmet-assumptions (catalog behaviour outcomes overridden)
  (loop for assumed in (and behaviour (behaviour-assumes behaviour))
        for scored = (assoc assumed outcomes :test #'string=)
        unless (eq (cdr scored) :pass)
          collect (list :id assumed
                        :plain-title (or (assumed-plain-title catalog assumed overridden) assumed)
                        :outcome (cdr scored)
                        :scored (and scored t))))

(defun catalog-reading-rank (catalog id)
  (let* ((behaviour (gethash id (catalog-behaviours catalog)))
         (home (and behaviour (behaviour-home behaviour)))
         (order (catalog-standard-order catalog)))
    (list (or (and home (position home order :test #'string=)) (length order))
          (or (and home (position id (own-behaviours catalog home)
                                  :key #'behaviour-id :test #'string=))
              0))))

(defun reading-order< (left right)
  (loop for a in left
        for b in right
        when (< a b) return t
        when (> a b) return nil))

(defun scored-behaviours (run catalog)
  (let* ((overridden (overriding-standards catalog (run-standard-id run)))
         (outcomes (behaviour-outcomes run))
         (entries
           (loop for (id . outcome) in outcomes
                 for behaviour = (gethash id (catalog-behaviours catalog))
                 for overridden-in = (cdr (assoc id overridden :test #'string=))
                 collect (list* :id id
                                :home (and behaviour (behaviour-home behaviour))
                                :overridden-in overridden-in
                                :row (or overridden-in (and behaviour (behaviour-home behaviour)))
                                :status (if behaviour (behaviour-status behaviour) :unknown)
                                :required (if behaviour (behaviour-required behaviour) t)
                                :outcome outcome
                                :results (behaviour-results run id)
                                :unmet-assumptions (unmet-assumptions catalog behaviour outcomes overridden)
                                (plain-fields behaviour (find-override catalog id overridden-in))))))
    (stable-sort entries #'reading-order<
                 :key (lambda (entry) (catalog-reading-rank catalog (getf entry :id))))))

(defun subject-plain-fields (catalog subject-id)
  (let ((subject (gethash subject-id (catalog-subjects catalog))))
    (list :subject-title (or (and subject (subject-plain-title subject)) subject-id)
          :subject-explain (and subject (subject-explain subject)))))

(defun set-rows (standard-id order behaviours statuses)
  (let ((members (remove-if-not (lambda (entry) (member (getf entry :status) statuses))
                                behaviours)))
    (flet ((entries (selected)
             (mapcar (lambda (entry) (list (getf entry :outcome) (getf entry :required)))
                     selected)))
      (cons (score-row standard-id (entries members))
            (loop for home in order
                  for own = (remove home members :key (lambda (entry) (getf entry :row))
                                                 :test-not #'equal)
                  when (or own (string= home standard-id))
                    collect (score-row (format nil "~A (own)" home) (entries own)))))))

(defun score-run (run catalog)
  (let* ((standard-id (run-standard-id run))
         (order (linearize catalog standard-id))
         (behaviours (scored-behaviours run catalog)))
    (append (list :run-id (run-id run)
                  :subject (run-subject run)
                  :version (run-version run))
            (subject-plain-fields catalog (run-subject run))
            (list :standard standard-id
                  :standard-name (standard-name (find-standard catalog standard-id))
                  :nixpkgs (run-nixpkgs run)
                  :catalog-rev (run-catalog-rev run)
                  :backend (run-backend run)
                  :probe (run-probe run))
            (loop for (key nil statuses) in *score-sets*
                  append (list key (set-rows standard-id order behaviours statuses)))
            (list :behaviours behaviours))))

(defun format-percent (ratio)
  (if (integerp (* 100 ratio))
      (format nil "~D%" (* 100 ratio))
      (format nil "~,1F%" (* 100 ratio))))

(defun format-det-score (row)
  (let ((score (getf row :det-score))
        (determinable (getf row :determinable)))
    (cond ((null score) "—")
          ((getf row :reliable)
           (format nil "~A (~D/~D)" (format-percent score) (getf row :pass) determinable))
          (t
           (format nil "— (~D/~D, n<~D)" (getf row :pass) determinable *n-min*)))))

(defun format-coverage (row)
  (let ((coverage (getf row :coverage)))
    (if coverage
        (format nil "~A (~D/~D)" (format-percent coverage)
                (getf row :determinable)
                (- (getf row :n) (getf row :not-applicable)))
        "—")))

(defun print-rows (rows stream)
  (format stream "  ~28A ~18A ~16A ~5@A ~5@A ~5@A ~5@A ~5@A ~5@A ~5@A ~5@A~%"
          "" "det-score" "coverage" "n" "pass" "fail" "dev" "unsup" "unobs" "n/a" "err")
  (dolist (row rows)
    (format stream "  ~28A ~18A ~16A ~5D ~5D ~5D ~5D ~5D ~5D ~5D ~5D~%"
            (getf row :label) (format-det-score row) (format-coverage row)
            (getf row :n) (getf row :pass) (getf row :fail) (getf row :deviant)
            (getf row :unsupported) (getf row :unobservable)
            (getf row :not-applicable) (getf row :error))))

(defun print-probe (probe stream)
  (format stream "probe: DA1 ~:[none~;~:*~A~]  DA2 ~:[none~;~:*~A~]  XTVERSION ~:[none~;~:*~A~]  geometry ~:[unknown~;~:*~{~D×~D~}~@[ (~(~A~))~]~]~%"
          (getf probe :da1) (getf probe :da2) (getf probe :xtversion)
          (getf probe :geometry) (getf probe :geometry-source))
  (format stream "wire claims (reported, not scored): DA1 ~:[none~;~:*~A~]~%"
          (getf probe :da1)))

(defun print-scorecard (score stream)
  (format stream "ttest scorecard: ~A~@[ ~A~] against ~A~%"
          (getf score :subject) (getf score :version) (getf score :standard))
  (format stream "run ~A  backend ~:[unknown~;~:*~(~A~)~]  nixpkgs ~:[unknown~;~:*~A~]  catalog ~A~%"
          (getf score :run-id) (getf score :backend) (getf score :nixpkgs) (getf score :catalog-rev))
  (print-probe (getf score :probe) stream)
  (loop for (key label statuses) in *score-sets*
        do (format stream "~%~A set (~{~(~A~)~^ + ~})~%" label statuses)
           (print-rows (getf score key) stream))
  (format stream "~%behaviours~%")
  (dolist (entry (getf score :behaviours))
    (format stream "  ~16A ~50A ~(~A~)~@[, overridden in ~A~]~%"
            (string-downcase (getf entry :outcome)) (getf entry :id) (getf entry :status)
            (getf entry :overridden-in)))
  (let ((mismatches (getf score :known-mismatches :absent)))
    (unless (eq mismatches :absent)
      (format stream "~%known-gap ratchet: ~:[no mismatches~;~:*~D mismatch~:*~[es~;~:;es~]~]~%"
              (and mismatches (length mismatches)))
      (loop for (test-id expected actual) in mismatches
            do (format stream "  ~A expected ~(~A~), got ~(~A~)~%" test-id expected actual))))
  score)


(defparameter *outcome-markers*
  '((:pass . "✅") (:fail . "❌") (:deviant . "⚠️") (:unsupported . "🚫")
    (:refused-by-policy . "🔒") (:unobservable . "❔") (:not-applicable . "➖") (:error . "💥")))

(defparameter *measure-explanations*
  '("**Det-score** is the share of behaviours with a definite answer that passed: passes divided by passes, failures, documented deviations and missing required features. It shows as — when fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead."
    "**Coverage** is the share of the behaviours that apply to this terminal whose outcome could be determined at all; the rest could not be observed or the test hit an error."
    "The **headline set** counts only behaviours whose sources have been checked and verified; the **provisional set** also counts behaviours still being verified, so it is larger and less certain."
    "Each table has one row for the whole standard and one row per standard its behaviours come from; *(own)* marks the behaviours that standard defines itself or changes for this one, and another standard appears only when it contributes behaviours to that set. The columns count behaviours: *n* in the set, then *pass*, *fail*, *dev* (deviates in a documented way), *unsup* (a required feature is missing), *unobs* (could not be observed), *n/a* (does not apply to this terminal) and *err* (the test could not run)."
    "The **probe** records what the terminal said about itself when asked (its device attributes, version and screen size); it is reported, never scored."))

(defun outcome-marker (outcome)
  (or (cdr (assoc outcome *outcome-markers*)) ""))

(defun markdown-cell (text)
  (with-output-to-string (stream)
    (loop for character across (princ-to-string text)
          do (case character
               (#\| (write-string "\\|" stream))
               (#\Newline (write-char #\Space stream))
               (t (write-char character stream))))))

(defun markdown-text (text)
  (with-output-to-string (stream)
    (loop for character across (princ-to-string text)
          do (case character
               ((#\\ #\* #\_ #\[ #\] #\`) (write-char #\\ stream) (write-char character stream))
               (#\< (write-string "&lt;" stream))
               (#\> (write-string "&gt;" stream))
               (#\& (write-string "&amp;" stream))
               (t (write-char character stream))))))

(defun markdown-code (text)
  (if text
      (let ((fence (if (find #\` (princ-to-string text)) "``" "`")))
        (format nil "~A~A~A" fence (substitute #\Space #\Newline (princ-to-string text)) fence))
      "—"))

(defun markdown-cell-code (text)
  (markdown-cell (markdown-code text)))

(defun markdown-outcome (outcome)
  (format nil "~@[~A ~]~(~A~)" (cdr (assoc outcome *outcome-markers*)) outcome))

(defun first-sentence (text)
  (let ((end (search ". " text)))
    (if end (subseq text 0 (1+ end)) text)))

(defun behaviour-anchor (id)
  (substitute #\- #\/ (string-downcase id)))

(defun override-anchor (standard-id)
  (format nil "in-~A" standard-id))

(defun url-path (path)
  (with-output-to-string (stream)
    (loop for octet across (sb-ext:string-to-octets path :external-format :utf-8)
          for character = (code-char octet)
          do (if (or (and (< octet 128) (alphanumericp character)) (find character "-._~/"))
                 (write-char character stream)
                 (format stream "%~2,'0X" octet)))))

(defun parent-steps (depth)
  (format nil "~{~A~}" (make-list depth :initial-element "../")))

(defun card-root-prefix (card-directory)
  (let ((relative (and card-directory (uiop:subpathp card-directory (system-root)))))
    (if relative
        (parent-steps (length (rest (pathname-directory relative))))
        "../../")))

(defun page-link (path &optional anchor)
  (format nil "~A~@[#~A~]" (url-path path) anchor))

(defun library-page-link (prefix behaviour-id &optional overridden-in)
  (page-link (format nil "~Alibrary/~A/README.md" prefix behaviour-id)
             (and overridden-in (override-anchor overridden-in))))

(defun pattern-parameter-text (element)
  (cond ((integerp element) (princ-to-string element))
        ((null element) "")
        ((eq element :int) "n")
        ((eq element :any) "x")
        ((eq element :*) "…")
        ((and (consp element) (eq (first element) :one-of))
         (format nil "~{~A~^|~}" (rest element)))
        ((consp element) (format nil "~{~A~^:~}" (mapcar #'pattern-parameter-text element)))
        (t (princ-to-string element))))

(defun pattern-payload-text (payload)
  (cond ((stringp payload) payload)
        ((and (consp payload) (eq (first payload) :prefix)) (format nil "~A…" (second payload)))
        (t "…")))

(defun pattern-text (pattern)
  (handler-case
      (destructuring-bind (kind &key (private "") (params nil params-p) (intermediate "") final
                                  payload &allow-other-keys)
          pattern
        (case kind
          (:csi (format nil "CSI ~A~A~A~@[~A~]" private
                        (if params-p
                            (format nil "~{~A~^;~}" (mapcar #'pattern-parameter-text params))
                            "…")
                        intermediate final))
          ((:dcs :osc :apc) (format nil "~A ~A" (symbol-name kind) (pattern-payload-text payload)))
          (:esc (format nil "ESC ~A~@[~A~]" intermediate final))
          (t (format nil "~A~@[ ~A~]" (symbol-name kind)
                     (and payload (pattern-payload-text payload))))))
    (error () (prin1-to-string pattern))))

(defun sequence-text (form)
  (handler-case
      (destructuring-bind (kind &rest arguments) form
        (case kind
          (:csi (destructuring-bind (params final &key name) arguments
                  (format nil "~@[~A: ~]CSI ~@[~A ~]~A" name (and (plusp (length params)) params)
                          final)))
          (:esc (format nil "ESC ~{~A~}" arguments))
          ((:dcs :osc :apc) (format nil "~A ~A ST" (symbol-name kind) (first arguments)))
          (:text (prin1-to-string (first arguments)))
          (:c0 (format nil "~{~A~^ ~}" (mapcar #'symbol-name arguments)))
          (:bytes (format nil "~{~2,'0X~^ ~}" arguments))
          (:repeat (format nil "~D × (~{~A~^, ~})"
                           (first arguments) (mapcar #'sequence-text (rest arguments))))
          (t (prin1-to-string form))))
    (error () (prin1-to-string form))))

(defun position-text (row col)
  (format nil "row ~A, column ~A" row col))

(defun quoted-text (text)
  (format nil "“~A”" (markdown-text text)))

(defun cell-text (text)
  (cond ((null text) "nothing (it is outside the screen)")
        ((string= text " ") "an empty cell")
        ((string= text "") "the right half of a wide character")
        (t (quoted-text text))))

(defun expected-grid-clause-text (clause)
  (destructuring-bind (kind &rest arguments) clause
    (case kind
      (:row (format nil "row ~A to read ~A" (first arguments) (quoted-text (second arguments))))
      (:cell (format nil "the cell at ~A to hold ~A"
                     (position-text (first arguments) (second arguments)) (cell-text (third arguments))))
      (:cursor (format nil "the cursor at ~A" (position-text (first arguments) (second arguments))))
      (t (markdown-code (prin1-to-string clause))))))

(defun observed-grid-clause-text (clause)
  (destructuring-bind (kind &rest arguments) clause
    (case kind
      (:row (let ((text (second arguments)))
              (cond ((null text) (format nil "row ~A is outside the screen" (first arguments)))
                    ((string= text "") (format nil "row ~A was blank" (first arguments)))
                    (t (format nil "row ~A read ~A" (first arguments) (quoted-text text))))))
      (:cell (format nil "the cell at ~A held ~A"
                     (position-text (first arguments) (second arguments)) (cell-text (third arguments))))
      (:cursor (if (first arguments)
                   (format nil "the cursor was at ~A" (position-text (first arguments) (second arguments)))
                   "the cursor position was unknown"))
      (t (markdown-code (prin1-to-string clause))))))

(defun human-pattern-parameter (element)
  (cond ((integerp element) (spaced-characters (princ-to-string element)))
        ((null element) "")
        ((eq element :int) "n")
        ((eq element :any) "x")
        ((eq element :*) "…")
        ((and (consp element) (eq (first element) :one-of))
         (format nil "(~{~A~^ or ~})" (mapcar #'human-pattern-parameter (rest element))))
        ((consp element) (format nil "~{~A~^ : ~}" (mapcar #'human-pattern-parameter element)))
        (t (princ-to-string element))))

(defun human-pattern-payload (payload)
  (cond ((stringp payload) (spaced-characters payload))
        ((and (consp payload) (eq (first payload) :prefix))
         (format nil "~A …" (spaced-characters (second payload))))
        (t "…")))

(defun human-pattern (pattern)
  (handler-case
      (destructuring-bind (kind &key (private "") (params nil params-p) (intermediate "") final
                                  payload &allow-other-keys)
          pattern
        (flet ((spelled (&rest parts)
                 (format nil "~{~A~^ ~}" (remove "" parts :test #'string=))))
          (case kind
            (:csi (spelled "ESC ["
                           (spaced-characters private)
                           (if params-p
                               (format nil "~{~A~^ ; ~}" (mapcar #'human-pattern-parameter params))
                               "…")
                           (spaced-characters intermediate)
                           (if final (spaced-characters (string final)) "")))
            (:dcs (spelled "ESC P" (human-pattern-payload payload) "ESC \\"))
            (:osc (spelled "ESC ]" (human-pattern-payload payload) "ESC \\"))
            (:apc (spelled "ESC _" (human-pattern-payload payload) "ESC \\"))
            (:esc (spelled "ESC" (spaced-characters intermediate)
                           (if final (spaced-characters (string final)) "")))
            (t (pattern-text pattern)))))
    (error () (pattern-text pattern))))

(defun expectation-text (expected)
  (case (first expected)
    (:cursor (format nil "the terminal to report the cursor at ~A"
                     (position-text (second expected) (third expected))))
    (:reply (format nil "an answer like ~A" (markdown-code (human-pattern (second expected)))))
    (:no-reply "no answer")
    (:grid (format nil "~{~A~^, and ~}" (mapcar #'expected-grid-clause-text (rest expected))))
    (t (markdown-code (prin1-to-string expected)))))

(defun observation-text (observed)
  (case (first observed)
    (:cursor (format nil "it reported ~A" (position-text (second observed) (third observed))))
    (:reply (if (rest observed)
                (format nil "it answered ~{~A~^, then ~}"
                        (mapcar (lambda (reply) (markdown-code (human-reply reply))) (rest observed)))
                "it gave no answer"))
    (:no-reply "it gave no answer")
    (:grid (format nil "~{~A~^, and ~}" (mapcar #'observed-grid-clause-text (rest observed))))
    ((nil) "nothing was observed")
    (t (markdown-code (prin1-to-string observed)))))

(defun failure-text (expected observed)
  (cond ((null expected) "the test failed")
        ((and (eq (first expected) :grid) (eq (first observed) :grid))
         (format nil "~{~A~^; ~}"
                 (loop for wanted in (rest expected)
                       for found in (rest observed)
                       unless (equal wanted found)
                         collect (format nil "expected ~A; ~A" (expected-grid-clause-text wanted)
                                         (observed-grid-clause-text found)))))
        (t (format nil "expected ~A; ~A" (expectation-text expected) (observation-text observed)))))

(defun result-problem-text (result)
  (let ((note (and (result-note result) (markdown-text (result-note result)))))
    (case (result-outcome result)
      (:fail (failure-text (result-expected result) (result-observed result)))
      (:unsupported "the terminal did not answer at all, so it does not support this")
      (:unobservable (format nil "this could not be checked~@[: ~A~]" note))
      (:error (format nil "the test could not run~@[: ~A~]" note))
      (:deviant (format nil "the terminal deviates in a documented way~@[: ~A~]" note))
      (:refused-by-policy (format nil "the terminal refused this by policy~@[: ~A~]" note))
      (t (format nil "~(~A~)~@[: ~A~]" (result-outcome result) note)))))

(defun test-slug-text (test-id)
  (let ((hash (position #\# test-id)))
    (if hash (subseq test-id (1+ hash)) test-id)))

(defparameter *evidence-kind-order* '(:png :svg :mp4 :txt))

(defun evidence-kind-rank (pair)
  (or (position (getf (cdr pair) :kind) *evidence-kind-order*) (length *evidence-kind-order*)))

(defun evidence-items (results)
  (loop for result in results
        append (stable-sort (loop for item in (result-evidence result)
                                  collect (cons result item))
                            #'< :key #'evidence-kind-rank)))

(defun read-evidence-text (card-directory path)
  (let ((file (and card-directory
                   (probe-file (merge-pathnames (uiop:parse-unix-namestring path) card-directory)))))
    (and file (uiop:read-file-string file :external-format :utf-8))))

(defun code-fence (text)
  (if (search "```" text) "````" "```"))

(defparameter *drawn-evidence-caption*
  "Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.")

(defun print-evidence (results alt card-directory stream)
  (let ((items (evidence-items results)))
    (unless items
      (format stream "*No screenshot was captured for this behaviour in this run.*~%~%"))
    (loop for (result . item) in items
          for kind = (getf item :kind)
          for path = (url-path (getf item :path))
          for slug = (markdown-text (test-slug-text (result-test-id result)))
          do (case kind
               (:png (format stream "![~A (test ~A)](~A)~%~%" alt slug path))
               (:svg (format stream "![~A (test ~A)](~A)~%~%*~A*~%~%" alt slug path *drawn-evidence-caption*))
               (:mp4 (format stream "[Video of test ~A](~A)~%~%" slug path))
               (:txt (let ((text (read-evidence-text card-directory (getf item :path))))
                       (if text
                           (let ((fence (code-fence text)))
                             (format stream "<details><summary>The screen as text (test ~A)</summary>~%~%~A~%~A~&~A~%~%</details>~%~%"
                                     slug fence text fence))
                           (format stream "[The screen as text (test ~A)](~A)~%~%" slug path))))
               (t (format stream "[Evidence ~(~A~) (test ~A)](~A)~%~%" kind slug path))))))

(defun entry-title (entry)
  (markdown-text (or (getf entry :plain-title) (getf entry :id))))

(defparameter *wrong-outcomes* '(:fail :deviant :unsupported :error))

(defparameter *picture-only-note* "the demo ran only to capture the screen")

(defun print-test-lines (lines stream)
  (loop for (result text) in lines
        do (format stream "- Test *~A*: ~A~%" (markdown-text (test-slug-text (result-test-id result))) text))
  (terpri stream))

(defun note-without-assumption (note)
  (let ((parts (loop for start = 0 then (+ end 2)
                     for end = (search "; " note :start2 start)
                     collect (subseq note start end)
                     while end)))
    (join-notes (remove-if (lambda (part)
                             (or (assumption-note-p part) (string= part *picture-only-note*)))
                           parts))))

(defun assumption-link (assumption)
  (let ((title (quoted-text (getf assumption :plain-title))))
    (if (getf assumption :scored)
        (format nil "[~A](#~A)" title (behaviour-anchor (getf assumption :id)))
        title)))

(defun assumption-sentence (assumptions)
  (format nil "It depends on ~{~A~^ and ~}, so its own checks could not be trusted and were not scored."
          (mapcar (lambda (assumption)
                    (format nil "~A, which ~:[was not run~;~:*came out ~(~A~)~] on this terminal"
                            (assumption-link assumption) (getf assumption :outcome)))
                  assumptions)))

(defun print-unscored (entry unscored stream)
  (let* ((blocked (remove-if-not (lambda (result) (assumption-note-p (result-note result))) unscored))
         (lines (loop for result in unscored
                      for remainder = (if (member result blocked)
                                          (note-without-assumption (result-note result))
                                          :whole)
                      when (eq remainder :whole)
                        collect (list result (result-problem-text result))
                      else when remainder
                        collect (list result (markdown-text remainder)))))
    (format stream "**Why this could not be scored**~%~%")
    (when (and blocked (getf entry :unmet-assumptions))
      (format stream "~A~%~%" (assumption-sentence (getf entry :unmet-assumptions))))
    (when (some #'result-evidence unscored)
      (format stream "The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.~%~%"))
    (when lines
      (print-test-lines lines stream))))

(defun print-problems (entry stream)
  (let* ((results (getf entry :results))
         (wrong (remove-if-not (lambda (result) (member (result-outcome result) *wrong-outcomes*)) results))
         (unscored (remove-if (lambda (result)
                                (member (result-outcome result)
                                        (list* :pass :not-applicable *wrong-outcomes*)))
                              results)))
    (when wrong
      (format stream "**What went wrong**~%~%")
      (print-test-lines (mapcar (lambda (result) (list result (result-problem-text result))) wrong)
                        stream))
    (when unscored
      (print-unscored entry unscored stream))))

(defun print-behaviour-section (entry subject-title library-prefix card-directory stream)
  (let ((id (getf entry :id))
        (results (getf entry :results)))
    (format stream "<a id=\"~A\"></a>~%~%## ~A ~A~%~%"
            (behaviour-anchor id) (outcome-marker (getf entry :outcome)) (entry-title entry))
    (when (getf entry :explain)
      (format stream "~A~%~%" (markdown-text (getf entry :explain))))
    (when (getf entry :you-should-see)
      (format stream "**What you should see:** ~A~%~%" (markdown-text (getf entry :you-should-see))))
    (print-evidence results (format nil "~A on ~A" (entry-title entry) (markdown-text subject-title))
                    card-directory stream)
    (print-problems entry stream)
    (format stream "[Compare with the original](~A)~%~%"
            (library-page-link library-prefix id (getf entry :overridden-in)))
    (format stream "<sub>~A · status ~(~A~)~@[ · overridden in ~A~] · tests ~{~A~^, ~}</sub>~%~%"
            (markdown-code id) (getf entry :status) (getf entry :overridden-in)
            (mapcar (lambda (result)
                      (format nil "~A ~A" (markdown-code (result-test-id result))
                              (outcome-marker (result-outcome result))))
                    results))))

(defun outcome-count-sentence (behaviours)
  (let ((counts (loop for outcome in (append *tallied-outcomes* '(:not-applicable))
                      for count = (count outcome behaviours :key (lambda (entry) (getf entry :outcome)))
                      when (plusp count)
                        collect (format nil "~D ~(~A~)" count outcome))))
    (format nil "~D behaviour~:P ~:*~[were~;was~:;were~] scored~:[.~;: ~:*~{~A~^, ~}.~]"
            (length behaviours) counts)))

(defun print-markdown-summary (behaviours stream)
  (format stream "## Summary~%~%| outcome | behaviour | what it means |~%|---|---|---|~%")
  (dolist (entry behaviours)
    (format stream "| ~A | [~A](#~A) | ~A |~%"
            (markdown-outcome (getf entry :outcome))
            (markdown-cell (entry-title entry))
            (behaviour-anchor (getf entry :id))
            (markdown-cell (markdown-text (first-sentence (or (getf entry :explain) "")))))))

(defun print-markdown-rows (rows stream)
  (format stream "| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |~%")
  (format stream "|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|~%")
  (dolist (row rows)
    (format stream "| ~A | ~A | ~A | ~D | ~D | ~D | ~D | ~D | ~D | ~D | ~D |~%"
            (markdown-cell (getf row :label))
            (markdown-cell (format-det-score row)) (markdown-cell (format-coverage row))
            (getf row :n) (getf row :pass) (getf row :fail) (getf row :deviant)
            (getf row :unsupported) (getf row :unobservable)
            (getf row :not-applicable) (getf row :error))))

(defun print-markdown-probe (score stream)
  (let ((probe (getf score :probe)))
    (format stream "| | |~%|---|---|~%")
    (format stream "| run | ~A |~%" (markdown-cell-code (getf score :run-id)))
    (format stream "| backend | ~A |~%"
            (markdown-cell-code (and (getf score :backend) (string-downcase (getf score :backend)))))
    (format stream "| nixpkgs | ~A |~%" (markdown-cell-code (getf score :nixpkgs)))
    (format stream "| catalog | ~A |~%" (markdown-cell-code (getf score :catalog-rev)))
    (format stream "| device attributes (DA1) | ~A |~%" (markdown-cell-code (getf probe :da1)))
    (format stream "| secondary device attributes (DA2) | ~A |~%" (markdown-cell-code (getf probe :da2)))
    (format stream "| version (XTVERSION) | ~A |~%" (markdown-cell-code (getf probe :xtversion)))
    (format stream "| screen size | ~:[unknown~;~:*~{~D rows × ~D columns~}~@[, ~A~]~] |~%"
            (getf probe :geometry) (geometry-source-text (getf probe :geometry-source)))))

(defun geometry-source-text (source)
  (case source
    (:18t "found by asking the window size")
    (:cpr "found by jumping to the far corner and asking where the cursor is")
    ((nil) nil)
    (t (format nil "found by ~(~A~)" source))))

(defun print-markdown-ratchet (score stream)
  (let ((mismatches (getf score :known-mismatches :absent)))
    (unless (eq mismatches :absent)
      (format stream "~%### Known-gap ratchet~%~%The ratchet compares this run with the recorded known gaps; a mismatch means a test got better or worse than recorded.~%~%")
      (if mismatches
          (progn
            (format stream "| test | expected | got |~%|---|---|---|~%")
            (loop for (test-id expected actual) in mismatches
                  do (format stream "| ~A | ~(~A~) | ~(~A~) |~%"
                             (markdown-cell-code test-id) expected actual)))
          (format stream "No mismatches.~%")))))

(defun print-markdown-numbers (score stream)
  (format stream "## The numbers~%~%~{~A~%~%~}" *measure-explanations*)
  (loop for (key label statuses) in *score-sets*
        do (format stream "### ~@(~A~) set~%~%Statuses counted: ~{~(~A~)~^, ~}.~%~%" label statuses)
           (print-markdown-rows (getf score key) stream)
           (terpri stream))
  (format stream "### Probe~%~%")
  (print-markdown-probe score stream)
  (print-markdown-ratchet score stream))

(defun print-markdown-scorecard (score stream &key card-directory)
  (let ((behaviours (getf score :behaviours))
        (subject (getf score :subject)))
    (format stream "# How ~A did against ~A~%~%"
            (markdown-text (or (getf score :subject-title) subject))
            (markdown-text (or (getf score :standard-name) (getf score :standard))))
    (when (getf score :subject-explain)
      (format stream "~A~%~%" (markdown-text (getf score :subject-explain))))
    (format stream "~A~%~%" (outcome-count-sentence behaviours))
    (format stream "<sub>ttest scorecard · terminal ~A~@[ ~A~] · standard ~A · run ~A</sub>~%~%"
            (markdown-code subject) (and (getf score :version) (markdown-text (getf score :version)))
            (markdown-code (getf score :standard)) (markdown-code (getf score :run-id)))
    (print-markdown-summary behaviours stream)
    (terpri stream)
    (dolist (entry behaviours)
      (print-behaviour-section entry (or (getf score :subject-title) subject)
                               (card-root-prefix card-directory) card-directory stream))
    (print-markdown-numbers score stream))
  score)
