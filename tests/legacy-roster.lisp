(load "scripts/legacy-selected.lisp")
(in-package #:ttest)

(defvar *scratch* (uiop:ensure-directory-pathname (uiop:getenv "LEGACY_ROSTER_SCRATCH")))
(defvar *verify-log* (uiop:getenv "LEGACY_VERIFY_LOG"))
(defvar *failures* 0)
(defvar *checks* 0)
(defvar *catalog* (load-catalog (system-root)))
(defvar *profile* (find-subject *catalog* "ghostty-vt"))
(defparameter *standard* "dec-vt520")
(defparameter *dependent* "dec-vt100/sgr/sgr-attributes-combine#one-sgr")
(defparameter *independent* "dec-vt420/rectangles/deccara-changes-attributes#bold")

(defun check (label ok)
  (incf *checks*)
  (unless ok
    (incf *failures*)
    (format t "FAIL ~A~%" label)))

(defmacro refuses (label text form)
  `(check ,label (handler-case (progn ,form nil)
                   (error (condition) (search ,text (princ-to-string condition))))))

(defun scratch (name) (merge-pathnames name *scratch*))

(defun verify-calls ()
  (if (probe-file *verify-log*) (uiop:read-file-lines *verify-log*) nil))

(defun instance-directory (work replay ordinal)
  (merge-pathnames (format nil "instances/~D/~D/selected/" replay ordinal) work))

(defun write-instance (work plan replay ordinal &key (outcome :pass) instance marker (policy "policy")
                                                     (recorded-replay replay) prerequisites)
  (let* ((case (nth (1- ordinal) (getf plan :cases)))
         (directory (instance-directory work replay ordinal))
         (path (merge-pathnames "run.lisp" directory))
         (instance (or instance (format nil "instance-~D-~D" replay ordinal)))
         (marker (or marker (format nil "marker-~D-~D" replay ordinal)))
         (receipts (or prerequisites
                       (loop for id in (getf case :assumes)
                             for position = (legacy-roster-position plan id)
                             collect (nth-value 1 (legacy-roster-instance (instance-directory work replay position) plan
                                                                          "ghostty-vt" *standard* replay position *catalog*))))))
    (ensure-directories-exist path)
    (with-open-file (stream (merge-pathnames "admission.json" directory) :direction :output)
      (format stream "{\"marker\": ~S}~%" marker))
    (write-run (make-run :id instance :subject "ghostty-vt" :version "version" :nixpkgs "nixpkgs" :catalog-rev "catalog"
                         :backend :ghostty-vt :standard-id *standard*
                         :e2e (list :schema 1 :policy-sha256 policy :role :library :route "ghostty-vt"
                                    :source-hash (getf case :source-hash) :admission-file "admission.json"
                                    :case (getf case :id) :aggregate (getf plan :run) :replay recorded-replay
                                    :ordinal ordinal :prerequisites receipts)
                         :results (list (make-result :test-id (getf case :id) :behaviour-id (getf case :behaviour)
                                                     :subject "ghostty-vt" :run-id instance :outcome outcome)))
               path)
    (e2e-write-completion path instance (list (getf case :id)) (list "admission.json" "run.lisp"))))

(defun write-work (name &optional (changes (constantly nil)))
  (let* ((work (scratch (format nil "~A/" name)))
         (plan-path (merge-pathnames "plan.lisp" work)))
    (ensure-directories-exist plan-path)
    (legacy-roster-plan (namestring plan-path) "ghostty-vt" *standard* *dependent* *independent*)
    (let ((plan (legacy-roster-read-plan plan-path *catalog* *profile* "ghostty-vt" *standard*)))
      (loop for replay from 1 to 2 do
        (loop for ordinal from 1 to (length (getf plan :cases))
              do (apply #'write-instance work plan replay ordinal (funcall changes work plan replay ordinal))))
      (values work plan))))

(defun publish (work name)
  (let ((output (scratch (format nil "~A/run.lisp" name))))
    (let ((*standard-output* (make-broadcast-stream)))
      (with-read-memo
        (legacy-roster-publish (namestring work) (namestring output))))
    output))

(defun at (replay ordinal &rest options)
  (lambda (work plan r k) (declare (ignore work plan)) (when (and (= r replay) (= k ordinal)) options)))

(multiple-value-bind (work plan) (write-work "plan")
  (let* ((cases (getf plan :cases)) (ids (mapcar (lambda (case) (getf case :id)) cases))
         (dependent (find *dependent* cases :key (lambda (case) (getf case :id)) :test #'equal))
         (plan-path (merge-pathnames "plan.lisp" work)))
    (check "prerequisite cases come first" (and (= 6 (length ids)) (equal (last ids 2) (list *dependent* *independent*))
                                                (equal (subseq ids 0 4) (getf dependent :assumes))))
    (check "an independent case has no prerequisites"
           (null (getf (find *independent* cases :key (lambda (case) (getf case :id)) :test #'equal) :assumes)))
    (check "the plan pins the uncapped draft-inclusive catalogue"
           (equal (getf plan :pins) (e2e-catalog-pins *catalog* *profile* *standard* '(:include-draft t :max-level nil))))
    (refuses "plan under another standard" "does not match"
             (legacy-roster-read-plan plan-path *catalog* *profile* "ghostty-vt" "dec-vt420"))
    (flet ((changed (name change)
             (let ((copy (copy-tree plan)) (path (scratch name)))
               (funcall change copy)
               (write-data-forms (list copy) path)
               path)))
      (refuses "plan with a capped level" "does not match"
               (legacy-roster-read-plan (changed "capped.lisp" (lambda (copy) (setf (getf (getf copy :pins) :max-level) 4)))
                                        *catalog* *profile* "ghostty-vt" *standard*))
      (refuses "plan with a dependent before its prerequisites" "does not match"
               (legacy-roster-read-plan (changed "reordered.lisp" (lambda (copy) (setf (getf copy :cases) (reverse (getf copy :cases)))))
                                        *catalog* *profile* "ghostty-vt" *standard*))
      (refuses "plan with a prerequisite dropped" "does not match"
               (legacy-roster-read-plan (changed "dropped.lisp" (lambda (copy) (setf (getf copy :cases) (rest (getf copy :cases)))))
                                        *catalog* *profile* "ghostty-vt" *standard*))
      (refuses "plan with one replay" "does not match"
               (legacy-roster-read-plan (changed "single.lisp" (lambda (copy) (setf (getf copy :replays) 1)))
                                        *catalog* *profile* "ghostty-vt" *standard*)))
    (let ((path (scratch "tmux.lisp")) (root "ecma-48/erase/el-zero-erases-to-end-of-line#no-parameter"))
      (legacy-roster-plan (namestring path) "tmux-in-xterm" "dec-vt102" root)
      (let* ((tmux (find-subject *catalog* "tmux-in-xterm"))
             (tmux-plan (legacy-roster-read-plan path *catalog* tmux "tmux-in-xterm" "dec-vt102"))
             (tmux-ids (mapcar (lambda (case) (getf case :id)) (getf tmux-plan :cases))))
        (check "a multiplexer plan runs its prerequisites first" (and (equal "tmux-in-xterm" (getf tmux-plan :route))
                                                                      (> (length tmux-ids) 1) (equal root (car (last tmux-ids)))))
        (refuses "a multiplexer plan read as the library route" "does not match"
                 (legacy-roster-read-plan path *catalog* *profile* "ghostty-vt" "dec-vt102"))))
    (refuses "plan for a route that has no roster path" "library and multiplexer routes only"
             (legacy-roster-plan (namestring (scratch "st.lisp")) "st" *standard* *dependent*))
    (refuses "plan with a repeated root" "distinct"
             (legacy-roster-plan (namestring (scratch "repeated.lisp")) "ghostty-vt" *standard* *dependent* *dependent*))
    (refuses "plan with an unknown root" "not in the selected standard"
             (legacy-roster-plan (namestring (scratch "unknown.lisp")) "ghostty-vt" *standard* "dec-vt100/sgr/none#none"))
    (refuses "plan with a key-press case" "no key stimuli"
             (legacy-roster-plan (namestring (scratch "keys.lisp")) "ghostty-vt" *standard*
                                 "dec-vt100/keyboard/decckm-selects-cursor-encoding#scored"))
    (flet ((given (replay ordinal positions &optional (source replay))
             (legacy-roster-prerequisites plan "ghostty-vt" *standard* replay ordinal
                                          (mapcar (lambda (position) (namestring (instance-directory work source position)))
                                                  positions)
                                          *catalog*)))
      (check "same-replay prerequisites are accepted with their receipts"
             (equal (mapcar #'car (given 1 5 '(1 2 3 4)))
                    (getf (run-e2e (read-run (merge-pathnames "run.lisp" (instance-directory work 1 5)))) :prerequisites)))
      (check "prerequisite outcomes combine per behaviour"
             (equal '(("ecma-48/reports/cpr-reply" . :pass)) (legacy-roster-outcomes (given 1 5 '(1 2 3 4)))))
      (refuses "prerequisites from the other replay" "planned position" (given 2 5 '(1 2 3 4) 1))
      (refuses "one prerequisite omitted" "do not match the roster plan" (given 1 5 '(1 2 3)))
      (refuses "one prerequisite supplied twice" "current selection" (given 1 5 '(1 1 3 4)))
      (refuses "the dependent supplied as its own prerequisite" "current selection" (given 1 5 '(1 2 3 5)))
      (refuses "prerequisites for an independent case" "do not match the roster plan" (given 1 6 '(1))))
    (flet ((finish (id &rest position)
             (apply #'legacy-selected "finish" (namestring (instance-directory work 1 5)) "ghostty-vt" *standard* id
                    "instance-1-5" "marker-1-5" "policy" position)))
      (refuses "standalone case with an assumed behaviour" "independent case" (finish *dependent*))
      (refuses "roster case at another position" "roster position" (finish *dependent* (namestring plan-path) "1" "6"))
      (refuses "roster replay out of range" "roster position" (finish *dependent* (namestring plan-path) "3" "5"))
      (refuses "roster case without its prerequisites" "do not match the roster plan"
               (finish *dependent* (namestring plan-path) "1" "5")))))

(let ((before (length (verify-calls))))
  (multiple-value-bind (work plan) (write-work "agreeing")
    (let* ((calls (length (verify-calls)))
           (output (publish work "agreeing-pair"))
           (run (read-run output)) (repeat (read-run (sibling-pathname output ".repeat.lisp"))))
      (check "fixtures verify every prerequisite through the admission verifier" (= 8 (- calls before)))
      (check "publication verifies every instance" (= 12 (- (length (verify-calls)) calls)))
      (check "verification names the instance, marker and policy"
             (find "ghostty-vt dec-vt520 dec-vt420/rectangles/deccara-changes-attributes#bold instance-2-6 marker-2-6 policy"
                   (verify-calls) :test (lambda (tail line) (uiop:string-suffix-p line tail))))
      (check "the aggregate is the planned run" (equal (run-id run) (getf plan :run)))
      (check "the repeat names its primary" (equal (getf plan :run) (getf (run-e2e repeat) :paired-run)))
      (check "the aggregate claims only the library policy"
             (and (eql 1 (getf (run-e2e run) :schema)) (eq :library (getf (run-e2e run) :role))
                  (not (getf (run-e2e run) :admitted))))
      (check "every case is pinned in both roles"
             (every (lambda (case) (and (pinned-run-result run case) (pinned-run-result repeat case))) (getf plan :cases)))
      (check "every instance is sealed with the pair"
             (let ((files (mapcar (lambda (file) (getf file :path)) (getf (e2e-read-completion output) :files))))
               (loop for replay from 1 to 2
                     always (loop for ordinal from 1 to 6
                                  always (every (lambda (name)
                                                  (member (format nil "run.lisp.evidence/instances/~D/~D/~A" replay ordinal name)
                                                          files :test #'equal))
                                                '("run.lisp" "run.lisp.complete.lisp" "admission.json"))))))
      (refuses "publishing over an existing generation" "already exists"
               (legacy-roster-publish (namestring work) (namestring output))))))

(loop for (label text changes)
        in (list (list "roles disagree on a case" "verdicts differ" (at 2 6 :outcome :fail))
                 (list "roles disagree on a prerequisite" "verdicts differ" (at 2 1 :outcome :fail))
                 (list "one instance serves both roles" "not independent" (at 2 6 :instance "instance-1-6"))
                 (list "one challenge serves two instances" "not independent" (at 2 6 :marker "marker-1-6"))
                 (list "an instance ran under another policy" "not independent" (at 2 6 :policy "other"))
                 (list "an instance recorded the other replay" "planned position" (at 2 6 :recorded-replay 1))
                 (list "a dependent recorded no prerequisites" "Recorded prerequisites differ"
                       (at 2 5 :prerequisites (list (list :case "none"))))
                 (list "a dependent recorded the other role's prerequisites" "Recorded prerequisites differ"
                       (lambda (work plan replay ordinal)
                         (when (and (= replay 2) (= ordinal 5))
                           (list :prerequisites
                                 (loop for position from 1 to 4
                                       collect (nth-value 1 (legacy-roster-instance (instance-directory work 1 position) plan
                                                                                    "ghostty-vt" *standard* 1 position
                                                                                    *catalog*))))))))
      for name = (substitute #\- #\Space (remove #\' label))
      do (refuses label text (publish (write-work name changes) (format nil "~A-pair" name)))
         (check (format nil "~A leaves no aggregate" label)
                (not (probe-file (scratch (format nil "~A-pair/run.lisp.complete.lisp" name))))))

(let* ((path (scratch "snapshots/run.lisp"))
       (id "dec-vt100/sgr/sgr-attributes-combine#demo")
       (stem (evidence-stem id nil)))
  (flet ((run (kinds &key (outcome :pass) present)
           (dolist (kind present)
             (let ((file (evidence-absolute-path path (evidence-relative-path path stem kind))))
               (ensure-directories-exist file)
               (with-open-file (stream file :direction :output :if-exists :supersede) (write-line "capture" stream))))
           (make-run :results (list (make-result :test-id id :outcome outcome
                                                 :evidence (loop for kind in kinds
                                                                 collect (evidence-item kind (evidence-relative-path path stem kind))))))))
    (refuses "authored snapshot listed but not written" "authored snapshot"
             (legacy-check-snapshot-obligations (run '(:txt :svg)) path '("default")))
    (refuses "authored snapshot without its picture" "authored snapshot"
             (legacy-check-snapshot-obligations (run '(:txt) :present '(:txt :svg)) path '("default")))
    (refuses "authored snapshot never captured" "authored snapshot"
             (legacy-check-snapshot-obligations (run nil) path '("default")))
    (refuses "another snapshot name does not stand in" "authored snapshot"
             (legacy-check-snapshot-obligations (run '(:txt :svg)) path '("second")))
    (check "a captured snapshot meets the obligation"
           (legacy-check-snapshot-obligations (run '(:txt :svg)) path '("default")))
    (check "an unexecuted case owes no snapshot"
           (legacy-check-snapshot-obligations (run nil :outcome :unobservable) path '("default")))
    (refuses "a failed case still owes its snapshot" "authored snapshot"
             (legacy-check-snapshot-obligations (run nil :outcome :fail) path '("default")))))

(defclass probe-pane-transport (tmux-pane-mixin scripted-transport)
  ((screen :initform (make-array '(24 80) :initial-element #\Space) :reader probe-pane-screen)
   (row :initform 1 :accessor probe-pane-row)
   (col :initform 1 :accessor probe-pane-col)
   (parser :initform (make-reply-parser) :reader probe-pane-parser)
   (tamper :initarg :tamper :initform nil :reader probe-pane-tamper)))

(defun probe-pane-respond (transport octets)
  (let ((replies '()))
    (dolist (control (feed-parser (probe-pane-parser transport) octets))
      (case (control-kind control)
        (:text (loop for char across (map 'string #'code-char (control-raw control))
                     do (setf (aref (probe-pane-screen transport) (1- (probe-pane-row transport)) (1- (probe-pane-col transport))) char)
                        (setf (probe-pane-col transport) (min 80 (1+ (probe-pane-col transport))))))
        (:csi (let ((params (control-params control)))
                (case (control-final control)
                  (#\H (setf (probe-pane-row transport) (min 24 (or (first params) 1))
                             (probe-pane-col transport) (min 80 (or (second params) 1))))
                  (#\J (dotimes (r 24) (dotimes (c 80) (setf (aref (probe-pane-screen transport) r c) #\Space)))
                   (setf (probe-pane-row transport) 1 (probe-pane-col transport) 1))
                  (#\n (push (utf8-octets (format nil "~C[~D;~DR" #\Esc (probe-pane-row transport) (probe-pane-col transport)))
                             replies)))))))
    (apply #'concatenate '(simple-array (unsigned-byte 8) (*)) (nreverse replies))))

(defmethod tmux-pane-run ((transport probe-pane-transport) arguments)
  (cond ((equal "capture-pane" (first arguments))
         (with-output-to-string (out)
           (dotimes (r 24)
             (let ((line (string-right-trim " " (coerce (loop for c below 80 collect (aref (probe-pane-screen transport) r c)) 'string))))
               (format out "~A~%" (if (and (probe-pane-tamper transport) (= r 3) (plusp (length line)))
                                      (substitute #\X (char line (1- (length line))) line :count 1)
                                      line))))))
        (t (format nil "%0 4200 4100 24 80 ~D ~D 0 /run/ns/selected.sock~%"
                   (1- (probe-pane-row transport)) (1- (probe-pane-col transport))))))

(defmethod transport-dimensions ((transport probe-pane-transport))
  (list :rows 24 :cols 80))

(defmethod tmux-pane-process-chain ((transport probe-pane-transport))
  (list 4200))

(defun probe-pane-session (&key tamper)
  (let* ((transport (make-instance 'probe-pane-transport :program "/pinned/tmux" :socket "/run/ns/selected.sock" :pane "%0"
                                                          :server-pid 4100 :owner-pid 4200 :tamper tamper
                                                          :responder (lambda (octets) nil))))
    (setf (slot-value transport 'ttest::responder) (lambda (octets) (probe-pane-respond transport octets)))
    (transport-open transport)
    (values transport (make-instance 'session :transport transport :timeout 0.05))))

(let ((directory (scratch "probe-pane/")) (marker "0123456789abcdef"))
  (ensure-directories-exist directory)
  (dolist (phase '("blank" "marker" "restore"))
    (with-open-file (stream (merge-pathnames (format nil "~A.ack" phase) directory) :direction :output :if-exists :supersede)))
  (multiple-value-bind (transport session) (probe-pane-session)
    (dolist (phase '("blank" "marker" "restore"))
      (legacy-probe transport :tty session directory "gen" marker phase))
    (let ((blank (com.inuoe.jzon:parse (merge-pathnames "blank.json" directory)))
          (marked (com.inuoe.jzon:parse (merge-pathnames "marker.json" directory))))
      (check "a pane probe reports the capture, not the tty"
             (and (equal "pane-capture" (gethash "observer" blank)) (equal "pane-capture" (gethash "observer" marked))))
      (check "the blank pane has 24 empty rows and the cursor at home"
             (and (= 24 (length (gethash "rows" blank))) (every #'string= (gethash "rows" blank) (make-list 24 :initial-element ""))
                  (equalp #(1 1) (gethash "cursor" blank))))
      (check "the marker phase shows the marker on row 4 and the cursor after it"
             (and (equal (concatenate 'string "  " marker) (aref (gethash "rows" marked) 3))
                  (equalp (vector 4 (+ 3 (length marker))) (gethash "cursor" marked))))))
  (with-open-file (stream (merge-pathnames "blank.ack" directory) :direction :output :if-exists :supersede))
  (multiple-value-bind (transport session) (probe-pane-session :tamper t)
    (legacy-probe transport :tty session directory "gen" marker "blank")
    (refuses "a pane capture that differs from the drawn marker is refused" "Legacy grid mismatch"
             (legacy-probe transport :tty session directory "gen" marker "marker"))))

(format t "legacy roster: ~D checks, ~D failed~%" *checks* *failures*)
(sb-ext:exit :code (if (zerop *failures*) 0 1))
