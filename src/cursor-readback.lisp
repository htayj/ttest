(in-package #:ttest)

(declaim (ftype function rgb-placement-case-p))

;; The position report under DECOM is relative to a scrolling region.
;; The cursor image can independently establish an absolute position
;; on a calibrated screen without writing to that screen.
(defstruct cursor-view session case-id size crop epoch reference problem frames (serial 0) firmware-p patterns tab-adapter neighbours
            ascii-grid letters edge-row)
(defvar *cursor-view* nil)
(defvar *screen-origin* nil)
(defvar *line-erase-view* nil)
(defvar *wezterm-edge-view* nil)
(defvar *wrap-view* nil)
(defvar *placement-view* nil)

(defparameter *pending-wrap-behaviour* "dec-vt100/wrap/decawm-pending-wrap")
(defparameter *cup-clamp-behaviour* "dec-vt100/cursor/cup-clamps-to-screen")

(defparameter *relative-report* "dec-vt100/reports/cpr-honours-origin-mode")

(defun screen-origin-for-steps (steps)
  ;; Translate the prescribed coordinates to screen cells. Only track
  ;; the origin specified by the stimulus, never infer margins from CPR
  ;; or from the position we actually find. A misplaced cursor must fail.
  (let ((top 1) (left 1) horizontal origin saved position grid)
    (labels ((command (form)
               (case (first form)
                 (:text (and (stringp (second form)) (print-readable-text-p (second form))))
                 (:repeat (every (lambda (x) (and (eq (first x) :text) (command x))) (cddr form)))
                 (:esc (cond ((equal form '(:esc "7")) (setf saved (list origin)))
                             ((and saved (equal form '(:esc "8"))) (setf origin (first saved)) t)))
                 (:csi
                  (cond ((equal form '(:csi "?6" #\h)) (setf origin t))
                        ((equal form '(:csi "?6" #\l)) (setf origin nil) t)
                        ((equal form '(:csi "?69" #\h)) (setf horizontal t))
                        ((equal form '(:csi "?69" #\l)) (setf left 1 horizontal nil) t)
                        ((and horizontal (equal form '(:csi "10;20" #\s))) (setf left 10))
                        ((and horizontal (equal form '(:csi "30;50" #\s))) (setf left 30))
                        ((equal form '(:csi "" #\r)) (setf top 1))
                        ((equal form '(:csi "3;20" #\r)) (setf top 3))
                        ((member form '((:csi "5;10" #\r) (:csi "5;15" #\r)) :test #'equal) (setf top 5))
                        ((member form '((:csi "8;9" #\r) (:csi "8;11" #\r)) :test #'equal) (setf top 8))
                        ((and (stringp (second form)) (every (lambda (c) (find c "0123456789;")) (second form))
                              (member (third form) '(#\H #\J))))
                        ;; The two DECSCL tests below require an ignored
                        ;; request to leave the already selected region intact.
                        ((member form '((:csi "61\"" #\p) (:csi "69;1\"" #\p) (:csi "!" #\p)) :test #'equal))))))
             (step-ok (step)
               (case (first step)
                 (:send (every #'command (rest step)))
                 (:expect-cursor
                  (and origin (not position) (not grid)
                       (positive-integer-list-p (rest step) 2)
                       (setf position (list top left))))
                 (:expect-grid
                  (and (not grid) (rest step)
                       (every (lambda (clause)
                                (and (member (first clause) '(:cursor :cell))
                                     (positive-integer-list-p (subseq clause 1 3) 2)
                                     (if (eq :cursor (first clause))
                                         (and position (= 3 (length clause)))
                                         (and (= 4 (length clause)) (stringp (fourth clause))
                                              (print-readable-text-p (fourth clause))))))
                              (rest step))
                       (setf grid t)))
                 ((:show-observation :snapshot) (or position grid)))))
      (when (and (eq :send (caar steps)) (every #'step-ok steps))
        (or position (and grid :cells))))))

(defun selected-screen-origin (entry probe environment e2e outcomes cap)
  ;; Here the report is a way to measure movement. Never apply this to CPR
  ;; itself. The side-margin alternative still requires its original report.
  (let* ((case (first (resolved-tests entry))) (behaviour (resolved-behaviour entry))
         (id (behaviour-id behaviour)) (assumes (behaviour-assumes behaviour))
         (direct (member *relative-report* assumes :test #'equal)))
    (when (and (not cap) (getf e2e :source-hash) (not (resolved-context entry))
               (not (rest (resolved-tests entry))) (eq :none (behaviour-detection behaviour))
               (equal '(24 80) (getf probe :geometry)) (equal '(24 80) (getf environment :geometry))
               (member (getf environment :terminal) '(:alacritty :contour :rio :st :tmux :urxvt))
               (eq :m3-static (getf environment :render-profile))
               (every (lambda (required)
                        (eq (gethash required outcomes) (if (equal required *relative-report*) :fail :pass)))
                      assumes)
               (if direct
                   (member id '("dec-vt100/cursor/cup-honours-origin-mode"
                                "dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode"
                                "dec-vt420/margins/decslrm-sets-left-and-right-margins"
                                "dec-vt420/margins/cup-honours-left-right-margins") :test #'equal)
                   ;; These downstream checks also need region-relative
                   ;; positions if the independent CUP check succeeds.
                   (member id '("dec-vt100/cursor/decsc-saves-origin-mode"
                                "dec-vt220/level/decscl-ignores-unsupported-level"
                                "dec-vt220/level/decstr-ignored-at-level-one") :test #'equal)))
      (if (and (equal id "dec-vt420/margins/decslrm-sets-left-and-right-margins")
               (eq :margins (ttest-case-slug case)) (not (ttest-case-setup case))
               (equal (case-steps case)
                      '((:send (:csi "?69" #\h) (:csi "10;20" #\s))
                        (:via (:decrqss (:expect-status "s" :params (10 20)))
                              (:cpr (:send (:csi "?6" #\h) (:csi "1;999" #\H))
                                    (:expect-cursor 1 11)))))
               (equal (ttest-case-restore case) '((:send (:csi "?6" #\l) (:csi "?69" #\l)))))
          :side-margins
          (screen-origin-for-steps (case-steps case))))))

(defun cursor-view-steps-p (steps)
  ;; In particular, no SGR, reverse video, cursor styling, charset
  ;; changes, mode queries or raw bytes may imitate an observed cursor.
  (let ((origin nil) (saved nil) (grid nil))
    (labels ((printable (form)
               (case (first form)
                 (:text (and (stringp (second form)) (print-readable-text-p (second form))))
                 (:repeat (every (lambda (x) (and (eq (first x) :text) (printable x))) (cddr form)))
                 (:esc (cond ((equal form '(:esc "7")) (setf saved t))
                             ((equal form '(:esc "8")) saved)
                             ((equal form '(:esc "c")) (setf saved nil) t)))
                 (:csi
                  (or (and (equal form '(:csi "?6" #\h)) (setf origin t))
                      (equal form '(:csi "?6" #\l))
                      (and (= 3 (length form)) (stringp (second form))
                           (every (lambda (c) (find c "0123456789;")) (second form))
                           (member (third form) '(#\H #\r #\A #\B #\C #\D #\J)))))))
             (admit (step)
               (case (first step)
                 (:expect-grid
                  (and origin (not grid)
                       (= 1 (count :cursor (rest step) :key #'first))
                       (every (lambda (clause)
                                (or (eq :cursor (first clause))
                                    (and (eq :cell (first clause)) (= 4 (length clause)))))
                              (rest step))
                       (setf grid t)))
                 (:send (or grid (every #'printable (rest step))))
                 (:expect-cursor (not grid))
                 ((:expect-reply :snapshot :show-observation) grid))))
      (and (eq :send (caar steps)) (every #'admit steps) grid))))

(defun tab-selection-steps-p (steps)
  ;; A screen copy may collapse a run of blank cells to HT.
  ;; Only plain text and tab positioning can be checked against our tiles.
  (let ((tab nil) (grid nil))
    (labels ((plain (form)
               (case (first form)
                 (:text (and (stringp (second form)) (print-readable-text-p (second form))))
                 (:c0 (and (rest form) (every (lambda (x) (eq x :ht)) (rest form)) (setf tab t)))
                 (:esc (equal form '(:esc "H")))
                 (:csi (or (equal form '(:csi "?7" #\h)) (equal form '(:csi "3" #\g))
                           (equal form '(:csi "?5" #\W))
                           (and (= 3 (length form)) (stringp (second form))
                                (every (lambda (c) (find c "0123456789;")) (second form))
                                (member (third form) '(#\H #\J)))))))
             (admit (step)
               (case (first step)
                 (:send (and (every #'plain (rest step))
                             ;; A demo may move the cursor out of the
                             ;; checked cells before its final snapshot.
                             (or (not grid)
                                 (and (= (length step) 2) (eq :csi (caadr step))
                                      (eql #\H (third (second step)))))))
                 (:expect-cursor (not grid))
                 (:expect-grid
                  (and tab (not grid) (rest step)
                       (or (and (= 2 (length step)) (eq :cursor (caadr step)))
                           (every (lambda (clause)
                                    (and (eq :cell (first clause)) (native-text-clause-p clause nil)))
                                  (rest step)))
                       (setf grid t)))
                 (:snapshot grid))))
      (and (eq :send (caar steps)) (every #'admit steps) grid))))

(defun printer-screen-letters (steps)
  ;; Media Copy changes the device being observed. Do not use a
  ;; second print as a screen read. Accept only plain text, positioning
  ;; and printer controller mode. Derive extra cursor samples from the
  ;; submitted text, never from an assertion or an expected response.
  (let ((letters nil) (mark nil) (printing nil) (complete nil) (grid nil))
    (labels ((plain (form)
               (case (first form)
                 (:text (let ((text (second form)))
                          (when (and (not printing) (stringp text) (print-readable-text-p text))
                            (when (plusp (length text)) (pushnew (char text 0) letters))
                            t)))
                 (:bytes (and printing (every (lambda (b) (and (integerp b) (or (<= 32 b 126) (member b '(10 13)))))
                                               (rest form))))
                 (:csi (cond ((equal form '(:csi "5" #\i)) (and mark (not printing) (setf printing t)))
                             ((equal form '(:csi "4" #\i)) (and printing (progn (setf printing nil) t)))
                             ((not printing)
                              (or (equal form '(:csi "2" #\J)) (equal form '(:csi "" #\r))
                                  (and (= 3 (length form)) (eql (third form) #\H)
                                       (stringp (second form))
                                       (every (lambda (c) (find c "0123456789;")) (second form)))))))))
             (admit (step)
               (case (first step)
                 (:send (every #'plain (rest step)))
                 (:printer-mark (and (not mark) (setf mark (second step))))
                 (:expect-printer (and mark (not printing) (eq mark (getf (cddr step) :since))
                                       (setf complete t)))
                 (:via (and (not printing) (assoc :grid (rest step))
                            (every (lambda (group)
                                     (and (member (first group) '(:grid :checksum)) (rest group)
                                          (every #'admit (rest group))))
                                   (rest step))))
                 (:expect-grid
                  (and (not printing) (rest step)
                       (every (lambda (clause)
                                (and (eq :row (first clause)) (native-text-clause-p clause nil)))
                              (rest step))
                       (setf grid t)))
                 (:show-observation (and complete (not printing) (show-observation-arguments-p (rest step))
                                         (print-readable-text-p (getf (rest step) :label ""))))
                 (:snapshot (and complete (not printing))))))
      (and (assoc :printer-mark steps) (assoc :expect-printer steps)
           (every #'admit steps) complete grid (not printing) letters
           (coerce (nreverse letters) 'string)))))

(defun deletion-screen-letters (steps)
  ;; rxvt-unicode 9.31 can shorten line.l past the remaining characters
  ;; on DCH. A subsequent print of the line loses those characters.
  ;; Accept only a plain CUP/text drawing followed by one deletion and
  ;; a complete row check. Sample the cursor on the original alphabet
  ;; so a character under the cursor is still readable if DCH is ignored.
  (let* ((send (first steps)) (via (second steps)) (delete (car (last send)))
         (grid (and (eq :via (first via)) (assoc :grid (rest via))))
         (check (second grid)) (letters nil))
    (when (and (= 2 (length steps)) (eq :send (first send)) (eq :via (first via))
               (eq :csi (first delete)) (eql #\P (third delete))
               (stringp (second delete)) (every #'digit-char-p (second delete))
               (every (lambda (form)
                        (case (first form)
                          (:csi (and (eql (third form) #\H) (text-graphics-control-p form)))
                          (:text (and (stringp (second form)) (print-readable-text-p (second form))
                                      (loop for c across (second form) do (pushnew c letters) finally (return t))))))
                      (butlast (rest send)))
               letters
               (= 2 (length grid)) (eq :expect-grid (first check)) (assoc :row (rest check))
               (every (lambda (clause)
                        (and (member (first clause) '(:row :cursor)) (native-text-clause-p clause nil)))
                      (rest check))
               (every (lambda (group)
                        (and (member (first group) '(:grid :checksum)) (equal (rest grid) (rest group))))
                      (rest via)))
      (coerce (nreverse letters) 'string))))

(defun steady-cursor-policy-p (adapter flags)
  (case adapter
    (:xterm (eq :render-profile (getf flags :cursor-blink-owner)))
    (:st (eq :preflight-steady (getf flags :cursor)))
    (:foot (and (getf flags :standalone) (null (getf flags :cursor-blink :unknown))))
    (:common-term (and (eq :x11 (getf flags :backend)) (eq :cpu (getf flags :renderer))))
    ((:urxvt :alacritty :rio :kitty :contour :ghostty) (eq :steady (getf flags :cursor)))))

(defun firmware-cursor-policy-p (session environment config)
  (let ((flags (getf config :terminal-flags)))
    (and (eq :vt100 (getf environment :terminal))
         (eq :terminal-simulator-flat (getf flags :simulator))
         (eq :firmware-blink (getf flags :cursor)) (null (getf flags :avo :unknown))
         (eq :two-level (getf environment :color-class)) (eq :rom (getf environment :box-drawing))
         (eq :dec-vt100 (getf environment :reference-encoding))
         (equal '(10 20) (getf environment :cell-size))
         (glyph-ready-environment-p session '(24 80) (glyph-capture-environment environment config)))))

(defun selected-cursor-view (session entry cap probe environment config e2e &optional screen-origin line-erase)
  (let* ((case (first (resolved-tests entry))) (size (getf environment :cell-size))
         (crop (getf environment :crop)) (terminal (getf environment :terminal))
         (firmware (eq :vt100 terminal))
         (printer (and (member terminal '(:xterm :st :urxvt))
                       (getf (getf config :printer-policy) :enabled)
                       (control-capability-p (session-controller session) :printer)
                       (print-calibration probe) (not (decrqcra-calibration probe))
                       (printer-screen-letters (case-steps case))))
         (deletion (and (eq terminal :urxvt) (not (decrqcra-calibration probe))
                        (deletion-screen-letters (case-steps case))))
         (graphics (and (member terminal '(:urxvt :common-term :vt100))
                        (rgb-placement-case-p (ttest-case-id case))))
         (tabs (and (or (member terminal '(:alacritty :rio :foot :kitty))
                        (and (eq :urxvt terminal) (typep session 'pipe-print-session)
                             (eq :text (getf (print-calibration probe) :format))
                             (eql 24 (getf (print-calibration probe) :rows))))
                    (tab-selection-steps-p (case-steps case)) terminal)))
    (when (and (getf e2e :source-hash) (not cap) (not (resolved-context entry))
               (if firmware
                   (firmware-cursor-policy-p session environment config)
                   (and (steady-cursor-policy-p (getf environment :terminal) (getf config :terminal-flags))
                        (eq :m3-static (getf environment :render-profile))
                        (eq :m3-static (getf config :render-profile))))
               ;; Kitty already reports the absolute cursor over its socket.
               ;; Only its compressed tabs need the picture.
               (or printer deletion graphics tabs screen-origin line-erase
                   (and (not (eq terminal :kitty)) (cursor-view-steps-p (case-steps case))))
               (member (ttest-case-geometry case) '((:probe) (24 80)) :test #'equal)
               (equal '(24 80) (getf probe :geometry)) (equal '(24 80) (getf environment :geometry))
               (environment-p environment) (environment-pixels-p environment)
               (eql 1 (getf environment :scale))
               (equal (getf environment :semantic-config-sha256) (semantic-config-fingerprint config))
               (equal (cddr crop) (mapcar #'* size '(80 24)))
               (session-capture session) (control-capability-p (session-controller session) :screenshot)
               (not (transport-grid (session-transport session))))
      (make-cursor-view :session session :case-id (ttest-case-id case)
                        :size size :crop crop :firmware-p firmware :tab-adapter tabs
                        :ascii-grid (cond (printer :printer) (deletion :deletion))
                        :neighbours (when (and (eq terminal :rio) (or tabs screen-origin (demo-case-p case)))
                                      (make-hash-table :test #'equal))
                        :letters (or printer deletion (and screen-origin (demo-case-p case) "."))
                        :epoch (session-geometry-epoch session)))))

(defun cursor-view-snapshot (view phase)
  (let* ((session (cursor-view-session view))
         (name (format nil "cursor-grid-~(~A~)-~D" phase (incf (cursor-view-serial view)))))
    (check-native-text-size session)
    ;; Never issue DSR 6 here, including before an authored DSR.
    (native-absolute-fence session)
    (multiple-value-bind (items note)
        (take-snapshot session (cursor-view-case-id view) :name name :settle :stable)
      (let* ((item (first items)) (capture (getf item :capture)))
        (unless (and (null note) (= 1 (length items))
                     (e2e-safe-relative-path-p (getf item :path))
                     (eq :stable (getf capture :settle))
                     (not (getf capture :stability-excluded))
                     (equal (cursor-view-crop view) (getf capture :crop))
                     (eql (cursor-view-epoch view) (getf capture :geometry-epoch))
                     (eql (cursor-view-epoch view) (session-geometry-epoch session)))
          (grid-readback-fail "no stable cursor image for ~A" phase))
        (let ((image (glyph-read-frame (evidence-absolute-path (capture-run-file (session-capture session))
                                                              (getf item :path))
                                       (getf item :pixels-sha256) name)))
          (unless (glyph-grid-image-p image '(24 80) (cursor-view-size view))
            (grid-readback-fail "cursor capture changed dimensions"))
          (push item (cursor-view-frames view))
          image)))))

(defun cursor-tiles (image size)
  (unless (glyph-grid-image-p image '(24 80) size)
    (grid-readback-fail "wrong cursor frame size"))
  (let ((tiles (make-array 1920)))
    (dotimes (i 1920 tiles)
      (let ((cell (list (1+ (floor i 80)) (1+ (mod i 80)))))
        (setf (svref tiles i) (pixel-image-rgba (cell-window-pixels image (glyph-cell-window cell) size)))))))

;; Both Contour and xterm 412 can report column 80 on a double-width
;; row. Their cursor blocks still grow on that row. On xterm see
;; GetLineDblCS (ptyx.h, LineCharSet and LineCursorX, charproc.c,
;; ShowCursor). Observe the width changing in this very test.
;; Never use the report alone as proof of a change of line size.
(defun line-erase-test-p (test)
  (let ((steps (case-steps test)))
    (and (equal (case-behaviour-id test) "dec-vt100/lines/erase-restores-single-width")
         (null (ttest-case-setup test)) (null (ttest-case-restore test))
         (case (ttest-case-slug test)
           ((:ed-two :ed-zero-from-above)
            (equal steps
                   (list (append '(:send (:csi "5;1" #\H) (:esc "#6"))
                                 (if (eq :ed-two (ttest-case-slug test))
                                     '((:csi "2" #\J))
                                     '((:csi "4;1" #\H) (:csi "0" #\J)))
                                 '((:csi "5;999" #\H)))
                         '(:expect-cursor 5 (:cols)))))
           (:demo
            (and (equal (subseq steps 0 (min 2 (length steps)))
                        '((:send (:csi "2" #\J) (:csi "" #\H))
                          (:send (:csi "5;1" #\H) (:esc "#6") (:text "this was a wide line") (:csi "2" #\J))))
                 (equal (nthcdr 3 steps)
                        '((:send (:csi "5;999" #\H)) (:expect-cursor 5 80)
                          (:send (:text "Z") (:csi "8;1" #\H)) (:snapshot)))
                 (let ((drawing (third steps)))
                   (and (eq (first drawing) :send) (= 9 (length drawing))
                        (loop for (cup text) on (rest drawing) by #'cddr
                              for position in '("1;1" "3;1" "4;1" "5;1")
                              always (and (equal cup (list :csi position #\H))
                                          (eq (first text) :text) (= 2 (length text))
                                          (print-readable-text-p (second text)) (< (length (second text)) 80)))
                        (equal (car (last drawing)) '(:text "ordinary again"))))))))))

(defun line-erase-reader (entry probe environment config e2e)
  (let* ((adapter (getf environment :terminal))
         (pin (case adapter
                (:xterm (second (assoc :xterm *link-pins*)))
                (:contour (third (find :contour *selection-text-pins* :key #'second)))))
         (package (getf (getf config :render-policy) :terminal-package)))
    (and pin (eq adapter (getf config :terminal)) (not (getf probe :max-level))
         (equal pin (getf environment :package-store)) (equal pin (getf package :store))
         (equal '(10 19) (getf environment :cell-size))
         ;; Contour has a one-pixel border. Snapshot coordinates are
         ;; relative to the cropped 80 by 24 text area on both adapters.
         (equal (if (eq adapter :contour) '(1 1 800 456) '(0 0 800 456))
                (getf environment :crop))
         (eql 1 (getf e2e :schema)) (not (getf e2e :session-cases))
         (getf e2e :source-hash) (getf e2e :plan-hash) (getf e2e :launch-sha256)
         (equal '(24 80) (getf (getf e2e :startup) :geometry))
         (line-erase-test-p (first (resolved-tests entry)))
         (case adapter
           (:xterm (and (equal "XTerm(412)" (getf probe :xtversion)) :xterm-412))
           (:contour (and (equal "contour 0.8.0" (getf probe :xtversion))
                          (equal "contour-0.8.0.9335" (getf environment :version)) :contour))))))

(defun line-erase-frame-p (image phase demo &optional (cursor '(255 255 255 255)))
  ;; All three readings use the very same empty cell background and
  ;; solid cursor colours. The example writes a caption after the erase.
  (let ((size '(10 19)))
    (flet ((solid (r c end-row end-col &optional filled)
             (background-only-p
              (cell-window-pixels image (list :cells r c end-row end-col) size)
              (if filled cursor '(0 0 0 255)))))
      (and (glyph-grid-image-p image '(24 80) size)
           (solid 6 1 24 80)
           (if (and demo (eq phase :line-edge)) (solid 2 1 2 80) (solid 1 1 4 80))
           (ecase phase
             (:line-normal (and (solid 5 1 5 1 t) (solid 5 2 5 80)))
             (:line-wide (and (solid 5 1 5 2 t) (solid 5 3 5 80)))
             (:line-edge (and (solid 5 (if demo 15 1) 5 79) (solid 5 80 5 80 t))))))))

(defparameter *wezterm-block-rgba* '(82 173 112 255))

(defun read-line-erase-frame (view phase demo)
  (multiple-value-bind (ok reason)
      (call-with-native-readback
       (lambda () (line-erase-frame-p (cursor-view-snapshot view phase) phase demo
                                      (if (cursor-view-edge-row view) *wezterm-block-rgba* '(255 255 255 255)))))
    (if ok (push phase (cursor-view-reference view))
        (setf (cursor-view-problem view) (or reason phase)))))

;; The pinned WezTerm can report column 80 when its insertion point is
;; already beyond the screen. Only check cases which assert that actual
;; destination. An editing test needing a valid starting cell stays gated.
(defun wezterm-edge-row (test)
  (let ((steps (case-steps test)))
    (when (and (null (ttest-case-setup test)) (null (ttest-case-restore test)))
      (cond ((line-erase-test-p test) 5)
            ((and (equal (case-behaviour-id test) "dec-vt100/lines/decdwl-halves-line-width")
                  (eq (ttest-case-slug test) :decswl-restores)
                  (equal steps '((:send (:csi "5;1" #\H) (:esc "#6") (:esc "#5") (:csi "5;999" #\H))
                                 (:expect-cursor 5 (:cols))))) 5)
            ((equal (case-behaviour-id test) *cup-clamp-behaviour*)
             (case (ttest-case-slug test)
               (:col-overflow
                (and (equal steps '((:send (:csi "1;999" #\H)) (:expect-cursor 1 (:cols)))) 1))
               (:both-overflow
                (and (equal steps '((:send (:text "m") (:csi "999;999" #\H))
                                    (:expect-cursor (:rows) (:cols))
                                    (:expect-grid (:cell 1 1 "m") (:cursor (:rows) (:cols))))) 24))))))))

(defun wezterm-edge-cell-p (image row phase demo)
  (let ((size '(10 19)) (black '(0 0 0 255)))
    (flet ((tile (r c) (cell-window-pixels image (list :cells r c r c) size)))
      (and (glyph-grid-image-p image '(24 80) size)
           (background-only-p (cell-window-pixels image (list :cells row (if demo 15 1) row 79) size) black)
           (let ((last (tile row 80)))
             (ecase phase
               ((:edge-jump :edge-write) (background-only-p last black))
               (:edge-bound (background-only-p last *wezterm-block-rgba*))
               (:edge-check
                (let ((y (tile 8 1)) (z (tile 8 2)))
                  (and (not (background-only-p y black)) (not (background-only-p z black))
                       (not (equalp (pixel-image-rgba y) (pixel-image-rgba z)))
                       (equalp (pixel-image-rgba last) (pixel-image-rgba y)))))))))))

(defun wezterm-edge-sample (view phase demo)
  ;; Read a single, active, tty-matched pane on each side of the
  ;; capture. Keep only the coordinates and the two marker positions.
  (let* ((session (cursor-view-session view)) (row (cursor-view-edge-row view))
         (jump (eq phase :edge-jump)) (check (eq phase :edge-check))
         (bound (eq phase :edge-bound))
         (*selected-text-observer* (list :wezterm *wezterm-store* :text)))
    (native-absolute-fence session)
    (let* ((before (wezterm-cursor-receipt session :allow-past-edge jump))
           (lines (wezterm-text-lines (native-link-dump session *selected-text-observer*)))
           (line (nth (1- row) lines))
           (image (cursor-view-snapshot view phase))
           (after (wezterm-cursor-receipt session :allow-past-edge jump))
           (position (list (1+ (getf before :cursor-y)) (1+ (getf before :cursor-x))))
           (prefix (if demo "ordinary again" ""))
           (last (cond (jump " ") (check "YZ") (t " Z"))))
      (unless (and (equal before after)
                   (equal position (cond (jump (list row 81)) (bound (list row 80))
                                         (check '(8 3)) (t '(8 1))))
                   (equal line (format nil "~79A~A" prefix last))
                   (loop for text in lines for n from 1 always (or (= n row) (<= (length text) 80)))
                   (or (/= row 24) (equal "m" (string-right-trim " " (first lines))))
                   (equal (if check "YZ" "") (string-right-trim " " (nth 7 lines)))
                   (wezterm-edge-cell-p image row phase demo))
        (grid-readback-fail "unconfirmed WezTerm position at ~A" phase))
      (session-observe-io session :control :data
                          (list :wezterm-edge phase :cursor position :row row :from-column-80 last) nil)
      (push phase (cursor-view-reference view)))))

(defun check-wezterm-edge (view phase demo)
  (unless (cursor-view-problem view)
    (multiple-value-bind (ok reason)
        (call-with-native-readback (lambda () (wezterm-edge-sample view phase demo)))
      (unless ok (setf (cursor-view-problem view) (or reason phase)))
      ok)))

(defun confirm-wezterm-edge (view demo)
  ;; The demo has already written Z and taken its picture. Supply that
  ;; marker for the scored cases only after all assertions have finished.
  (when (and (not (cursor-view-problem view)) (eq :edge-jump (first (cursor-view-reference view))))
    (let ((session (cursor-view-session view)))
      (unless demo (session-send session '(:text "Z") '(:csi "8;1" #\H)))
      (when (check-wezterm-edge view :edge-write demo)
        (session-send session (list :csi (format nil "~D;80" (cursor-view-edge-row view)) #\H))
        (when (check-wezterm-edge view :edge-bound demo)
          (session-send session '(:text "Y") '(:csi "8;1" #\H) '(:text "YZ"))
          (check-wezterm-edge view :edge-check demo))))))

;; A cursor report at the right edge can disagree with what is on
;; screen. For tests that need a pending wrap, first demonstrate one
;; directly. Do not substitute a picture for any authored cursor query.
(defun pending-wrap-pictures-p (reference waiting advanced bottom scrolled cleared)
  (let* ((black (pixel-image-rgba (solid-pixel-image 10 19 '(0 0 0 255))))
         (row3 (* 2 80)) (row6 (* 5 80)) (row24 (* 23 80))
         (x (svref reference (+ row3 7))) (y (svref reference (+ row3 9)))
         (marked (svref reference (+ row3 13)))
         (cursor (svref cleared 0)))
    (labels ((matches (tiles &rest samples)
               (and (= (length tiles) 1920)
                    (loop for tile across tiles for i from 0
                          always (equalp tile (or (second (assoc i samples)) black)))))
             (ink (tile)
               (loop for offset from 0 below (length tile) by 4
                     thereis (not (rgba-at-equal-p tile tile offset 0)))))
      (and (every #'ink (list x y marked)) (not (ink cursor))
           (>= (aref cursor 0) 128) (= (aref cursor 0) (aref cursor 1) (aref cursor 2))
           (= 255 (aref cursor 3))
           (not (equalp x y)) (rgba-at-equal-p x black 0 0) (rgba-at-equal-p y black 0 0)
           (rgba-at-equal-p marked cursor 0 0)
           (matches reference (list (+ row3 7) x) (list (+ row3 9) y) (list (+ row3 13) marked))
           ;; Some renderers hide the block at the pending position. An
           ;; unmarked X alone proves nothing about when the wrap happens.
           ;; At the bottom edge the screen must not scroll until Y.
           (some (lambda (edge)
                   (and (matches waiting (list (1- row6) edge))
                        (matches bottom (list 87 y) (list 1919 edge))))
                 (list marked x))
           (matches advanced (list (1- row6) x) (list row6 y) (list (1+ row6) cursor))
           (matches scrolled (list 7 y) (list (1- row24) x) (list row24 y) (list (1+ row24) cursor))
           (matches cleared (list 0 cursor))))))

(defun confirm-pending-wrap (view)
  (let ((session (cursor-view-session view)))
    (flet ((picture (phase) (cursor-tiles (cursor-view-snapshot view phase) '(10 19))))
      (multiple-value-bind (ok reason)
          (call-with-native-readback
           (lambda ()
             (let (reference waiting advanced bottom scrolled)
               (unwind-protect
                    (progn
                      (session-send session '(:csi "3;8" #\H) '(:text "X") '(:csi "3;10" #\H) '(:text "Y")
                                    '(:csi "3;14" #\H) '(:text "X") '(:csi "3;14" #\H))
                      (setf reference (picture :wrap-reference))
                      (session-send session '(:csi "2" #\J) '(:csi "?7" #\h) '(:csi "5;999" #\H) '(:text "X"))
                      (setf waiting (picture :wrap-waiting))
                      (session-send session '(:text "Y"))
                      (setf advanced (picture :wrap-advanced))
                      (session-send session '(:csi "2" #\J) '(:csi "2;8" #\H) '(:text "Y")
                                    '(:csi "24;999" #\H) '(:text "X"))
                      (setf bottom (picture :wrap-bottom))
                      (session-send session '(:text "Y"))
                      (setf scrolled (picture :wrap-scrolled)))
                 (session-send session '(:csi "1;1" #\H) '(:c0 :cr) '(:csi "2" #\J)))
               (pending-wrap-pictures-p reference waiting advanced bottom scrolled (picture :wrap-cleared)))))
        (setf (cursor-view-problem view) reason
              (cursor-view-reference view) ok)))))

;; WezTerm can report column 80 while a letter written after CUP to
;; column 999 is invisible. Use the exact movements needed by the case.
;; In particular, a row overflow is independent of a column overflow.
(defun placement-plan (test)
  (let (positions)
    (flet ((reject () (return-from placement-plan nil))
           (record (row col commands)
             (let ((i (+ (* (1- row) 80) (1- col))))
               ;; Keep the control letter and the parked cursor separate.
               (when (member i '(81 167)) (return-from placement-plan nil))
               (pushnew (cons i commands) positions :test #'equal))))
      (when (ttest-case-setup test) (reject))
      (dolist (step (append (case-steps test) (ttest-case-restore test)))
        (case (first step)
          (:send
           (loop for (form next) on (rest step) do
             (case (first form)
               (:csi
                (unless (or (and (eql #\H (third form)) (= 3 (length form)))
                            (member form '((:csi "2" #\J) (:csi "5;10" #\r) (:csi "?6" #\h)
                                           (:csi "99" #\A) (:csi "4" #\D) (:csi "2" #\D)
                                           (:csi "4" #\h) (:csi "4" #\l)
                                           (:csi "99" #\P) (:csi "9" #\P)) :test #'equal))
                  (reject))
                (when (eql #\H (third form))
                  (cond
                    ((equal form '(:csi "99;1" #\H)) (record 24 1 (list form)))
                    ((equal form '(:csi "3;999" #\H))
                     ;; The editing cases require a position *after* CUB.
                     ;; Never certify a direct write to the overflow cell.
                     (unless (member next '((:csi "4" #\D) (:csi "2" #\D)) :test #'equal) (reject))
                     (record 3 (- 80 (parse-integer (second next))) (list form next)))
                    ((equal form '(:csi "" #\H)) (record 1 1 (list form)))
                    (t
                     (let* ((args (second form)) (sep (and (stringp args) (position #\; args))))
                       (unless (and sep (< 0 sep (1- (length args)))
                                    (every #'digit-char-p (remove #\; args)) (= 1 (count #\; args)))
                         (reject))
                       (let ((row (parse-integer args :end sep)) (col (parse-integer args :start (1+ sep))))
                         (unless (and (<= 1 row 24) (<= 1 col 80)) (reject))
                         (record row col (list form))))))))
               (:repeat (unless (every (lambda (x) (eq :text (first x))) (cddr form)) (reject)))
               (:esc (unless (equal form '(:esc "c")) (reject)))
               (:text)
               (otherwise (reject)))))
          (:via (unless (loop for group in (rest step)
                              always (loop for s in (rest group)
                                           always (member (first s) '(:expect-grid :expect-cursor))))
                  (reject)))
          ((:expect-cursor :expect-grid :snapshot :expect-reset-timing))
          (otherwise (reject))))
      (nreverse positions))))

(defun placement-pictures-p (plan reference placed cleared)
  (let ((blank (pixel-image-rgba (solid-pixel-image 10 19 '(0 0 0 255))))
        (cursor (svref cleared 0)) (x (svref reference 167)))
    (flet ((matches (tiles parked indices)
             (and (= 1920 (length tiles))
                  (loop for tile across tiles for i from 0
                        always (equalp tile (cond ((eql i parked) cursor)
                                                  ((member i indices) x)
                                                  (t blank)))))))
      (and plan (not (equalp cursor blank))
           (loop for offset from 0 below (length cursor) by 4
                 always (rgba-at-equal-p cursor cursor offset 0))
           (rgba-at-equal-p x blank 0 0) (not (equalp x blank))
           (matches reference 81 '(167))
           (matches placed 81 (mapcar #'car plan))
           (matches cleared 0 nil)))))

(defun placement-pages (plan)
  ;; Two different movements ending at the same position must each be
  ;; visible on an otherwise independently cleared screen.
  (let (pages)
    (dolist (marker plan (nreverse pages))
      (let ((page (find-if-not (lambda (p) (assoc (first marker) p)) pages)))
        (if page (nconc page (list marker)) (push (list marker) pages))))))

(defun confirm-placements (view plan)
  (let ((session (cursor-view-session view)))
    (flet ((photo (phase) (cursor-tiles (cursor-view-snapshot view phase) '(10 19))))
      (multiple-value-bind (ok problem)
          (call-with-native-readback
           (lambda ()
             (loop for page in (placement-pages plan)
                   always
                   (let (reference placed)
                     (unwind-protect
                          (progn
                            (session-send session '(:csi "3;8" #\H) '(:text "X") '(:csi "2;2" #\H))
                            (setf reference (photo :placement-reference))
                            (session-send session '(:csi "2" #\J))
                            (dolist (marker page)
                              (apply #'session-send session (append (cdr marker) '((:text "X")))))
                            (session-send session '(:csi "2;2" #\H))
                            (setf placed (photo :placement-targets)))
                       (session-send session '(:csi "1;1" #\H) '(:csi "2" #\J)))
                     (placement-pictures-p page reference placed (photo :placement-cleared))))))
        (setf (cursor-view-problem view) problem
              (cursor-view-reference view) (and plan ok))))))

;; Rio 0.5.28 sorts OSC 8 spans in row order and gives each a label
;; (HintState::update_matches, generate_labels). A label replaces the
;; first glyph. The rest of the span has a different background.
;; Derive both colours from the fresh 16-cell control in this frame.
(defun rio-hint-shape (plain hints)
  (let* ((control (+ (* 23 80) 63)) (test (* 5 80))
         (start (subseq (svref hints control) 0 4))
         (body (subseq (svref hints (1+ control)) 0 4)))
    (labels ((visible (tile)
               (loop for p from 0 below (length tile) by 4
                     thereis (not (rgba-at-equal-p tile #(0 0 0 255) p 0))))
             (background (tile color)
               (and (rgba-at-equal-p tile color 0 0)
                    (rgba-at-equal-p tile color (- (length tile) 4) 0)
                    (>= (loop for p from 0 below (length tile) by 4
                              count (rgba-at-equal-p tile color p 0))
                        (ceiling (length tile) 16))))
             (kind (i)
               (let ((a (svref plain i)) (b (svref hints i)))
                 (cond ((equalp a b) nil)
                       ((and (visible a) (background b start)) :start)
                       ((and (visible a) (background b body)) :body)
                       (t (grid-readback-fail "unrecognised change under Rio hints"))))))
      (unless (and (not (equalp start body))
                   (loop for color in (list start body)
                         never (= (aref color 0) (aref color 1) (aref color 2)))
                   (visible (svref plain (+ control 16)))
                   (loop for i below 1920
                         always (cond ((<= test i (1+ test)) t)
                                      ((= i control) (eq (kind i) :start))
                                      ((< control i (+ control 16)) (eq (kind i) :body))
                                      (t (null (kind i))))))
        (grid-readback-fail "Rio hint highlights missed the control or changed other cells"))
      (let ((first (kind test)) (second (kind (1+ test))))
        (when (or (eq first :body) (and (null first) (eq second :body)))
          (grid-readback-fail "Rio hint continuation has no label"))
        (list first second)))))

;; Foot 1.28 url-mode.c:tag_cells_for_url underlines exactly the stored
;; ranges on its URL mode snapshot. The jump labels can overlap at the
;; left edge. Read the entire underline below them, never the label text.
(defun foot-hint-shape (base overlay)
  (let ((plain (pixel-image-rgba base)) (shown (pixel-image-rgba overlay))
        (color #(205 205 0 255)) (linked (list nil nil)))
    (unless (and (glyph-grid-image-p base '(24 80) '(10 19)) (pixel-image-size-equal-p base overlay))
      (grid-readback-fail "wrong dimensions for Foot URL mode"))
    ;; With the pinned font each one-letter label is 14 by 21 pixels.
    ;; Each underline must cover all ten pixels of scan 15 in its cell.
    (loop for y below 456 for row = (1+ (floor y 19)) do
      (loop for x below 800 for col = (1+ (floor x 10)) for offset = (* 4 (+ x (* y 800)))
            for same = (rgba-at-equal-p plain shown offset)
            do (cond
                 ((and (= (mod y 19) 15) (or (and (= row 6) (<= col 2))
                                              (and (member row '(4 24)) (<= 64 col 79))))
                  (let ((line (and (not same) (rgba-at-equal-p shown color offset 0))))
                    (unless (or line (and same (= row 6))) (grid-readback-fail "missing Foot control underline"))
                    (when (= row 6)
                      (if (zerop (mod x 10))
                          (setf (nth (1- col) linked) line)
                          (unless (eq line (nth (1- col) linked))
                            (grid-readback-fail "partial underline in Foot URL mode"))))))
                 ((or same (pixel-in-rectangle-p x y '(615 48 14 21))
                           (pixel-in-rectangle-p x y '(0 86 14 21))
                           (pixel-in-rectangle-p x y '(615 428 14 21))))
                 (t (grid-readback-fail "unexpected change outside Foot URL highlights")))))
    linked))

(defun foot-hint-addresses (shape addresses upper lower)
  ;; urls_assign_key_combos walks the range list backwards and reuses
  ;; a label for identical addresses. ADDRESSES is in screen order.
  (unless (and (equal (first addresses) upper) (equal (car (last addresses)) lower)
               (= (length addresses) (length (remove-duplicates addresses :test #'equal))))
    (grid-readback-fail "Foot did not return both unique URL controls"))
  (let* ((targets (butlast (rest addresses))) (count (count t shape)))
    (unless (or (= count (length targets)) (and (= count 2) (= (length targets) 1)))
      (grid-readback-fail "Foot URL count disagrees with the underlined cells"))
    (if (= (length targets) 2) targets
        (mapcar (lambda (active) (and active (first targets))) shape))))

(defun hint-targets (view uri col &optional upper)
  (let* ((session (cursor-view-session view))
         (base (cursor-view-snapshot view :before-hints))
         (overlay nil) (shape nil) (targets nil))
    (unless (pixel-image-nonblank-p (cell-window-pixels base (glyph-cell-window (list 6 col))
                                                       (cursor-view-size view)) '(0 0 0 255))
      (grid-readback-fail "no character in the requested cell"))
    ;; Reopen hints for each choice, checking all pixels both while
    ;; they are shown and after the selection clears.
    (loop for key in (if upper '(:a :b :c :d) '(:a :b :c)) for index from 0 do
      (read-link-key session :f8)
      (let ((open t))
        (unwind-protect
             (let ((shown (cursor-view-snapshot view :link-hints)))
               (if overlay
                   (unless (pixel-images-equal-p shown overlay)
                     (grid-readback-fail "hint positions changed between copies"))
                   (setf overlay shown
                         shape (if upper (foot-hint-shape base shown)
                                   (rio-hint-shape (cursor-tiles base (cursor-view-size view))
                                                   (cursor-tiles shown (cursor-view-size view))))))
               (setf open nil)
               (push (read-link-key session key) targets))
          (when open (read-link-key session :escape))))
      (unless (pixel-images-equal-p base (cursor-view-snapshot view :after-hints))
        (grid-readback-fail "screen did not return after copying the address"))
      (when (if upper (equal (first targets) upper) (= index (count :start shape))) (return)))
    (when upper
      (let ((addresses (foot-hint-addresses shape targets upper uri)))
        (session-observe-io session :control :data
                            (list :foot-hints :underlined shape :addresses (reverse targets)) nil)
        (return-from hint-targets addresses)))
    (unless (and (equal (first targets) uri) (not (member uri (rest targets) :test #'equal)))
      (grid-readback-fail "Rio did not copy the fresh control at the final label"))
    (session-observe-io session :control :data
                        (list :rio-hints :spans shape :addresses (reverse targets)) nil)
    (let ((remaining (reverse (rest targets))) (current nil))
      (loop for kind in shape collect
        (setf current (case kind (:start (pop remaining)) (:body current)))))))

(defun hint-link-reading (session col)
  (let* ((nonce (print-nonce)) (uri (concatenate 'string "https://example.invalid/" nonce))
         (second (and (eq :foot (first *selected-link-observer*)) (print-nonce)))
         (upper (and second (concatenate 'string "https://example.invalid/" second))))
    (unless (and *link-hint-view* (eq session (cursor-view-session *link-hint-view*)))
      (return-from hint-link-reading (values nil nil "no calibrated hint display")))
    (handler-case
        (multiple-value-prog1
            (unwind-protect
                 (progn
                   (draw-link-marker session nonce uri)
                   (when upper (draw-link-marker session second upper 4))
                   (session-send session '(:esc "7") '(:csi "23;1" #\H))
                   (unwind-protect
                        (values (nth (1- col) (hint-targets *link-hint-view* uri col upper)) t nil)
                     (session-send session '(:esc "8"))))
              (when upper (clear-link-marker session 4))
              (clear-link-marker session))
          (native-absolute-fence session))
      (grid-readback-error (condition) (values nil nil (grid-readback-error-message condition))))))

;; On the flat VT100 the character in the cursor cell alternates
;; between normal and reverse video. Check the exact two phases on
;; a space or the chart's A. No CPR or expected location enters here.
(defun vt100-cursor-patterns (environment)
  (let* ((lookup (glyph-vt100-chart-lookup environment))
         (fg (coerce (glyph-rgba-color (getf environment :foreground)) 'vector))
         (bg (coerce (glyph-rgba-color (getf environment :background)) 'vector))
         (write (make-glyph-write :row 1 :column 1 :text "A" :width 1))
         (candidate (make-glyph-candidate :writes (list write)))
         (letter (glyph-atlas-window '(:cells 1 1 1 1) candidate '(10 20) lookup fg bg)))
    (unless (and letter (two-level-p letter fg bg))
      (grid-readback-fail "missing VT100 cursor reference letter"))
    (mapcar
     (lambda (tile)
       (let* ((dark (pixel-image-rgba tile)) (lit (copy-seq dark)))
         (loop for row below 20 by 2 do
           (dotimes (x 10)
             (let ((offset (* 4 (+ (* row 10) x))))
               (replace lit (if (rgba-at-equal-p dark fg offset 0) bg fg)
                        :start1 offset))))
         (cons dark lit)))
     (list (solid-pixel-image 10 20 bg) letter))))

(defun vt100-cursor-order (left right patterns)
  (let ((a (cursor-tiles left '(10 20))) (b (cursor-tiles right '(10 20))) (order nil))
    (dotimes (i 1920)
      (let ((x (svref a i)) (y (svref b i)))
        (unless (equalp x y)
          (when order (grid-readback-fail "VT100 blink changed multiple cells"))
          (setf order
                (cond ((equalp y (cdr (assoc x patterns :test #'equalp))) :dark-first)
                      ((equalp x (cdr (assoc y patterns :test #'equalp))) :lit-first)
                      (t (grid-readback-fail "unknown VT100 cursor pattern")))))))
    (or order (grid-readback-fail "missing VT100 cursor difference"))))

(defun vt100-cursor-cycle (frame patterns)
  ;; All captures, including those before the first change, must be
  ;; identical to one of the two frames. Require two dark frames.
  (let ((deadline (deadline-after 15)) (first nil) (n 0) (dark nil) (lit nil))
    (loop repeat 48 for image = (and (plusp (seconds-until deadline)) (funcall frame)) while image do
      (cond ((null first) (setf first image n 1))
            (lit (cond ((pixel-images-equal-p image dark) (incf n))
                       ((not (pixel-images-equal-p image lit))
                        (grid-readback-fail "VT100 cursor frame changed outside the blink cycle"))))
            ((pixel-images-equal-p image first) (incf n))
            (t (ecase (vt100-cursor-order first image patterns)
                 (:dark-first (setf dark first lit image))
                 (:lit-first (setf dark image lit first n 1)))))
      (when (and lit (>= n 2)) (return-from vt100-cursor-cycle lit)))
    (grid-readback-fail "no repeated dark frame and matching lit frame for VT100 cursor")))

(defun cursor-view-image (view phase)
  (if (cursor-view-firmware-p view)
      (vt100-cursor-cycle (lambda () (cursor-view-snapshot view phase))
                          (cursor-view-patterns view))
      (cursor-view-snapshot view phase)))

(defparameter *rio-prefixes* " RwWX")

(defparameter *rio-neighbour-rows*
  ;; Letter strokes can extend into the first pixel column of the next
  ;; cell, including the space after an isolated X. Measure complete
  ;; tiles in each context, never discard the overlapping column.
  ;; Nineteen rows of 25 triples leave the two ASCII rows, challenge,
  ;; and cursor samples untouched. The first triple starts on a blank.
  (loop for row in '(1 2 3 6 7 8 9 10 11 13 14 15 16 17 18 20 21 22 24)
        for start from 0 by 25
        collect (cons row (with-output-to-string (out)
                            (loop for i from start repeat 25
                                  do (write-char (char *rio-prefixes* (floor i 95)) out)
                                     (write-char (code-char (+ 32 (mod i 95))) out)
                                     (write-char #\Space out))))))

(defun cursor-view-reference-tiles (space marked cleared nonce &optional pairs)
  ;; The only change from SPACE to MARKED is moving the cursor from
  ;; a space at (23,2) onto a printed A at (19,41). Learn both shapes,
  ;; check every ordinary tile, then find the first shape at home.
  (let* ((reference (make-hash-table :test #'equalp)) (seen (make-hash-table))
         (home (svref space 0))
         (blank-index (+ (* 22 80) 1)) (letter-index (+ (* 18 80) 40))
         (blank-cursor (svref space blank-index)) (letter-cursor (svref marked letter-index)))
    (dotimes (i 1920)
      (let* ((row (1+ (floor i 80))) (col (mod i 80))
             (joined (and pairs (cdr (assoc row *rio-neighbour-rows*))))
             (text (or joined (case row (4 (first *printable-ascii-rows*)) (5 (second *printable-ascii-rows*))
                                        (12 nonce) (t ""))))
             (char (cond ((= i letter-index) #\A) ((< col (length text)) (char text col)) (t #\Space)))
             (ordinary (if (= i blank-index) (svref marked i) (svref space i))))
        (unless (and (or (= i blank-index) (= i letter-index) (equalp (svref space i) (svref marked i)))
                     (equalp (svref cleared i) (if (zerop i) blank-cursor home))
                     (eql (gethash ordinary reference char) char)
                     (or joined (equalp (gethash char seen ordinary) ordinary)))
          (grid-readback-fail "cursor calibration disagrees at row ~D, column ~D" row (1+ col)))
        (setf (gethash ordinary reference) char)
        (unless joined (setf (gethash char seen) ordinary))
        (when (and joined (< col (length joined)) (= 1 (mod col 3)))
          (setf (gethash (cons (char joined (1- col)) char) pairs) ordinary))))
    (unless (and (= 95 (hash-table-count seen))
                 (or (not pairs) (= (* 95 (length *rio-prefixes*)) (hash-table-count pairs)))
                 (not (gethash blank-cursor reference)) (not (gethash letter-cursor reference))
                 (not (equalp blank-cursor letter-cursor)))
      (grid-readback-fail "ambiguous cursor or plain text reference"))
    (setf (gethash blank-cursor reference) :cursor (gethash letter-cursor reference) :cursor-a)
    reference))

(defun cursor-tile-character (value)
  (case value
    (:cursor #\Space)
    (:cursor-a #\A)
    (t (and (consp value) (eq :cursor (car value)) (cdr value)))))

(defun cursor-view-position (tiles reference &optional pairs)
  ;; Only claim a coordinate when every other cell has been identified.
  (let ((found nil) (prefix #\Space))
    (dotimes (i 1920)
      (let* ((tile (svref tiles i)) (char (gethash tile reference)))
        (when (zerop (mod i 80)) (setf prefix #\Space))
        (cond
          ((null char) (grid-readback-fail "unknown tile in cursor image"))
          ((cursor-tile-character char)
           (when found (grid-readback-fail "more than one cursor in image"))
           (setf found (list (1+ (floor i 80)) (1+ (mod i 80)))))
          (t (when (and pairs (not (equalp tile (gethash (cons prefix char) pairs))))
               (grid-readback-fail "unexpected adjacent glyphs in screen image"))))
        (when pairs (setf prefix (if (and (characterp char) (find char *rio-prefixes*)) char #\Space)))))
    (or found (grid-readback-fail "cursor not visible in image"))))

(defun cursor-view-read (view read &optional decode)
  ;; Fence a second reader between captures. Do not use the expected
  ;; position, the reported position or the tab stops to decode the image.
  (let ((tiles nil))
    (multiple-value-bind (position problem)
        (call-with-native-readback
         (lambda ()
           (let ((before (cursor-view-image view :before)))
             (funcall read)
             (let ((after (cursor-view-image view :after)))
               (unless (pixel-images-equal-p before after)
                 (grid-readback-fail "cursor images disagree across the grid check"))
               (setf tiles (cursor-tiles after (cursor-view-size view)))
               (when decode (setf tiles (funcall decode tiles (cursor-view-reference view))))
               (cursor-view-position tiles (cursor-view-reference view) (cursor-view-neighbours view))))))
      (session-observe-io (cursor-view-session view) :control :data
                          (list :cursor-grid :read :position position :reason problem) nil)
      (values position problem tiles))))

(defun tab-selection-view (session adapter)
  (and *cursor-view* (member adapter '(:alacritty :rio :foot :urxvt :kitty))
       (eq session (cursor-view-session *cursor-view*))
       (eq adapter (cursor-view-tab-adapter *cursor-view*))
       *cursor-view*))

(defun align-tab-selection (raw tiles reference &key adapter position)
  ;; Each HT consumes at least one blank. It may cover more blanks
  ;; before the next printed character. Only trailing blanks may be
  ;; omitted without an HT. Copy all ink from the selection itself.
  (let ((lines (if (eq adapter :kitty)
                   (multiple-value-bind (rows cursor) (kitty-screen-rows raw)
                     (unless (and cursor (equal position cursor))
                       (grid-readback-fail "Kitty cursor and image disagree during tab copy"))
                     (coerce rows 'list))
                   (readback-split raw #\Newline)))
        (rows (make-array 24)))
    ;; Foot's pipe-visible omits blank rows at the end. A missing
    ;; row must still match 80 blank cells in both pictures. Never
    ;; infer breaks inside a row that may contain tabs.
    (when (eq adapter :foot)
      (when (and (plusp (length raw)) (char= #\Newline (char raw (1- (length raw)))))
        (grid-readback-fail "unexpected line terminator in trimmed screen copy"))
      (when (< (length lines) 24)
        (setf lines (append lines (make-list (- 24 (length lines)) :initial-element "")))))
    (unless (= 24 (length lines)) (grid-readback-fail "expected 24 physical selection rows"))
    (loop for line in lines for row from 0 do
      (let ((cells (make-array 80 :initial-element " ")) (index 0) (tab nil))
        (dotimes (col 80)
          (let* ((tile (gethash (svref tiles (+ (* row 80) col)) reference))
                 (visible (or (cursor-tile-character tile) tile))
                 (copied (when (< index (length line)) (char line index))))
            (cond ((and (eql visible #\Space) (eql copied #\Tab))
                   (setf tab t) (incf index))
                  ((and copied (eql copied visible))
                   (unless (eql copied #\Space)
                     (setf (svref cells col) (string copied) tab nil))
                   (incf index))
                  ((and (eql visible #\Space) (or tab (not copied))))
                  (t (grid-readback-fail "selection and image disagree at row ~D, column ~D"
                                         (1+ row) (1+ col))))))
        (unless (= index (length line))
          (grid-readback-fail "selection exceeds physical row ~D" (1+ row)))
        (setf (svref rows row) cells)))
    (make-grid :rows rows)))

(defun read-tab-selection (view capture)
  (unless (cursor-view-reference view)
    (grid-readback-fail "no calibrated tab positions: ~A" (cursor-view-problem view)))
  (let ((raw nil))
    (multiple-value-bind (position problem tiles)
        (cursor-view-read view (lambda () (setf raw (funcall capture))))
      (when problem (grid-readback-fail "~A" problem))
      (let ((grid (align-tab-selection raw tiles (cursor-view-reference view)
                                       :adapter (cursor-view-tab-adapter view) :position position)))
        (setf (grid-cursor grid) position)
        grid))))

(defun read-tab-print (view)
  ;; The printer terminates every row, including the last one. Keep
  ;; the unmodified nonce-framed bytes in the usual printer receipt.
  (call-with-native-readback
   (lambda ()
     (read-tab-selection
      view (lambda ()
             (multiple-value-bind (bytes problem) (session-print-screen (cursor-view-session view))
               (when problem (grid-readback-fail "~A" problem))
               (unless (and (plusp (length bytes)) (= 10 (aref bytes (1- (length bytes)))))
                 (grid-readback-fail "unterminated screen print"))
               (map 'string #'code-char (subseq bytes 0 (1- (length bytes))))))))
   "screen print failed: "))

(defun ascii-screen-view (session)
  (and *cursor-view* (cursor-view-ascii-grid *cursor-view*)
       (eq session (cursor-view-session *cursor-view*))
       (not (session-cleaning-p session)) *cursor-view*))

(defun cursor-letter-reference (table space samples)
  ;; In each additional image the cursor moved from a blank at
  ;; (23,2) to a single known character in the original ASCII chart.
  (loop for (char target image) in samples
        for tile = (svref image target) do
          (unless (and (eql char (gethash (svref space target) table))
                       (not (gethash tile table))
                       (loop for i below 1920 always
                         (cond ((= i target) t)
                               ((= i (+ (* 22 80) 1)) (eql #\Space (gethash (svref image i) table)))
                               (t (equalp (svref image i) (svref space i))))))
            (grid-readback-fail "ambiguous cursor on a printed character"))
          (setf (gethash tile table) (cons :cursor char)))
  table)

(defun cursor-screen-reading (view)
  (let ((reference (cursor-view-reference view)))
    (unless reference
      (return-from cursor-screen-reading (values nil (or (cursor-view-problem view) "cursor calibration is missing"))))
    (multiple-value-bind (position problem tiles) (cursor-view-read view #'values)
      (when problem (return-from cursor-screen-reading (values nil problem)))
      ;; Two stable, independently fenced pictures agree, and every
      ;; cell has an exact match. Do not assume that the cursor is
      ;; parked on a blank or that the intended text appeared.
      (let ((rows (make-array 24)))
        (dotimes (row 24)
          (let ((cells (make-array 80)))
            (dotimes (col 80)
              (let ((value (gethash (svref tiles (+ (* row 80) col)) reference)))
                (setf (svref cells col) (string (or (cursor-tile-character value) value)))))
            (setf (svref rows row) cells)))
        (make-grid :rows rows :cursor position)))))

(defun calibrate-cursor-view (view)
  (let ((session (cursor-view-session view)) (nonce (print-nonce)) (space nil) (marked nil) (samples nil)
        (pairs (cursor-view-neighbours view)))
    (flet ((tiles (phase) (cursor-tiles (cursor-view-image view phase) (cursor-view-size view))))
      (multiple-value-bind (reference reason)
          (call-with-native-readback
           (lambda ()
             (when (cursor-view-firmware-p view)
               (setf (cursor-view-patterns view) (vt100-cursor-patterns *glyph-environment*)))
             (unwind-protect
                  (progn
                    (session-send session '(:csi "2" #\J)
                                  '(:csi "4;1" #\H) (list :text (first *printable-ascii-rows*))
                                  '(:csi "5;1" #\H) (list :text (second *printable-ascii-rows*)))
                    (when pairs
                      (loop for (row . text) in *rio-neighbour-rows* do
                        (session-send session (list :csi (format nil "~D;1" row) #\H) (list :text text))))
                    (session-send session '(:csi "12;1" #\H) (list :text nonce)
                                  '(:csi "19;41" #\H) '(:text "A") '(:csi "23;2" #\H))
                    (setf space (tiles :space))
                    (session-send session '(:csi "19;41" #\H))
                    (setf marked (tiles :letter))
                    (when (cursor-view-letters view)
                      (loop for c across (cursor-view-letters view)
                            unless (find c " A") do
                        (multiple-value-bind (line col) (floor (- (char-code c) 33) 47)
                          (let ((row (+ 4 line)))
                            (session-send session (list :csi (format nil "~D;~D" row (1+ col)) #\H))
                            (push (list c (+ (* 80 (1- row)) col) (tiles :ink)) samples)
                            (session-observe-io session :control :data
                                                (list :cursor-grid :sample :row row :column (1+ col)
                                                      :character (string c)) nil))))))
               (session-send session '(:csi "2" #\J) '(:csi "1;1" #\H)))
             (cursor-letter-reference
              (cursor-view-reference-tiles space marked (tiles :cleared) nonce pairs) space samples)))
        (setf (cursor-view-reference view) reference (cursor-view-problem view) reason)
        (session-observe-io session :control :data
                            (list :cursor-grid :calibration :challenge nonce
                                  :status (if reference :calibrated :uncalibrated) :reason reason) nil)))))
