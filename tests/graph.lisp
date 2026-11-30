(in-package #:ttest/tests)

(defun graph-catalog (&rest forms)
  (apply #'catalog-of forms))

(defun kind-form (id kind &rest options)
  `(standard :id ,id :kind ,kind :status :stub ,@options))

(defun expect-errors (catalog &rest fragments)
  (dolist (fragment fragments)
    (true (has-error-p catalog fragment) "expected an error mentioning ~S in ~S"
          fragment (error-messages catalog))))

(define-test graph)

(define-test (graph parse-standard-fields)
  (let ((standard (parse '(standard :id :console :kind :emulator :status :stub
                           :parameters ((:kernel :type :version)
                                        (:firmware :type :enum :values ("8;7;3" "8;7;5")))
                           :includes ((:vt102) (:t416 :functions (sgr) :when (>= :kernel "7.1")))
                           :adopts (:mouse (:alt-screen :min-version "1.2" :when (>= :kernel "6.18")))
                           :emulates (:vt52)
                           :deviates (:xterm)
                           :conflicts-with (:ansi-sys (:vt420 :note "CSI s"))
                           :origin (:disputed :a :b)
                           :detection (:decrqm 2026)
                           :notes "n"))))
    (is equal '(:kernel :firmware)
        (mapcar #'t::parameter-spec-name (t::standard-parameters standard)))
    (is equal '(:version :enum) (mapcar #'t::parameter-spec-type (t::standard-parameters standard)))
    (is equal '("8;7;3" "8;7;5") (t::parameter-spec-values (second (t::standard-parameters standard))))
    (let ((edge (second (t::standard-includes standard))))
      (is equal "t416" (t::edge-target edge))
      (is equal '("SGR") (t::edge-functions edge))
      (is equal "7.1" (third (t::edge-when edge))))
    (is equal '("mouse" "alt-screen") (mapcar #'t::adoption-target (t::standard-adopts standard)))
    (is equal '(nil "1.2") (mapcar #'t::adoption-min-version (t::standard-adopts standard)))
    (true (t::adoption-when (second (t::standard-adopts standard))))
    (is equal '("vt52") (t::standard-emulates standard))
    (is equal '("xterm") (t::standard-deviates standard))
    (is equal '("ansi-sys" "vt420") (mapcar #'t::conflict-target (t::standard-conflicts-with standard)))
    (is equal '(nil "CSI s") (mapcar #'t::conflict-note (t::standard-conflicts-with standard)))
    (is equal '(:disputed "a" "b") (t::standard-origin standard))
    (is equal '(:decrqm 2026) (t::standard-detection standard))
    (is equal "n" (t::standard-notes standard)))
  (is eq :unverified (t::standard-origin (parse '(standard :id :p :origin :unverified))))
  (is equal "kitty" (t::standard-origin (parse '(standard :id :p :origin :kitty))))
  (false (t::standard-origin (parse '(standard :id :p)))))

(define-test (graph parse-rejects-malformed-fields)
  (fail (parse '(standard :id :a :adopts ((:b :since "1")))) 't::data-error)
  (fail (parse '(standard :id :a :adopts ((:b :min-version 1)))) 't::data-error)
  (fail (parse '(standard :id :a :parameters ((:kernel)))) 't::data-error)
  (fail (parse '(standard :id :a :parameters ((:kernel :type :number)))) 't::data-error)
  (fail (parse '(standard :id :a :parameters ((:era :type :enum)))) 't::data-error)
  (fail (parse '(standard :id :a :parameters ((:era :type :enum :values (:early :late))))) 't::data-error)
  (fail (parse '(standard :id :a :parameters (("kernel" :type :version)))) 't::data-error)
  (fail (parse '(standard :id :a :conflicts-with ((:b :why "x")))) 't::data-error)
  (fail (parse '(standard :id :a :conflicts-with ((:b :note 3)))) 't::data-error)
  (fail (parse '(standard :id :a :includes ((:b :when)))) 't::data-error)
  (fail (parse '(standard :id :a :notes (:not "a string"))) 't::data-error)
  (fail (parse '(standard :id :a :encoding "ecma-48")) 't::data-error)
  (fail (parse '(standard :id :a :deviates :b)) 't::data-error)
  (fail (parse '(source :id :s :title "t" :url "u" :retrieved "2026-11-15")) 't::data-error))

(define-test (graph field-validation)
  (let ((catalog (graph-catalog
                  '(standard :id :nokind :status :stub)
                  (kind-form :odd :widget)
                  (kind-form :high :spec :tier 11 :level 6)
                  (kind-form :wire :spec :encoding :morse :transport :pigeon)
                  (kind-form :params :spec :parameters '((:kernel :type :version)
                                                         (:kernel :type :version))))))
    (expect-errors catalog
                   ":kind NIL is not one of"
                   ":kind :WIDGET is not one of"
                   ":tier 11 is not an integer from 0 to 10"
                   ":level 6 is not a DEC level from 1 to 5"
                   ":encoding :MORSE is not one of"
                   ":transport :PIGEON is not one of"
                   "declares parameter KERNEL more than once")))

(define-test (graph adopts-protocols-and-conventions)
  (let ((catalog (graph-catalog (kind-form :mouse :protocol)
                                (kind-form :vt100 :hardware)
                                (kind-form :term :emulator
                                           :adopts '(:mouse :vt100 :ghost :term :mouse)))))
    (expect-errors catalog
                   "adopts vt100, which is :kind :hardware; only :protocol or :de-facto standards are adopted"
                   "adopts unknown standard ghost"
                   "adopts itself"
                   "adopts mouse more than once")
    (false (has-error-p catalog "adopts mouse,"))
    (fail (t::check-catalog catalog) 't::catalog-error))
  (is equal '() (error-messages (graph-catalog (kind-form :mouse :protocol)
                                               (kind-form :conventions :de-facto)
                                               (kind-form :term :emulator
                                                          :adopts '(:mouse :conventions))))))

(define-test (graph emulates-deviates-conflicts-targets)
  (let ((catalog (graph-catalog (kind-form :mouse :protocol)
                                (kind-form :notes :reference)
                                (kind-form :vt52 :hardware)
                                (kind-form :term :emulator
                                           :emulates '(:vt52 :mouse :notes :phantom :term :vt52)
                                           :deviates '(:nowhere :term)
                                           :conflicts-with '(:vacant (:term :note "self"))))))
    (expect-errors catalog
                   "emulates mouse, a :protocol standard; a personality is a terminal"
                   "emulates notes, a :reference standard"
                   "emulates unknown standard phantom"
                   "emulates itself"
                   "emulates vt52 more than once"
                   "deviates unknown standard nowhere"
                   "deviates itself"
                   "conflicts with unknown standard vacant"
                   "conflicts with itself")
    (false (has-error-p catalog "emulates vt52,"))))

(define-test (graph origins)
  (let ((catalog (graph-catalog (kind-form :notes :reference)
                                (kind-form :real :emulator)
                                (kind-form :a :protocol :origin :real)
                                (kind-form :b :protocol :origin :ghost)
                                (kind-form :c :protocol :origin '(:disputed :real :notes))
                                (kind-form :d :protocol :origin '(:disputed))
                                (kind-form :e :protocol :origin :unverified)
                                `(standard :id :home :kind :spec :status :draft)
                                '(behaviour :id "home/g/one" :origin :notes :status :draft
                                  :tests ((test :slug :x :steps ())))
                                '(behaviour :id "home/g/two" :origin (:disputed) :status :draft
                                  :tests ((test :slug :x :steps ()))))))
    (expect-errors catalog
                   "origin ghost is not a standard"
                   "origin notes is a :reference standard, which is never an origin"
                   ":origin (:disputed) names no candidates")
    (is = 2 (count-if (lambda (message) (search "origin notes is a :reference" message))
                      (error-messages catalog)))
    (is = 2 (count-if (lambda (message) (search "names no candidates" message))
                      (error-messages catalog)))
    (false (has-error-p catalog "origin real"))))

(define-test (graph reference-standards)
  (let ((catalog (graph-catalog (kind-form :notes :reference)
                                (kind-form :other :spec)
                                (kind-form :noisy :reference :deviates '(:other))
                                (kind-form :user :spec :includes '(:notes))
                                `(standard :id :notes2 :kind :reference :status :draft)
                                '(behaviour :id "notes2/g/alt" :origin :other :status :draft
                                  :alternative-to "notes2/g/base"
                                  :tests ((test :slug :x :steps ())))
                                '(behaviour :id "notes2/g/base" :origin :other :status :draft
                                  :tests ((test :slug :x :steps ()))))))
    (expect-errors catalog
                   "a :reference standard holds lineage notes only and may not declare edges"
                   "includes notes, a :reference standard that is never scored"
                   "a :reference standard may not declare alternatives")))

(define-test (graph edges-and-mode-contexts)
  (let ((catalog (graph-catalog (kind-form :vt52 :hardware)
                                (kind-form :half :hardware
                                           :includes '((:vt52 :under (:mode :decanm :reset)
                                                        :enter (:csi "?2" #\l))))
                                (kind-form :stray :hardware :includes '((:vt52 :exit (:esc #\<))))
                                (kind-form :twice :hardware :includes '(:vt52 (:vt52 :functions (CUP))))
                                (kind-form :loop :hardware :includes '(:loop)))))
    (expect-errors catalog
                   "the mode context on vt52 needs both :enter and :exit"
                   ":enter/:exit on vt52 without an :under mode"
                   "includes vt52 more than once"
                   "includes itself"
                   "cycle")))

(define-test (graph when-predicates)
  (let ((catalog (graph-catalog
                  (kind-form :t416 :spec)
                  (kind-form :mouse :protocol)
                  (kind-form :console :emulator
                             :parameters '((:kernel :type :version))
                             :includes '((:t416 :when (>= :release "7.1")))
                             :adopts '((:mouse :when (frob :kernel))))
                  (kind-form :lonely :emulator :includes '((:t416 :when (not))))
                  `(standard :id :home :kind :spec :status :draft
                             :parameters ((:era :type :enum :values ("early" "late"))))
                  '(behaviour :id "home/g/ok" :origin :home :status :draft :when (= :era "late")
                    :tests ((test :slug :x :steps ())))
                  '(behaviour :id "home/g/bad" :origin :home :status :draft :when (= :kernel "6")
                    :tests ((test :slug :x :steps ()))))))
    (expect-errors catalog
                   ":when refers to :RELEASE, which is not a declared parameter"
                   "is not a :when predicate"
                   "not takes exactly one argument"
                   ":when refers to :KERNEL, which is not a declared parameter (:ERA)")
    (is = 3 (count-if (lambda (message) (search ":when" message)) (error-messages catalog)))))

(define-test (graph edge-when-gates-effective-set)
  (let ((catalog (graph-catalog
                  (standard-form :t416)
                  (behaviour-form "t416/sgr/colon-subparameters" :name "SGR")
                  (behaviour-form "t416/sgr/other" :name "XX")
                  (standard-form :console
                                 :parameters '((:kernel :type :version))
                                 :includes '((:t416 :functions (SGR) :when (>= :kernel "7.1")))))))
    (is equal '() (error-messages catalog))
    (is equal '("t416/sgr/colon-subparameters") (eff-ids catalog :console :bindings '(:kernel "7.1")))
    (is equal '("t416/sgr/colon-subparameters") (eff-ids catalog :console :bindings '(:kernel "7.10")))
    (is equal '() (eff-ids catalog :console :bindings '(:kernel "6.18")))
    (is equal '() (eff-ids catalog :console))
    (is equal '("console" "t416") (t::linearize catalog :console))))

(define-test (graph without-drops-a-subgraph)
  (let ((catalog (graph-catalog
                  (standard-form :vt52)
                  (behaviour-form "vt52/cursor/home" :name "VT52-HOME")
                  (standard-form :ecma)
                  (behaviour-form "ecma/cursor/cup")
                  (standard-form :vt100 :includes '((:ecma) (:vt52 :under (:mode :decanm :reset)
                                                                   :enter (:csi "?2" #\l)
                                                                   :exit (:esc #\<))))
                  (standard-form :console :includes '((:vt100 :without (:vt52))))
                  (standard-form :full :includes '(:vt100)))))
    (is equal '() (error-messages catalog))
    (is equal '("ecma/cursor/cup") (eff-ids catalog :console))
    (is equal '("ecma/cursor/cup" "vt52/cursor/home") (sort (eff-ids catalog :full) #'string<))
    (is equal '("vt52") (t::edge-without (first (t::standard-includes (t::find-standard catalog :console)))))
    (true (search "without vt52" (t::edge-annotation (first (t::standard-includes
                                                             (t::find-standard catalog :console)))))))
  (let ((catalog (graph-catalog
                  (standard-form :a)
                  (standard-form :b)
                  (standard-form :c :includes '((:a :without (:b)) (:b :without (:nosuch)) (:a :without (:a)))))))
    (expect-errors catalog
                   ":without on a names b, which a does not include"
                   ":without on b names unknown standard nosuch"
                   ":without on a names the target itself"))
  (fail (parse '(standard :id :a :includes ((:b :without :c)))) 't::data-error))

(define-test (graph gated-off-overrides-do-not-apply)
  (let ((catalog (graph-catalog
                  (standard-form :a)
                  (behaviour-form "a/cursor/x")
                  (standard-form :gated :includes '((:a)))
                  (override-form "a/cursor/x" :gated :from-gated)
                  (standard-form :console :parameters '((:kernel :type :version))
                                          :includes '((:gated :when (>= :kernel "7.1")) (:a))))))
    (is equal '() (error-messages catalog))
    (flet ((resolved (kernel)
             (let ((entry (first (t::effective-behaviours catalog :console
                                                          :bindings (list :kernel kernel)))))
               (list (t::resolved-overridden-in entry)
                     (mapcar #'t::ttest-case-id (t::resolved-tests entry))))))
      (is equal '(nil ("a/cursor/x#one")) (resolved "6.1"))
      (is equal '("gated" ("a/cursor/x#from-gated")) (resolved "7.1")))))

(define-test (graph unbound-and-undeclared-parameters)
  (let ((catalog (graph-catalog
                  (standard-form :a)
                  (behaviour-form "a/cursor/x")
                  (standard-form :newer :parameters '((:kernel :type :version))
                                        :includes '((:a :when (>= :kernel "7.1"))))
                  (standard-form :older :parameters '((:kernel :type :version))
                                        :includes '((:a :when (not (>= :kernel "7.1")))))
                  (standard-form :either :parameters '((:kernel :type :version))
                                         :includes '((:a :when (or (>= :kernel "7.1")
                                                                   (= "x" "x"))))))))
    (is equal '() (error-messages catalog))
    (is equal '() (eff-ids catalog :older))
    (is equal '("a/cursor/x") (eff-ids catalog :older :bindings '(:kernel "6.1")))
    (is equal '() (eff-ids catalog :older :bindings '(:kernel "7.2")))
    (is equal '("a/cursor/x") (eff-ids catalog :either))
    (fail (t::effective-behaviours catalog :newer :bindings '(:kernal "7.2")) 't::catalog-error)
    (is equal '("a/cursor/x") (eff-ids catalog :newer :bindings '(:kernel "7.2")))))

(define-test (graph when-literals-must-be-enum-values)
  (let ((catalog (graph-catalog
                  (standard-form :a)
                  (standard-form :ok :parameters '((:firmware :type :enum :values ("8;7;3" "8;7;5")))
                                     :includes '((:a :when (= :firmware "8;7;5")))))))
    (is equal '() (error-messages catalog)))
  (let ((catalog (graph-catalog
                  (standard-form :a)
                  (standard-form :c :parameters '((:firmware :type :enum :values ("8;7;3" "8;7;5")))
                                    :includes '((:a :when (and (= :firmware "8;7;9"))))))))
    (expect-errors catalog "\"8;7;9\" is not one of :FIRMWARE's values (\"8;7;3\" \"8;7;5\")")))

(define-test (graph detection-forms)
  (dolist (good '(nil :none (:decrqm 2026) (:da1-feature 4) (:xtgettcap "Su")
                  (:query (:csi "?" #\u) (:csi :private "?" :params (:int) :final #\u))))
    (false (t::detection-problem good) "~S should be a valid detection" good))
  (dolist (bad '(:maybe (:decrqm) (:decrqm "2026") (:decrqm -1) (:da1-feature 4 5) (:xtgettcap Su)
                 (:query (:csi "?" #\u)) (:query (:nonsense) (:csi :final #\u))
                 (:query (:csi "?" #\u) (:csi :params (:* 1))) (:sniff 1)))
    (true (t::detection-problem bad) "~S should be rejected" bad))
  (let ((catalog (graph-catalog (kind-form :p :protocol :detection '(:decrqm "x"))
                                `(standard :id :home :kind :spec :status :draft)
                                '(behaviour :id "home/g/one" :origin :home :status :draft
                                  :detection (:xtgettcap 1)
                                  :tests ((test :slug :x :steps ()))))))
    (is = 2 (count-if (lambda (message) (search ":detection" message)) (error-messages catalog)))))

(define-test (graph stubs-hold-no-behaviours)
  (let ((catalog (graph-catalog (kind-form :lineage :emulator)
                                (behaviour-form "lineage/g/one"))))
    (expect-errors catalog "is :stub but has 1 behaviour")))

(define-test (graph de-facto-is-not-a-terminal-or-a-home)
  (let ((catalog (graph-catalog
                  '(standard :id :conventions :kind :de-facto :status :draft)
                  (behaviour-form "conventions/cursor/cup")
                  (kind-form :term :profile :emulates '(:conventions)))))
    (expect-errors catalog "a :de-facto standard may not yet home behaviours"
                   "emulates conventions, a :de-facto standard")
    (fail (t::check-catalog catalog) 't::catalog-error)))

(define-test (graph profile-excludes-alternatives)
  (flet ((with-profile (kind includes &rest extra)
           (apply #'graph-catalog
                  (standard-form :original)
                  (behaviour-form "original/reports/da" :name "DA")
                  (standard-form :alternative)
                  (behaviour-form "alternative/reports/da" :name "DA"
                                  :alternative-to "original/reports/da")
                  (kind-form :term kind :includes includes
                             :parameters '((:release :type :enum :values ("1" "2"))))
                  extra)))
    (let ((bad (with-profile :profile '(:original :alternative))))
      (expect-errors bad "admits both alternative/reports/da and its :alternative-to original/reports/da")
      (fail (t::check-catalog bad) 't::catalog-error))
    (let ((good (with-profile :profile '((:original :except (original/reports/da)) :alternative))))
      (is equal '() (error-messages good))
      (is equal '("alternative/reports/da") (eff-ids good :term)))
    (is equal '() (error-messages (with-profile :emulator '(:original :alternative))))
    (is equal '() (error-messages (with-profile :profile '(:original (:alternative :when (= :release "1"))))))
    (expect-errors (with-profile :profile '(:original (:alternative :when (= :release "1")))
                     '(subject :id :term-on :config (:claim-bindings ((:term :release "1")))))
                   "with bindings")))

(define-test (graph profile-override-precedence)
  (flet ((diamond (left-includes &rest extra)
           (apply #'graph-catalog
                  (standard-form :base)
                  (behaviour-form "base/reports/da" :name "DA")
                  (standard-form :left :includes left-includes
                                 :parameters '((:release :type :enum :values ("1" "2"))))
                  (standard-form :right :includes '(:base))
                  (kind-form :term :profile :includes '(:left :right))
                  (override-form "base/reports/da" :left :from-left)
                  (override-form "base/reports/da" :right :from-right)
                  extra)))
    (let ((bad (diamond '(:base))))
      (expect-errors bad "base/reports/da has incomparable overrides in left and right")
      (fail (t::check-catalog bad) 't::catalog-error))
    (let ((good (diamond '(:base) (override-form "base/reports/da" :term :from-profile))))
      (is equal '() (error-messages good))
      (is equal "term" (t::resolved-overridden-in (first (t::effective-behaviours good :term)))))
    (is equal '() (error-messages (diamond '(:right))))
    (expect-errors (diamond '((:right :when (= :release "1")) :base))
                   "base/reports/da has incomparable overrides in left and right")))

(define-test (graph profile-override-must-resolve-the-inherited-field)
  (flet ((profile (parents resolution)
           (let ((of "base/reports/da"))
             (graph-catalog (standard-form :base) (behaviour-form of)
                            (standard-form :left :includes '(:base)) (override-form of :left :left)
                            (standard-form :right :includes '(:base)) (override-form of :right :right)
                            (kind-form :term :profile :includes parents) resolution))))
    (dolist (parents '((:left :right) (:right :left)))
      (let* ((of "base/reports/da")
             (bad (profile parents `(override :of ,of :in :term :notes "Editorial note")))
             (good (profile parents (override-form of :term :selected))))
        (expect-errors bad "for :tests")
        (fail (t::check-catalog bad) 't::catalog-error)
        (is equal '() (error-messages good))
        (is equal '("base/reports/da#selected")
            (mapcar #'t::ttest-case-id (t::resolved-tests (resolved-entry good :term of))))))))

(define-test (graph profile-mode-contexts-must-agree)
  (flet ((term (kind includes)
           (graph-catalog (standard-form :vt52)
                          (behaviour-form "vt52/cursor/home" :name "VT52-HOME")
                          (standard-form :vt100 :includes '((:vt52 :under (:mode :decanm :reset)
                                                             :enter (:csi "?2" #\l) :exit (:esc #\<))))
                          (kind-form :term kind :includes includes))))
    (let ((bad (term :profile '(:vt100 :vt52))))
      (expect-errors bad "vt52/cursor/home is reached under different mode contexts ((:mode :decanm :reset) and no mode)")
      (fail (t::check-catalog bad) 't::catalog-error))
    (is equal '() (error-messages (term :profile '(:vt100 (:vt52 :under (:mode :decanm :reset)
                                                           :enter (:csi "?2" #\l) :exit (:esc #\<))))))
    (expect-errors (term :profile '(:vt100 (:vt52 :under (:mode :decanm :reset)
                                             :enter (:csi "?2" #\l) :exit (:esc #\c))))
                   "reached under different mode contexts")
    (is equal '() (error-messages (term :profile '((:vt100 :without (:vt52)) :vt52))))
    (is equal '() (error-messages (term :hardware '(:vt100 :vt52))))))

(define-test (graph profile-diamond-with-disjoint-subsets)
  (let ((catalog (graph-catalog (standard-form :base)
                                (behaviour-form "base/cursor/cup" :name "CUP")
                                (behaviour-form "base/erase/ed" :name "ED")
                                (standard-form :left :includes '((:base :functions (CUP))))
                                (standard-form :right :includes '((:base :functions (ED))))
                                (kind-form :term :profile :includes '(:left :right)))))
    (is equal '() (error-messages catalog))
    (is equal '(("base/cursor/cup" ("term" "left" "base")) ("base/erase/ed" ("term" "right" "base")))
        (mapcar (lambda (entry) (list (t::behaviour-id (t::resolved-behaviour entry)) (t::resolved-provenance entry)))
                (t::effective-behaviours catalog :term)))))

(define-test (graph conditional-edge-per-subject)
  (let ((catalog (graph-catalog (standard-form :extra)
                                (behaviour-form "extra/g/new" :name "NEW")
                                (standard-form :base)
                                (behaviour-form "base/g/old" :name "OLD")
                                (kind-form :term :profile :parameters '((:release :type :version))
                                           :includes '(:base (:extra :when (>= :release "2"))))
                                '(subject :id :term-one :config (:claim-bindings ((:term :release "1"))))
                                '(subject :id :term-two :config (:claim-bindings ((:term :release "2")))))))
    (is equal '() (error-messages catalog))
    (flet ((ids (subject)
             (eff-ids catalog :term :bindings (t::subject-claim-bindings (t::find-subject catalog subject) :term))))
      (is equal '("base/g/old") (ids :term-one))
      (is equal '("base/g/old" "extra/g/new") (ids :term-two))
      (is equal '("base/g/old") (eff-ids catalog :term)))))

(define-test (graph profile-include-cycle)
  (let ((catalog (graph-catalog (kind-form :a :profile :includes '(:b))
                                (kind-form :b :profile :includes '(:a)))))
    (expect-errors catalog "includes cycle through")
    (fail (t::check-catalog catalog) 't::catalog-error)))

(define-test (graph c3-for-every-standard)
  (let ((catalog (graph-catalog (kind-form :a :spec)
                                (kind-form :b :spec :includes '(:a))
                                (kind-form :good :spec :includes '(:b :a))
                                (kind-form :bad :spec :includes '(:a :b))
                                (kind-form :above :spec :includes '(:bad)))))
    (is equal '("good" "b" "a") (t::linearize catalog :good))
    (expect-errors catalog "below bad: no C3 linearisation")
    (is = 2 (count-if (lambda (message) (search "no C3 linearisation" message))
                      (error-messages catalog)))))

(define-test (graph includes-tree)
  (let* ((catalog (graph-catalog (kind-form :vt52 :hardware :tier 1)
                                 (kind-form :ecma :spec :tier 0)
                                 (kind-form :mouse :protocol)
                                 (kind-form :vt100 :hardware :tier 1
                                            :includes '((:ecma :functions (CUP ED))
                                                        (:vt52 :under (:mode :decanm :reset)
                                                         :enter (:csi "?2" #\l) :exit (:esc #\<))))
                                 (kind-form :vt102 :hardware :tier 1 :level 1
                                            :includes '(:vt100 (:ecma :functions (DCH))))
                                 (kind-form :term :emulator
                                            :parameters '((:kernel :type :version))
                                            :includes '(:vt102 (:vt100 :when (>= :kernel "6")))
                                            :adopts '((:mouse :min-version "2"))
                                            :emulates '(:vt52)
                                            :deviates '(:ecma))))
         (text (with-output-to-string (stream) (t::print-includes-tree catalog "term" stream)))
         (lines (uiop:split-string (string-right-trim '(#\Newline) text) :separator '(#\Newline))))
    (is equal '() (error-messages catalog))
    (is string= "term  [emulator, stub]" (first lines))
    (is string= "+-- vt102  [hardware, tier 1, L1, stub]" (second lines))
    (is string= "|   +-- vt100  [hardware, tier 1, stub]" (third lines))
    (is string= "|   |   +-- ecma  [spec, tier 0, stub]  functions: CUP ED" (fourth lines))
    (is string= "|   |   `-- vt52  [hardware, tier 1, stub]  under (:mode :decanm :reset)" (fifth lines))
    (is string= "|   `-- ecma  [spec, tier 0, stub]  functions: DCH" (sixth lines))
    (is string= "`-- vt100  [hardware, tier 1, stub]  (expanded above)  when (>= :kernel \"6\")"
        (seventh lines))
    (true (find "adopts: mouse (min-version 2)" lines :test #'string=))
    (true (find "emulates: vt52" lines :test #'string=))
    (true (find "deviates: ecma" lines :test #'string=))
    (true (find "parameters: :kernel :version" lines :test #'string=))
    (true (find "linearisation: term vt102 vt100 ecma vt52" lines :test #'string=))))

(define-test (graph snapshot-round-trip-and-diff)
  (let* ((before (graph-catalog (standard-form :base)
                                (behaviour-form "base/cursor/cup" :name "CUP")
                                (behaviour-form "base/erase/ed" :name "ED")
                                (standard-form :profile :includes '((:base :functions (CUP))))
                                (standard-form :retired)))
         (after (graph-catalog (standard-form :base)
                               (behaviour-form "base/cursor/cup" :name "CUP")
                               (behaviour-form "base/cursor/cup-defaults" :name "CUP")
                               (behaviour-form "base/erase/ed" :name "ED")
                               (standard-form :profile :includes '((:base :functions (ED))))
                               (standard-form :fresh :includes '(:base))))
         (pathname (uiop:with-temporary-file (:pathname pathname :keep t :type "lisp") pathname)))
    (unwind-protect
         (progn
           (t::write-index-snapshot (t::index-snapshot-entries before) pathname
                                    :taken "2026-11-15T00:00:00Z" :catalog-rev "abc")
           (multiple-value-bind (entries plist) (t::read-index-snapshot pathname)
             (is equal (t::index-snapshot-entries before) entries)
             (is equal "abc" (getf plist :catalog-rev))
             (is equal "2026-11-15T00:00:00Z" (getf plist :taken))
             (let ((diff (t::index-diff entries (t::index-snapshot-entries after))))
               (is equal '(("base" :changed ("base/cursor/cup-defaults") () ())
                           ("profile" :changed ("base/erase/ed") ("base/cursor/cup") ())
                           ("fresh" :added ("base/cursor/cup" "base/cursor/cup-defaults"
                                            "base/erase/ed")
                            () ())
                           ("retired" :removed () () ()))
                   diff)
               (let ((text (with-output-to-string (stream)
                             (t::print-index-diff diff stream :snapshot-plist plist))))
                 (true (search "taken 2026-11-15T00:00:00Z (catalog abc)" text))
                 (true (search "profile: 1 joined, 1 left" text))
                 (true (search "  + base/erase/ed" text))
                 (true (search "  - base/cursor/cup" text))
                 (true (search "fresh (new standard): 3 joined, 0 left" text))
                 (true (search "retired (standard removed): 0 joined, 0 left" text))
                 (true (search "4 standards changed, 5 joins, 1 departure" text))))
             (is equal '() (t::index-diff entries entries))
             (true (search "no behaviour joined or left"
                           (with-output-to-string (stream)
                             (t::print-index-diff '() stream :snapshot-plist plist))))))
      (delete-file pathname))))

(define-test (graph snapshot-diff-reports-override-changes)
  (let* ((base (list (standard-form :a)
                     (behaviour-form "a/reports/da" :name "DA")
                     (standard-form :b :includes '(:a))))
         (before (apply #'graph-catalog base))
         (after (apply #'graph-catalog (append base (list (override-form "a/reports/da" :b :changed)))))
         (entries (t::index-snapshot-entries after))
         (pathname (uiop:with-temporary-file (:pathname pathname :keep t :type "lisp") pathname)))
    (is equal '("b" ("a/reports/da" :overridden-in "b")) (assoc "b" entries :test #'string=))
    (let ((diff (t::index-diff (t::index-snapshot-entries before) entries)))
      (is equal '(("b" :changed () () (("a/reports/da" nil "b")))) diff)
      (let ((text (with-output-to-string (stream) (t::print-index-diff diff stream))))
        (true (search "b: 0 joined, 0 left, 1 override changed" text))
        (true (search "  ~ a/reports/da overridden in b (was nothing)" text))
        (true (search "1 standard changed, 0 joins, 0 departures, 1 override change" text))))
    (is equal '(("b" :changed () () (("a/reports/da" "b" nil))))
        (t::index-diff entries (t::index-snapshot-entries before)))
    (unwind-protect
         (progn
           (t::write-index-snapshot entries pathname :taken "t" :catalog-rev "r")
           (is equal entries (t::read-index-snapshot pathname)))
      (delete-file pathname))))

(define-test (graph snapshot-reader-is-strict)
  (fail (read-scratch-snapshot "(index-snapshot :standards ((\"a\" 1)))") 't::data-error)
  (fail (read-scratch-snapshot "(index-snapshot :standards ((\"a\")) :extra 1)") 't::data-error)
  (fail (read-scratch-snapshot "(run :id \"x\")") 't::data-error)
  (fail (read-scratch-snapshot "(index-snapshot :standards ()) (index-snapshot :standards ())")
        't::data-error)
  (fail (t::read-index-snapshot #p"/nonexistent/index-snapshot.lisp") 't::data-error)
  (fail (read-scratch-snapshot "(index-snapshot :standards ((\"a\" (\"a/g/s\" :in \"b\"))))")
        't::data-error)
  (is equal '(("a" ("a/g/s" :overridden-in "b")))
      (read-scratch-snapshot "(index-snapshot :standards ((\"a\" (\"a/g/s\" :overridden-in \"b\"))))"))
  (is equal '(("a" "a/g/s")) (read-scratch-snapshot "(index-snapshot :standards ((\"a\" \"a/g/s\")))")))

(defun read-scratch-snapshot (contents)
  (let ((pathname (write-scratch-file contents)))
    (unwind-protect (t::read-index-snapshot pathname)
      (delete-file pathname))))

(define-test (graph cli-index-modes)
  (flet ((run-index (&rest arguments)
           (let ((code nil))
             (values (with-output-to-string (*standard-output*)
                       (let ((*error-output* (make-broadcast-stream)))
                         (setf code (t:main (list* "index" arguments)))))
                     code))))
    (multiple-value-bind (output code) (run-index "--graph" "dec-vt102")
      (is = 0 code)
      (true (search "dec-vt102  [hardware, tier 1, L1, draft]" output))
      (true (search "functions: DCH IL DL IRM MC" output)))
    (let ((pathname (uiop:with-temporary-file (:pathname pathname :keep t :type "lisp") pathname)))
      (unwind-protect
           (progn
             (multiple-value-bind (output code) (run-index "--snapshot" "--file" (namestring pathname))
               (is = 0 code)
               (true (search "standards" output)))
             (multiple-value-bind (output code) (run-index "--diff" "--file" (namestring pathname))
               (is = 0 code)
               (true (search "no behaviour joined or left any effective set" output))))
        (delete-file pathname)))
    (is = 2 (nth-value 1 (run-index "--graph" "dec-vt102" "--diff")))
    (is = 2 (nth-value 1 (run-index "--file" "x.lisp")))
    (is = 2 (nth-value 1 (run-index "--graph" "dec-vt102" "extra")))))

(define-test (graph repository-graph)
  (let* ((catalog (t::load-catalog))
         (standards (loop for id in (t::catalog-standard-order catalog)
                          collect (t::find-standard catalog id))))
    (is equal '() (non-delta-problems (t::validate-catalog catalog)))
    (let ((conventions (t::find-standard catalog :terminal-conventions)))
      (is eq :de-facto (t::standard-kind conventions))
      (is eq :stub (t::standard-status conventions))
      (false (t::standard-reference-impl conventions))
      (false (t::effective-behaviours catalog :terminal-conventions)))
    (dolist (standard standards)
      (true (member (t::standard-kind standard) t::*standard-kinds*))
      (true (member (t::standard-status standard) t::*standard-statuses*))
      (true (integerp (t::standard-tier standard)) "~A has no tier" (t::standard-id standard))
      (true (t::standard-name standard))
      (true (t::linearize catalog (t::standard-id standard)))
      (dolist (adoption (t::standard-adopts standard))
        (true (member (t::standard-kind (t::find-standard catalog (t::adoption-target adoption)))
                      '(:protocol :de-facto))))
      (when (eq :stub (t::standard-status standard))
        (false (t::own-behaviours catalog (t::standard-id standard)))))
    (is equal '("DCH" "IL" "DL" "IRM" "MC" "KAM" "SRM")
        (t::edge-functions (second (t::standard-includes (t::find-standard catalog :dec-vt102)))))
    (is equal '("ICH" "ECH" "DCS" "ST" "SGR")
        (t::edge-functions (second (t::standard-includes (t::find-standard catalog :dec-vt220)))))
    (is equal '("SCS" "LS0" "LS1" "SS2" "SS3")
        (t::edge-functions (second (t::standard-includes (t::find-standard catalog :dec-vt100)))))
    (is equal '("dec-vt520" "dec-vt510" "dec-vt420" "dec-vt320" "dec-vt220" "dec-vt102" "dec-vt100"
                "ecma-48" "ecma-35" "dec-vt52")
        (t::linearize catalog :dec-vt520))
    (is equal '("dec-vt52") (t::edge-without (first (t::standard-includes (t::find-standard catalog :st)))))
    (is equal '() (t::standard-emulates (t::find-standard catalog :dec-vt520)))
    (true (member "pcterm" (t::standard-emulates (t::find-standard catalog :dec-vt510)) :test #'string=))
    (let ((xterm (t::find-standard catalog :xterm)))
      (is = 13 (length (t::standard-includes xterm)))
      (is equal '("aixterm-bright-colors" "dec-sixel" "dec-regis")
          (mapcar #'t::adoption-target (t::standard-adopts xterm)))
      (is equal '("itu-t416-sgr-color" "ecma-48" "ecma-35")
          (mapcar #'t::edge-target (last (t::standard-includes xterm) 3)))
      (is equal '("SGR") (t::edge-functions (nth 10 (t::standard-includes xterm))))
      (is equal '("CUP" "CPR") (t::edge-functions (nth 11 (t::standard-includes xterm))))
      (is equal '("SCS" "LS0" "LS1" "LS2" "LS3" "LS1R" "LS2R" "LS3R" "SS2" "SS3")
          (t::edge-functions (nth 12 (t::standard-includes xterm))))
      (is equal '("dec-vt220" "dec-vt420") (t::standard-deviates xterm))
      (false (t::standard-emulates xterm)))
    (let ((persona (t::find-standard catalog :xterm-terminal)))
      (is eq :profile (t::standard-kind persona))
      (is equal '("dec-vt420" "xterm") (mapcar #'t::edge-target (t::standard-includes persona)))
      (is equal '("dec-vt220/reports/da2-reply-shape" "dec-vt420/reports/da3-reports-unit-id")
          (t::edge-except (first (t::standard-includes persona))))
      (is equal '("dec-vt52" "dec-vt100" "dec-vt102" "dec-vt125" "dec-vt131" "dec-vt220" "dec-vt240"
                  "dec-vt320" "dec-vt330-vt340" "dec-vt382" "dec-vt420" "dec-vt510" "dec-vt520" "tek-4014")
          (t::standard-emulates persona)))
    (let ((persona (t::find-standard catalog :kitty-terminal)))
      (is eq :stub (t::standard-status persona))
      (is equal '("kitty") (mapcar #'t::edge-target (t::standard-includes persona))))
    (is equal '("BEL" "CR" "LF")
        (t::edge-functions (first (t::standard-includes (t::find-standard catalog :dumb)))))
    (is eq :reference (t::standard-kind (t::find-standard catalog :lispm-window-output-semantics)))
    (is equal '(:disputed "iterm2" "contour")
        (t::standard-origin (t::find-standard catalog :synchronized-output-2026)))
    (dolist (entry (t::effective-behaviours catalog :genera-terminal))
      (let ((behaviour (t::resolved-behaviour entry)))
        (true (some (lambda (edge) (t::edge-admits-p edge behaviour))
                    (t::standard-includes (t::find-standard catalog :genera-terminal))))))
    (is equal (remove-if (lambda (id)
                           (or (uiop:string-prefix-p "dec-vt52/" id)
                               (string= id "dec-vt100/modes/deccolm-selects-column-count")))
                        (eff-ids catalog :dec-vt102))
        (remove-if (lambda (id)
                     (member id '("linux-console/reports/da1-identifies-vt102"
                                  "linux-console/palette/osc-p-sets-palette-entry"
                                  "linux-console/palette/osc-r-resets-palette"
                                  "linux-console/cursor/softcursor-parameters"
                                  "linux-console/keyboard/f1-f5-bracket-forms"
                                  "linux-console/sgr/sgr-10-11-12-mapping"
                                  "linux-console/setterm/csi-bracket-controls"
                                  "linux-console/colour/rgb-quantised-to-palette") :test #'equal))
                   (eff-ids catalog :linux-console :bindings '(:kernel "6.1"))))))

(define-test (graph integrated-spine-exclusions)
  (let ((catalog (t::load-catalog))
        (cancellation "ecma-48/sgr/sgr-cancel-codes-clear-one-rendition")
        (parameters "dec-vt100/reports/decreqtparm-reply-shape"))
    (false (member cancellation (eff-ids catalog :dec-vt100) :test #'string=))
    (false (member cancellation (eff-ids catalog :dec-vt102) :test #'string=))
    (true (member cancellation (eff-ids catalog :dec-vt220) :test #'string=))
    (true (member cancellation (eff-ids catalog :dec-vt520) :test #'string=))
    (true (member parameters (eff-ids catalog :dec-vt100) :test #'string=))
    (false (member parameters (eff-ids catalog :dec-vt102) :test #'string=))
    (false (member parameters (eff-ids catalog :dec-vt520) :test #'string=))
    (is equal '(:da1 ("?65")) (t::standard-identify (t::find-standard catalog :dec-vt520)))))

(define-test (graph sourced-profile-exclusions)
  (let ((catalog (t::load-catalog)))
    (dolist (id '("dec-vt100/lines/decdwl-halves-line-width"
                  "dec-vt100/lines/decdhl-halves-line-width"
                  "dec-vt100/lines/erase-restores-single-width"
                  "dec-vt100/rendering/decdwl-doubles-glyph-width"
                  "dec-vt100/rendering/decdhl-draws-two-halves"))
      (true (member id (eff-ids catalog :dec-vt100) :test #'string=))
      (false (member id (eff-ids catalog :st) :test #'string=))
      (false (member id (eff-ids catalog :gnu-screen) :test #'string=)))
    (dolist (id '("dec-vt100/modes/deccolm-selects-column-count"
                  "dec-vt100/modes/deccolm-clears-screen-and-homes"
                  "dec-vt100/modes/decanm-reset-enters-vt52-mode"
                  "dec-vt102/printer/decpex-selects-print-extent"
                  "dec-vt102/printer/decpff-controls-form-feed"))
      (true (member id (eff-ids catalog :dec-vt102) :test #'string=))
      (false (member id (eff-ids catalog :st) :test #'string=)))
    (dolist (id '("dec-vt102/printer/mc-zero-prints-screen"
                  "dec-vt102/printer/mc-five-routes-to-printer"
                  "dec-vt102/printer/mc-four-resumes-display"))
      (true (member id (eff-ids catalog :st) :test #'string=)))
    (true (member "dec-vt100/modes/deccolm-clears-screen-and-homes"
                  (eff-ids catalog :linux-console :bindings '(:kernel "6.1")) :test #'string=))
    (dolist (id '(:kitty :wcwidth-spec :terminal-unicode-core))
      (is eq :draft (t::standard-status (t::find-standard catalog id)))
      (true (t::own-behaviours catalog (t::standard-id (t::find-standard catalog id)))))))

(define-test (graph audited-registry-additions)
  (let ((catalog (t::load-catalog)))
    (dolist (name '("DECHEM" "DECSKCV" "DECSLCK" "DECSPP" "DECSTRL" "DECSPPCS"
                    "DECSFC" "DECSCP" "DECSDPT" "DECSPRTT" "DECSDDT" "DECLTOD"
                    "DECKBD" "DECRQKT"))
      (let ((entry (t::registry-entry catalog name)))
        (true entry)
        (is equal "dec-vt510" (t::control-function-origin entry))
        (is = 4 (t::control-function-level entry))
        (is equal '("dec-vt510" "dec-vt520") (t::control-function-present-on entry))
        (is = 3 (length (t::control-function-sources entry)))))
    (let ((hebrew (t::registry-entry catalog "DECHEM")))
      (is eq hebrew (t::registry-alias-owner catalog "DECHCEM"))
      (is = 36 (t::control-function-number hebrew))
      (is equal '(:csi "?36" #\h) (t::control-function-sequence hebrew))
      (is = 60 (t::control-function-number (t::registry-entry catalog "DECHCCM"))))
    (let ((entry (t::registry-entry catalog "DECSTUI")))
      (is equal "dec-vt420" (t::control-function-origin entry))
      (is = 4 (t::control-function-level entry))
      (is equal '(:dcs "!{D...D") (t::control-function-sequence entry))
      (is equal '("dec-vt420" "dec-vt520") (t::control-function-present-on entry)))
    (loop for (name sequence models) in
          '(("DECCTR" (:dcs "2$sD...D") ("dec-vt330-vt340" "dec-vt520"))
            ("DECES" (:csi "&" #\x) ("dec-vt330-vt340" "dec-vt420" "dec-vt520"))
            ("DECSTGLT" (:csi "Ps)" #\{) ("dec-vt330-vt340" "dec-vt520")))
          for entry = (t::registry-entry catalog name)
          do (is equal sequence (t::control-function-sequence entry))
             (is equal "dec-vt330-vt340" (t::control-function-origin entry))
             (is = 3 (t::control-function-level entry))
             (is equal models (t::control-function-present-on entry)))
    (dolist (name '("DECARR" "DECATCBM" "DECATCUM" "DECBBSM" "DECCRTST"
                    "DECDLDA" "DECECM" "DECFWM" "DECHWUM" "DECPS" "DECRPL"
                    "DECSEST" "DECSIN" "DECSPMA" "DECSZS" "DECSSL"))
      (false (t::registry-entry catalog name)))))

(define-test (graph linux-console-subject-gates)
  (let* ((catalog (t::load-catalog))
         (groups '(("linux-console/paste/mode-2004-is-stored#demo"
                    "linux-console/paste/paste-wrapped-when-enabled#demo"
                    "linux-console/paste/paste-unwrapped-when-disabled#demo")
                   ("linux-console/alt-screen/1049-clears-alternate-screen-on-entry#demo"
                    "linux-console/alt-screen/1049-restores-visible-screen-on-exit#demo"
                    "linux-console/alt-screen/1049-saves-and-restores-cursor#demo")
                   ("linux-console/colour/colon-rgb-foreground#demo"
                    "linux-console/colour/colon-rgb-background#demo")))
         (private '("linux-console/reports/da1-identifies-vt102#demo"
                    "linux-console/palette/osc-p-sets-palette-entry#demo"
                    "linux-console/palette/osc-r-resets-palette#demo"
                    "linux-console/cursor/softcursor-parameters#demo"
                    "linux-console/keyboard/f1-f5-bracket-forms#demo"
                    "linux-console/sgr/sgr-10-11-12-mapping#demo"
                    "linux-console/setterm/csi-bracket-controls#underline-colour"
                    "linux-console/setterm/csi-bracket-controls#half-intensity-colour"
                    "linux-console/setterm/csi-bracket-controls#demo"
                    "linux-console/colour/rgb-quantised-to-palette#demo"))
         (gated (apply #'append groups)))
    (loop for group in groups for name in '("?2004" "?1049" "SGR") do
      (dolist (id group)
        (is equal (list name) (t::behaviour-function-names (t::find-behaviour catalog (subseq id 0 (position #\# id)))))))
    (is equal '("linux-console-5.15" "linux-console-6.16" "linux-console-6.18" "linux-console-7.1")
        (sort (loop for subject being the hash-values of (t::catalog-subjects catalog)
                    when (member "linux-console" (t::subject-declared-claims subject) :test #'equal)
                      collect (t::subject-id subject)) #'string<))
    (loop for (line release) in '(("5.15" "5.15.226") ("6.16" "6.16.0") ("6.18" "6.18.0") ("7.1" "7.1.0"))
          for count from 0
          for subject = (t::find-subject catalog (format nil "linux-console-~A" line))
          for bindings = (t::subject-claim-bindings subject :linux-console)
          for expected = (append private (apply #'append (subseq groups 0 count)))
          for ids = (loop for entry in (t::effective-behaviours catalog :linux-console :bindings bindings)
                          append (mapcar #'t::ttest-case-id (t::resolved-tests entry)))
          do (is equal release (t::subject-version subject))
             (is equal (list :kernel line) bindings)
             (is eq :linux-vt (getf (t::subject-config subject) :backend))
             (is eq :fbcon (getf (t::subject-config subject) :render-profile))
             (is equal '(48 128) (getf (t::subject-config subject) :geometry))
             (is equal (sort (copy-list expected) #'string<)
                 (sort (loop for id in ids
                             when (uiop:string-prefix-p "linux-console/" id) collect id) #'string<))
             (false (some (lambda (id) (or (uiop:string-prefix-p "bracketed-paste/" id)
                                         (uiop:string-prefix-p "xterm-alt-screen/" id)
                                         (uiop:string-prefix-p "itu-t416-sgr-color/" id))) ids))
             (dolist (id (append private gated))
               (fail (t::selected-case-entry catalog :linux-console id :bindings bindings) 't::protocol-error)
               (if (member id expected :test #'equal)
                   (progn
                     (is equal (if (uiop:string-prefix-p "linux-console/setterm/csi-bracket-controls#" id)
                                   (sort (remove-if-not (lambda (x) (uiop:string-prefix-p "linux-console/setterm/" x))
                                                        (copy-list private)) #'string<)
                                   (list id))
                         (sort (mapcar (lambda (case) (getf case :id))
                                       (t::e2e-resolve-cases catalog :linux-console :subject subject
                                                             :include-draft t :selected id)) #'string<))
                     (is equal id (t::ttest-case-id (first (t::resolved-tests
                                                          (t::selected-case-entry catalog :linux-console id
                                                                                  :include-draft t :bindings bindings))))))
                   (progn
                     (fail (t::e2e-resolve-cases catalog :linux-console :subject subject :include-draft t :selected id)
                           't::protocol-error)
                     (fail (t::selected-case-entry catalog :linux-console id :include-draft t :bindings bindings)
                           't::protocol-error)))))))

(define-test (graph bell-output-selection)
  (let* ((catalog (t::load-catalog))
         (cr "ecma-48/controls/cr-moves-to-line-home")
         (lf "ecma-48/controls/lf-moves-to-following-line")
         (narrow-lf "ecma-48/controls/lf-ends-retained-line")
         (bs "plan9-rio-text/output/backspace-deletes-preceding-rune")
         (wrap "dumb/output/auto-margin-wraps")
         (unknown "dumb/output/unknown-controls-have-no-effect"))
    (is equal (list wrap unknown) (mapcar #'t::behaviour-id (t::own-behaviours catalog "dumb")))
    (dolist (standard '(:dumb :telnet-nvt))
      (let ((ids (eff-ids catalog standard)))
        (dolist (id (list wrap unknown cr lf)) (true (member id ids :test #'equal)))
        (false (member narrow-lf ids :test #'equal))))
    (dolist (release '("4e" "9front"))
      (let ((ids (eff-ids catalog :plan9-rio-text :bindings (list :release release))))
        (true (member bs ids :test #'equal))
        (false (member wrap ids :test #'equal))
        (false (some (lambda (id) (uiop:string-prefix-p "plan9-utf/" id)) ids))))
    (is = 0 (length (eff-ids catalog :plan9-utf :bindings '(:era "early"))))
    (is = 4 (length (eff-ids catalog :plan9-utf :bindings '(:era "late"))))
    (loop for (subject profile slugs) in
          '((:plan9port-9term :plan9port-rio-text (:demo :multibyte :bare-at-start))
            (:acme-win :plan9port-win-text (:demo :win-multibyte))) do
      (let* ((record (t::find-subject catalog subject))
             (bindings (t::subject-claim-bindings record profile))
             (entries (t::effective-behaviours catalog profile :bindings bindings))
             (ids (eff-ids catalog profile :bindings bindings))
             (row (find bs entries :test #'equal :key (lambda (entry) (t::behaviour-id (t::resolved-behaviour entry))))))
        (is equal '("plan9port" "late" "plan9port")
            (mapcar (lambda (key) (getf bindings key)) '(:implementation :era :text-fixture)))
        (false (getf bindings :release))
        (dolist (id (list wrap unknown narrow-lf)) (true (member id ids :test #'equal)))
        (dolist (id '("plan9-rio-text/output/output-point-precedes-unread-typing" "plan9-rio-text/input/submitted-line-delivered-once"))
          (true (member id ids :test #'equal)))
        (is eq (eq subject :plan9port-9term) (not (null (member "plan9-rio-text/input/hold-defers-delivery" ids :test #'equal))))
        (dolist (id (list cr lf)) (false (member id ids :test #'equal)))
        (is = 4 (count-if (lambda (id) (uiop:string-prefix-p "plan9-utf/" id)) ids))
        (is equal slugs (mapcar #'t::ttest-case-slug (t::resolved-tests row)))
        (is equal "research-muxterm" (t::behaviour-origin (t::resolved-behaviour row)))
        (false (t::exemplar-system (t::resolved-exemplar row)))
        (true (t::selected-case-entry catalog profile (concatenate 'string narrow-lf "#demo")
                                      :include-draft t :bindings bindings))))
    (dolist (id (list cr lf narrow-lf "ecma-48/controls/bel-alert-in-text-window"))
      (is equal "ecma-48" (t::behaviour-origin (t::find-behaviour catalog id))))
    (maphash (lambda (id subject)
               (unless (member id '("plan9port-9term" "acme-win") :test #'equal)
                 (dolist (claim (t::subject-declared-claims subject))
                   (let ((ids (eff-ids catalog claim :bindings (t::subject-claim-bindings subject claim))))
                     (false (some (lambda (id)
                                    (or (member id (list wrap unknown narrow-lf) :test #'equal)
                                        (uiop:string-prefix-p "plan9-utf/" id)
                                        (uiop:string-prefix-p "plan9-rio-text/" id))) ids))))))
             (t::catalog-subjects catalog))))
