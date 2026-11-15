(in-package #:ttest/tests)

(defun standard-form (id &rest options)
  `(standard :id ,id :kind :spec :status :draft ,@options))

(defun behaviour-form (id &key (name "CUP") assumes (status :draft) sources alternative-to when
                            (tests '((test :slug :one :kind :cursor
                                      :steps ((:send (:csi "1;1" #\H)) (:expect-cursor 1 1))))))
  `(behaviour :id ,id :origin ,(subseq id 0 (position #\/ id)) :status ,status
              :sequences ((:csi "Pl;Pc" #\H :name ,name))
              :assumes ,assumes
              :tests ,tests
              ,@(and sources `(:sources ,sources))
              ,@(and alternative-to `(:alternative-to ,alternative-to))
              ,@(and when `(:when ,when))))

(defun override-form (of in slug)
  `(override :of ,of :in ,in
             :tests ((test :slug ,slug :kind :reply :steps ((:send (:csi "" #\c)))))))

(defun catalog-of (&rest forms)
  (t::catalog-from-forms forms))

(defun eff-ids (catalog id &rest arguments)
  (mapcar (lambda (entry) (t::behaviour-id (t::resolved-behaviour entry)))
          (apply #'t::effective-behaviours catalog id arguments)))

(defun resolved-entry (catalog standard-id behaviour-id)
  (find behaviour-id (t::effective-behaviours catalog standard-id)
        :key (lambda (entry) (t::behaviour-id (t::resolved-behaviour entry)))
        :test #'string=))

(defun error-messages (catalog)
  (mapcar #'t::problem-message
          (remove :warning (t::validate-catalog catalog) :key #'t::problem-severity)))

(defun has-error-p (catalog fragment)
  (and (find-if (lambda (message) (search fragment message)) (error-messages catalog)) t))

(defun parse (form)
  (t::parse-data-form form nil))

(defun write-scratch-file (contents)
  (let ((pathname (uiop:with-temporary-file (:pathname pathname :keep t :type "lisp")
                    pathname)))
    (with-open-file (stream pathname :direction :output :if-exists :supersede
                                     :external-format :utf-8)
      (write-string contents stream))
    pathname))

(defun read-scratch (contents)
  (let ((pathname (write-scratch-file contents)))
    (unwind-protect (t::read-data-file pathname)
      (delete-file pathname))))

(defparameter *plan-representation-examples*
  "(standard :id :dec-vt100 :kind :hardware :tier 1
  :name \"DEC VT100 (strict; AVO optional)\"
  :includes ((:ecma-48 :functions (CUP CUU CUD CUF CUB ED EL SGR DSR DA HTS TBC RIS IND NEL RI …))
             (:dec-vt52 :under (:mode :decanm :reset) :enter (:csi \"?2\" #\\l) :exit (:esc #\\<)))
  :reference-impl (:terminal-simulator :profile :no-avo :notes \"MAME vt100 is MACHINE_NOT_WORKING\")
  :identify (:da1 (\"?1;2\" \"?1;0\"))
  :sources ((:doc :vt100-ug) (:doc :dec-std-070 :where \"App. C\")))

(behaviour :id dec-vt100/cursor/cup-clamps-to-screen :origin :dec-vt100
  :title \"CUP beyond the screen clamps to the last line/column\"
  :description \"A CUP whose line or column exceeds the screen size positions the cursor on the last line or column respectively. The screen does not scroll.\"
  :sequences ((:csi \"Pl;Pc\" #\\H :name \"CUP\"))
  :area :cursor :observability (:cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt100-ug :where \"Chapter 3, CUP\") (:doc :ctlseqs :where \"CSI Ps ; Ps H\"))
  :status :draft
  :tests ((test :slug :row-overflow :kind :cursor
            :steps ((:send (:csi \"999;1\" #\\H)) (:expect-cursor (:rows) 1)))
          (test :slug :col-overflow :kind :cursor
            :steps ((:send (:csi \"1;999\" #\\H)) (:expect-cursor 1 (:cols))))))

(override :of dec-vt100/reports/da1-vt100-parameters :in :dec-vt102
  :description \"DA1 answers CSI ? 6 c.\"
  :tests ((test :slug :da1 :kind :reply
            :steps ((:send (:csi \"\" #\\c)) (:expect-reply (:csi :private \"?\" :params (6) :final #\\c))))))

(subject :id :xterm-102 :program \"xterm\" :nixpkgs-attr \"xterm\"   ; :version derived at load from the locked nixpkgs
  :declared-claims (:dec-vt102 :ecma-48)
  :config (:xrm (\"*decTerminalID: 102\" \"*allowWindowOps: true\" \"*allowSendEvents: false\"))
  :launch (\"xterm\" :xrm-args :then \"-e\" :ttest-run))")

(define-test catalog)

(define-test (catalog plan-representation-examples)
  (let ((items (mapcar #'parse (read-scratch *plan-representation-examples*))))
    (is equal '(t::standard t::behaviour t::override t::subject) (mapcar #'type-of items))
    (destructuring-bind (standard behaviour override subject) items
      (is equal '("ecma-48" "dec-vt52") (mapcar #'t::edge-target (t::standard-includes standard)))
      (is equal '("CUP" "CUU" "CUD") (subseq (t::edge-functions (first (t::standard-includes standard)))
                                            0 3))
      (is equal '(:mode :decanm :reset) (t::edge-under (second (t::standard-includes standard))))
      (is equal '("dec-vt100/cursor/cup-clamps-to-screen#row-overflow"
                  "dec-vt100/cursor/cup-clamps-to-screen#col-overflow")
          (mapcar #'t::ttest-case-id (t::behaviour-tests behaviour)))
      (is equal "dec-vt102" (t::override-in override))
      (is equal '("dec-vt102" "ecma-48") (t::subject-declared-claims subject))
      (false (t::subject-version subject)))))

(define-test (catalog c3-linearisation)
  (let ((diamond (catalog-of (standard-form :a)
                             (standard-form :b :includes '(:a))
                             (standard-form :c :includes '(:a))
                             (standard-form :d :includes '(:b :c)))))
    (is equal '("d" "b" "c" "a") (t::linearize diamond :d))
    (is equal '("d" "b" "c" "a") (t::linearize diamond "D")))
  (let ((classic (catalog-of (standard-form :o)
                             (standard-form :a :includes '(:o))
                             (standard-form :b :includes '(:o))
                             (standard-form :c :includes '(:o))
                             (standard-form :d :includes '(:o))
                             (standard-form :e :includes '(:o))
                             (standard-form :k1 :includes '(:a :b :c))
                             (standard-form :k2 :includes '(:d :b :e))
                             (standard-form :k3 :includes '(:d :a))
                             (standard-form :z :includes '(:k1 :k2 :k3)))))
    (is equal '("z" "k1" "k2" "k3" "d" "a" "b" "c" "e" "o") (t::linearize classic :z))))

(define-test (catalog c3-inconsistent-hierarchy)
  (let ((catalog (catalog-of (standard-form :a)
                             (standard-form :b)
                             (standard-form :x :includes '(:a :b))
                             (standard-form :y :includes '(:b :a))
                             (standard-form :z :includes '(:x :y)))))
    (is equal '("x" "a" "b") (t::linearize catalog :x))
    (fail (t::linearize catalog :z) 't::catalog-error)
    (fail (t::effective-behaviours catalog :z) 't::catalog-error)
    (true (has-error-p catalog "no C3 linearisation"))
    (fail (t::check-catalog catalog) 't::catalog-error)))

(define-test (catalog includes-cycle)
  (let ((catalog (catalog-of (standard-form :a :includes '(:b))
                             (standard-form :b :includes '(:a)))))
    (fail (t::linearize catalog :a) 't::catalog-error)
    (true (has-error-p catalog "cycle"))))

(define-test (catalog functions-filter)
  (let ((catalog (catalog-of (standard-form :base)
                             (behaviour-form "base/cursor/cup" :name "CUP")
                             (behaviour-form "base/cursor/cup-defaults" :name "cup")
                             (behaviour-form "base/erase/ed" :name "ED")
                             (standard-form :middle :includes '(:base))
                             (standard-form :profile :includes '((:base :functions (cup))))
                             (standard-form :outer :includes '((:middle :functions ("CUP" "DA"))))
                             (standard-form :nothing :includes '((:base :functions (DCH)))))))
    (is equal '("base/cursor/cup" "base/cursor/cup-defaults") (eff-ids catalog :profile))
    (is equal '("base/cursor/cup" "base/cursor/cup-defaults") (eff-ids catalog :outer))
    (is equal '("base/cursor/cup" "base/cursor/cup-defaults" "base/erase/ed")
        (eff-ids catalog :middle))
    (is equal '() (eff-ids catalog :nothing))
    (is equal '("CUP") (t::edge-functions (first (t::standard-includes
                                                   (t::find-standard catalog :profile)))))
    (is equal '("outer" "middle" "base")
        (t::resolved-provenance (resolved-entry catalog :outer "base/cursor/cup")))))

(define-test (catalog except-filter)
  (let ((catalog (catalog-of (standard-form :base)
                             (behaviour-form "base/cursor/cup")
                             (behaviour-form "base/cursor/cup-defaults")
                             (standard-form :profile
                                            :includes '((:base :except ("base/cursor/cup"))))
                             (standard-form :both
                                            :includes '((:base :functions (CUP)
                                                         :except (base/cursor/cup-defaults)))))))
    (is equal '("base/cursor/cup-defaults") (eff-ids catalog :profile))
    (is equal '("base/cursor/cup") (eff-ids catalog :both))
    (is equal '() (error-messages catalog))))

(define-test (catalog under-context)
  (let* ((catalog (catalog-of (standard-form :vt52)
                              (behaviour-form "vt52/cursor/home")
                              (standard-form :vt100
                                             :includes '((:vt52 :under (:mode :decanm :reset)
                                                          :enter (:csi "?2" #\l)
                                                          :exit (:esc #\<))))
                              (behaviour-form "vt100/cursor/cup")
                              (standard-form :vt102 :includes '(:vt100))))
         (inherited (resolved-entry catalog :vt102 "vt52/cursor/home"))
         (own (resolved-entry catalog :vt102 "vt100/cursor/cup"))
         (context (t::resolved-context inherited)))
    (is equal '("vt100/cursor/cup" "vt52/cursor/home") (eff-ids catalog :vt102))
    (true (t::edge-p context))
    (is equal "vt52" (t::edge-target context))
    (is equal '(:mode :decanm :reset) (t::edge-under context))
    (is equal '(:csi "?2" #\l) (t::edge-enter context))
    (is equal '(:esc #\<) (t::edge-exit context))
    (is equal '("vt102" "vt100" "vt52") (t::resolved-provenance inherited))
    (false (t::resolved-context own))
    (is equal '("vt52") (t::resolved-provenance (resolved-entry catalog :vt52 "vt52/cursor/home")))
    (false (t::resolved-context (resolved-entry catalog :vt52 "vt52/cursor/home")))))

(define-test (catalog nearest-override-wins)
  (let ((catalog (catalog-of (standard-form :a)
                             (behaviour-form "a/reports/da" :name "DA")
                             (standard-form :b :includes '(:a))
                             (standard-form :c :includes '(:b))
                             (override-form "a/reports/da" :b :from-b)
                             (override-form "a/reports/da" :c :from-c))))
    (flet ((slugs (standard-id)
             (mapcar #'t::ttest-case-slug
                     (t::resolved-tests (resolved-entry catalog standard-id "a/reports/da"))))
           (overridden-in (standard-id)
             (t::resolved-overridden-in (resolved-entry catalog standard-id "a/reports/da"))))
      (is equal '(:one) (slugs :a))
      (false (overridden-in :a))
      (is equal '(:from-b) (slugs :b))
      (is equal "b" (overridden-in :b))
      (is equal '(:from-c) (slugs :c))
      (is equal "c" (overridden-in :c))
      (is equal "a/reports/da#from-c"
          (t::ttest-case-id (first (t::resolved-tests (resolved-entry catalog :c "a/reports/da")))))
      (is equal '(:one) (mapcar #'t::ttest-case-slug
                                (t::behaviour-tests (t::find-behaviour catalog "a/reports/da"))))
      (is equal '() (error-messages catalog)))))

(define-test (catalog override-outside-eff)
  (let ((unrelated (catalog-of (standard-form :a)
                               (behaviour-form "a/reports/da" :name "DA")
                               (standard-form :loner)
                               (override-form "a/reports/da" :loner :x)))
        (filtered (catalog-of (standard-form :a)
                              (behaviour-form "a/reports/da" :name "DA")
                              (standard-form :profile :includes '((:a :functions (CUP))))
                              (override-form "a/reports/da" :profile :x)))
        (missing (catalog-of (standard-form :a)
                             (override-form "a/reports/nothing" :a :x))))
    (true (has-error-p unrelated "is not in eff(loner)"))
    (true (has-error-p filtered "is not in eff(profile)"))
    (true (has-error-p missing ":of names unknown behaviour"))
    (fail (t::check-catalog unrelated) 't::catalog-error)))

(define-test (catalog dangling-ids)
  (let ((catalog (catalog-of
                  (standard-form :a :includes '(:ghost) :emulates '(:phantom)
                                    :adopts '((:spectre :min-version "1"))
                                    :sources '((:doc :no-such-doc)))
                  (behaviour-form "a/g/one" :assumes '("a/g/missing")
                                            :alternative-to "z/g/elsewhere"
                                            :sources '((:doc :unknown-source :where "1")))
                  (behaviour-form "nowhere/g/one")
                  '(subject :id :s :declared-claims (:a :absent)))))
    (dolist (fragment '("includes unknown standard ghost"
                        "emulates unknown standard phantom"
                        "adopts unknown standard spectre"
                        "source :doc no-such-doc"
                        ":assumes unknown behaviour a/g/missing"
                        ":alternative-to unknown behaviour z/g/elsewhere"
                        "source :doc unknown-source"
                        "home nowhere is not a standard"
                        "declared claim absent is not a standard"))
      (true (has-error-p catalog fragment) "expected an error mentioning ~S" fragment))
    (fail (t::check-catalog catalog) 't::catalog-error)
    (fail (t::linearize catalog :ghost) 't::catalog-error)))

(define-test (catalog other-validation-errors)
  (let ((catalog (catalog-of
                  (standard-form :a)
                  '(standard :id :a :status :draft)
                  '(standard :id :b :status :finished)
                  (behaviour-form "a/g/one")
                  (behaviour-form "a/g/one")
                  (behaviour-form "a/g/two" :status :approved)
                  (behaviour-form "a/g/three"
                                  :tests '((test :slug :same :steps ())
                                           (test :slug :same :steps ())))
                  '(behaviour :id "a/g/four" :origin :a :status :draft
                    :sequences ((:csi 5 #\H) (:frobnicate "x"))
                    :tests ((test :slug :x :steps ((:send (:c0 :not-a-c0))))))
                  '(behaviour :id "a/g/five" :origin :nobody :status :draft
                    :tests ((test :slug :x :steps ()))))))
    (dolist (fragment '("duplicate standard id a"
                        "duplicate behaviour id a/g/one"
                        "bad standard :status :FINISHED"
                        "bad behaviour :status :APPROVED"
                        "duplicate test slug :SAME"
                        "malformed CSI form"
                        "unknown sequence form (:FROBNICATE"
                        "malformed C0 form"
                        "origin nobody is not a standard"))
      (true (has-error-p catalog fragment) "expected an error mentioning ~S" fragment))
    (handler-case (progn (t::check-catalog catalog) (false t))
      (t::catalog-error (condition)
        (is = (length (error-messages catalog))
            (length (t::catalog-error-problems condition)))))))

(define-test (catalog strict-keys)
  (fail (parse '(standard :id :a :colour :blue)) 't::data-error)
  (fail (parse '(behaviour :id "a/g/s" :origin :a :tests () :tset ())) 't::data-error)
  (fail (parse '(behaviour :id "a/g/s" :origin :a :status :draft :status :draft)) 't::data-error)
  (fail (parse '(behaviour :id "a/g/s" :origin :a :tests ((test :slug "s")))) 't::data-error)
  (fail (parse '(behaviour :id "a/g/s" :origin :a :tests ((test :slug :s :expect 1)))) 't::data-error)
  (fail (parse '(behaviour :id "a/g/s" :origin :a :tests ((check :slug :s)))) 't::data-error)
  (fail (parse '(behaviour :id "a/g" :origin :a)) 't::data-error)
  (fail (parse '(behaviour :id "a//s" :origin :a)) 't::data-error)
  (fail (parse '(behaviour :origin :a)) 't::data-error)
  (fail (parse '(standard :id :a :includes ((:b :function (CUP))))) 't::data-error)
  (fail (parse '(override :of "a/g/s" :in :b :replace t)) 't::data-error)
  (fail (parse '(subject :id :s :claims (:a))) 't::data-error)
  (fail (parse '(source :id :s :title "t" :url "u")) 't::data-error)
  (fail (parse '(versions :nixpkgs "abc" :attrs (("xterm" . 412)))) 't::data-error)
  (fail (parse '(widget :id :a)) 't::data-error)
  (fail (parse '(standard :id :a . :b)) 't::data-error)
  (fail (parse :standard) 't::data-error))

(define-test (catalog normalisation)
  (let ((standard (parse '(standard :id :Dec-VT102 :includes (:dec-vt100 (:ecma-48 :functions (dch "il")
                                                                          :except (Ecma-48/X/Y)))))))
    (is equal "dec-vt102" (t::standard-id standard))
    (is equal :ecma-48 (t::standard-encoding standard))
    (is equal :inside (t::standard-transport standard))
    (is equal '("dec-vt100" "ecma-48") (mapcar #'t::edge-target (t::standard-includes standard)))
    (is equal '("DCH" "IL") (t::edge-functions (second (t::standard-includes standard))))
    (is equal '("ecma-48/x/y") (t::edge-except (second (t::standard-includes standard)))))
  (let ((behaviour (parse '(behaviour :id ecma-48/Cursor/CUP :origin (:disputed :a :b)
                            :assumes (ecma-48/reports/cpr-reply)
                            :tests ((test :slug :row-overflow :steps ()))))))
    (is equal "ecma-48/cursor/cup" (t::behaviour-id behaviour))
    (is equal "ecma-48" (t::behaviour-home behaviour))
    (is equal '(:disputed "a" "b") (t::behaviour-origin behaviour))
    (true (t::behaviour-required behaviour))
    (is equal '("ecma-48/reports/cpr-reply") (t::behaviour-assumes behaviour))
    (let ((test (first (t::behaviour-tests behaviour))))
      (is equal "ecma-48/cursor/cup#row-overflow" (t::ttest-case-id test))
      (is eq :row-overflow (t::ttest-case-slug test))
      (is equal '(:probe) (t::ttest-case-geometry test))))
  (is eq :unverified (t::behaviour-origin (parse '(behaviour :id "a/g/s" :origin :unverified))))
  (let ((override (parse '(override :of dec-vt100/reports/da1 :in :dec-vt102
                           :tests ((test :slug :da1 :steps ()))))))
    (is equal "dec-vt102" (t::override-in override))
    (is equal "dec-vt100/reports/da1#da1" (t::ttest-case-id (first (t::override-tests override))))))

(define-test (catalog safe-reader)
  (let ((forms (read-scratch "(behaviour :id a/b/c :required nil :flag t :n 1.5 :v #(1 2) :c #\\H)")))
    (is = 1 (length forms))
    (destructuring-bind (head &rest plist) (first forms)
      (is eq (find-symbol "BEHAVIOUR" '#:ttest.data) head)
      (is eq nil (getf plist :required :absent))
      (is eq t (getf plist :flag))
      (is eql 1.5d0 (getf plist :n))
      (is equalp #(1 2) (getf plist :v))
      (is eql #\H (getf plist :c))))
  (is equal '() (read-scratch ""))
  (fail (read-scratch "(standard :id #.(error \"boom\"))") 't::data-error)
  (fail (read-scratch "(standard :id #S(pathname))") 't::data-error)
  (fail (read-scratch "(standard :id #1=(a . #1#))") 't::data-error)
  (fail (read-scratch "(standard :id cl-user::sneaky)") 't::data-error)
  (fail (read-scratch "(standard :id no-such-package:x)") 't::data-error)
  (fail (read-scratch "(standard :id :a") 't::data-error)
  (handler-case (read-scratch "(standard) (standard :id :a")
    (t::data-error (condition)
      (true (t::data-error-file condition))
      (true (search "position" (t::ttest-error-message condition))))))

(define-test (catalog when-bindings)
  (let ((catalog (catalog-of (standard-form :console :parameters '((:kernel :type :version)))
                             (behaviour-form "console/modes/alt-screen" :when '(>= :kernel "6.18"))
                             (behaviour-form "console/cursor/cup"))))
    (is equal '("console/modes/alt-screen" "console/cursor/cup")
        (eff-ids catalog :console :bindings '(:kernel "6.18")))
    (is equal '("console/modes/alt-screen" "console/cursor/cup")
        (eff-ids catalog :console :bindings '(:kernel "7.1")))
    (is equal '("console/cursor/cup") (eff-ids catalog :console :bindings '(:kernel "6.9")))
    (is equal '("console/cursor/cup") (eff-ids catalog :console))))

(define-test (catalog subject-versions)
  (let ((catalog (catalog-of '(subject :id :xterm-102 :program "xterm" :nixpkgs-attr "xterm")
                             '(subject :id :pinned :program "p" :nixpkgs-attr "xterm" :version "1")
                             '(subject :id :unknown :program "u" :nixpkgs-attr "absent")
                             '(versions :nixpkgs "abc123" :attrs (("xterm" . "412"))))))
    (is equal "412" (t::resolve-subject-version catalog "xterm-102"))
    (is equal "412" (t::subject-version (t::find-subject catalog :xterm-102)))
    (is equal "1" (t::resolve-subject-version catalog :pinned))
    (false (t::resolve-subject-version catalog :unknown))))

(define-test (catalog repository-catalog)
  (let* ((catalog (t::load-catalog))
         (problems (t::validate-catalog catalog))
         (effective (t::effective-behaviours catalog :dec-vt102))
         (ids (mapcar (lambda (entry) (t::behaviour-id (t::resolved-behaviour entry))) effective)))
    (is equal '() (mapcar #'t::problem-message problems))
    (true (t::check-catalog catalog))
    (is equal '("dec-vt102" "dec-vt100" "ecma-48" "ecma-35" "dec-vt52")
        (t::linearize catalog :dec-vt102))
    (is equal '("dec-vt100/cursor/cup-clamps-to-screen"
                "dec-vt100/cursor/cup-zero-parameter-means-one"
                "dec-vt100/cursor/cup-honours-origin-mode"
                "dec-vt100/reports/cpr-honours-origin-mode"
                "dec-vt100/reports/da1-vt100-parameters"
                "dec-vt100/wrap/decawm-pending-wrap"
                "ecma-48/cursor/cup"
                "ecma-48/cursor/cup-default-parameters"
                "ecma-48/reports/cpr-reply"
                "ecma-48/reports/da-request-answered")
        ids)
    (is equal '("dec-vt100/cursor/cup-zero-parameter-means-one")
        (loop for entry in effective
              for behaviour = (t::resolved-behaviour entry)
              when (eq :draft (t::behaviour-status behaviour))
                collect (t::behaviour-id behaviour)))
    (dolist (entry effective)
      (let ((behaviour (t::resolved-behaviour entry)))
        (true (member (t::behaviour-status behaviour) '(:draft :verified-provisional)))
        (true (t::resolved-tests entry))
        (true (t::behaviour-sources behaviour))
        (false (t::resolved-context entry))))
    (let ((da1 (find "dec-vt100/reports/da1-vt100-parameters" effective
                     :key (lambda (entry) (t::behaviour-id (t::resolved-behaviour entry)))
                     :test #'string=)))
      (is equal "dec-vt102" (t::resolved-overridden-in da1))
      (is equal '("dec-vt100/reports/da1-vt100-parameters#da1")
          (mapcar #'t::ttest-case-id (t::resolved-tests da1)))
      (is equal '((:send (:csi "" #\c))
                  (:expect-reply (:csi :private "?" :params (6) :final #\c)))
          (t::ttest-case-steps (first (t::resolved-tests da1)))))
    (is equal '("dec-vt102" "dec-vt100" "ecma-48")
        (t::resolved-provenance (resolved-entry catalog :dec-vt102 "ecma-48/cursor/cup")))
    (is equal 1 (count-if #'t::resolved-overridden-in effective))
    (false (t::resolved-overridden-in (resolved-entry catalog :dec-vt100
                                                      "dec-vt100/reports/da1-vt100-parameters")))
    (is equal '("dec-vt102" "ecma-48")
        (t::subject-declared-claims (t::find-subject catalog :tmux-in-xterm)))
    (true (t::find-subject catalog :xterm-102))
    (dolist (entry effective)
      (dolist (form (t::behaviour-sequences (t::resolved-behaviour entry)))
        (false (t::sequence-form-problem form)))
      (dolist (test (t::resolved-tests entry))
        (dolist (form (t::send-forms (t::ttest-case-steps test)))
          (true (typep (t::encode-form form) '(simple-array (unsigned-byte 8) (*)))))))))

(define-test (catalog incomparable-overrides)
  (flet ((diamond (&rest extra)
           (apply #'catalog-of
                  (standard-form :base)
                  (behaviour-form "base/reports/da" :name "DA")
                  (standard-form :l :includes '(:base))
                  (standard-form :r :includes '(:base))
                  (standard-form :top :includes '(:l :r))
                  (standard-form :below :includes '(:top))
                  (override-form "base/reports/da" :l :from-l)
                  (override-form "base/reports/da" :r :from-r)
                  extra)))
    (let ((conflicting (diamond)))
      (true (has-error-p conflicting "base/reports/da is overridden by l and r"))
      (is equal '(("base/reports/da" "l" "r")) (t::override-conflicts conflicting :below))
      (fail (t::check-catalog conflicting) 't::catalog-error))
    (let ((resolved (diamond (override-form "base/reports/da" :top :from-top))))
      (is equal '() (error-messages resolved))
      (is equal "top" (t::resolved-overridden-in (resolved-entry resolved :below "base/reports/da"))))))

(define-test (catalog test-data-checks)
  (flet ((with-steps (steps)
           (catalog-of (standard-form :a)
                       (behaviour-form "a/cursor/cup"
                                       :tests `((test :slug :one :kind :cursor :steps ,steps))))))
    (true (has-error-p (with-steps '((:send (:csi "1" #\Space)))) "malformed CSI form"))
    (true (has-error-p (with-steps '((:send (:csi "1" #\H)) (:expect-curser 1 1)))
                       "is not a test step"))
    (true (has-error-p (with-steps '((:expect-reply (:csi :params (:* 1)))))
                       "Bad reply pattern"))
    (true (has-error-p (with-steps '((:expect-reply (:csi :final #\c) (:csi :final #\R))))
                       "takes exactly one reply pattern"))
    (true (has-error-p (with-steps '((:expect-cursor 1))) "needs ROW and COL"))
    (true (has-error-p (with-steps '((:expect-cursor (:lines) 1))) "needs ROW and COL"))
    (true (has-error-p (with-steps '((:expect-no-reply 1))) "takes no arguments"))
    (is equal '() (error-messages
                   (with-steps '((:send (:csi "1" #\H) (:c0 :cr))
                                 (:expect-cursor (:rows -1) (:cols))
                                 (:expect-reply (:csi :private :any :final #\c))
                                 (:expect-no-reply)))))))

(define-test (catalog version-comparison)
  (is = 0 (t::version-compare "3.8" "3.8.0"))
  (is = 0 (t::version-compare "3.8.0" "3.8"))
  (is = -1 (t::version-compare "3.8" "3.8.1"))
  (is = 1 (t::version-compare "3.10" "3.9"))
  (is = -1 (t::version-compare "0-unstable-2026-11-08" "1"))
  (false (t::below-min-version-p (t::make-behaviour :min-version "3.8.0") "3.8"))
  (true (t::below-min-version-p (t::make-behaviour :min-version "3.8.1") "3.8")))
