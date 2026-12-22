(in-package #:ttest/tests)

(define-test appearance :parent "report")

(defun appearance-fixture (test &optional double)
  (let ((image (glyph-test-frame '(24 80))))
    (labels ((draw (row text)
               (loop for c across text for col from 1
                     unless (char= c #\Space)
                       do (if (char= c #\!)
                              (progn (glyph-test-dot image (list row col) 1 0)
                                     (glyph-test-dot image (list row col) 1 3))
                              (glyph-test-dot image (list row col) (mod col 4) (mod (floor col 4) 4)))))
             (enlarge (tall)
               (loop for col from 1 to 8
                     for x = (* 2 (+ (* 4 (1- col)) (mod col 4)))
                     for y = (* (if tall 2 1) (mod (floor col 4) 4))
                     do (dotimes (i 2)
                          (dotimes (j (if tall 2 1))
                            (glyph-test-dot image '(8 1) (+ x i) (+ y j)))))))
      (draw 1 (fourth test))
      (if (eq :download (second test))
          (progn (draw 6 "ASCII: !!!") (draw 8 "Custom: !!!") (draw 10 "Back to ASCII: !!!"))
          (let ((tall (eq (second test) :tall)))
            (draw 6 "ABCDEFGH")
            (cond (double (enlarge tall))
                  (t (draw 8 "ABCDEFGH") (when tall (draw 9 "ABCDEFGH")))))))
    image))

(define-test same-screen-letter-size
  :parent appearance
  (loop for test in (subseq t::*appearance-tests* 0 2)
        for kind in '(:double-width :double-size)
        for enlarged = (appearance-fixture test t)
        for normal = (appearance-fixture test)
        do (flet ((read-frame (frame) (t::appearance-reading test frame '(4 4))))
             (is eq kind (read-frame enlarged))
             (is eq :single (read-frame normal))
             (is eq :pass (first (t::appearance-verdict test (read-frame enlarged))))
             (is eq :fail (first (t::appearance-verdict test (read-frame normal))))
             (false (read-frame (glyph-test-frame '(24 80))))
             (false (t::appearance-reading test normal '(4 5)))
             ;; Extra ink in the target, skipped row, title space or control
             ;; prevents either verdict. No nearest-image decision.
             (dolist (cell (list '(8 2) '(7 1) (list 1 (1+ (position #\Space (fourth test)))) '(6 1) '(23 52)))
               (let ((other (appearance-fixture test t)))
                 (glyph-test-dot other cell 3 3)
                 (false (read-frame other))))
             (glyph-test-dot normal '(9 1) 2 3)
             (false (read-frame normal))
             (setf (aref (t::pixel-image-rgba enlarged) 3) 0)
             (false (read-frame enlarged)))))

(define-test unchanged-custom-letter
  :parent appearance
  (let* ((test (third t::*appearance-tests*)) (frame (appearance-fixture test))
         (reading (t::appearance-reading test frame '(4 4)))
         (decision (t::appearance-verdict test reading)))
    (is eq :unchanged-exclamations reading)
    (is eq :fail (first decision))
    (false (t::appearance-verdict test nil))
    (dolist (cell '((6 8) (8 9) (10 17)))
      (let ((other (appearance-fixture test)))
        (glyph-test-dot other cell 1 1)
        (false (t::appearance-reading test other '(4 4)))))
    ;; Agreement on a continuous stroke does not identify an exclamation mark.
    (loop for (row col) in '((6 8) (8 9) (10 16))
          do (dotimes (k 3)
               (loop for y from 1 to 2 do (glyph-test-dot frame (list row (+ col k)) 1 y))))
    (false (t::appearance-reading test frame '(4 4)))))

(defun reversal-fixture (test level reversed)
  (let* ((light (list level level level 255))
         (paper (if reversed light *glyph-test-background*))
         (ink (if reversed *glyph-test-background* light))
         (image (t::solid-pixel-image 320 96 paper)))
    (flet ((line (row text)
             (loop for letter across text for col from 1
                   unless (char= letter #\Space)
                     do (dotimes (bit 8)
                          (when (logbitp bit (char-code letter))
                            (glyph-test-dot image (list row col) (mod bit 4) (floor bit 4) ink))))))
      (line 1 (fourth test))
      (line 6 "NORMAL COLOURS"))
    image))

(define-test reversal-needs-a-measured-palette
  :parent appearance
  (let ((test (find :reverse t::*appearance-tests* :key #'second)))
    (dolist (level '(170 229 255))
      (let ((swapped (reversal-fixture test level t))
            (normal (reversal-fixture test level nil)))
        (flet ((read-frame (frame &optional (value level))
                 (t::appearance-reading test frame '(4 4) value)))
          (is eq :reversed-colours (read-frame swapped))
          (is eq :normal-colours (read-frame normal))
          (is eq :pass (first (t::appearance-verdict test (read-frame swapped))))
          (is eq :fail (first (t::appearance-verdict test (read-frame normal))))
          (false (read-frame swapped nil))
          (false (read-frame normal nil))
          (false (read-frame swapped (1- level)))
          (false (read-frame normal (1- level)))
          (false (read-frame (glyph-test-frame '(24 80))))
          ;; A coloured pixel, transparent ink, a gap filled in, an
          ;; inconsistent repeated R or a stray mark rejects the scene.
          (loop for cell in '((1 2) (1 4) (6 7) (6 3) (24 62))
                for pixel in '((21 19 21 255) (0 0 0 1) (0 0 0 255) (0 0 0 255) (0 0 0 255))
                for image = (reversal-fixture test level t)
                do (glyph-test-dot image cell 3 3 pixel)
                   (false (read-frame image))))))))

(define-test measured-appearance-outranks-a-later-picture
  :parent appearance
  (let* ((measurement (t::make-matrix-observation :state :executed :run "a" :kind :pair
                                                 :paired-appearance t :outcome :fail))
         (picture (t::make-matrix-observation :state :executed :run "b" :kind :session
                                             :outcome :visual-unconfirmed))
         (next (t::make-matrix-observation :state :executed :run "c" :kind :pair
                                          :paired-appearance t :outcome :pass)))
    (true (t::matrix-prefer-observation-p measurement picture))
    (false (t::matrix-prefer-observation-p picture measurement))
    (true (t::matrix-prefer-observation-p next measurement))
    (false (t::matrix-prefer-observation-p measurement next))))

(defun appearance-record-fixture ()
  (let* ((test (first t::*appearance-tests*))
         (id (concatenate 'string (first test) "#scored"))
         (env (pixel-environment-fixture))
         (source (make-string 64 :initial-element #\d))
         (hash (make-string 64 :initial-element #\e))
         (probe '(:da1 "?65;1c"))
         (receipt (list :run "b" :test id :snapshot "appearance" :source-hash source
                        :hash hash :instance "b/2" :cold-start t))
         (result (t::make-result
                  :test-id id :behaviour-id (first test) :run-id "a" :subject "xterm"
                  :conformance nil :outcome :visual-unconfirmed :tier 4
                  :visual '((:snapshot "appearance" :outcome :visual-unconfirmed :tier 4 :method :rgba-exact)
                            (:snapshot "appearance" :outcome :visual-unconfirmed :tier 4))
                  :io (append (loop for (kind bytes) in (t::appearance-stimulus test)
                                    collect (list :direction kind :octets bytes :cleanup nil))
                              (list (report-event :tx t::*da1-request*) (report-event :rx '(:csi "?65;1" #\c))))))
         (instance (list :id "a/1" :case id :environment env :probe probe
                         :e2e (list :source-hash source :aggregate "a" :replay 1)))
         (run (t::make-run :id "a" :subject "xterm" :environment env :results (list result)
                           :e2e (list :instances (list instance))))
         (other (t::make-run :id "b" :subject "xterm" :environment env
                             :e2e (list :instances (list (list :id "b/2" :case id))))))
    (setf (getf env :cell-size) '(4 4) (getf env :geometry) '(24 80) (getf env :crop) '(0 0 320 96))
    (let* ((capture (list :settle :stable :crop '(0 0 320 96) :geometry-epoch 3 :elapsed-ms 215 :retry-count 4))
           (item (list :kind :png :comparison :static :nondeterministic nil
                       :capture capture :repeat receipt :environment-id (t::environment-fingerprint env)
                       :sha256 hash :pixels-sha256 hash)))
      (setf (t::result-evidence result) (list item))
      (values test run result other item))))

(define-test same-screen-evidence
  :parent appearance
  (multiple-value-bind (test run result other item) (appearance-record-fixture)
    (let ((proof (getf item :repeat)) (capture (getf item :capture)))
      (flet ((eligible () (t::appearance-evidence-p test run result other item)))
        (true (eligible))
        (false (t::reviewed-appearance-verdicts run nil nil))
        (loop for (field key replacement)
                in (list (list proof :cold-start nil) (list proof :run "a") (list proof :instance "a/1")
                         (list proof :test "other") (list proof :source-hash (make-string 64 :initial-element #\c))
                         (list proof :snapshot "other") (list proof :hash (make-string 64 :initial-element #\c))
                         (list capture :settle :immediate) (list capture :crop '(0 1 320 96))
                         (list capture :elapsed-ms 1) (list capture :retry-count 1)
                         (list item :comparison :not-tested) (list item :nondeterministic t)
                         (list item :environment-id nil))
              for old = (getf field key)
              do (setf (getf field key) replacement)
                 (false (eligible))
                 (setf (getf field key) old))
        (true (eligible))
        (let* ((verdict (t::appearance-verdict test :single))
               (view (t::reviewed-scorecard-result
                      result (list :reviewed-reports (list (cons (t::result-test-id result) verdict))))))
          (is eq :fail (t::result-outcome view))
          (is eq :visual-unconfirmed (t::result-visual-outcome view))
          (is eq :visual-unconfirmed (t::result-outcome result))
          (is equal (t::result-io view) (t::result-io result))
          (true (t::result-problem-inlines view)))
        (setf (t::result-io result) (butlast (t::result-io result)))
        (false (eligible))))))
