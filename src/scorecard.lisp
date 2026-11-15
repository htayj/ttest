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

(defun scored-behaviours (run catalog)
  (loop with overridden = (overriding-standards catalog (run-standard-id run))
        for (id . outcome) in (behaviour-outcomes run)
        for behaviour = (gethash id (catalog-behaviours catalog))
        for overridden-in = (cdr (assoc id overridden :test #'string=))
        collect (list :id id
                      :home (and behaviour (behaviour-home behaviour))
                      :overridden-in overridden-in
                      :row (or overridden-in (and behaviour (behaviour-home behaviour)))
                      :status (if behaviour (behaviour-status behaviour) :unknown)
                      :required (if behaviour (behaviour-required behaviour) t)
                      :outcome outcome)))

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
                  :version (run-version run)
                  :standard standard-id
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

(defun markdown-cell (text)
  (with-output-to-string (stream)
    (loop for character across (princ-to-string text)
          do (case character
               (#\| (write-string "\\|" stream))
               (#\Newline (write-char #\Space stream))
               (t (write-char character stream))))))

(defun markdown-code (text)
  (if text
      (let ((fence (if (find #\` (princ-to-string text)) "``" "`")))
        (format nil "~A~A~A" fence (markdown-cell text) fence))
      "—"))

(defun markdown-outcome (outcome)
  (format nil "~@[~A ~]~(~A~)" (cdr (assoc outcome *outcome-markers*)) outcome))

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
    (format stream "| run | ~A |~%" (markdown-code (getf score :run-id)))
    (format stream "| backend | ~A |~%"
            (markdown-code (and (getf score :backend) (string-downcase (getf score :backend)))))
    (format stream "| nixpkgs | ~A |~%" (markdown-code (getf score :nixpkgs)))
    (format stream "| catalog | ~A |~%" (markdown-code (getf score :catalog-rev)))
    (format stream "| DA1 | ~A |~%" (markdown-code (getf probe :da1)))
    (format stream "| DA2 | ~A |~%" (markdown-code (getf probe :da2)))
    (format stream "| XTVERSION | ~A |~%" (markdown-code (getf probe :xtversion)))
    (format stream "| geometry | ~:[unknown~;~:*~{~D×~D~}~@[ (~(~A~))~]~] |~%"
            (getf probe :geometry) (getf probe :geometry-source))
    (format stream "| wire claims | DA1 ~A (reported, not scored) |~%"
            (markdown-code (getf probe :da1)))))

(defun print-markdown-scorecard (score stream)
  (format stream "# ttest scorecard: ~A~@[ ~A~] against ~A~%~%"
          (getf score :subject) (getf score :version) (getf score :standard))
  (print-markdown-probe score stream)
  (loop for (key label statuses) in *score-sets*
        do (format stream "~%## ~@(~A~) set~%~%Statuses counted: ~{~(~A~)~^, ~}.~%~%" label statuses)
           (print-markdown-rows (getf score key) stream))
  (format stream "~%## Behaviours~%~%| outcome | behaviour | status |~%|---|---|---|~%")
  (dolist (entry (getf score :behaviours))
    (format stream "| ~A | ~A | ~(~A~)~@[, overridden in ~A~] |~%"
            (markdown-outcome (getf entry :outcome)) (markdown-code (getf entry :id))
            (getf entry :status) (getf entry :overridden-in)))
  (let ((mismatches (getf score :known-mismatches :absent)))
    (unless (eq mismatches :absent)
      (format stream "~%## Known-gap ratchet~%~%")
      (if mismatches
          (progn
            (format stream "| test | expected | got |~%|---|---|---|~%")
            (loop for (test-id expected actual) in mismatches
                  do (format stream "| ~A | ~(~A~) | ~(~A~) |~%"
                             (markdown-code test-id) expected actual)))
          (format stream "No mismatches.~%"))))
  score)
