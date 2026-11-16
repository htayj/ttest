(in-package #:ttest/tests)

(define-test verification)

(defparameter *doc-source*
  '(source :id :doc :title "Doc" :url "u" :edition "1" :retrieved "2026-11-15"))

(defun registry-of (functions &rest forms)
  (let ((catalog (apply #'catalog-of *doc-source* forms)))
    (dolist (form functions)
      (t::registry-add catalog (t::parse-function-form form nil)))
    (setf (t::catalog-function-order catalog) (reverse (t::catalog-function-order catalog)))
    catalog))

(defun fn (name origin &rest options)
  `(function :name ,name :origin ,origin :sources ((:doc :doc :where "s")) ,@options))

(defun named-behaviour (id names &key (tests '((test :slug :one :kind :cursor
                                                     :steps ((:send (:csi "1;1" #\H))
                                                             (:expect-cursor 1 1)))))
                                      title level notes observability)
  `(behaviour :id ,id :origin ,(subseq id 0 (position #\/ id)) :status :draft
              :sequences ,(mapcar (lambda (name) `(:csi "Pn" #\H :name ,name)) names)
              ,@(and title `(:title ,title))
              ,@(and level `(:level ,level))
              ,@(and notes `(:notes ,notes))
              ,@(and observability `(:observability ,observability))
              :tests ,tests))

(defun warning-messages (catalog)
  (mapcar #'t::problem-message
          (remove :error (t::validate-catalog catalog) :key #'t::problem-severity)))

(defun has-warning-p (catalog fragment)
  (and (find-if (lambda (message) (search fragment message)) (warning-messages catalog)) t))

(defun hardware-form (id &rest options)
  `(standard :id ,id :kind :hardware :status :draft ,@options))

(defparameter *spine*
  (list (standard-form :ecma-48)
        (hardware-form :dec-vt100 :includes '((:ecma-48 :functions (cup ed))))
        (hardware-form :dec-vt102 :level 1 :includes '((:dec-vt100) (:ecma-48 :functions (dch))))
        (hardware-form :dec-vt220 :level 2 :includes '((:dec-vt102) (:ecma-48 :functions (ich))))))

(defparameter *spine-functions*
  (list (fn "CUP" :ecma-48 :level 1 :present-on '(:dec-vt100 :dec-vt102 :dec-vt220))
        (fn "ED" :ecma-48 :level 1 :present-on '(:dec-vt100 :dec-vt102 :dec-vt220))
        (fn "DCH" :ecma-48 :level 1 :present-on '(:dec-vt102 :dec-vt220))
        (fn "ICH" :ecma-48 :level 2 :present-on '(:dec-vt220))
        (fn "ECH" :ecma-48 :level 2 :present-on '(:dec-vt220))
        (fn "DECOM" :dec-vt100 :kind :dec-mode :number 6 :level 1
            :present-on '(:dec-vt100 :dec-vt102 :dec-vt220))
        (fn "DECSTR" :dec-vt220 :level 2 :present-on '(:dec-vt220) :aliases '("DECSR"))
        (fn "IRM" :ecma-48 :kind :ansi-mode :number 4 :level 1 :present-on '(:dec-vt102 :dec-vt220))
        (fn "SM" nil :kind :family :members :ansi-mode)))

(defun spine-catalog (&rest behaviours)
  (apply #'registry-of *spine-functions* (append *spine* behaviours)))

(define-test (verification registry-parsing)
  (let ((entry (t::parse-function-form
                '(function :name decslrm :origin :dec-vt420 :sequence (:csi "Pl;Pr" #\s) :level 4
                  :present-on (:dec-vt420 :dec-vt510) :aliases (decsr) :x3-64 t
                  :sources ((:doc :doc)))
                nil)))
    (is equal "DECSLRM" (t::control-function-name entry))
    (is equal "dec-vt420" (t::control-function-origin entry))
    (is eq :function (t::control-function-kind entry))
    (is equal '("dec-vt420" "dec-vt510") (t::control-function-present-on entry))
    (is equal '("DECSR") (t::control-function-aliases entry))
    (true (t::control-function-x3-64 entry)))
  (fail (t::parse-function-form '(function :name "X" :kind :macro) nil) 't::data-error)
  (fail (t::parse-function-form '(function :name "X" :level 9) nil) 't::data-error)
  (fail (t::parse-function-form '(function :name "X" :colour :red) nil) 't::data-error)
  (fail (t::parse-function-form '(behaviour :id "a/b/c") nil) 't::data-error))

(define-test (verification registry-entry-checks)
  (let ((catalog (registry-of (list (fn "CUP" :nowhere)
                                    (fn "CUP" :a)
                                    (fn "ED" :a :present-on '(:dec-vt100))
                                    (fn "IRM" :a :kind :ansi-mode)
                                    (fn "SM" nil :kind :family)
                                    (fn "DCH" :a :sequence '(:csi "1" #\Space))
                                    '(function :name "DL" :origin :a)
                                    (fn "IL" :a :aliases '("ED")))
                              (standard-form :a))))
    (expect-errors catalog "duplicate function id CUP" ":origin nowhere is not a standard"
                   ":present-on names dec-vt100" "has no :level" "a mode needs its :number"
                   "a family needs :members" ":sequence: malformed CSI" "has no :sources"
                   "alias ED is already the name of ED")))

(define-test (verification rule-1-edge-names)
  (let ((catalog (registry-of (list (fn "CUP" :a) (fn "DECSTR" :a :aliases '("DECSR"))
                                    (fn "SM" nil :kind :family :members :ansi-mode))
                              (standard-form :a)
                              (standard-form :b :includes '((:a :functions (cup cpu decsr sm)))))))
    (expect-errors catalog "the edge to a names CPU, which is not in standards/functions.lisp; did you mean CUP?"
                   "names DECSR, which is not in standards/functions.lisp; DECSR is how some documents spell DECSTR"
                   "names SM, a family; name its modes instead")))

(define-test (verification rule-2-and-6-sequence-names)
  (let ((t::*registry-strict* nil)
        (catalog (spine-catalog (named-behaviour "ecma-48/cursor/cpu" '("CPU"))
                                (named-behaviour "ecma-48/modes/sm" '("SM")))))
    (true (has-warning-p catalog ":sequences names CPU, which is not in standards/functions.lisp"))
    (false (has-error-p catalog ":sequences names CPU"))
    (true (has-error-p catalog ":sequences names SM; name the mode"))
    (let ((t::*registry-strict* t))
      (true (has-error-p catalog ":sequences names CPU")))))

(define-test (verification rule-4-home)
  (flet ((home-errors (&rest behaviours)
           (remove-if-not (lambda (message) (search "Author it in" message))
                          (error-messages (apply #'spine-catalog behaviours)))))
    (is equal '() (home-errors (named-behaviour "ecma-48/cursor/cup-moves" '("CUP"))
                               (named-behaviour "dec-vt100/cursor/cup-clamps" '("CUP"))
                               (named-behaviour "dec-vt100/cursor/cup-origin" '("CUP" "DECOM"))
                               (named-behaviour "dec-vt102/edit/dch-default" '("DCH"))
                               (named-behaviour "dec-vt220/reset/decstr-keeps-cursor" '("DECSTR" "CUP"))))
    (let ((errors (home-errors (named-behaviour "dec-vt220/cursor/cup-again" '("CUP")))))
      (is = 1 (length errors))
      (true (search "CUP is ecma-48's, introduced on the spine by dec-vt100" (first errors))))
    (is = 1 (length (home-errors (named-behaviour "dec-vt102/edit/ich-early" '("ICH")))))
    (let ((catalog (apply #'registry-of *spine-functions*
                          (append *spine*
                                  (list (standard-form :colour :deviates '(:ecma-48))
                                        (standard-form :other)
                                        (named-behaviour "colour/sgr/indexed" '("CUP"))
                                        (named-behaviour "other/sgr/indexed" '("CUP")))))))
      (false (has-error-p catalog "not colour's"))
      (true (has-error-p catalog "not other's")))))

(define-test (verification rule-4-later-parameters-and-stub-origins)
  (flet ((home-errors (functions standards &rest behaviours)
           (remove-if-not (lambda (message) (search "Author it in" message))
                          (error-messages (apply #'registry-of functions (append standards behaviours))))))
    (let ((functions (append *spine-functions*
                             (list (fn "DSR" :ecma-48 :level 1 :present-on '(:dec-vt100 :dec-vt102 :dec-vt220))
                                   (fn "DA" :ecma-48 :level 1 :present-on '(:dec-vt100 :dec-vt102 :dec-vt220))
                                   (fn "DECSCL" :dec-vt220 :level 2 :present-on '(:dec-vt220 :dec-vt320)))))
          (standards (append *spine*
                             (list (hardware-form :dec-vt320 :level 3 :includes '((:dec-vt220)))))))
      (is equal '() (home-errors functions standards
                                 (named-behaviour "dec-vt220/reports/dsr-printer-status" '("DSR") :level 2)
                                 (named-behaviour "dec-vt320/level/decscl-63-da1" '("DECSCL" "DA") :level 3)))
      (is = 1 (length (home-errors functions standards
                                   (named-behaviour "dec-vt220/reports/dsr-again" '("DSR")))))
      (is = 1 (length (home-errors functions standards
                                   (named-behaviour "dec-vt320/reports/dsr-at-two" '("DSR") :level 2))))
      (false (has-warning-p (apply #'registry-of functions
                                   (append standards
                                           (list (named-behaviour "dec-vt320/level/decscl-63-da1" '("DECSCL" "DA")
                                                                  :level 3))))
                            ":level 3 differs")))
    (let ((functions (list (fn "DECSCUSR" :dec-vt510 :level 4 :present-on '(:dec-vt510 :dec-vt520))))
          (standards (list '(standard :id :dec-vt510 :kind :hardware :level 4 :status :stub)
                           (hardware-form :dec-vt520 :level 5 :includes '((:dec-vt510)))
                           (hardware-form :dec-vt999 :level 5 :includes '((:dec-vt520))))))
      (is equal '() (home-errors functions standards
                                 (named-behaviour "dec-vt520/cursor/decscusr-state" '("DECSCUSR") :level 4)))
      (is = 1 (length (home-errors functions standards
                                   (named-behaviour "dec-vt999/cursor/decscusr-state" '("DECSCUSR") :level 4)))))))

(define-test (verification rule-5-level)
  (let ((catalog (spine-catalog (named-behaviour "dec-vt220/edit/ich-level" '("ICH") :level 1)
                                (named-behaviour "dec-vt220/edit/ech-level" '("ECH") :level 2))))
    (true (has-warning-p catalog ":level 1 differs from 2"))
    (false (has-warning-p catalog ":level 2 differs"))))

(define-test (verification deltas)
  (let* ((catalog (spine-catalog))
         (rows (t::function-deltas catalog))
         (vt220 (find-if (lambda (row) (and (equal "dec-vt220" (getf row :standard))
                                            (equal "ecma-48" (getf row :target))))
                         rows))
         (vt102 (find-if (lambda (row) (and (equal "dec-vt102" (getf row :standard))
                                            (equal "ecma-48" (getf row :target))))
                         rows)))
    (is equal '("ECH") (getf vt220 :missing))
    (is equal '() (getf vt220 :extra))
    (is equal '("ICH") (getf vt220 :agreed))
    (is equal '("IRM") (getf vt102 :missing))
    (true (has-warning-p catalog "the dec-vt220 edge (L2) to ecma-48 disagrees"))
    (let ((text (with-output-to-string (stream) (t::print-function-deltas catalog stream))))
      (true (search "registry introduces here, edge lacks: ECH" text))
      (true (search "disagreement" text)))))

(define-test (verification duplicate-observation)
  (let* ((test '((test :slug :clamp :kind :cursor
                  :steps ((:send (:csi "999;1" #\H)) (:expect-cursor (:rows) 1)))))
         (catalog (spine-catalog
                   (named-behaviour "ecma-48/cursor/cup-limit" '("CUP") :tests test
                                    :title "CUP stops at the last line")
                   (named-behaviour "dec-vt100/cursor/cup-clamps" '("CUP") :tests test
                                    :title "The last line stops CUP"))))
    (true (has-error-p catalog "duplicate observation of"))
    (true (has-warning-p catalog "title nearly duplicates")))
  (let ((catalog (spine-catalog
                  (named-behaviour "ecma-48/cursor/cup-limit" '("CUP"))
                  (named-behaviour "dec-vt100/cursor/cup-other" '("CUP")
                                   :tests '((test :slug :x :kind :cursor
                                             :steps ((:send (:csi "2;2" #\H)) (:expect-cursor 2 2))))))))
    (false (has-error-p catalog "duplicate observation"))))

(define-test (verification new-step-shapes)
  (flet ((with-steps (steps &rest restore)
           (catalog-of (hardware-form :a :level 3)
                       (behaviour-form "a/cursor/cup"
                                       :tests `((test :slug :one :kind :cursor :steps ,steps
                                                      ,@(and restore `(:restore ,(first restore)))))))))
    (is equal '() (error-messages
                   (with-steps '((:send (:csi "?6" #\h))
                                 (:via (:decrqm (:expect-mode (:dec 6) :set))
                                       (:cpr (:expect-cursor 1 1)))
                                 (:expect-mode (:ansi 4) (:one-of :reset :permanently-reset))
                                 (:expect-status "r" :params (3 10))
                                 (:expect-status "m" :params (:sgr-set 1 4 7))
                                 (:expect-invalid-status "z")
                                 (:expect-cursor-report :row 1 :col (:cols) :origin t :attrs (:bold)
                                                        :g0 "B" :charset-sizes (94 94 94 94))
                                 (:expect-tab-stops (:every 8))
                                 (:expect-tab-stops (9 17 (:cols)))
                                 (:expect-checksum (1 1 1 3) :equals (:rect 2 1 2 3))
                                 (:expect-checksum (1 1 1 1) :reply-shape t)
                                 (:detect)))))
    (true (t::grid-clause-p '(:cell 1 1 "A" :attrs (:reverse :protected))))
    (false (t::grid-clause-p '(:cell 1 1 "A" :colour (:red))))
    (true (has-error-p (with-steps '((:via (:modem (:expect-cursor 1 1))))) "is not a route"))
    (true (has-error-p (with-steps '((:via (:cpr (:via (:cpr (:expect-cursor 1 1)))))))
                       "may not nest :via"))
    (true (has-error-p (with-steps '((:expect-mode (:dec 6) :on))) "needs (:dec N) or (:ansi N)"))
    (true (has-error-p (with-steps '((:expect-status 1))) "needs a SELECTOR string"))
    (true (has-error-p (with-steps '((:expect-cursor-report :row 1 :gl 7))) ":gl and :gr are 0 to 3"))
    (true (has-error-p (with-steps '((:expect-tab-stops 8))) "takes one list of columns"))
    (true (has-error-p (with-steps '((:expect-checksum (1 1 1 1) :equals (:rect 1 1))))
                       "compare with (:rect"))
    (true (has-error-p (with-steps '((:expect-checksum (1 1 1 1) :equals (:rect 1 1 1 1)
                                      :reply-shape t)))
                       "exactly one of"))
    (true (has-error-p (with-steps '((:expect-grid (:cell 1 1 "A" :attrs (:shiny)))))
                       "needs one or more"))
    (true (has-error-p (with-steps '((:send (:csi "62;1\"" #\p)) (:expect-cursor 1 1)))
                       "its :restore must end with (:send (:decscl :probed))"))
    (is equal '() (error-messages (with-steps '((:send (:csi "62;1\"" #\p)) (:expect-cursor 1 1))
                                              '((:send (:decscl :probed))))))
    (true (has-error-p (with-steps '((:via (:cpr (:send (:csi "61;1\"" #\p)) (:expect-cursor 1 1)))))
                       "its :restore must end with (:send (:decscl :probed))"))
    (true (has-error-p (with-steps '((:send (:repeat 1 (:csi "61;1\"" #\p))) (:expect-cursor 1 1)))
                       "its :restore must end with (:send (:decscl :probed))"))
    (false (has-error-p (with-steps '((:send (:csi "?6$" #\p)) (:expect-cursor 1 1))) "DECSCL"))
    (dolist (inner '((:snapshot :name "a") (:show-observation :at (1 1) :label "x") (:detect)))
      (true (has-error-p (with-steps `((:via (:cpr ,inner (:expect-cursor 1 1)))))
                         "may not nest :via, :snapshot, :show-observation or :detect")))
    (true (t::assertion-step-p '(:via (:cpr (:expect-cursor 1 1)) (:decrqm (:expect-mode (:dec 6) :set)))))
    (false (t::assertion-step-p '(:via (:cpr (:send (:c0 :cr))) (:decrqm (:expect-mode (:dec 6) :set)))))))

(define-test (verification low-level-report-rule)
  (flet ((catalog-with (steps &key observability notes)
           (catalog-of (hardware-form :dec-vt102 :level 1)
                       (hardware-form :dec-vt320 :level 3)
                       (named-behaviour "dec-vt102/modes/decom-set" '("DECOM")
                                        :tests `((test :slug :one :kind :mode :steps ,steps))
                                        :observability observability :notes notes)
                       (named-behaviour "dec-vt320/modes/decom-set" '("DECOM")
                                        :tests `((test :slug :one :kind :mode :steps ,steps))))))
    (let ((catalog (catalog-with '((:expect-mode (:dec 6) :set)))))
      (true (has-error-p catalog "outside :via, so a genuine Level 1 or 2 terminal cannot be observed"))
      (is = 1 (count-if (lambda (message) (search "Level 1 or 2" message)) (error-messages catalog))))
    (true (has-error-p (catalog-with '((:via (:decrqm (:expect-mode (:dec 6) :set)))))
                       "offers no :via group on :cpr, :grid or :reply"))
    (false (has-error-p (catalog-with '((:via (:decrqm (:expect-mode (:dec 6) :set))
                                              (:cpr (:expect-cursor 5 1)))))
                        "Level 1"))
    (false (has-error-p (catalog-with '((:expect-mode (:dec 6) :set))
                                      :observability '(:mode :reports-only)
                                      :notes "Only a report can show this.")
                        "Level 1"))))

(define-test (verification reference-plans)
  (let ((catalog (catalog-of (standard-form :a :reference-impl '(:subjects (:x) :max-level 2 :stand-in t
                                                                 :cross-check (:y (:x :max-level 1))))
                             (standard-form :b :reference-impl '(:terminal-simulator :profile :no-avo))
                             (standard-form :c :reference-impl '(:subjects (:nobody)))
                             '(subject :id :x :program "xterm")
                             '(subject :id :y :program "y"))))
    (expect-errors catalog ":reference-impl must be (:subjects" ":reference-impl names nobody")
    (false (has-error-p catalog "a: "))
    (is equal (format nil "x stand-in --max-level 2~%y cross-check~%x cross-check --max-level 1~%")
        (with-output-to-string (stream)
          (t::print-reference-plan (t::find-standard catalog :a) stream)))))

(defparameter *verification-subjects*
  '((subject :id :sim :program "sim" :reference t)
    (subject :id :xterm-420 :program "xterm")
    (subject :id :xterm-102 :program "xterm")
    (subject :id :ghostty-vt :program "ghostty")))

(defun verification-catalog (status records &key (reference-impl '(:subjects (:sim))) override)
  (let ((catalog (apply #'catalog-of
                        (standard-form :h :reference-impl reference-impl)
                        (standard-form :k :includes '(:h))
                        (behaviour-form "h/cursor/cup" :status status)
                        (append (and override (list (override-form "h/cursor/cup" :k :alt)))
                                *verification-subjects*))))
    (dolist (record records)
      (destructuring-bind (standard . form) record
        (setf (t::catalog-verifications catalog)
              (append (t::catalog-verifications catalog)
                      (list (t::parse-verification-form form standard nil))))))
    catalog))

(defun record (status &key (audit :confirmed) cross reference (standard "h"))
  `(,standard verification :behaviour h/cursor/cup :status ,status
              ,@(and audit `(:source-audit (:date "2026-11-15" :agent "t" :result ,audit)))
              :cross-suite ,cross
              :reference ,reference))

(define-test (verification promotion-rules)
  (let ((sim-pass '((:subject :sim :run "run-1" :outcome :pass :tier 1)))
        (agreement '((:subject :xterm-420 :run "run-2" :outcome :pass :tier 1)
                     (:subject :ghostty-vt :run "run-3" :outcome :unobservable :tier 2)))
        (both-pass '((:subject :xterm-420 :run "run-2" :outcome :pass :tier 1)
                     (:subject :ghostty-vt :run "run-3" :outcome :pass :tier 2))))
    (is equal '() (error-messages (verification-catalog :verified (list (record :verified :reference sim-pass)))))
    (true (has-error-p (verification-catalog :verified (list (record :verified :reference agreement)))
                       ":status :verified exceeds what the record supports (:verified-provisional)"))
    (is equal '() (error-messages
                   (verification-catalog :verified-provisional
                                         (list (record :verified-provisional :reference agreement)))))
    (true (has-error-p (verification-catalog :verified (list (record :verified :audit :contradicted
                                                                     :reference sim-pass)))
                       "the source audit says :contradicted"))
    (true (has-error-p (verification-catalog
                        :verified (list (record :verified :reference sim-pass
                                                :cross '((:suite :vttest :where "w" :agrees nil)))))
                       "(:disputed): :vttest disagrees"))
    (is equal '() (error-messages
                   (verification-catalog
                    :verified (list (record :verified :reference sim-pass
                                            :cross '((:suite :vttest :where "w" :agrees :resolved
                                                      :notes "the manual wins")
                                                     (:suite :libvterm :agrees :not-covered)))))))
    (true (has-error-p (verification-catalog :verified (list (record :verified :reference
                                                                     '((:subject :sim :run "r" :outcome :pass :tier 3)))))
                       "exceeds"))
    (true (has-error-p (verification-catalog :draft (list (record :verified-provisional :reference agreement)))
                       "the record says :verified-provisional but the behaviour says :draft"))
    (let ((stand-in (verification-catalog :verified (list (record :verified :reference
                                                                  '((:subject :xterm-102 :run "r" :outcome :pass :tier 1))))
                                          :reference-impl '(:subjects (:xterm-102) :max-level 1 :stand-in t))))
      (true (has-error-p stand-in "(:verified-provisional)"))
      (let ((t::*emulator-agreement-verifies* '("h")))
        (true (has-error-p stand-in "(:verified-provisional)"))))
    (let ((t::*emulator-agreement-verifies* '("h")))
      (true (has-error-p (verification-catalog :verified (list (record :verified :reference agreement)))
                         "(:verified-provisional)"))
      (is equal '() (error-messages (verification-catalog :verified (list (record :verified :reference both-pass))))))
    (let ((t::*emulator-agreement-verifies* '()))
      (true (has-error-p (verification-catalog :verified (list (record :verified :reference both-pass)))
                         "(:verified-provisional)")))
    (let ((t::*registry-strict* nil))
      (is equal '() (error-messages (verification-catalog :verified-provisional '()))))
    (let ((t::*registry-strict* t))
      (true (has-error-p (verification-catalog :verified-provisional '()) "needs a record")))
    (true (has-error-p (verification-catalog :draft (list (record :draft) (record :draft))) "a second record"))
    (true (has-error-p (verification-catalog :draft (list (record :draft :standard "k")))
                       "may only verify k's own behaviours or its overrides"))
    (is equal '() (error-messages (verification-catalog :draft (list (record :verified-provisional :standard "k"
                                                                             :reference agreement))
                                                        :override t)))
    (true (has-error-p (verification-catalog :draft (list (record :draft :reference
                                                                  '((:subject :nobody :run "r" :outcome :pass :tier 1)))))
                       ":reference subject nobody is not in subjects/"))
    (fail (t::parse-verification-form '(verification :behaviour a/b/c :status :draft
                                         :source-audit (:date "d" :result :maybe))
                                      "a" nil)
          't::data-error)
    (fail (t::parse-verification-form '(verification :behaviour a/b/c :status :draft
                                         :cross-suite ((:suite :vttest :agrees :resolved)))
                                      "a" nil)
          't::data-error)
    (fail (t::parse-verification-form '(verification :behaviour a/b/c :status :draft
                                         :reference ((:subject :x :run "r" :outcome :great :tier 1)))
                                      "a" nil)
          't::data-error)))

(define-test (verification reference-entries-from-runs)
  (let* ((run (t::make-run :id "r" :subject "xterm-420" :standard-id "dec-vt102"
                           :probe '(:max-level 1)
                           :results (list (t::make-result :test-id "a/b/c#one" :behaviour-id "a/b/c"
                                                          :outcome :pass :tier 1)
                                          (t::make-result :test-id "a/b/c#two" :behaviour-id "a/b/c"
                                                          :outcome :fail :tier 2)
                                          (t::make-result :test-id "a/b/d#one" :behaviour-id "a/b/d"
                                                          :outcome :pass :tier 2))))
         (entries (t::reference-entries-from-run run "run-x")))
    (is equal '(("a/b/c" (:subject :xterm-420 :run "run-x" :max-level 1 :outcome :fail :tier 2))
                ("a/b/d" (:subject :xterm-420 :run "run-x" :max-level 1 :outcome :pass :tier 2)))
        entries)))

(define-test (verification cli-commands)
  (flet ((run-cli (&rest arguments)
           (let ((code nil))
             (values (with-output-to-string (*standard-output*)
                       (let ((*error-output* (make-broadcast-stream)))
                         (setf code (t:main arguments))))
                     code))))
    (multiple-value-bind (output code) (run-cli "functions" "--check-deltas")
      (is = 0 code)
      (true (search "dec-vt102 (L1) -> ecma-48" output)))
    (multiple-value-bind (output code) (run-cli "functions" "--behaviours" "CUP")
      (is = 0 code)
      (true (search "ecma-48/cursor/cup " output))
      (true (search "dec-vt100/cursor/cup-clamps-to-screen" output)))
    (multiple-value-bind (output code) (run-cli "functions" "decsr")
      (is = 0 code)
      (true (search "DECSTR" output)))
    (is = 1 (nth-value 1 (run-cli "functions" "CPU")))
    (multiple-value-bind (output code) (run-cli "functions")
      (is = 0 code)
      (true (search "functions in standards/functions.lisp" output)))
    (multiple-value-bind (output code) (run-cli "index" "--reference" "dec-vt220")
      (is = 0 code)
      (is equal (format nil "xterm-220 stand-in --max-level 2~%ghostty-vt cross-check~%") output))
    (multiple-value-bind (output code) (run-cli "index" "--reference" "dec-vt100")
      (is = 0 code)
      (true (search "terminal-simulator-vt100 reference" output))
      (true (search "xterm-420 cross-check --max-level 1" output)))
    (is = 2 (nth-value 1 (run-cli "index" "--reference" "dec-vt510")))
    (multiple-value-bind (output code) (run-cli "verify")
      (declare (ignore code))
      (true (search "without a record" output)))
    (is = 2 (nth-value 1 (run-cli "verify" "--from-runs")))
    (multiple-value-bind (output code) (run-cli "verify" "--stale")
      (is = 0 code)
      (true (search "0 stale references" output)))))

(define-test (verification repository-registry)
  (let* ((catalog (t::load-catalog))
         (entries (t::registry-entries catalog))
         (problems (t::validate-catalog catalog)))
    (true (<= 170 (length entries)) "~D registry entries" (length entries))
    (dolist (entry entries)
      (true (t::control-function-sources entry) "~A has no sources" (t::control-function-name entry))
      (when (t::control-function-present-on entry)
        (true (t::control-function-level entry))))
    (is equal '() (mapcar #'t::problem-message (remove :warning problems :key #'t::problem-severity)))
    (dolist (problem (remove :error problems :key #'t::problem-severity))
      (true (search "--check-deltas" (t::problem-message problem)) "unexpected warning ~A"
            (t::problem-message problem)))
    (is equal '("CRM" "EBM" "ERM" "FEAM" "FETM" "GATM" "HEM" "IRM" "KAM" "LNM" "MATM" "PUM" "SATM" "SRM"
                "SRTM" "TSM" "TTM" "VEM")
        (sort (remove-if-not (lambda (name)
                               (member (t::control-function-kind (t::registry-entry catalog name))
                                       '(:ansi-mode)))
                             (copy-list (t::edge-functions
                                         (first (t::standard-includes
                                                 (t::find-standard catalog :ansi-x3-64))))))
              #'string<))
    (dolist (standard (t::catalog-standard-order catalog))
      (dolist (edge (t::standard-includes (t::find-standard catalog standard)))
        (false (intersection '("SM" "RM" "DECSET" "DECRST") (t::edge-functions edge) :test #'string=))))
    (dolist (id '(:ecma-48 :ecma-35 :dec-vt52 :dec-vt100 :dec-vt102 :dec-vt220 :dec-vt320 :dec-vt420
                  :dec-vt520 :xterm :xterm-queries :xterm-winops :xterm-title :xterm-alt-screen :xterm-mouse
                  :bracketed-paste :xterm-modified-keys :xterm-extended-sgr-color :xterm-color-control
                  :osc-52-clipboard))
      (true (t::reference-plan (t::find-standard catalog id)) "~A has no :reference-impl" id))))

(define-test (verification m3b-registry-contract)
  (let ((catalog (t::load-catalog)))
    (dolist (pair '(("?2026" :synchronized-output-2026) ("?2027" :terminal-unicode-core)
                    ("?2048" :in-band-resize-2048) ("OSC8" :osc8-hyperlinks)
                    ("KITTY-KEYBOARD" :kitty-keyboard-protocol)
                    ("KITTY-KEYBOARD-QUERY" :kitty-keyboard-protocol)
                    ("KITTY-KEYBOARD-FLAGS" :kitty-keyboard-protocol)
                    ("KITTY-KEYBOARD-PUSH" :kitty-keyboard-protocol)
                    ("KITTY-KEYBOARD-POP" :kitty-keyboard-protocol)
                    ("KITTY-GRAPHICS" :kitty-graphics-protocol)
                    ("?1001" :xterm-mouse) ("XTHIGHLIGHT" :xterm-mouse)))
      (let ((entry (t::registry-entry catalog (first pair))))
        (true entry "missing ~A" (first pair))
        (when entry
          (is equal (string-downcase (symbol-name (second pair))) (t::control-function-origin entry))
          (false (t::control-function-level entry))
          (false (t::control-function-present-on entry))
          (true (t::control-function-sources entry)))))
    (dolist (id '(:kitty-keyboard-protocol :kitty-graphics-protocol))
      (is equal '("kitty") (t::reference-subject-ids (t::find-standard catalog id))))
    (dolist (id '(:osc8-hyperlinks :synchronized-output-2026 :terminal-unicode-core
                  :in-band-resize-2048 :wcwidth-spec))
      (let ((standard (t::find-standard catalog id)))
        (false (t::reference-plan-problem catalog standard))
        (false (t::reference-subject-ids standard))
        (true (getf (t::reference-plan standard) :unavailable-reference))))))

(define-test (verification rule-5-level-acknowledgement)
  (let* ((form (named-behaviour "ecma-48/cursor/later-parameters" '("CUP") :level 2
                               :notes "A note alone is not an acknowledgement."))
         (catalog (spine-catalog form)))
    (true (has-warning-p catalog ":level 2 differs"))
    (let* ((reason "These parameters arrive at Level 2, after CUP itself.")
           (acknowledged (append form (list :level-justified reason)))
           (catalog (spine-catalog acknowledged)))
      (is equal reason (t::behaviour-level-justified
                        (t::find-behaviour catalog "ecma-48/cursor/later-parameters")))
      (false (has-warning-p catalog ":level 2 differs")))
    (dolist (invalid '(t "" "   " 2))
      (fail (parse (append form (list :level-justified invalid))) 't::data-error))))

(define-test (verification cli-standard-filter-exit-status)
  (let* ((catalog (catalog-of '(standard :id :a) '(standard :id :b)
                               '(behaviour :id "a/g/unchecked" :origin :a :status :draft)
                               '(behaviour :id "b/g/overclaimed" :origin :b :status :verified)))
         (original (symbol-function 't::load-catalog)))
    (unwind-protect
         (progn
           (setf (symbol-function 't::load-catalog) (lambda (&rest arguments)
                                                    (declare (ignore arguments)) catalog))
           (let ((output (make-string-output-stream)))
             (let ((*standard-output* output))
               (is = 0 (t::command-verify '("--standard" "a"))))
             (let ((text (get-output-stream-string output)))
               (true (search "a/g/unchecked" text))
               (false (search "b/g/overclaimed" text))))
           (let ((*standard-output* (make-broadcast-stream)))
             (is = 1 (t::command-verify '("--standard" "b")))
             (is = 1 (t::command-verify '()))))
      (setf (symbol-function 't::load-catalog) original))))

(define-test (verification strict-default)
  (true t::*registry-strict*)
  (true (has-error-p (spine-catalog (named-behaviour "ecma-48/cursor/typo" '("CPU")))
                     ":sequences names CPU"))
  (true (has-error-p (spine-catalog (named-behaviour "dec-vt100/cursor/no-level" '("CUP")))
                     "a spine behaviour needs :level (the registry says 1)"))
  (false (has-error-p (spine-catalog (named-behaviour "dec-vt100/cursor/with-level" '("CUP") :level 1))
                      "a spine behaviour needs :level"))
  (true (has-error-p (verification-catalog :verified-provisional '()) "needs a record")))

(define-test reference-plan-roles
  (dolist (plan '(nil (:subjects (:sim)) (:subjects (:sim) :stand-in t :max-level 2)
                  (:subjects () :unavailable-reference "Origin adapter unavailable" :cross-check (:ghostty-vt))))
    (let* ((catalog (verification-catalog :draft nil :reference-impl plan))
           (standard (t::find-standard catalog :h)))
      (false (t::reference-plan-problem catalog standard))
      (when (getf plan :unavailable-reference)
        (false (t::reference-subject-ids standard))
        (true (search "Origin adapter unavailable"
                      (with-output-to-string (stream) (t::print-reference-plan standard stream)))))))
  (dolist (plan '((:subjects ())
                  (:subjects (:sim) :unavailable-reference "contradiction" :cross-check (:ghostty-vt))
                  (:subjects () :unavailable-reference "" :cross-check (:ghostty-vt))
                  (:subjects () :unavailable-reference "missing")
                  (:subjects () :unavailable-reference "missing" :cross-check (:ghostty-vt) :max-level 2)
                  (:subjects () :unavailable-reference "missing" :cross-check (:ghostty-vt) :stand-in nil)
                  (:subjects (:sim) :subjects (:sim))
                  (:subjects (:sim) :unknown t)
                  (:subjects (:sim) :cross-check :ghostty-vt)
                  (:subjects (:sim) :cross-check (:unknown))))
    (let ((catalog (verification-catalog :draft nil :reference-impl plan)))
      (true (t::reference-plan-problem catalog (t::find-standard catalog :h)) "~S" plan)))
  (let* ((plan '(:subjects () :unavailable-reference "Missing origin" :cross-check (:sim)))
         (catalog (verification-catalog :verified
                                        (list (record :verified :reference
                                                       '((:subject :sim :run "r" :outcome :pass :tier 1))))
                                        :reference-impl plan))
         (behaviour (t::find-behaviour catalog "h/cursor/cup")))
    (setf (t::behaviour-exemplar behaviour) '(:system "sim"))
    (true (has-error-p catalog ":status :verified exceeds")))
  (let ((catalog (verification-catalog :verified
                                       (list (record :verified :reference
                                                      '((:subject :sim :run "r" :outcome :pass :tier 4)))))))
    (true (has-error-p catalog ":status :verified exceeds")))
  (is equal '("dec-vt102" "dec-vt220") t::*emulator-agreement-verifies*))

(define-test (reference-plan-roles cross-check-ceiling)
  (let* ((plan '(:subjects () :unavailable-reference "Missing origin" :cross-check (:sim)))
         (catalog (verification-catalog :verified
                                        (list (record :verified :reference
                                                       '((:subject :xterm-420 :run "x" :outcome :pass :tier 1)
                                                         (:subject :ghostty-vt :run "g" :outcome :pass :tier 2))))
                                        :reference-impl plan))
         (t::*emulator-agreement-verifies* '("h")))
    (true (has-error-p catalog ":status :verified exceeds")))
  (dolist (plan '((:subjects (:sim) :stand-in nil) (:subjects (:sim) :max-level nil)
                  (:subjects (:sim :sim)) (:subjects (:sim) :cross-check (:ghostty-vt :ghostty-vt))))
    (let ((catalog (verification-catalog :draft nil :reference-impl plan)))
      (true (t::reference-plan-problem catalog (t::find-standard catalog :h))))))
