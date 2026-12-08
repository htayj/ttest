(in-package #:ttest)

(defparameter *registry-strict* t)

(defparameter *function-kinds* '(:function :ansi-mode :dec-mode :family))

(defparameter *spine-standards*
  '("dec-vt100" "dec-vt102" "dec-vt220" "dec-vt320" "dec-vt420" "dec-vt510" "dec-vt520"))

(defparameter *title-stop-words*
  '("a" "an" "the" "of" "to" "in" "on" "at" "by" "is" "are" "and" "or" "with" "for" "as" "its" "it"
    "be" "when" "after" "before" "from" "into" "than" "that" "this" "which" "does" "not" "no"))

(defstruct control-function
  (name "" :type string)
  origin
  sequence
  (kind :function :type keyword)
  number
  members
  level
  (present-on '() :type list)
  (aliases '() :type list)
  sources
  notes
  x3-64)

(defun parse-function-entry (plist file form)
  (check-plist plist '(:name :origin :sequence :kind :number :members :level :present-on :aliases
                       :sources :notes :x3-64)
               file form)
  (require-keys plist '(:name) file form)
  (let ((kind (getf plist :kind :function))
        (number (getf plist :number))
        (level (getf plist :level))
        (members (getf plist :members))
        (notes (getf plist :notes))
        (origin (getf plist :origin)))
    (unless (member kind *function-kinds*)
      (data-fail file form ":kind ~S is not one of ~{~(~S~)~^ ~}" kind *function-kinds*))
    (unless (typep number '(or null (integer 0)))
      (data-fail file form ":number must be a mode number, not ~S" number))
    (unless (typep level '(or null (integer 1 5)))
      (data-fail file form ":level ~S is not a DEC level from 1 to 5" level))
    (unless (member members '(nil :ansi-mode :dec-mode))
      (data-fail file form ":members must be :ansi-mode or :dec-mode, not ~S" members))
    (unless (typep notes '(or null string))
      (data-fail file form ":notes must be a string"))
    (make-control-function
     :name (function-name-string (getf plist :name) file form)
     :origin (and origin (parse-origin origin file form))
     :sequence (getf plist :sequence)
     :kind kind
     :number number
     :members members
     :level level
     :present-on (data-ids (getf plist :present-on) file form)
     :aliases (mapcar (lambda (alias) (function-name-string alias file form))
                      (data-list (getf plist :aliases) file form ":aliases"))
     :sources (data-list (getf plist :sources) file form ":sources")
     :notes notes
     :x3-64 (and (getf plist :x3-64) t))))

(defun parse-function-form (form file)
  (unless (and (consp form) (symbolp (car form)) (car form) (proper-list-p form)
               (string= "FUNCTION" (symbol-name (car form))))
    (data-fail file form "the function registry holds only (function …) forms"))
  (parse-function-entry (cdr form) file form))

(defun registry-add (catalog entry)
  (let ((name (control-function-name entry)))
    (if (nth-value 1 (gethash name (catalog-functions catalog)))
        (note-duplicate catalog :function name)
        (progn
          (setf (gethash name (catalog-functions catalog)) entry)
          (push name (catalog-function-order catalog))))))

(defun load-function-registry (catalog pathname)
  (dolist (form (read-data-file pathname))
    (registry-add catalog (parse-function-form form pathname)))
  (setf (catalog-function-order catalog) (reverse (catalog-function-order catalog)))
  catalog)

(defun registry-present-p (catalog)
  (plusp (hash-table-count (catalog-functions catalog))))

(defun registry-entries (catalog)
  (loop for name in (catalog-function-order catalog)
        collect (gethash name (catalog-functions catalog))))

(defun registry-entry (catalog name)
  (gethash (string-upcase name) (catalog-functions catalog)))

(defun registry-alias-owner (catalog name)
  (let ((name (string-upcase name)))
    (find-if (lambda (entry) (member name (control-function-aliases entry) :test #'string=))
             (registry-entries catalog))))

(defun edit-distance (a b)
  (let ((row (make-array (1+ (length b)))))
    (dotimes (j (1+ (length b))) (setf (aref row j) j))
    (dotimes (i (length a) (aref row (length b)))
      (let ((diagonal (aref row 0)))
        (setf (aref row 0) (1+ i))
        (dotimes (j (length b))
          (let ((above (aref row (1+ j))))
            (setf (aref row (1+ j))
                  (min (1+ above)
                       (1+ (aref row j))
                       (+ diagonal (if (char= (char a i) (char b j)) 0 1))))
            (setf diagonal above)))))))

(defun registry-suggestion (catalog name)
  (let ((owner (registry-alias-owner catalog name)))
    (if owner
        (format nil "~A is how some documents spell ~A; write ~A"
                (string-upcase name) (control-function-name owner) (control-function-name owner))
        (let ((nearest (loop with best = nil
                             with best-distance = 3
                             for candidate in (catalog-function-order catalog)
                             for distance = (edit-distance (string-upcase name) candidate)
                             when (< distance best-distance)
                               do (setf best candidate best-distance distance)
                             finally (return best))))
          (and nearest (format nil "did you mean ~A?" nearest))))))

(defun unknown-function-message (catalog name context)
  (format nil "~A names ~A, which is not in standards/functions.lisp~@[; ~A~]"
          context name (registry-suggestion catalog name)))

(defun function-origin-ids (entry)
  (remove :unverified (origin-ids (control-function-origin entry))))

(defun spine-rank (id)
  (position id *spine-standards* :test #'string=))

(defun standard-closure (catalog id)
  (or (ignore-errors (linearize catalog id)) (list id)))

(defun introduces-function-p (catalog standard-id entry)
  (let ((present (control-function-present-on entry)))
    (and (member standard-id present :test #'string=)
         (notany (lambda (included) (member included present :test #'string=))
                 (rest (standard-closure catalog standard-id))))))

(defun introducer (catalog entry)
  (find-if (lambda (id) (introduces-function-p catalog id entry))
           (control-function-present-on entry)))

(defun known-entries-named (catalog names)
  (loop for name in names
        for entry = (registry-entry catalog name)
        when (and entry (not (eq :family (control-function-kind entry))))
          collect entry))

(defun origin-in-closure-p (entry closure)
  (some (lambda (origin) (member origin closure :test #'string=))
        (function-origin-ids entry)))

(defun later-parameter-home-p (catalog behaviour entries)
  (let ((home (gethash (behaviour-home behaviour) (catalog-standards catalog)))
        (level (behaviour-level behaviour))
        (function-level (behaviour-function-level catalog behaviour))
        (closure (standard-closure catalog (behaviour-home behaviour))))
    (and home level function-level
         (spine-rank (standard-id home))
         (eql level (standard-level home))
         (> level function-level)
         (every (lambda (entry) (origin-in-closure-p entry closure)) entries))))

(defun stub-origin-home-p (catalog home-id entry)
  (let ((home (gethash home-id (catalog-standards catalog))))
    (and home
         (some (lambda (origin)
                 (let ((origin-standard (gethash origin (catalog-standards catalog))))
                   (and origin-standard
                        (eq :stub (standard-status origin-standard))
                        (member origin (mapcar #'edge-target (standard-includes home)) :test #'string=))))
               (function-origin-ids entry)))))

(defun home-rule-problem (catalog behaviour)
  (let* ((home (behaviour-home behaviour))
         (entries (known-entries-named catalog (behaviour-function-names behaviour)))
         (closure (standard-closure catalog home))
         (home-standard (gethash home (catalog-standards catalog)))
         (deviated (and home-standard (standard-deviates home-standard))))
    (unless (or (null entries)
                (some (lambda (entry)
                        (intersection (function-origin-ids entry) deviated :test #'string=))
                      entries)
                (some (lambda (entry) (member home (function-origin-ids entry) :test #'string=))
                      entries)
                (some (lambda (entry)
                        (and (introduces-function-p catalog home entry)
                             (origin-in-closure-p entry closure)))
                      entries)
                (some (lambda (entry) (stub-origin-home-p catalog home entry)) entries)
                (later-parameter-home-p catalog behaviour entries))
      (format nil "~{~A~^, ~} ~:[is~;are~] not ~A's: ~{~A~^; ~}. Author it in the function's origin or in the standard that introduces it, or override the behaviour there"
              (mapcar #'control-function-name entries) (rest entries) home
              (mapcar (lambda (entry)
                        (format nil "~A is ~:[unhomed~;~:*~{~A~^/~}'s~]~@[, introduced on the spine by ~A~]"
                                (control-function-name entry)
                                (function-origin-ids entry)
                                (introducer catalog entry)))
                      entries)))))

(defun behaviour-function-level (catalog behaviour)
  (let ((levels (remove nil (mapcar #'control-function-level
                                    (known-entries-named catalog
                                                         (behaviour-function-names behaviour))))))
    (and levels (reduce #'max levels))))

(defun spine-home-p (catalog behaviour)
  (let ((home (gethash (behaviour-home behaviour) (catalog-standards catalog))))
    (and home (spine-rank (standard-id home)))))

(defun signature-text (forms)
  (with-standard-io-syntax
    (let ((*print-readably* nil)
          (*package* (find-package '#:ttest)))
      (format nil "~{~A~^|~}"
              (mapcar (lambda (form)
                        (handler-case (format nil "~{~2,'0x~}" (coerce (encode-form form) 'list))
                          (error () (prin1-to-string form))))
                      forms)))))

(defun observation-signatures (behaviour)
  (loop for test in (behaviour-tests behaviour)
        unless (demo-test-p test)
          append (let ((sent '()))
                   (loop for step-form in (case-steps test)
                         when (and (consp step-form) (eq :send (first step-form)))
                           do (setf sent (append sent (rest step-form)))
                         when (assertion-step-p step-form)
                           collect (with-standard-io-syntax
                                     (let ((*print-readably* nil)
                                           (*package* (find-package '#:ttest)))
                                       (format nil "~A => ~S" (signature-text sent) step-form)))))))

(defun title-words (catalog title)
  (let ((words '())
        (start nil))
    (flet ((finish (end)
             (when start
               (let ((word (string-downcase (subseq title start end))))
                 (unless (or (member word *title-stop-words* :test #'string=)
                             (registry-entry catalog word)
                             (registry-alias-owner catalog word))
                   (pushnew word words :test #'string=)))
               (setf start nil))))
      (loop for index from 0 below (length title)
            for char = (char title index)
            do (if (alphanumericp char)
                   (unless start (setf start index))
                   (finish index))
            finally (finish (length title))))
    (sort words #'string<)))

(defun duplicate-problems (catalog)
  (let ((problems '())
        (signatures (make-id-table))
        (word-sets (make-id-table))
        (reported (make-id-table)))
    (flet ((signatures-of (behaviour)
             (multiple-value-bind (known found) (gethash (behaviour-id behaviour) signatures)
               (if found
                   known
                   (setf (gethash (behaviour-id behaviour) signatures)
                         (observation-signatures behaviour)))))
           (words-of (behaviour)
             (multiple-value-bind (known found) (gethash (behaviour-id behaviour) word-sets)
               (if found
                   known
                   (setf (gethash (behaviour-id behaviour) word-sets)
                         (and (stringp (behaviour-title behaviour))
                              (title-words catalog (behaviour-title behaviour)))))))
           (first-time-p (kind a b)
             (let ((key (format nil "~A ~A ~A" kind
                                (min-string (behaviour-id a) (behaviour-id b))
                                (max-string (behaviour-id a) (behaviour-id b)))))
               (unless (gethash key reported)
                 (setf (gethash key reported) t)))))
      (dolist (id (catalog-standard-order catalog))
        (let ((behaviours (mapcar #'resolved-behaviour
                                  (ignore-errors (effective-behaviours catalog id)))))
          (loop for (a . others) on behaviours
                do (dolist (b others)
                     (when (and (string/= (behaviour-home a) (behaviour-home b))
                                (intersection (behaviour-function-names a) (behaviour-function-names b)
                                              :test #'string=)
                                (intersection (signatures-of a) (signatures-of b) :test #'string=)
                                (first-time-p :observation a b))
                       (push (make-problem
                              :severity :error :where (behaviour-id b)
                              :message (format nil "duplicate observation of ~A in eff(~A): a scored test sends the same sequences and makes the same assertion; make one an override or merge them"
                                               (behaviour-id a) id))
                             problems))
                     (let ((words (words-of a)))
                       (when (and words
                                  (equal words (words-of b))
                                  (first-time-p :title a b))
                         (push (make-problem
                                :severity :warning :where (behaviour-id b)
                                :message (format nil "title nearly duplicates ~A's in eff(~A) (~{~A~^ ~})"
                                                 (behaviour-id a) id words))
                               problems))))))))
    (nreverse problems)))

(defun min-string (a b) (if (string< a b) a b))

(defun max-string (a b) (if (string< a b) b a))

(defun edge-function-union (standard target)
  (let ((edges (remove target (standard-includes standard) :key #'edge-target :test #'string/=)))
    (cond ((null edges) (values '() nil))
          ((some (lambda (edge) (null (edge-functions edge))) edges) (values nil :all))
          (t (values (remove-duplicates (loop for edge in edges append (edge-functions edge))
                                        :test #'string= :from-end t)
                     t)))))

(defun registry-introduced (catalog standard-id origin)
  (loop for entry in (registry-entries catalog)
        when (and (member origin (function-origin-ids entry) :test #'string=)
                  (introduces-function-p catalog standard-id entry))
          collect (control-function-name entry)))

(defun x3-64-names (catalog)
  (loop for entry in (registry-entries catalog)
        when (control-function-x3-64 entry)
          collect (control-function-name entry)))

(defun function-deltas (catalog)
  (let ((rows '()))
    (flet ((compare (standard-id target expected)
             (let ((standard (gethash standard-id (catalog-standards catalog))))
               (when standard
                 (multiple-value-bind (edge state) (edge-function-union standard target)
                   (unless (eq state :all)
                     (push (list :standard standard-id :level (standard-level standard) :target target
                                 :missing (set-difference expected edge :test #'string=)
                                 :extra (set-difference edge expected :test #'string=)
                                 :agreed (intersection expected edge :test #'string=)
                                 :edge-p state)
                           rows)))))))
      (dolist (id *spine-standards*)
        (dolist (target '("ecma-48" "ecma-35"))
          (compare id target (registry-introduced catalog id target))))
      (compare "ansi-x3-64" "ecma-48" (x3-64-names catalog)))
    (mapcar (lambda (row)
              (setf (getf row :missing) (sort (copy-list (getf row :missing)) #'string<)
                    (getf row :extra) (sort (copy-list (getf row :extra)) #'string<)
                    (getf row :agreed) (sort (copy-list (getf row :agreed)) #'string<))
              row)
            (nreverse rows))))

(defun delta-disagreement-p (row)
  (or (getf row :missing) (getf row :extra)))

(defun delta-message (row)
  (format nil "--check-deltas: the ~A edge~@[ (L~D)~] to ~A disagrees with standards/functions.lisp~
               ~@[; the registry introduces ~{~A~^ ~} here but the edge does not name them~]~
               ~@[; the edge names ~{~A~^ ~}, which the registry does not introduce here~]"
          (getf row :standard) (getf row :level) (getf row :target)
          (getf row :missing) (getf row :extra)))

(defun print-function-deltas (catalog stream)
  (let ((rows (function-deltas catalog)))
    (dolist (row rows)
      (format stream "~A~@[ (L~D)~] -> ~A~:[ (no edge)~;~]~%"
              (getf row :standard) (getf row :level) (getf row :target) (getf row :edge-p))
      (format stream "  agreed:  ~:[(none)~;~:*~{~A~^ ~}~]~%" (getf row :agreed))
      (when (getf row :missing)
        (format stream "  registry introduces here, edge lacks: ~{~A~^ ~}~%" (getf row :missing)))
      (when (getf row :extra)
        (format stream "  edge names, registry does not introduce here: ~{~A~^ ~}~%"
                (getf row :extra))))
    (format stream "~D comparison~:P, ~D disagreement~:P~%"
            (length rows) (count-if #'delta-disagreement-p rows))
    rows))

(defun step-route-kinds (step-form)
  (and (consp step-form)
       (case (first step-form)
         (:expect-mode '(:decrqm))
         ((:expect-status :expect-invalid-status) '(:decrqss))
         ((:expect-cursor-report :expect-tab-stops) '(:decrqpsr))
         (:expect-checksum '(:checksum))
         (:expect-grid '(:grid))
         (:expect-glyph (if (some #'glyph-scaled-clause-p (rest step-form)) '(:glyph-scaled) '(:glyph)))
         (:expect-cursor '(:cpr))
         ((:expect-reply :expect-no-reply :expect-before-fence) '(:reply)))))

(defparameter *low-level-report-routes* '(:decrqm :decrqss :decrqpsr))

(defparameter *basic-routes* '(:cpr :grid :reply))

(defun route-spec-list (spec)
  (if (listp spec) spec (list spec)))

(defun via-groups (step-form)
  (and (consp step-form) (eq :via (first step-form)) (proper-list-p step-form)
       (remove-if-not #'consp (rest step-form))))

(defun low-level-report-problem (test)
  (dolist (step-form (case-steps test))
    (cond ((via-groups step-form)
           (let ((groups (via-groups step-form)))
             (when (and (some (lambda (group)
                                (or (intersection (route-spec-list (first group)) *low-level-report-routes*)
                                    (some (lambda (inner)
                                            (intersection (step-route-kinds inner) *low-level-report-routes*))
                                          (rest group))))
                              groups)
                        (notany (lambda (group)
                                  (and (subsetp (route-spec-list (first group)) *basic-routes*)
                                       (notany (lambda (inner)
                                                 (intersection (step-route-kinds inner)
                                                               *low-level-report-routes*))
                                               (rest group))))
                                groups))
               (return (format nil "~A reads a DEC report but offers no :via group on :cpr, :grid or :reply"
                               (ttest-case-id test))))))
          ((intersection (step-route-kinds step-form) *low-level-report-routes*)
           (return (format nil "~A asserts ~(~S~) outside :via, so a genuine Level 1 or 2 terminal cannot be observed"
                           (ttest-case-id test) (first step-form)))))))

(defun low-level-home-p (catalog behaviour)
  (let ((home (gethash (behaviour-home behaviour) (catalog-standards catalog))))
    (and home
         (member (standard-kind home) '(:hardware :spec))
         (let ((level (standard-level home)))
           (or (null level) (<= level 2))))))

(defun reports-only-p (behaviour)
  (let ((observability (behaviour-observability behaviour)))
    (and (listp observability) (member :reports-only observability) (behaviour-notes behaviour))))

(defun decscl-request-p (form)
  (and (consp form)
       (case (first form)
         (:decscl t)
         (:csi (and (stringp (second form))
                    (plusp (length (second form)))
                    (char= #\" (char (second form) (1- (length (second form)))))
                    (eql (third form) #\p)))
         (:repeat (and (proper-list-p form) (some #'decscl-request-p (cddr form)))))))

(defun step-send-forms (steps)
  (loop for test-step in steps
        when (and (consp test-step) (proper-list-p test-step))
          append (case (first test-step)
                   (:send (rest test-step))
                   (:via (loop for group in (rest test-step)
                               when (and (consp group) (proper-list-p group))
                                 append (step-send-forms (rest group)))))))

(defun restore-problem (test)
  (when (some #'decscl-request-p (step-send-forms (case-steps test)))
    (let ((last-step (car (last (ttest-case-restore test)))))
      (unless (and (consp last-step) (eq :send (first last-step))
                   (some #'decscl-form-p (rest last-step)))
        (format nil "~A sends DECSCL, so its :restore must end with (:send (:decscl :probed))"
                (ttest-case-id test))))))

(defun reference-plan (standard)
  (standard-reference-impl standard))

(defun reference-plan-problem (catalog standard)
  (let ((plan (reference-plan standard)))
    (when plan
      (cond ((not (recognized-plist-p plan '(:subjects :max-level :stand-in :cross-check :notes :unavailable-reference)))
             (format nil ":reference-impl must be (:subjects (SUBJECT…) [:max-level N] [:stand-in t] [:cross-check (SUBJECT…)] [:notes \"…\"]) or (:subjects () :unavailable-reference \"reason\" :cross-check (SUBJECT…)), with unique keys, not ~S"
                     plan))
            ((not (and (member :subjects plan) (proper-list-p (getf plan :subjects))
                       (every #'nonempty-name (getf plan :subjects))))
             ":reference-impl needs a :subjects list")
            ((if (getf plan :subjects)
                 (member :unavailable-reference plan)
                 (not (and (stringp (getf plan :unavailable-reference))
                           (plusp (length (string-trim '(#\Space #\Tab #\Newline) (getf plan :unavailable-reference))))
                           (getf plan :cross-check)
                           (not (member :stand-in plan)) (not (member :max-level plan)))))
             ":reference-impl needs reference subjects or an unavailable-reference reason and cross-checks, never contradictory roles")
            ((and (member :stand-in plan) (not (eq t (getf plan :stand-in))))
             ":reference-impl :stand-in, when supplied, must be t")
            ((and (member :notes plan) (not (stringp (getf plan :notes))))
             ":reference-impl :notes must be a string")
            ((not (proper-list-p (getf plan :cross-check)))
             ":reference-impl :cross-check must be a list")
            ((duplicates (mapcar #'catalog-id (getf plan :subjects)))
             ":reference-impl has duplicate subjects")
            ((and (member :max-level plan) (not (typep (getf plan :max-level) '(integer 1 5))))
             (format nil ":reference-impl :max-level ~S is not a DEC level from 1 to 5"
                     (getf plan :max-level)))
            ((notevery #'cross-check-item-p (data-list-or-nil (getf plan :cross-check)))
             (format nil ":reference-impl :cross-check items are SUBJECT or (SUBJECT :max-level N), not ~S"
                     (getf plan :cross-check)))
            ((duplicates (mapcar (lambda (item) (catalog-id (cross-check-subject item)))
                                  (getf plan :cross-check)))
             ":reference-impl has duplicate cross-check subjects")
            (t (let ((unknown (remove-if (lambda (id)
                                           (gethash (catalog-id id) (catalog-subjects catalog)))
                                         (append (getf plan :subjects)
                                                 (mapcar #'cross-check-subject
                                                         (data-list-or-nil (getf plan :cross-check)))))))
                 (cond (unknown
                        (format nil ":reference-impl names ~{~(~A~)~^, ~}, not in subjects/" unknown))
                       ((some (lambda (id) (engine-only-subject-p catalog id))
                              (append (getf plan :subjects)
                                      (mapcar #'cross-check-subject (data-list-or-nil (getf plan :cross-check)))))
                        ":reference-impl names an engine-only subject; engine results never verify or cross-check a behaviour")
                       ((some (lambda (id)
                                (let ((emulated (emulated-standard catalog id)))
                                  (and emulated (standard-within-emulation-p catalog (standard-id standard) emulated))))
                              (getf plan :subjects))
                        (format nil ":reference-impl names an emulation of ~A as a reference subject; an emulation never verifies the behaviours it emulates"
                                (some (lambda (id) (emulated-standard catalog id)) (getf plan :subjects)))))))))))

(defun data-list-or-nil (x)
  (and (proper-list-p x) x))

(defun cross-check-item-p (item)
  (or (and item (symbolp item))
      (and (consp item) (proper-list-p item) (= 3 (length item)) (nonempty-name (first item))
           (eq :max-level (second item)) (typep (third item) '(integer 1 5)))))

(defun cross-check-subject (item)
  (if (consp item) (first item) item))

(defun reference-subject-ids (standard)
  (mapcar #'catalog-id (getf (reference-plan standard) :subjects)))

(defun cross-check-subject-ids (standard)
  (mapcar (lambda (item) (catalog-id (cross-check-subject item)))
          (data-list-or-nil (getf (reference-plan standard) :cross-check))))

(defun print-reference-plan (standard stream)
  (let ((plan (reference-plan standard)))
    (when (getf plan :unavailable-reference)
      (format stream "unavailable reference: ~A~%" (getf plan :unavailable-reference)))
    (dolist (subject (reference-subject-ids standard))
      (format stream "~A ~:[reference~;stand-in~]~@[ --max-level ~D~]~%"
              subject (getf plan :stand-in) (getf plan :max-level)))
    (dolist (item (data-list-or-nil (getf plan :cross-check)))
      (format stream "~A cross-check~@[ --max-level ~D~]~%"
              (catalog-id (cross-check-subject item)) (and (consp item) (third item))))))

(defun registry-problems (catalog)
  (let ((problems '()))
    (labels ((report (severity where control &rest arguments)
               (push (make-problem :severity severity :where where
                                   :message (apply #'format nil control arguments))
                     problems))
             (error-at (where control &rest arguments)
               (apply #'report :error where control arguments))
             (known-standard-p (id) (gethash id (catalog-standards catalog))))
      (dolist (id (catalog-standard-order catalog))
        (let* ((standard (gethash id (catalog-standards catalog)))
               (problem (reference-plan-problem catalog standard)))
          (when problem (error-at id "~A" problem))))
      (when (registry-present-p catalog)
        (let ((spellings (make-hash-table :test 'equal)))
          (dolist (entry (registry-entries catalog))
            (let ((where (format nil "function ~A" (control-function-name entry))))
              (dolist (alias (control-function-aliases entry))
                (let ((other (or (registry-entry catalog alias) (gethash alias spellings))))
                  (if other
                      (error-at where "alias ~A is already ~A"
                                alias (if (control-function-p other)
                                          (format nil "the name of ~A" (control-function-name other))
                                          (format nil "an alias of ~A" other)))
                      (setf (gethash alias spellings) (control-function-name entry)))))
              (dolist (origin (function-origin-ids entry))
                (unless (known-standard-p origin)
                  (error-at where ":origin ~A is not a standard" origin)))
              (when (and (null (control-function-origin entry))
                         (not (eq :family (control-function-kind entry))))
                (error-at where "needs an :origin (or :unverified with a note)"))
              (dolist (id (control-function-present-on entry))
                (unless (known-standard-p id)
                  (error-at where ":present-on names ~A, which is not a standard" id)))
              (let ((order (mapcar #'spine-rank (control-function-present-on entry))))
                (unless (or (member nil order) (equal order (sort (copy-list order) #'<)))
                  (error-at where ":present-on is not in spine order")))
              (when (and (control-function-present-on entry) (null (control-function-level entry)))
                (error-at where "is present on spine standards but has no :level"))
              (when (and (member (control-function-kind entry) '(:ansi-mode :dec-mode))
                         (null (control-function-number entry)))
                (error-at where "a mode needs its :number"))
              (when (and (eq :family (control-function-kind entry))
                         (null (control-function-members entry)))
                (error-at where "a family needs :members (:ansi-mode or :dec-mode)"))
              (let ((sequence (control-function-sequence entry)))
                (when sequence
                  (let ((problem (sequence-form-problem sequence)))
                    (when problem (error-at where ":sequence: ~A" problem)))))
              (if (null (control-function-sources entry))
                  (error-at where "has no :sources")
                  (dolist (citation (doc-citation-ids (control-function-sources entry)))
                    (cond ((not (stringp citation))
                           (error-at where "malformed source citation ~S" citation))
                          ((not (gethash citation (catalog-sources catalog)))
                           (error-at where "source :doc ~A is not in sources.lisp" citation))))))))
        (dolist (id (catalog-standard-order catalog))
          (dolist (edge (standard-includes (gethash id (catalog-standards catalog))))
            (dolist (name (edge-functions edge))
              (let ((entry (registry-entry catalog name)))
                (cond ((null entry)
                       (error-at id "~A" (unknown-function-message
                                         catalog name (format nil "the edge to ~A" (edge-target edge)))))
                      ((eq :family (control-function-kind entry))
                       (error-at id "the edge to ~A names ~A, a family; name its modes instead (~(~A~))"
                                 (edge-target edge) name (control-function-members entry))))))))
        (dolist (row (function-deltas catalog))
          (when (delta-disagreement-p row)
            (report :warning (getf row :standard) "~A" (delta-message row))))
        (dolist (behaviour (all-behaviours catalog))
          (let ((id (behaviour-id behaviour))
                (names (ignore-errors (behaviour-function-names behaviour))))
            (dolist (name names)
              (let ((entry (registry-entry catalog name)))
                (cond ((null entry)
                       (report (if *registry-strict* :error :warning) id "~A"
                               (unknown-function-message catalog name ":sequences")))
                      ((eq :family (control-function-kind entry))
                       (error-at id ":sequences names ~A; name the mode (~(~A~)), never SM/RM/DECSET/DECRST"
                                 name (control-function-members entry))))))
            (let ((problem (and names (home-rule-problem catalog behaviour))))
              (when problem (error-at id "~A" problem)))
            (let ((expected (behaviour-function-level catalog behaviour))
                  (level (behaviour-level behaviour)))
              (cond ((and level expected (/= level expected)
                          (not (behaviour-level-justified behaviour))
                          (not (later-parameter-home-p catalog behaviour
                                                       (known-entries-named catalog names))))
                     (report :warning id ":level ~D differs from ~D, the registry level of its newest named function; justify it with :level-justified"
                             level expected))
                    ((and *registry-strict* (null level) expected (spine-home-p catalog behaviour))
                     (error-at id "a spine behaviour needs :level (the registry says ~D)" expected)))))))
      (dolist (behaviour (all-behaviours catalog))
        (let ((id (behaviour-id behaviour)))
          (when (and (low-level-home-p catalog behaviour) (not (reports-only-p behaviour)))
            (dolist (test (behaviour-tests behaviour))
              (let ((problem (low-level-report-problem test)))
                (when problem (error-at id "~A (or mark :observability … :reports-only with a note)"
                                        problem)))))
          (dolist (test (behaviour-tests behaviour))
            (let ((problem (restore-problem test)))
              (when problem (error-at id "~A" problem))))))
      (dolist (override (all-overrides catalog))
        (dolist (test (override-tests override))
          (let ((problem (restore-problem test)))
            (when problem (error-at (format nil "override of ~A in ~A" (override-of override)
                                            (override-in override))
                                    "~A" problem))))))
    (append (nreverse problems)
            (and (registry-present-p catalog) (duplicate-problems catalog)))))

(defun behaviours-naming (catalog name)
  (let ((name (string-upcase name)))
    (remove-if-not (lambda (behaviour)
                     (member name (ignore-errors (behaviour-function-names behaviour))
                             :test #'string=))
                   (all-behaviours catalog))))

(defun overrides-of-behaviour (catalog behaviour-id)
  (remove behaviour-id (all-overrides catalog) :key #'override-of :test #'string/=))

(defun print-function-entry (entry stream)
  (format stream "~A~20T~(~A~)~@[ ~D~]~32T~:[unhomed~;~:*~{~A~^/~}~]~@[  L~D~]~@[  on ~{~A~^ ~}~]~@[  aliases ~{~A~^ ~}~]~%"
          (control-function-name entry) (control-function-kind entry) (control-function-number entry)
          (let ((origin (control-function-origin entry)))
            (cond ((eq origin :unverified) (list "unverified"))
                  (t (origin-ids origin))))
          (control-function-level entry)
          (mapcar (lambda (id) (if (spine-rank id) (subseq id 4) id))
                  (control-function-present-on entry))
          (control-function-aliases entry)))

(defun print-function-behaviours (catalog name stream)
  (let ((entry (or (registry-entry catalog name) (registry-alias-owner catalog name))))
    (if entry
        (print-function-entry entry stream)
        (format stream "~A is not in the registry~@[; ~A~]~%" (string-upcase name)
                (registry-suggestion catalog name)))
    (let ((behaviours (behaviours-naming catalog (if entry (control-function-name entry) name))))
      (dolist (behaviour behaviours)
        (format stream "  ~A  [~A~@[, L~D~]] ~A~%"
                (behaviour-id behaviour) (behaviour-status-label catalog behaviour) (behaviour-level behaviour)
                (or (behaviour-title behaviour) ""))
        (dolist (override (overrides-of-behaviour catalog (behaviour-id behaviour)))
          (format stream "      overridden in ~A~%" (override-in override))))
      (format stream "~D behaviour~:P name ~A~%" (length behaviours)
              (if entry (control-function-name entry) (string-upcase name)))
      (values entry behaviours))))
