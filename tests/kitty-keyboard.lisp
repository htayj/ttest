(in-package #:ttest/tests)

(defun kitty-allowed (key &rest options)
  (getf (apply #'t::kitty-key-event key options) :allowed))

(define-test kitty-keyboard-wire-goldens
  (is equal '((27 91 65)) (kitty-allowed :up :flags 1))
  (is equal '((27 91 66)) (kitty-allowed :down :flags 1))
  (is equal '((27 91 67)) (kitty-allowed :right :flags 1))
  (is equal '((27 91 68)) (kitty-allowed :left :flags 1))
  (is equal '((27 91 49 59 54 65)) (kitty-allowed :up :cursor-mode t :modifiers '(:shift :control)))
  (is equal '((27 79 65)) (kitty-allowed :up :cursor-mode t))
  (is equal '((27 79 82)) (kitty-allowed :f3))
  (is equal '((27 91 49 51 126)) (kitty-allowed :f3 :flags 1))
  (is equal '((27 91 53 55 51 57 56 117)) (kitty-allowed :f35 :flags 1))
  (is equal '((27 91 53 55 52 51 54 117)) (kitty-allowed :media-track-previous :flags 1))
  (is equal '((27 91 53 55 52 53 49 59 49 55 117)) (kitty-allowed :hyper-right :flags 8 :modifiers '(:hyper)))
  (is equal '((27 91 53 55 52 53 52 117)) (kitty-allowed :iso-level5-shift :flags 8))
  (dolist (pair '((:home "[H" "[7~") (:end "[F" "[8~")
                  (:f1 "[P" "[11~") (:f2 "[Q" "[12~")
                  (:f4 "[S" "[14~") (:kp-begin "[E" "[57427~")))
    (is equal (mapcar (lambda (suffix) (cons 27 (map 'list #'char-code suffix))) (rest pair))
        (kitty-allowed (first pair) :flags 1 :origin nil))))

(define-test kitty-keyboard-levels-and-chords
  (is equal '((49)) (kitty-allowed :kp-1 :flags 1 :level :num-lock-on :modifiers '(:num-lock)))
  (is equal '((27 91 53 55 52 50 52 117)) (kitty-allowed :kp-1 :flags 1 :level :num-lock-off))
  (is equal '((27 91 53 55 52 48 48 59 49 50 57 117))
      (kitty-allowed :kp-1 :flags 8 :level :num-lock-on :modifiers '(:num-lock)))
  (is equal '((27 91 70)) (kitty-allowed :kp-1 :level :num-lock-off))
  (is equal '((27 91 53 55 52 49 52 117)) (kitty-allowed :kp-enter :flags 1))
  (is equal '((27 91 50 57 126)) (kitty-allowed :menu))
  (is equal '((27 27 91 90)) (kitty-allowed :tab :modifiers '(:alt :shift)))
  (is equal '((36)) (kitty-allowed :digit-4 :modifiers '(:shift)))
  (is equal '((27 27)) (kitty-allowed :digit-3 :modifiers '(:control :alt)))
  (is equal '((59)) (kitty-allowed :semicolon :modifiers '(:control)))
  (is equal '((49)) (kitty-allowed :digit-1 :modifiers '(:control)))
  (is equal '((36)) (kitty-allowed :digit-4 :modifiers '(:control :shift)))
  (is equal '((27 91 53 50 59 54 117))
      (kitty-allowed :digit-4 :origin nil :modifiers '(:control :shift)))
  (is equal '((27 91 49 48 53 59 54 117)) (kitty-allowed :i :modifiers '(:control :shift)))
  (is equal '((0)) (kitty-allowed :space :modifiers '(:control)))
  (is equal '((27 91 51 50 59 53 117)) (kitty-allowed :space :flags 1 :modifiers '(:control)))
  (is equal '((27 91 49 48 53 58 55 51 59 54 117)) (kitty-allowed :i :flags 5 :modifiers '(:control :shift)))
  (is equal '((27 91 49 50 50 58 58 49 50 49 59 53 117))
      (kitty-allowed :y :flags 5 :layout-code 122 :level :group-2 :base-code 121 :modifiers '(:control)))
  (is equal '((27 91 57 55 59 59 57 55 58 55 54 57 117))
      (kitty-allowed :a :flags 24 :text (coerce (list #\a (code-char 769)) 'string)))
  (is equal '((27 91 57 55 59 49 57 51 117)) (kitty-allowed :a :flags 8 :modifiers '(:caps-lock :num-lock))))

(define-test kitty-keyboard-event-segments
  (is equal '((13)) (getf (t::kitty-key-expectation '((:enter) (:enter :event :release)) :flags 3) :allowed))
  (is equal '((:enter (:release)))
      (getf (t::kitty-key-expectation '((:enter) (:enter :event :release)) :flags 3) :absent))
  (is equal '((27 91 49 51 117 27 91 49 51 59 49 58 51 117))
      (getf (t::kitty-key-expectation '((:enter) (:enter :event :release)) :flags 10) :allowed))
  (is equal '((27 91 53 55 52 52 50 59 53 117 27 91 57 55 59 53 117 27 91 53 55 52 52 50 59 49 58 51 117))
      (getf (t::kitty-key-expectation '((:control-left :modifiers (:control)) (:a :modifiers (:control))
                                      (:control-left :event :release)) :flags 10) :allowed))
  (is equal '(nil) (kitty-allowed :meta-left :flags 1 :modifiers '(:meta)))
  (is equal '((27 91 50 55 117 27 91 50 55 59 49 58 50 117 27 91 50 55 59 49 58 51 117))
      (getf (t::kitty-key-expectation '((:escape) (:escape :event :repeat) (:escape :event :release)) :flags 3) :allowed)))

(define-test kitty-keyboard-terminfo-dependent-goldens
  (let ((receipt '(:status :captured :capabilities (("khome" 27 79 72) ("kbs" 8)))))
    (is equal '((27 79 72) (27 91 55 126)) (kitty-allowed :home :cursor-mode t :origin nil :terminfo receipt))
    (is equal '((27 127)) (kitty-allowed :backspace :modifiers '(:control :alt) :origin nil :terminfo receipt))
    (is equal nil (kitty-allowed :end :cursor-mode t :origin nil :terminfo receipt))
    (is equal "kend" (getf (t::kitty-key-event :end :cursor-mode t :origin nil :terminfo receipt) :terminfo))))

(define-test kitty-keyboard-unmapped-stimulus-planning
  (let* ((catalog (catalog-of
                   (standard-form :foo)
                   (behaviour-form "foo/keyboard/one" :tests
                                   '((test :slug :new :kind :input :steps
                                           ((:input (:press :f35) (:expect-input (:bytes 27)))))
                                      (test :slug :old :kind :input :steps
                                           ((:input (:press :f3) (:expect-input (:bytes 27)))))))))
         (cases (t::e2e-resolve-cases catalog "foo" :include-draft t))
         (new (find "foo/keyboard/one#new" cases :key (lambda (case) (getf case :id)) :test #'equal))
         (old (find "foo/keyboard/one#old" cases :key (lambda (case) (getf case :id)) :test #'equal)))
    (is equal '((:f35 nil)) (getf new :extended-key-stimuli))
    (is equal nil (getf old :extended-key-stimuli))
    (is equal nil (t::e2e-key-stimulus-problems :kitty (list old)))
    (is equal '((:status :not-executed :case "foo/keyboard/one#new" :adapter :kitty
                 :reason "no admitted stimulus on this adapter" :key :f35 :modifiers nil))
        (t::e2e-key-stimulus-problems :kitty (list new)))
    (is equal nil (t::input-action-problem '(:press :meta-right :mods (:hyper))))
    (isnt equal nil (t::input-action-problem '(:mouse :move :at (:cell 1 1) :mods (:hyper))))
    (isnt equal nil (t::input-action-problem '(:press :not-a-key)))))

(define-test kitty-keyboard-comparison-and-layout-goldens
  (is equal '((65)) (kitty-allowed :a :modifiers '(:caps-lock)))
  (is equal '((1)) (kitty-allowed :a :modifiers '(:caps-lock :control)))
  (is = 68 (getf (t::kitty-key-event :a :modifiers '(:caps-lock :control)) :chord))
  (is equal '((97)) (kitty-allowed :a :modifiers '(:caps-lock :shift)))
  (is equal '((27 43)) (kitty-allowed :kp-add :modifiers '(:alt)))
  (is equal '((28)) (kitty-allowed :kp-4 :level :num-lock-on :origin nil :modifiers '(:control)))
  (is equal '((27 91 53 55 51 57 56 117) nil) (kitty-allowed :f35 :origin nil))
  (is equal '((27 91 53 55 51 57 56 117)) (kitty-allowed :f35 :origin nil :flags 1))
  (is equal '((27 91 50 55 117) (27 91 50 55 59 49 58 49 117))
      (kitty-allowed :escape :flags 3 :origin nil))
  (is equal '((27 91 57 55 58 54 53 58 57 55 59 54 117) (27 91 57 55 58 54 53 59 54 117)
              (27 91 57 55 58 58 57 55 59 54 117) (27 91 57 55 59 54 117))
      (kitty-allowed :a :flags 5 :origin nil :modifiers '(:control :shift)))
  (is equal '((27 91 57 55 117)) (kitty-allowed :a :flags 24 :text "")))

(define-test kitty-keyboard-modified-receipt-goldens
  (let ((receipt '(:status :captured :capabilities (("kHOM5" 27 91 49 59 53 72) ("kf15" 27 91 49 51 59 50 126)))))
    (is equal nil (kitty-allowed :home :origin nil :modifiers '(:control)))
    (is equal '((27 91 49 59 53 72) (27 91 55 59 53 126))
        (kitty-allowed :home :origin nil :terminfo receipt :modifiers '(:control)))
    (is equal '((27 91 49 51 59 50 126))
        (kitty-allowed :f3 :origin nil :terminfo receipt :modifiers '(:shift)))
    (is equal '((27 91 53 55 52 48 51 59 53 117)) (kitty-allowed :kp-4 :modifiers '(:control)))))

(define-test kitty-keyboard-receipt-failures
  (is equal nil (t::e2e-terminfo-capability-result "kBEG3" "" (format nil "tput: unknown terminfo capability 'kBEG3'~%") 4))
  (fail (t::e2e-terminfo-capability-result "kBEG3" "" "other failure" 4) t::protocol-error)
  (is equal nil (kitty-allowed :backspace :origin nil :terminfo '(:status :unavailable :capabilities (("kbs" 8)))))
  (is equal :unavailable (getf (t::e2e-read-keyboard-terminfo :foot "xterm-kitty" nil nil) :status)))

(define-test kitty-tap-catalogue-and-coverage
  (let* ((tap '(:kitty-tap :home 0 () t))
         (step (list :expect-input tap))
         (actions '((:press :home :event :tap)))
         (terminfo '(:status :captured :capabilities (("khome" 27 79 72))))
         (receipt (list :row-check tap :actual #(27 79 72) :outcome :pass
                        :timeout-ms 1000 :quiet-ms 100 :max-bytes 65536)))
    (is equal nil (t::input-block-problem (append actions (list step))))
    (true (t::input-block-problem (append actions '((:expect-input (:kitty-tap :end 0 () t))))))
    (true (t::input-block-problem (append actions (list step step))))
    (true (t::input-block-problem (append (list step) actions (list step))))
    (true (t::input-block-problem (append actions '((:send (:csi "=0" #\u))) (list step))))
    (false (t::input-expectation-p tap nil t))
    (is equal '(:bytes 27 79 72) (t::resolve-kitty-tap tap t nil))
    (is equal '(:one-of (:bytes 27 79 72) (:bytes 27 91 55 126))
        (t::resolve-kitty-tap tap nil terminfo))
    (is equal nil (t::resolve-kitty-tap tap nil nil))
    (true (t::row-check-measured-p step receipt :terminfo terminfo))
    (false (t::row-check-measured-p step receipt :terminfo nil))
    (setf (getf receipt :outcome) :unobservable)
    (false (t::row-check-measured-p step receipt :terminfo nil))
    (false (t::row-check-measured-p step receipt :terminfo terminfo)))
  (is equal '(:bytes 13) (t::resolve-kitty-tap '(:kitty-tap :enter 3 ()) t nil))
  (is equal '(:bytes 27 91 49 51 117 27 91 49 51 59 49 58 51 117)
      (t::resolve-kitty-tap '(:kitty-tap :enter 10 ()) t nil)))

(define-test kitty-tap-functional-and-alternate-keys
  (is equal '(:bytes 27 91 49 55 126) (t::resolve-kitty-tap '(:kitty-tap :f6 1 ()) t nil))
  (true (t::input-expectation-p '(:kitty-tap :f35 1 ())))
  (false (t::input-expectation-p '(:kitty-tap :f35 0 ())))
  (is equal '(:bytes 27 91 49 48 53 58 55 51 59 54 117)
      (t::resolve-kitty-tap '(:kitty-tap :i 5 (:control :shift)) t nil))
  (let* ((tap '(:kitty-tap :y 5 (:control) nil :second-group))
         (press '(:press :y :mods (:control)))
         (check (list :expect-input tap)))
    (is equal '(:bytes 27 91 49 50 50 58 58 49 50 49 59 53 117)
        (t::resolve-kitty-tap tap t nil))
    (is equal nil (t::input-block-problem (list '(:keyboard-fixture :second-group) press check)))
    (true (t::input-block-problem (list press check)))
    (true (t::input-block-problem (list '(:keyboard-fixture :hyper-meta) press check)))
    (false (t::input-expectation-p '(:kitty-tap :i 5 (:control) nil :second-group)))))

(define-test kitty-tap-compound-gestures
  (let* ((tap '(:kitty-tap :a 10 () nil nil (:caps-lock)))
         (check (list :expect-input tap)))
    (is equal nil (t::input-block-problem (list '(:press :a :locks (:caps-lock)) check)))
    (true (t::input-block-problem (list '(:press :a :locks (:num-lock)) check)))
    (true (t::input-block-problem (list '(:press :a) check)))
    (is equal '((:caps-lock (:caps-lock) :press) (:caps-lock (:caps-lock) :release)
                (:a (:caps-lock) :press) (:a (:caps-lock) :release)
                (:caps-lock () :press) (:caps-lock () :release))
        (mapcar (lambda (event) (list (first event) (getf (rest event) :modifiers) (getf (rest event) :event)))
                (t::kitty-tap-events :a nil '(:caps-lock)))))
  (is equal '(:bytes 49) (t::resolve-kitty-tap '(:kitty-tap :kp-1 1 () nil nil (:num-lock)) t nil))
  (is equal '(:bytes 27 91 53 55 52 50 52 117) (t::resolve-kitty-tap '(:kitty-tap :kp-1 1 ()) t nil))
  (is equal '(:bytes 27 91 53 55 52 52 52 59 57 117 27 91 57 55 59 57 117)
      (t::resolve-kitty-tap '(:kitty-tap :a 8 (:super)) t nil))
  (is equal '(:bytes 27 91 53 55 52 52 50 59 53 117
                    27 91 53 55 52 52 56 59 53 117
                    27 91 53 55 52 52 56 59 53 58 51 117
                    27 91 53 55 52 52 50 59 49 58 51 117)
      (t::resolve-kitty-tap '(:kitty-tap :control-right 10 (:control)) t nil)))

(define-test kitty-lock-reports-include-the-current-event
  (dolist (row '((:caps-lock "[57358u" "[57358;65u" "[97;65u")
                 (:num-lock "[57360u" "[57360;129u" "[97;129u")))
    (destructuring-bind (lock off on main) row
      (flet ((wire (&rest events) (coerce (mapcan #'t::kitty-escape-bytes events) 'vector)))
        (let* ((tap (list :kitty-tap :a 8 nil nil nil (list lock)))
               (step (list :expect-input tap))
               (receipt (list :row-check tap :outcome :fail :actual (wire off main on)
                              :timeout-ms 1000 :quiet-ms 100 :max-bytes 65536)))
          (true (t::row-check-measured-p step receipt :kitty-origin t))
          (setf (getf receipt :outcome) :pass)
          (false (t::row-check-measured-p step receipt :kitty-origin t))
          (setf (getf receipt :actual) (wire main))
          (false (t::row-check-measured-p step receipt :kitty-origin t))
          (setf (getf receipt :actual) (wire on main off))
          (true (t::row-check-measured-p step receipt :kitty-origin t))))))
  (is equal (cons :bytes (t::kitty-escape-bytes "[57359u"))
      (t::resolve-kitty-tap '(:kitty-tap :scroll-lock 8 ()) t nil)))

(define-test kitty-shipped-scroll-binding-is-not-a-byte-match
  (let* ((tap '(:kitty-tap :up 0 (:control :shift)))
         (step (list :expect-input tap))
         (receipt (list :row-check tap :actual #() :outcome :fail
                        :timeout-ms 1000 :quiet-ms 100 :max-bytes 65536)))
    (is equal '(:bytes 27 91 49 59 54 65) (t::resolve-kitty-tap tap t nil))
    (true (t::row-check-measured-p step receipt :kitty-origin t))
    (setf (getf receipt :outcome) :pass)
    (false (t::row-check-measured-p step receipt :kitty-origin t))
    (setf (getf receipt :actual) #(27 91 49 59 54 65))
    (true (t::row-check-measured-p step receipt :kitty-origin t))))

(define-test kitty-keyboard-source-bases
  (let* ((root (t::system-root)) (catalog (t::load-catalog root)))
    (dolist (name '(base-layout-alternate-key detect-before-da1 disambiguated-ascii-chords
                    editing-key-release-gated functional-key-codes keypad-distinct-identity
                    legacy-c0-keys legacy-ctrl-ascii-map legacy-cursor-key-mode
                    legacy-functional-cursor-keys legacy-functional-editing-keys
                    legacy-functional-f1-f12 legacy-keypad-equivalence legacy-text-modifier-matrix
                    lock-modifier-bits modifier-as-key repeat-event shifted-alternate-key
                    stack-full-evicts-oldest super-hyper-meta-mask))
      (let ((id (format nil "kitty-keyboard-protocol/keyboard/~(~A~)" name)))
        (multiple-value-bind (state record) (t::effective-basis catalog root id)
          (is eq (if (member name '(legacy-ctrl-ascii-map legacy-text-modifier-matrix))
                     :disputed :documented) state "~A" id)
          (true (and record (assoc :doc (t::basis-record-evidence record))) "~A" id))))))
