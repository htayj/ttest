(in-package #:ttest/tests)

(define-test views)

(defparameter *scorecard-view-targets*
  '((:compatibility :closure "dec-vt52" "dec-vt100" "dec-vt102" "dec-vt220" "dec-vt320"
     "dec-vt420" "dec-vt520" "rxvt-unicode" "st")
    (:standards :own "xterm" "kitty")
    (:standards :direct "ecma-48" "ecma-35" "bracketed-paste" "in-band-resize-2048"
     "kitty-graphics-protocol" "kitty-keyboard-protocol" "osc-52-clipboard" "osc8-hyperlinks"
     "synchronized-output-2026" "terminal-unicode-core" "wcwidth-spec" "xterm-alt-screen"
     "xterm-color-control" "xterm-extended-sgr-color" "xterm-modified-keys" "xterm-mouse"
     "xterm-queries" "xterm-title" "xterm-winops")))

(define-test (views catalog-roles)
  (let ((catalog (t::load-catalog)))
    (loop for (role projection . ids) in *scorecard-view-targets*
          do (dolist (id ids)
               (is equal (list role projection) (multiple-value-list (t::standard-role catalog id)) "~A" id)))
    (is eq :unclassified (t::standard-role catalog :hpterm))
    (dolist (id '(:plan9-rio-text :linux-console))
      (is eq :compatibility (t::standard-role catalog id)))))

(defun write-view-fixture-run (root subject standard outcomes)
  (let ((run-id "2026-11-15T120000Z-bbbb"))
    (t::write-run
     (t::make-run :id run-id :subject subject :standard-id standard
                  :results (loop for (id outcome) in outcomes
                                 collect (t::make-result :test-id (concatenate 'string id "#one")
                                                         :behaviour-id id :subject subject
                                                         :run-id run-id :outcome outcome)))
     (merge-pathnames (format nil "results/~A/~A.lisp" subject standard) root))))

(defun scorecard-view-fixture (root)
  (let* ((base '("base/test/inherited" "base/test/excluded"))
         (xterm (loop for i from 1 to 7 collect (format nil "xterm/test/~D" i)))
         (kitty '("kitty/test/1" "kitty/test/2"))
         (catalog (apply #'catalog-of
                         '(standard :id :base :kind :spec :status :draft)
                         '(standard :id :ecma-48 :kind :spec :status :draft :includes (:base))
                         '(standard :id :dec-vt100 :kind :hardware :status :draft
                           :includes ((:base :except (base/test/excluded))))
                         '(standard :id :dec-vt102 :kind :hardware :status :draft :includes (:dec-vt100))
                         '(standard :id :xterm :kind :emulator :status :draft :includes (:base))
                         '(standard :id :kitty :kind :emulator :status :draft :includes (:base))
                         (mapcar #'behaviour-form (append base xterm kitty)))))
    (dolist (id '("xterm" "xterm-102" "xterm-420" "xterm-520" "xterm-525"
                  "kitty" "ghostty-vt" "terminal-simulator-vt100"))
      (t::catalog-add catalog (t::make-subject :id id)))
    (dolist (row '(("xterm" "xterm" :pass :pass :pass :pass :pass :pass :pass)
                   ("xterm-420" "xterm" :pass :pass :pass :pass :pass :pass :pass)
                   ("xterm-520" "xterm" :pass :pass :pass :pass :pass :pass :pass)
                   ("xterm-525" "xterm" :pass :pass)
                   ("ghostty-vt" "xterm" :pass :pass :pass :pass :fail :fail :fail)
                   ("kitty" "kitty" :pass :pass)
                   ("ghostty-vt" "kitty" :fail :fail)))
      (destructuring-bind (subject standard &rest outcomes) row
        (write-view-fixture-run root subject standard
                                (cons (list (first base) :fail)
                                      (mapcar #'list (if (string= standard "xterm") xterm kitty) outcomes)))))
    (dolist (row '(("ghostty-vt" "dec-vt100" "dec-vt102")
                   ("terminal-simulator-vt100" "dec-vt100")
                   ("xterm-102" "dec-vt100" "dec-vt102")
                   ("xterm-420" "dec-vt100" "dec-vt102")))
      (dolist (standard (rest row))
        (write-view-fixture-run root (first row) standard (mapcar #'list base '(:pass :pass)))))
    (write-view-fixture-run root "xterm-102" "ecma-48" (mapcar #'list base '(:pass :fail)))
    catalog))

(define-test (views scorecard-projections)
  (with-results-directory (root)
    (let ((catalog (scorecard-view-fixture root))
          (expected '((("xterm" "xterm") 7 7) (("xterm-420" "xterm") 7 7)
                      (("xterm-520" "xterm") 7 7) (("xterm-525" "xterm") 2 2)
                      (("ghostty-vt" "xterm") 4 7) (("kitty" "kitty") 2 2)
                      (("ghostty-vt" "kitty") 0 2)))
          (expected-outside '(("ghostty-vt" "dec-vt100") ("ghostty-vt" "dec-vt102")
                              ("terminal-simulator-vt100" "dec-vt100") ("xterm-102" "dec-vt100")
                              ("xterm-102" "dec-vt102") ("xterm-420" "dec-vt100") ("xterm-420" "dec-vt102")))
          (own nil) (direct nil) (outside nil))
      (dolist (card (t::current-scorecards catalog root))
        (let* ((score (getf card :score)) (id (getf score :standard))
               (subject (gethash (getf score :subject) (t::catalog-subjects catalog)))
               (pinned (find-if (lambda (group) (member id (cddr group) :test #'equal))
                                *scorecard-view-targets*)))
          (true pinned "No role pinned for scorecard target ~A" id)
          (is equal (list (first pinned) (second pinned))
              (multiple-value-list (t::standard-role catalog id)) "~A" id)
          (when (member (second pinned) '(:own :direct))
            (let* ((row (t::projected-score-row score :provisional (second pinned)))
                   (summary (list (list (getf score :subject) id) (getf row :pass) (getf row :determinable))))
              (if (eq :own (second pinned)) (push summary own) (push summary direct))))
          (when pinned
            (loop for (set nil statuses) in t::*score-sets*
                  for row = (t::projected-score-row score set (second pinned))
                  for counts = (t::target-accounting catalog subject id (second pinned) statuses
                                                     (getf score :behaviours))
                  for extra = (getf counts :outside-target)
                  do (true (<= (getf row :n) (+ (getf counts :selected) extra)))
                     (if (zerop extra)
                         (is equal (list (getf row :pass) (getf row :determinable) (getf row :not-applicable))
                             (list (getf counts :pass) (getf counts :definite) (getf counts :not-applicable))
                             "~A on ~A (~A)" (getf score :subject) id set)
                         (progn
                           (push (list (list (getf score :subject) id) set extra) outside)
                           (true (<= 0 (- (getf row :determinable) (getf counts :definite)) extra))
                           (true (<= 0 (- (getf row :pass) (getf counts :pass)) extra))))))))
      (is = (length expected) (length own))
      (is equal nil (set-exclusive-or own (copy-list expected) :test #'equal))
      (is equal '((("xterm-102" "ecma-48") 1 2)) direct)
      (is = (length expected-outside) (length outside))
      (is equal nil (set-exclusive-or outside
                                      (mapcar (lambda (key) (list key :provisional 1)) expected-outside)
                                      :test #'equal)))))

(define-test (views suppressed-ratios)
  (let* ((rows (t::set-rows "xterm" '("xterm") nil '(:draft) :hide-own-ratios t))
         (score (list :standard "xterm" :headline rows)))
    (is eq (second rows) (t::projected-score-row score :headline :own))
    (true (getf (t::projected-score-row score :headline :own) :hide-ratios))))

(defun view-result (id outcome &key (status :draft) (row (subseq id 0 (position #\/ id))))
  (list :id id :status status :row row :outcome outcome
        :results (list (t::make-result :behaviour-id id :outcome outcome))))

(define-test (views sparse-target)
  (let ((catalog (catalog-of (standard-form :a))) (subject (t::make-subject)))
    (dotimes (i 200)
      (t::catalog-add catalog (t::make-behaviour :id (format nil "a/test/~D" i) :home "a" :status :draft
                                                 :required (not (= i 1)))))
    (t::catalog-add catalog (t::make-behaviour :id "a/test/disputed" :home "a" :status :disputed))
    (let ((counts (t::target-accounting catalog subject "a" :closure '(:draft)
                                        (list (view-result "a/test/0" :pass) (view-result "a/test/1" :unsupported)
                                              (view-result "a/test/disputed" :pass :status :disputed)))))
      (is equal '(:selected 200 :not-applicable 1 :never-run 198 :indeterminate 0 :definite 1 :pass 1
                  :outside-target 0)
          counts)
      (is = 1/199 (t::target-measured-share counts))
      (false (= 1 (t::target-measured-share counts))))))

(define-test (views bound-own-target)
  (let* ((catalog (catalog-of (standard-form :base)
                              (standard-form :xterm :includes '((:base :when (>= :release "2")))
                                             :parameters '((:release :type :version)))
                              (behaviour-form "base/test/change") (behaviour-form "base/test/inherit")
                              (override-form "base/test/change" :xterm :changed)))
         (bound (t::make-subject :config '(:claim-bindings ((:xterm :release "2")))))
         (results (list (view-result "base/test/change" :error :row "xterm")
                        (view-result "base/test/inherit" :pass))))
    (flet ((counts (subject projection statuses)
             (t::target-accounting catalog subject :xterm projection statuses results)))
      (is equal '(:selected 1 :not-applicable 0 :never-run 0 :indeterminate 1 :definite 0 :pass 0
                  :outside-target 0)
          (counts bound :own '(:draft)))
      (is equal '(:selected 2 :not-applicable 0 :never-run 0 :indeterminate 1 :definite 1 :pass 1
                  :outside-target 0)
          (counts bound :closure '(:draft)))
      (is equal '(:selected 0 :not-applicable 0 :never-run 0 :indeterminate 0 :definite 0 :pass 0
                  :outside-target 1)
          (counts (t::make-subject) :own '(:draft)))
      (is = 2 (getf (counts (t::make-subject) :closure '(:draft)) :outside-target))
      (false (t::target-measured-share (counts bound :own '(:verified)))))))

(define-test (views direct-projection-is-first-row)
  (let* ((catalog (catalog-of (standard-form :base) (standard-form :p :includes '(:base))
                              (behaviour-form "p/test/own") (behaviour-form "base/test/inherited")))
         (counts (t::target-accounting catalog (t::make-subject) :p :direct '(:draft)
                                       (list (view-result "p/test/own" :pass)
                                             (view-result "base/test/inherited" :fail))))
         (rows (t::set-rows "p" '("p" "base") (list (view-result "p/test/own" :pass)
                                                     (view-result "base/test/inherited" :fail))
                            '(:draft)))
         (score (list :standard "p" :provisional rows)))
    (is eq (first rows) (t::projected-score-row score :provisional :direct))
    (is equal (list 2 1 2) (list (getf counts :selected) (getf counts :pass) (getf counts :definite)))
    (is equal (list (getf (first rows) :pass) (getf (first rows) :determinable))
        (list (getf counts :pass) (getf counts :definite)))
    (is = 1 (getf (t::target-accounting catalog (t::make-subject) :p :own '(:draft)
                                        (list (view-result "p/test/own" :pass)))
                  :selected))))

(define-test (views outside-target)
  (let* ((catalog (catalog-of (standard-form :base)
                              (standard-form :vt :includes '((:base :except (base/test/excluded))))
                              (behaviour-form "base/test/kept") (behaviour-form "base/test/excluded")))
         (counts (t::target-accounting catalog (t::make-subject) :vt :closure '(:draft)
                                       (list (view-result "base/test/kept" :pass)
                                             (view-result "base/test/excluded" :pass)
                                             (view-result "base/test/stray" :pass :status :disputed)))))
    (is equal '(:selected 1 :not-applicable 0 :never-run 0 :indeterminate 0 :definite 1 :pass 1
                :outside-target 1)
        counts)))

(define-test (views missing-own-row)
  (fail (t::projected-score-row (list :standard "xterm" :provisional (list (t::score-row "xterm" nil)))
                                :provisional :own))
  (fail (t::projected-score-row (list :standard "xterm" :provisional nil) :provisional :bundle)))
