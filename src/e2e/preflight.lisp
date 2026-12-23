(in-package #:ttest)

(defun e2e-admission-generation (adapter root)
  (let* ((catalog (load-catalog (system-root)))
         (subject (find-subject catalog (if (eq adapter :tmux) "tmux-in-xterm" (string-downcase (symbol-name adapter)))))
         (options (list :subject (subject-id subject) :standard "ecma-48" :case '("ecma-48/reports/cpr-reply#answered")))
         (job (list :schema 1 :run (make-run-id) :adapter adapter :catalog-root (namestring (system-root))
                    :options options :pins (e2e-catalog-pins catalog subject "ecma-48" options)
                    :work (namestring root) :out (namestring (merge-pathnames "public.lisp" root))
                    :replays 2 :timeout 90 :fontconfig (uiop:getenv "TTEST_E2E_FONTCONFIG") :render-profile :m3-static)))
    (ensure-directories-exist root)
    (e2e-run-job job)
    (let ((run (read-unpublished-run (merge-pathnames "aggregate.lisp" root)))
          (receipts (e2e-read-object (merge-pathnames "receipts.lisp" root)))
          (records (loop for replay from 1 to 2 collect
                     (getf (e2e-read-object (merge-pathnames (format nil "instances/~D/1/admission.lisp" replay) root)) :admission))))
      (unless (and (getf (run-e2e run) :admitted) (= 2 (length receipts))
                   (every (lambda (r) (and (getf r :admitted) (eq :verified (getf r :cleanup)))) receipts)
                   (not (equal (getf (first records) :instance) (getf (second records) :instance)))
                   (equal (environment-fingerprint (getf (first records) :environment))
                          (environment-fingerprint (getf (second records) :environment)))
                   (not (equal (getf (first records) :raw-config-hashes) (getf (second records) :raw-config-hashes)))
                   (every (lambda (key) (equal (getf (getf (first records) :calibration) key)
                                               (getf (getf (second records) :calibration) key))) '(:blank :ruler)))
        (control-fail "Production admission replay did not complete"))
      (dolist (record records)
        (unless (equal (semantic-config-fingerprint (getf record :semantic-config))
                       (getf (getf record :environment) :semantic-config-sha256))
          (control-fail "Persisted admission policy fingerprint changed")))
      (list :status :admitted :receipts receipts :instances records))))

(defun e2e-preflight-envelope (controller type sequence stage &optional data)
  (let ((message (control-json-object "v" 1 "run" (controller-run controller) "id" 0 "type" type
                                      "sequence" sequence "stage" stage)))
    (when data (setf (gethash "data" message) data))
    message))

(defun e2e-preflight-check (controller message type sequence stage)
  (control-check-envelope controller message 0 type)
  (unless (and (= sequence (gethash "sequence" message)) (equal stage (gethash "stage" message)))
    (control-fail "Out-of-order preflight stage"))
  (unless (and (equal type "preflight-ack") (equal stage "finished"))
    (when (or (controller-inbox controller) (plusp (control-framer-header-count (controller-framer controller))))
      (control-fail "Multiple outstanding preflight messages")))
  message)

(defun e2e-preflight-measure (adapter session)
  (let ((geometry (if (member adapter '(:st :vt100))
                      (progn (session-send session '(:csi "999;999" #\H)) (probe-size-by-cpr session))
                      (probe-window-size session)))
        (size (transport-dimensions (session-transport session))))
    (unless (equal geometry (list (getf size :rows) (getf size :cols)))
      (control-fail "Preflight tty geometry disagrees with winsize (reply ~:[none~;~:*~{~D~^ ~}~], winsize ~{~S~^ ~})"
                    geometry size))
    (control-json-object "geometry" (coerce geometry 'vector)
                         "source" (if (member adapter '(:st :vt100)) "cpr-and-winsize" "18t")
                         "winsize" (vector (getf size :rows) (getf size :cols)
                                           (or (getf size :pixel-width) 0) (or (getf size :pixel-height) 0)))))

(defparameter *e2e-printer-calibration-bytes* #(116 116 101 115 116 13 10 12))

(defparameter *e2e-printer-terminator-bytes* #(27 91 52 105))

(defun e2e-printer-io-file-p (adapter)
  (eq :io-file (getf (e2e-x11-printer-policy adapter) :sink)))

(defun e2e-printer-expected-bytes (adapter)
  (if (e2e-printer-io-file-p adapter)
      (concatenate 'vector *e2e-printer-calibration-bytes* *e2e-printer-terminator-bytes*)
      *e2e-printer-calibration-bytes*))

(defun e2e-preflight-printer-quiesce (adapter session)
  (when (e2e-printer-io-file-p adapter)
    (session-send session '(:csi "4" #\i))
    (unless (session-cpr session) (control-fail "Preflight printer reset did not settle"))))

(defun e2e-preflight-printer (adapter context stage)
  (when (e2e-printer-adapter-p adapter)
    (if (equal stage "printer-mark")
        (let* ((ack (e2e-action adapter context '(:kind :printer-mark)))
               (offset (getf (getf ack :observed) :offset)))
          (unless (and (eq :ok (getf ack :status)) (typep offset '(integer 0)))
            (control-fail "Preflight printer mark is unavailable"))
          (setf (e2e-context-value context :printer-calibration-offset) offset))
        (let* ((offset (or (e2e-context-value context :printer-calibration-offset)
                           (control-fail "Preflight printer result has no mark")))
               (ack (e2e-action adapter context (list :kind :printer-read :offset offset :timeout-ms 1000 :max-bytes 64)))
               (observed (getf ack :observed))
               (expected (e2e-printer-expected-bytes adapter)))
          (unless (and (eq :ok (getf ack :status))
                       (equalp expected (getf observed :bytes))
                       (eql (+ offset (length expected)) (getf observed :offset)))
            (control-fail "Preflight printer sink disagrees with terminal write"))
          (setf (e2e-context-value context :printer-proof)
                (list :method :terminal-routed-private-sink :start offset :end (getf observed :offset)
                      :bytes (getf observed :bytes)))))))

(defmethod e2e-preflight-palette (adapter session)
  (control-json-object "palette" (coerce (e2e-calibration-palette session) 'vector)))

(defmethod e2e-preflight-observe-palette (adapter context data)
  (control-json-keys data '("palette") nil)
  (setf (e2e-context-value context :observed-palette) (coerce (gethash "palette" data) 'list))
  nil)

(defun e2e-transcript-tail (session count)
  (let* ((transcript (session-transcript session)) (end (length transcript)))
    (loop for index from (max 0 (- end count)) below end
          collect (destructuring-bind (direction octets) (aref transcript index)
                    (list direction (coerce octets 'list))))))

(defun e2e-vt100-park-forms ()
  (list (glyph-cup-form *glyph-vt100-calibration-cursor*)))

(defun e2e-preflight-input-bytes (transport expected)
  ;; The VT100 paste stage sends no gesture and admits no paste route.
  ;; Its quiet period starts at the acknowledgement. Waiting three
  ;; seconds for a first byte here would always exhaust the deadline.
  (let ((bytes (make-array 0 :element-type '(unsigned-byte 8) :adjustable t :fill-pointer 0))
        (end (deadline-after 3))
        (quiet (when (zerop (length expected)) (deadline-after 0.2))))
    (loop for chunk = (transport-read transport 0.02) do
      (when (plusp (length chunk))
        (when (> (+ (length bytes) (length chunk)) 256) (control-fail "Preflight input overflow"))
        (map nil (lambda (byte) (vector-push-extend byte bytes)) chunk)
        (setf quiet (deadline-after 0.2)))
      (when (or (zerop (seconds-until end)) (and quiet (zerop (seconds-until quiet)))) (return)))
    (unless (equalp expected bytes) (control-fail "Preflight input mismatch"))
    bytes))

(defun e2e-draw-preflight-ruler (session adapter)
  (let ((vt100 (eq adapter :vt100)))
    (flet ((square (row col white)
             ;; At 9600 baud, let each space advance to the next cell
             ;; on the two horizontal edges. Address the start of every
             ;; row and both endpoints of each vertical edge explicitly.
             (let ((style (cond ((not vt100) (list :csi (if white "48;2;255;255;255" "48;2;0;0;0") #\m))
                                (white '(:csi "7" #\m))
                                (t '(:csi "0" #\m)))))
               (if (and vt100 (member row '(1 24)) (> col 1))
                   (session-send session style '(:text " "))
                   (session-send session (list :csi (format nil "~D;~D" row col) #\H) style '(:text " "))))))
      (dolist (row '(1 24)) (loop for col from 1 to 80 do (square row col (oddp col))))
      (loop for row from 2 below 24 do (dolist (col '(1 80)) (square row col (oddp row)))))))

(defun e2e-preflight-child (controller adapter transport)
  (admission-child (getf (find-e2e-adapter adapter) :admission-policy) controller adapter transport))

(defmethod admission-child ((policy (eql :vt)) controller adapter transport)
  (let ((session (if (eq adapter :vt100)
                     (make-instance 'session :transport transport :timeout 15)
                     (make-instance 'session :transport transport))))
    (handler-bind ((error (lambda (condition)
                            (trace-mark :preflight-failure :reason (princ-to-string condition)
                                                           :transcript-tail (e2e-transcript-tail session 48)))))
      (e2e-preflight-child-exchange controller adapter transport session))))

(defun e2e-preflight-child-exchange (controller adapter transport session)
  (let ((vt100 (eq adapter :vt100)) (sequence 0) (deadline (deadline-after 90)))
    (labels ((exchange (stage &optional (data (control-json-object)))
               (incf sequence)
               (unless (equal stage (nth (1- sequence) *control-preflight-stages*))
                 (control-fail "Invalid child preflight sequence"))
               (with-control-phase (controller (format nil "preflight/~A" stage))
                 (control-send-message controller (e2e-preflight-envelope controller "preflight" sequence stage data) deadline)
                 (e2e-preflight-check controller (control-read-message controller deadline) "preflight-ack" sequence stage)))
             (input (stage expected)
               (multiple-value-bind (replies seen) (session-query session nil)
                 (unless (and seen (null replies)) (control-fail "Unclean preflight input boundary")))
               (exchange stage)
               (let ((bytes (e2e-preflight-input-bytes transport expected)))
                 (exchange (concatenate 'string stage "-result") (control-json-object "bytes" bytes)))
               (unless (zerop (length (transport-read transport 0.1))) (control-fail "Late preflight input"))
               (multiple-value-bind (replies seen) (session-query session nil)
                 (unless (and seen (null replies)) (control-fail "Preflight resynchronization failed")))))
      (session-send session '(:csi "?6" #\l) '(:csi "" #\r))
      (unless vt100 (session-send session '(:csi "2 " #\q)))
      (exchange "geometry" (e2e-preflight-measure adapter session))
      (input "ascii" #(97))
      (if vt100
          (input "paste" #())
          (progn
            (session-send session '(:csi "?2004" #\h))
            (input "paste" (sb-ext:string-to-octets (format nil "~C[200~~calibration-primary~C[201~~" #\Esc #\Esc)
                                                   :external-format :utf-8))
            (session-send session '(:csi "?2004" #\l))))
      (e2e-preflight-printer-quiesce adapter session)
      (exchange "printer-mark")
      (when (e2e-printer-adapter-p adapter)
        (session-send session '(:csi "5" #\i) (cons :bytes (coerce *e2e-printer-calibration-bytes* 'list))
                      '(:csi "4" #\i))
        (unless (session-cpr session) (control-fail "Preflight printer write did not settle")))
      (exchange "printer-result")
      (dolist (item '(("resize-wide" "wide-result" 30 100) ("resize-home" "home-result" 24 80)))
        (exchange (first item))
        (unless vt100
          (e2e-calibration-wait
           (lambda () (let ((size (transport-dimensions transport)))
                        (equal (cddr item) (list (getf size :rows) (getf size :cols)))))))
        (exchange (second item) (e2e-preflight-measure adapter session)))
      (exchange "palette" (if vt100
                              (control-json-object)
                              (e2e-preflight-palette adapter session)))
      (session-send session '(:csi "0" #\m))
      (unless vt100 (session-send session '(:csi "?25" #\l)))
      (session-send session '(:csi "2" #\J) '(:csi "" #\H))
      (when vt100 (apply #'session-send session (e2e-vt100-park-forms)))
      (unless (session-cpr session) (control-fail "Preflight blank write did not settle"))
      (exchange "blank")
      (e2e-draw-preflight-ruler session adapter)
      (session-send session '(:csi "0" #\m) '(:csi "3;3" #\H) '(:text "M3 ruler calibration"))
      (when vt100 (apply #'session-send session (e2e-vt100-park-forms)))
      (unless (session-cpr session) (control-fail "Preflight ruler write did not settle"))
      (exchange "ruler")
      (session-send session '(:csi "0" #\m) '(:csi "2" #\J) '(:csi "" #\H))
      (unless vt100 (session-send session '(:csi "?25" #\h)))
      (unless (session-cpr session) (control-fail "Preflight reset did not settle"))
      (exchange "finished"))))

(defun e2e-preflight-geometry (adapter context data expected &key startup)
  (let* ((geometry (coerce (gethash "geometry" data) 'list))
         (size (gethash "winsize" data))
         (source (intern (string-upcase (gethash "source" data)) :keyword))
         (measurement (funcall (e2e-context-value context :measure-geometry) adapter context))
         (winsize (list :rows (aref size 0) :cols (aref size 1)
                        :pixel-width (aref size 2) :pixel-height (aref size 3))))
    (unless (and (equal expected geometry) (equal geometry (subseq (coerce size 'list) 0 2))
                 (equal geometry (getf measurement :geometry))
                 (eq source (getf (find-e2e-adapter adapter) :geometry-policy)))
      (control-fail "Preflight geometry observers disagree (expected ~{~D~^ ~}, reply ~{~D~^ ~}, winsize ~{~D~^ ~}, measured ~{~D~^ ~})"
                    expected geometry (coerce size 'list) (getf measurement :geometry)))
    (when startup
      (e2e-admit-geometry adapter context (list :geometry geometry :geometry-source source) winsize
                          (getf measurement :rectangle) (getf measurement :client)))
    (list :geometry geometry :geometry-source source :winsize winsize :measurement measurement)))

(defun e2e-glyph-ruler-color-class (image)
  (loop with bytes = (pixel-image-rgba image)
        for offset from 0 below (length bytes) by 4
        for red = (aref bytes offset)
        unless (and (member red '(0 255)) (= red (aref bytes (+ offset 1)) (aref bytes (+ offset 2)))
                    (= 255 (aref bytes (+ offset 3)))) return :multilevel
        count (zerop red) into black
        count (= 255 red) into white
        finally (return (if (and (plusp black) (plusp white)) :two-level
                            (control-fail "Empty or single-colour glyph ruler")))))

(defun e2e-preflight-host (controller adapter context plan)
  (admission-host (getf (find-e2e-adapter adapter) :admission-policy) controller adapter context plan))

(defvar *e2e-preflight-ascii* nil)

(defun e2e-vt100-input-proofs (proofs &optional context)
  ;; The simulator is an owned X11 window. The independent receiver
  ;; measures focus, pointer coordinates and buttons on this display.
  ;; Its successful paste and resize say nothing about the fixed SDL
  ;; terminal, which has no paste gesture or external resize contract.
  (let ((holds (getf proofs :escape-hold)))
    (append (loop for key in '(:key :focus :mouse :mouse-pixel)
                  for evidence = (getf proofs key)
                  when evidence append (list key evidence))
            ;; The repeat cases also calibrate both settings on the
            ;; receiver and a delivery target on the terminal itself.
            (when (and context (e2e-context-value context :escape-hold)
                       (e2e-context-value context :x11-hold-target)
                       (= 2 (length holds))
                       (loop for event in '(:hold-off :hold-on) for ack in holds
                             always (measured-escape-hold-count
                                     (list :action (list :kind :press :key :escape :event event)
                                           :ack ack))))
              (list :escape-hold holds)))))

(defmethod admission-host ((policy (eql :vt)) controller adapter context plan)
  (let* ((deadline (deadline-after 90)) (vt100 (eq adapter :vt100))
         (independent (or (e2e-context-value context :independent-input)
                          (setf (e2e-context-value context :independent-input)
                                (with-control-phase (controller "preflight/independent-input")
                                  (e2e-xevent-calibrate context)))))
         (geometry nil) (receipts nil) (captures nil))
    (labels ((action (value)
               (let ((ack (e2e-action adapter context value)))
                 (unless (eq :ok (getf ack :status)) (control-fail "Preflight action failed: ~S" ack))
                 ack)))
      (with-control-phase (controller "preflight/focus")
        (action '(:kind :focus :target :terminal)))
      (loop for stage in *control-preflight-stages* for sequence from 1
            do (with-control-phase (controller (format nil "preflight/~A" stage))
                 (let* ((message (e2e-preflight-check controller (control-read-message controller deadline)
                                                       "preflight" sequence stage))
                        (data (gethash "data" message)))
                   (e2e-pump-geometry context)
                   (cond
                     ((equal stage "geometry") (setf geometry (e2e-preflight-geometry adapter context data '(24 80) :startup t)))
                     ((equal stage "ascii")
                      ;; The preflight child reads and checks the exact PTY
                      ;; byte itself, even on clients without core X11 events.
                      (let ((*e2e-preflight-ascii* t))
                        (action '(:kind :press :key :a :mods () :event :tap))))
                     ((equal stage "paste")
                      (unless vt100 (action '(:kind :paste :text "calibration-primary" :selection :primary))))
                     ((member stage '("ascii-result" "paste-result") :test #'equal)
                      (unless (equalp (coerce (gethash "bytes" data) 'vector)
                                      (cond ((equal stage "ascii-result") #(97))
                                            (vt100 #())
                                            (t (sb-ext:string-to-octets (format nil "~C[200~~calibration-primary~C[201~~" #\Esc #\Esc)
                                                                        :external-format :utf-8))))
                        (control-fail "Preflight terminal input disagrees"))
                      (action '(:kind :finish-input)))
                     ((member stage '("printer-mark" "printer-result") :test #'equal)
                      (e2e-preflight-printer adapter context stage))
                     ((equal stage "resize-wide") (unless vt100 (action '(:kind :resize :rows 30 :cols 100))))
                     ((equal stage "resize-home") (unless vt100 (action '(:kind :resize :rows 24 :cols 80))))
                     ((equal stage "wide-result") (e2e-preflight-geometry adapter context data (if vt100 '(24 80) '(30 100))))
                     ((equal stage "home-result") (e2e-preflight-geometry adapter context data '(24 80)))
                     ((equal stage "palette")
                      (if vt100
                          (progn (control-json-keys data nil nil)
                                 (setf (e2e-context-value context :observed-palette) nil))
                          (let ((capture (e2e-preflight-observe-palette adapter context data)))
                            (when capture (push capture captures)))))
                     ((member stage '("blank" "ruler") :test #'equal)
                      (when (and (equal stage "blank") (e2e-glyph-profile-p context) (not (eq adapter :foot)))
                        (e2e-x11-assert-input-released))
                      (if vt100
                          (setf captures (append (reverse (e2e-vt100-preflight-capture adapter context stage)) captures))
                          (push (e2e-capture adapter context (list :name stage :settle :stable
                                                                  :geometry-epoch (e2e-context-value context :geometry-epoch))) captures)))
                     ((equal stage "finished")
                      (let* ((images (e2e-check-calibration-images context))
                             (proofs (loop for item in independent when (eq :proved (getf item :status))
                                           append (list (getf item :capability) (getf item :evidence))))
                             (events (if (eq adapter :foot)
                                         (list :native (e2e-context-value context :wayland-geometry-proof)
                                               :sway-events (e2e-wayland-observe-events context)
                                               :attribution :sampled :continuous-server-fence nil)
                                         (progn
                                           (e2e-xgeometry-boundary context nil)
                                           (let ((records (reverse (e2e-context-value context :xgeometry-records))))
                                             (cond (vt100
                                                    (when (find :configure records :key (lambda (r) (getf r :type)))
                                                      (control-fail "The fixed VT100 simulator window changed geometry"))
                                                    (list :x11-records records :resize :unavailable))
                                                   ((>= (count :configure records :key (lambda (r) (getf r :type))) 2)
                                                    records)
                                                   (t (control-fail "Preflight has no native geometry transitions"))))))))
                        (when vt100 (setf proofs (e2e-vt100-input-proofs proofs context)))
                        (setf (getf proofs :screenshot) images
                              (getf proofs :printer) (e2e-context-value context :printer-proof))
                        (multiple-value-bind (environment semantic raw) (e2e-observed-environment adapter context)
                          (e2e-verify-display-scope)
                          (setf (e2e-context-value context :admission)
                                (list :schema 1 :adapter adapter :status :admitted :instance (e2e-context-value context :run-id)
                                      :environment environment :semantic-config semantic :raw-config-hashes raw
                                      :capabilities (e2e-capability-records proofs)
                                      :calibration (append images
                                                           (when (e2e-context-value context :display-proof)
                                                             (list :display-proof (e2e-context-value context :display-proof)))
                                                           (list :geometry geometry :ascii (reverse receipts)
                                                                       :independent-input independent
                                                                       :controller-preflight (list :phase :authenticated-before-ready
                                                                                                   :stages (copy-list *control-preflight-stages*))
                                                                       :geometry-events events))
                                      :captures (reverse captures)))
                          (setf (e2e-context-value context :admission-seal)
                                (%make-e2e-admission-seal
                                 (e2e-data-hash (e2e-context-value context :admission))
                                 (e2e-capabilities-from-records (e2e-capability-records proofs))))
                          (setf (e2e-context-value context :admitted-capabilities) (e2e-ready-capabilities context)
                                (e2e-context-value context :environment) environment
                                (e2e-context-value context :admitted) t
                                (e2e-context-value context :x11-action-ordinal) 0)
                          (write-data-forms (list (list :plan-hash (e2e-data-hash plan) :environment environment
                                                       :admission (e2e-context-value context :admission)))
                                            (getf plan :admission-file) :if-exists :error)))))
                   (push (list :sequence sequence :stage stage :data (control-json-plist data)) receipts)
                   (control-send-message controller (e2e-preflight-envelope controller "preflight-ack" sequence stage) deadline))))
      (values (e2e-context-value context :admitted-capabilities) (e2e-context-value context :geometry-epoch)))))
