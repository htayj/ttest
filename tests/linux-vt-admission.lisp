(in-package #:ttest/tests)

(define-test linux-vt-admission)

(defun fixture-vt-marker-pixels ()
  (coerce (loop for pair in '((0 0) (64 8) (64 24) (64 8) (64 8) (64 8) (124 28) (0 0))
                append (loop repeat 2 append
                         (loop for glyph in pair append
                           (loop for bit downfrom 7 to 0 for v = (if (logbitp bit glyph) 255 0)
                                 append (list v v v))))) 'vector))

(defun fixture-vt-admission (&key (release "6.18.0") (line "6.18") (col 2) (marker "L1") (driver :fbcon) (boot-driver driver)
                                (config (make-string 64 :initial-element #\a)) (generation "boot-2"))
  (let* ((image (make-string 64 :initial-element #\b))
         (semantic (list :terminal :fixture-vt :geometry '(4 8) :render-policy
                         (list :driver driver :kernel-line line :kernel-release release
                               :config-sha256 config :image-sha256 image)))
         (hash (t::semantic-config-fingerprint semantic))
         (probe (list :row 1 :col col :marker marker :first-sequence 42 :qmp-id 7
                      :rgb24-sha256 "f33195632f046d3edd7a0070c6be5907014de14630acc77c4ce4736c91cd255b"))
         (context (t::make-e2e-context :run-id generation :linux-vt-probe probe
                                       :render-policy (t::%make-e2e-render-policy semantic hash)))
         (end (+ col (length marker)))
         (vcsa (make-array 68 :initial-element 0)) (vcsu (make-array 128 :initial-element 0)))
    (replace vcsa (vector 4 8 end 1))
    (loop for c across marker for i from (+ 8 col)
          do (setf (aref vcsa (+ 4 (* 2 i))) (char-code c) (aref vcsa (+ 5 (* 2 i))) 7
                   (aref vcsu (* 4 i)) (char-code c)))
    (values context
            (list :schema 1 :status :admitted :instance generation :policy-sha256 hash :image-sha256 image
                  :capabilities (t::e2e-capability-records nil)
                  :replies (loop for kind in '(:boot :winsize :da1 :cpr :vcsa :vcsu :active-vt-after-dump) for seq from 42
                                 for data in (list (list :uname-release release :effective-config-sha256 config
                                                         :config-source :proc-config :active-vt 1 :driver boot-driver)
                                                   '(4 8) #(27 91 63 54 99)
                                                   (map 'vector #'char-code (format nil "~C[2;~DR" #\Esc (1+ end)))
                                                   vcsa vcsu 1)
                                 collect (list :kind kind :generation generation :seq seq :vt 1 :data data))
                  :screendump (list :qmp-id 7 :generation generation :rect (list (* 8 col) 16 16 16)
                                    :rgb24 (fixture-vt-marker-pixels))))))

(defun fixture-vt-frame (record kind)
  (find kind (getf record :replies) :key (lambda (f) (getf f :kind))))

(defun fixture-vt-seal (context record)
  (setf (t::e2e-context-value context :admission) record
        (t::e2e-context-value context :admission-seal)
        (t::%make-e2e-admission-seal (t::e2e-data-hash record)
                                     (t::e2e-capabilities-from-records (getf record :capabilities)))))

(define-test (linux-vt-admission sealed-dispatch)
  (let ((t::*e2e-adapters* (make-hash-table :test #'eq)))
    (t::register-e2e-adapter :fixture-vt :admission-policy :linux-vt)
    (multiple-value-bind (context record) (fixture-vt-admission)
      (fixture-vt-seal context record)
      (true (t::e2e-ready-capabilities context))
      (let ((frame (fixture-vt-frame record :vcsu)))
        (setf (getf frame :vt) 2)
        (fail (t::e2e-ready-capabilities context) t::protocol-error)
        (fixture-vt-seal context record)
        (fail (t::e2e-ready-capabilities context) t::protocol-error)))))

(define-test (linux-vt-admission profile-and-boot)
  (dolist (params '(("6.18.0" "6.18" t) ("5.15.162" "5.15" t) ("6.17.0" "6.17" t)
                    ("6.18.63" "6.18" nil) ("6.18.0" "6.16" nil)))
    (destructuring-bind (release line valid) params
      (multiple-value-bind (ctx rec) (fixture-vt-admission :release release :line line)
        (if valid (true (t::validate-admission-record :linux-vt ctx rec))
            (fail (t::validate-admission-record :linux-vt ctx rec) t::protocol-error)))))
  (dolist (fault '((:uname-release "6.18.1") (:effective-config-sha256 :other-hash)
                   (:config-source :requested-config) (:active-vt 2) (:driver :vgacon)))
    (multiple-value-bind (ctx rec) (fixture-vt-admission)
      (let ((boot (getf (fixture-vt-frame rec :boot) :data)))
        (setf (getf boot (first fault))
              (if (eq :other-hash (second fault)) (make-string 64 :initial-element #\c) (second fault))))
      (fail (t::validate-admission-record :linux-vt ctx rec) t::protocol-error)))
  (dolist (fault '((:schema 2) (:status :blocked) (:instance "boot-1") (:policy-sha256 "stale")
                   (:image-sha256 "another-image")))
    (multiple-value-bind (ctx rec) (fixture-vt-admission)
      (setf (getf rec (first fault)) (second fault))
      (fail (t::validate-admission-record :linux-vt ctx rec) t::protocol-error))))

(define-test (linux-vt-admission readback-identity)
  (dolist (kind '(:boot :winsize :da1 :cpr :vcsa :vcsu :active-vt-after-dump))
    (dolist (fault '((:generation "boot-1") (:seq 41) (:vt 2)))
      (multiple-value-bind (ctx rec) (fixture-vt-admission)
        (let ((frame (fixture-vt-frame rec kind))) (setf (getf frame (first fault)) (second fault)))
        (fail (t::validate-admission-record :linux-vt ctx rec) t::protocol-error))))
  (dolist (fault '(:old-trace :missing-frame :duplicate-seq :reordered :mislabelled :missing-probe))
    (multiple-value-bind (ctx rec) (fixture-vt-admission)
      (ecase fault
        (:old-trace (incf (getf (t::e2e-context-value ctx :linux-vt-probe) :first-sequence) 6))
        (:missing-frame (pop (getf rec :replies)))
        (:duplicate-seq (let ((frame (fixture-vt-frame rec :vcsa))) (setf (getf frame :seq) 45)))
        (:reordered (rotatef (first (getf rec :replies)) (second (getf rec :replies))))
        (:mislabelled (let ((frame (fixture-vt-frame rec :vcsu))) (setf (getf frame :kind) :vcsa)))
        (:missing-probe (setf (t::e2e-context-value ctx :linux-vt-probe) nil)))
      (fail (t::validate-admission-record :linux-vt ctx rec) t::protocol-error))))

(define-test (linux-vt-admission observations)
  (dolist (fault '((:winsize (8 4)) (:da1 #()) (:da1 #(27 91 99)) (:da1 #(27 91 63 54 99 27))
                   (:cpr #()) (:cpr #(27 91 50 59 52 82)) (:vcsa #()) (:vcsu #()) (:active-vt-after-dump 2)))
    (multiple-value-bind (ctx rec) (fixture-vt-admission)
      (let ((frame (fixture-vt-frame rec (first fault)))) (setf (getf frame :data) (second fault)))
      (fail (t::validate-admission-record :linux-vt ctx rec) t::protocol-error)))
  (dolist (fault '((:vcsa 0 5) (:vcsa 1 9) (:vcsa 2 3) (:vcsa 24 32) (:vcsu 44 32) (:vcsu 41 1)))
    (multiple-value-bind (ctx rec) (fixture-vt-admission)
      (setf (aref (getf (fixture-vt-frame rec (first fault)) :data) (second fault)) (third fault))
      (fail (t::validate-admission-record :linux-vt ctx rec) t::protocol-error)))
  (dolist (fault '((:generation "boot-1") (:qmp-id 6) (:rect (0 0 16 16)) (:rgb24 #()) (:pixel 255)))
    (multiple-value-bind (ctx rec) (fixture-vt-admission)
      (let ((crop (getf rec :screendump)))
        (if (eq :pixel (first fault)) (setf (aref (getf crop :rgb24) 0) (second fault))
            (setf (getf crop (first fault)) (second fault))))
      (fail (t::validate-admission-record :linux-vt ctx rec) t::protocol-error))))

(define-test (linux-vt-admission controller-challenge)
  (dolist (params '((5 "L1" t) (6 "L1" nil) (2 "L " nil) (2 "l1" t)))
    (destructuring-bind (col marker valid) params
      (multiple-value-bind (ctx rec) (fixture-vt-admission :col col :marker marker)
        (if valid (true (t::validate-admission-record :linux-vt ctx rec))
            (fail (t::validate-admission-record :linux-vt ctx rec) t::protocol-error)))))
  (dolist (fault '((:qmp-id nil) (:first-sequence nil) (:rgb24-sha256 "f331") (:row 4) (:extra t) (:whole "probe")))
    (multiple-value-bind (ctx rec) (fixture-vt-admission)
      (if (eq :whole (first fault))
          (setf (t::e2e-context-value ctx :linux-vt-probe) (second fault))
          (setf (getf (t::e2e-context-value ctx :linux-vt-probe) (first fault)) (second fault)))
      (fail (t::validate-admission-record :linux-vt ctx rec) t::protocol-error)))
  (multiple-value-bind (ctx rec) (fixture-vt-admission)
    (setf (getf (t::e2e-context-value ctx :linux-vt-probe) :qmp-id) nil
          (getf (getf rec :screendump) :qmp-id) nil)
    (fail (t::validate-admission-record :linux-vt ctx rec) t::protocol-error)))

(define-test (linux-vt-admission pinned-scope)
  (dolist (params `((:driver :vgacon) (:driver :vgacon :boot-driver :fbcon) (:config "abc") (:generation "boot/2")))
    (multiple-value-bind (ctx rec) (apply #'fixture-vt-admission params)
      (fail (t::validate-admission-record :linux-vt ctx rec) t::protocol-error)))
  (multiple-value-bind (ctx rec) (fixture-vt-admission)
    (setf (getf (first (getf rec :capabilities)) :status) :proved
          (getf (first (getf rec :capabilities)) :evidence) '(:qmp-key)
          (getf (first (getf rec :capabilities)) :reason) nil)
    (true (t::e2e-capabilities-from-records (getf rec :capabilities)))
    (fail (t::validate-admission-record :linux-vt ctx rec) t::protocol-error)))
