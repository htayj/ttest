(in-package #:ttest)

(declaim (ftype function native-sgr-case-p native-sgr-observer-p native-sgr-refusal
                native-sgr-dump calibrate-native-sgr native-sgr-supported-attributes calibrate-text-grid
                show-observation-arguments-p vt100-grid-frame vt100-style-grid tab-selection-view read-tab-selection
                xterm-print-encoding parse-xterm-graphics-print calibrate-xterm-view xterm-verified-print
                printer-screen-letters ascii-screen-view cursor-screen-reading hint-link-reading
                chart-style-grid kitty-erase-grid))

(defvar *xterm-print-view* nil)
(defvar *native-sgr-probe* nil)
(defvar *reverse-erase-rows* nil)
(defvar *kitty-erase-read* nil)
(defvar *style-chart-view* nil)
(defvar *style-chart-clauses* nil)
(defvar *selected-link-observer* nil)
(defvar *selected-link-stimulus* nil)
(defvar *selected-link-session* nil)
(defvar *selected-link-grid* nil)
(defvar *link-hint-view* nil)
(defvar *selected-text-observer* nil)
(defvar *selected-text-session* nil)
(defvar *native-absolute-cursor* nil)
(defvar *text-calibration-error* nil)
(defstruct tmux-text-proof case-id cell-size reference evidence)
(defvar *tmux-text-proof* nil)
(defstruct vt100-grid-proof case-id templates evidence)
(defvar *vt100-grid-proof* nil)
(defparameter *printable-ascii-rows*
  (loop for start in '(33 80)
        collect (coerce (loop for i from start below (+ start 47) collect (code-char i)) 'string)))

(defparameter *link-cases*
  '("osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor" "osc8-hyperlinks/cells/close-already-closed"
    "osc8-hyperlinks/cells/direct-switch-changes-target" "osc8-hyperlinks/cells/overwrite-clears-link"))

(defun link-readback-standard-p (standard)
  (equal "osc8-hyperlinks" standard))

(defun link-observer-argv-p (argv)
  (let ((id (second (member "--case" argv :test #'equal))))
    (and id (link-readback-standard-p (second (member "--standard" argv :test #'equal)))
         (member (subseq id 0 (position #\# id))
                 (cons "osc8-hyperlinks/parser/st-keeps-control-text-invisible" *link-cases*) :test #'equal))))

(defparameter *link-scopes*
  '(("xterm" :xterm 4 nil) ("xterm-102" :xterm 1 2) ("xterm-220" :xterm 2 2)
    ("xterm-220-udk" :xterm 2 2) ("xterm-220-8bit" :xterm 2 2) ("xterm-220-nrcs" :xterm 2 2)
    ("xterm-320" :xterm 3 3)
    ("xterm-420" :xterm 4 4) ("xterm-520" :xterm 5 5) ("xterm-525" :xterm 5 5)
    ("st" :st 1 nil) ("urxvt" :urxvt 1 nil) ("common-term" :common-term 1 nil)
    ("kitty" :kitty 2 nil) ("wezterm" :wezterm 5 nil) ("wezterm-kitty-keyboard" :wezterm 5 nil)
    ("tmux-in-xterm" :tmux 1 nil) ("ghostty" :ghostty 2 nil) ("contour" :contour 5 nil)
    ("rio" :rio 2 nil) ("foot" :foot 2 nil)))

(defparameter *foot-text-pin*
  '(:foot "/nix/store/6zh8ihkd4986785dlhgvi1rpq3402c9d-foot-1.28.0"))

(defparameter *wezterm-store*
  "/nix/store/z6k7fs0dql3lzyspn532z59fz6fxxr17-wezterm-0-unstable-2026-11-08")

(defparameter *link-pins*
  `((:xterm "/nix/store/rcy63xy511sbymajzxkgsp0xdriq10nf-xterm-412" "xterm 412, misc.c:do_osc has no OSC 8 selector")
    (:st "/nix/store/swvqp9s1ck4id5zcmnn28cpzwal37pci-st-0.9.3" "st 0.9.3, st.c:strhandle has no OSC 8 selector")
    (:urxvt "/nix/store/bv6cvs80svpwcl02mj6431cz3vrjswwi-rxvt-unicode-9.31" "rxvt-unicode 9.31, src/command.C:process_xterm_seq and src/rxvt.h have no OSC 8 selector")
    (:tmux ,*tmux-pane-store*)
    (:kitty "/nix/store/50lqvkgn9j7akpdd7rcjxnhsg40qmp5x-kitty-0.50.0")
    (:wezterm ,*wezterm-store*)))

;; Plain text selections only establish the positions of visible cells.
;; Ghostty also offers a formatted copy with a separate calibration below.
(defparameter *selection-text-pins*
  '(("alacritty" :alacritty "/nix/store/n0lsxfjkd2csn6pk3rlavfp31n65i74b-alacritty-0.17.0")
    ("contour" :contour "/nix/store/pbphr7dx16c7pslbvbdvwf2anblmaw68-contour-0.8.0.9335")
    ("ghostty" :ghostty "/nix/store/jp06ad1735p1fmf19298a93kw05qhh7s-ghostty-1.4.0")
    ("rio" :rio "/nix/store/hhm8l20b7l7vymikw5xjk4xnvnb6ywpn-rio-0.5.28")))

(defun selection-text-adapter-p (adapter)
  (not (null (find adapter *selection-text-pins* :key #'second))))

(defparameter *vt100-flat-store*
  "/nix/store/1x9g4gm9kd2ki3sx7msvz00h9n9xnlwy-terminal-simulator-flat-0-unstable-2024-03-03")

(defun common-term-observer-pin (semantic-config)
  (let ((term (getf (getf semantic-config :render-policy) :terminal-package)))
    (and (equal "common-term" (getf term :program)) (stringp (getf term :store))
         (list :common-term (getf term :store)))))

(defun tmux-copy-policy-p (probe environment semantic-config)
  (let ((flags (getf semantic-config :terminal-flags)))
    (and (pane-calibration probe)
         (eq :m3-static (getf environment :render-profile))
         (eq :tmux (getf flags :route))
         (eq :tmux-in-xterm (getf flags :subject))
         (eq :xterm-102 (getf flags :host))
         (eq :tmux-capture-pane (getf flags :grid-observer)))))

(defun ghostty-copy-policy-p (flags)
  (and (eq :steady (getf flags :cursor)) (getf flags :checksum-report)
       (not (getf flags :default-config-files)) (not (getf flags :single-instance))))

(defun contour-copy-policy-p (flags)
  (and (eq :xcb (getf flags :platform)) (getf flags :gui-config-locked)
       (eql 0 (getf flags :history)) (eq :steady (getf flags :cursor))
       (not (getf flags :transitions))))

(defun selected-link-observer (subject standard behaviour cap probe environment semantic-config)
  (let* ((scope (assoc subject *link-scopes* :test #'equal))
         (pin (case (second scope)
                (:common-term (common-term-observer-pin semantic-config))
                (:foot (let ((flags (getf semantic-config :terminal-flags)))
                         (when (and (eq :m3-static (getf environment :render-profile))
                                    (eq :f8-osc8-only (getf flags :copy-hyperlink))
                                    (getf flags :standalone) (not (getf flags :cursor-blink))
                                    (equal '(0 0) (getf flags :pad)))
                           *foot-text-pin*)))
                (:rio (let ((flags (getf semantic-config :terminal-flags)))
                        (when (and (eq :m3-static (getf environment :render-profile))
                                   (eq :f8-hints (getf flags :copy-hyperlink))
                                   (eq :vulkan (getf flags :backend)) (getf flags :confined-state)
                                   (eql 0 (getf flags :history)) (eq :steady (getf flags :cursor)))
                          (rest (assoc subject *selection-text-pins* :test #'equal)))))
                (:contour (let ((flags (getf semantic-config :terminal-flags)))
                            (when (and (eq :m3-static (getf environment :render-profile))
                                       (eq :f8 (getf flags :copy-hyperlink)) (contour-copy-policy-p flags))
                              (rest (assoc subject *selection-text-pins* :test #'equal)))))
                (:ghostty (when (and (eq :m3-static (getf environment :render-profile))
                                     (ghostty-copy-policy-p (getf semantic-config :terminal-flags)))
                            (rest (assoc subject *selection-text-pins* :test #'equal))))
                (t (assoc (second scope) *link-pins*)))))
    (and scope pin (equal standard "osc8-hyperlinks")
         (or (member behaviour *link-cases* :test #'equal)
             (and (member (first pin) '(:kitty :wezterm :common-term :tmux))
                  (equal behaviour "osc8-hyperlinks/parser/st-keeps-control-text-invisible")))
         (or (not (eq :tmux (first pin))) (tmux-copy-policy-p probe environment semantic-config))
         ;; A cap restricts the probe. An uncapped run still has to report
         ;; exactly the configured level and use the pinned implementation.
         (or (null cap) (eql cap (fourth scope))) (eql (getf probe :level) (third scope))
         (equal '(24 80) (getf probe :geometry))
         (eq (first pin) (getf environment :terminal))
         (equal (second pin) (getf environment :package-store)) pin)))

(defun selected-link-stimulus (case session)
  (loop for (send check) on (case-steps case)
        when (and (eq :send (first send)) (eq :expect-link (first check))
                  (some (lambda (form) (and (eq :osc (first form)) (uiop:string-prefix-p "8;" (second form)))) (rest send)))
          return (join-octets (loop for form in (rest send) collect (encode (session-encoding session) form)))))

(defun authored-link-delivered-p (session)
  (let ((last-write (find :tx (session-ordered-io session) :from-end t :key (lambda (entry) (getf entry :direction)))))
    (and *selected-link-stimulus* last-write (not (getf last-write :cleanup)) (not (session-cleaning-p session))
         (equalp *selected-link-stimulus* (getf last-write :octets))
         (nth-value 1 (session-query session '())))))

(defun native-link-observer-p ()
  (member (first *selected-link-observer*) '(:kitty :wezterm :common-term :tmux :ghostty :contour :rio :foot)))

(defparameter *native-text-graphics* "┘┐┌└┼─├┤┴┬│£")
(defparameter *native-text-plain-control* "jklmnqtuvwx}")
;; The st and rxvt grids can contain arrows in place of A, B and C.
;; Challenge these separately too. Never infer a character from its input.
(defparameter *print-text-graphics* (concatenate 'string *native-text-graphics* "↑↓→"))
(defparameter *print-text-plain-control* (concatenate 'string *native-text-plain-control* "ABC"))
(defparameter *tmux-text-plain-control* (concatenate 'string *native-text-plain-control* "ABCDEFGHIJKLMNOPQRSTUVWXYZ"))
(defparameter *tmux-text-joins*
  ;; With Xft a stroke in the next column can affect the last pixels
  ;; of this cell. Include literal joined and isolated forms.
  (format nil "~{~C─~C~^ ~}" (loop for c across *native-text-graphics* append (list c c))))

(defun native-text-character-p (c extra)
  (or (<= 32 (char-code c) 126) (find c extra)))

(defun tmux-text-frame (session proof)
  (let* ((size (tmux-text-proof-cell-size proof))
         (name (format nil "tmux-text-~D" (1+ (length (tmux-text-proof-evidence proof))))))
    (unless (and (session-controller session) (positive-integer-list-p size 2))
      (grid-readback-fail "tmux character set check needs a measured X11 grid"))
    (multiple-value-bind (items note)
        (take-snapshot session (tmux-text-proof-case-id proof) :name name :settle :stable)
      (let* ((item (first items)) (capture (getf item :capture))
             (width (* 80 (first size))) (height (* 24 (second size))))
        (unless (and (null note) (e2e-safe-relative-path-p (getf item :path))
                     (eq :stable (getf capture :settle))
                     (equal (list 0 0 width height) (getf capture :crop))
                     (eql (session-geometry-epoch session) (getf capture :geometry-epoch)))
          (grid-readback-fail "tmux character set check has no stable screen capture"))
        (let ((frame (glyph-read-frame (evidence-absolute-path (capture-run-file (session-capture session))
                                                              (getf item :path))
                                       (getf item :pixels-sha256) name)))
          (unless (and (= width (pixel-image-width frame)) (= height (pixel-image-height frame)))
            (grid-readback-fail "tmux character set capture changed size"))
          (push item (tmux-text-proof-evidence proof))
          frame)))))

(defun tmux-text-reference (image size)
  ;; A literal UTF-8 challenge and its plain ASCII controls are independent
  ;; of SCS, SO and SI. Each appearance must identify just one character.
  (let ((samples nil))
    (loop for text in (list *native-text-graphics* *tmux-text-plain-control* *tmux-text-joins* " ")
          for row from 2 do
            (loop for c across text for col from 1
                  for cell = (cell-window-pixels image (list :cells row col row col) size)
                  for match = (rassoc cell samples :test #'pixel-images-equal-p)
                  do (cond ((not match) (push (cons c cell) samples))
                           ((char/= c (car match))
                            (grid-readback-fail "ambiguous tmux character set reference")))))
    samples))

(defun tmux-graphics-character (proof image c row col)
  ;; capture-pane -e brackets GRID_ATTR_CHARSET cells with SO and SI.
  ;; Check the pinned tty-acs.c interpretation against the actual host
  ;; display, including uppercase letters that bypass the translation.
  (let* ((index (position c *native-text-plain-control*))
         (candidate (cond (index (char *native-text-graphics* index))
                          ((char<= #\A c #\Z) c)))
         (actual (cell-window-pixels image (list :cells row col row col) (tmux-text-proof-cell-size proof)))
         (match (rassoc actual (tmux-text-proof-reference proof) :test #'pixel-images-equal-p)))
    (unless (and candidate (eql candidate (car match)))
      (grid-readback-fail "tmux alternate cell has no matching literal reference"))
    candidate))

(defun parse-native-link-dump (text observer &key extra alternate-reader)
  (let ((rows (make-array 24)) (links (make-array '(24 80) :initial-element nil))
        (tmux-graphics (and alternate-reader (equal extra *native-text-graphics*) (eq observer :tmux))) (alternate nil)
        (row 0) (col 0) (i 0) (link nil) (n (length text)) (wezterm (eq observer :wezterm)))
    (dotimes (r 24) (setf (svref rows r) (make-array 80 :initial-element " ")))
    (unless (and (<= 24 n 65536) (char= #\Newline (char text (1- n))))
      (grid-readback-fail "incomplete native screen dump"))
    (when wezterm (decf n))
    (labels ((at (offset c) (and (< (+ i offset) n) (char= c (char text (+ i offset)))))
             (break-line () (incf row) (setf col 0)))
      (loop while (< i n) for c = (char text i) do
        (cond ((and (char= c #\Escape) (at 1 #\[))
               (let ((m (position #\m text :start (+ i 2))))
                 (unless (and m (every (lambda (x) (or (digit-char-p x) (find x ";:"))) (subseq text (+ i 2) m)))
                   (grid-readback-fail "unexpected CSI in native screen dump"))
                 (setf i (1+ m))))
              ((and (char= c #\Escape) (at 1 #\]) (at 2 #\8) (at 3 #\;))
               (let* ((start (+ i 4)) (stop (position-if (lambda (x) (not (<= 32 (char-code x) 126))) text :start start))
                      (sep (and stop (position #\; text :start start :end stop))))
                 (unless (and sep stop (< row 24)
                              (or (= 7 (char-code (char text stop)))
                                  (and (char= #\Escape (char text stop)) (< (1+ stop) n) (char= #\\ (char text (1+ stop))))))
                   (grid-readback-fail "malformed OSC 8 in native screen dump"))
                 (setf link (unless (= stop (1+ sep)) (subseq text (1+ sep) stop))
                       i (+ stop (if (char= #\Escape (char text stop)) 2 1)))))
              ((and wezterm (char= c #\Return) (at 1 #\Newline)) (break-line) (incf i 2))
              ((and (not wezterm) (char= c #\Newline)) (break-line) (incf i))
              ((and tmux-graphics (< row 24) (not alternate) (= 14 (char-code c)))
               (setf alternate t) (incf i))
              ((and tmux-graphics (< row 24) alternate (= 15 (char-code c)))
               (setf alternate nil) (incf i))
              ((and (< row 24) (< col 80) (native-text-character-p c extra))
               (setf (svref (svref rows row) col)
                     (string (if alternate (funcall alternate-reader c (1+ row) (1+ col)) c))
                     (aref links row col) link)
               (incf col) (incf i))
              (t (grid-readback-fail "unexpected byte or position in native screen dump")))))
    (unless (and (= row 24) (null link) (not alternate))
      (grid-readback-fail "wrong row count or unterminated link or shift in native screen dump"))
    (values (make-grid :rows rows) links)))

(defun owned-link-socket (value)
  (let* ((runtime (uiop:getenv "XDG_RUNTIME_DIR"))
         (path (and runtime value (ignore-errors (truename value))))
         (root (and runtime (ignore-errors (truename (uiop:ensure-directory-pathname runtime))))))
    (unless (and path root (uiop:subpathp path root)
                 (= (sb-posix:getuid) (sb-posix:stat-uid (sb-posix:stat (namestring root))))
                 (zerop (logand #o077 (sb-posix:stat-mode (sb-posix:stat (namestring root)))))
                 (sb-posix:s-issock (sb-posix:stat-mode (sb-posix:stat value))))
      (grid-readback-fail "no private native readback socket for this instance"))
    value))

(defgeneric native-link-dump (session observer))

(defun read-link-dump-file (path &key blank-allowed)
  (with-open-file (in path :external-format :latin-1 :if-does-not-exist nil)
    (unless (and in (<= (if blank-allowed 0 1) (file-length in) 65536))
      (grid-readback-fail "missing or oversized native screen dump"))
    (let ((text (make-string (file-length in))))
      (unless (= (length text) (read-sequence text in)) (grid-readback-fail "short native dump"))
      text)))

(defun foot-visible-text (session)
  (let* ((runtime (uiop:getenv "XDG_RUNTIME_DIR"))
         (root (and runtime (uiop:ensure-directory-pathname runtime)))
         (controller (session-controller session)))
    (unless (and controller root (uiop:absolute-pathname-p root)
                 (equal "1" (uiop:getenv "TTEST_E2E_WAYLAND_HARNESS"))
                 (equal "headless" (uiop:getenv "WLR_BACKENDS"))
                 (equal "1" (uiop:getenv "WLR_LIBINPUT_NO_DEVICES"))
                 (= (sb-posix:getuid) (sb-posix:stat-uid (sb-posix:stat runtime)))
                 (= #o700 (logand #o777 (sb-posix:stat-mode (sb-posix:stat runtime)))))
      (grid-readback-fail "Foot text capture requires an owned headless instance"))
    (let ((pending (merge-pathnames "text.pending" root))
          (ready (merge-pathnames "text.ready" root))
          (part (merge-pathnames "text.part" root)))
      ;; Leave the request outstanding after a timeout. A delayed copy
      ;; must never be accepted as a response to a later read.
      (when (or (probe-file ready) (probe-file pending) (probe-file part))
        (grid-readback-fail "Previous Foot text request is incomplete"))
      (with-open-file (stream pending :direction :output :if-exists :error)
        (write-line "pipe-visible" stream))
      (let* ((action '(:kind :press :key :f35 :mods (:control :shift) :event :tap))
             (ack (control-request controller :inject (list :action action)))
             (deadline (deadline-after 4)))
        (session-observe-io session :control :data (list :text-copy action :ack ack) nil)
        (unless (and (eq :ok (getf ack :status)) (eq t (getf (getf ack :observed) :focus)))
          (grid-readback-fail "Foot could not invoke pipe-visible in the focused window"))
        (loop until (and (probe-file ready) (not (probe-file part)))
              do (unless (plusp (seconds-until deadline))
                   (grid-readback-fail "Timed out waiting for Foot pipe-visible"))
                 (sleep 0.005))
        (prog1 (read-link-dump-file ready :blank-allowed t)
          (delete-file ready)
          (delete-file pending))))))

(defun request-visible-text (session &key styles)
  ;; The first cursor fence belongs to calibration or native-text-reading.
  ;; Publish a request only after that fence. Common-Term needs a new
  ;; feed, so send a second query. The simulator samples two subsequent
  ;; video refreshes. Neither query overwrites any cell under test.
  (let* ((runtime (uiop:getenv "XDG_RUNTIME_DIR"))
         (root (and runtime (uiop:ensure-directory-pathname runtime))))
    (unless (and (session-controller session) root (uiop:absolute-pathname-p root)
                 (= (sb-posix:getuid) (sb-posix:stat-uid (sb-posix:stat runtime)))
                 (= #o700 (logand #o777 (sb-posix:stat-mode (sb-posix:stat runtime)))))
      (grid-readback-fail "screen capture needs a private instance"))
    (let ((request (merge-pathnames "text.request" root))
          (pending (merge-pathnames "text.request.part" root))
          (ready (merge-pathnames "text.screen" root))
          (part (merge-pathnames "text.screen.part" root))
          (nonce (print-nonce)))
      (when (some #'probe-file (list request pending ready part))
        (grid-readback-fail "stale screen request"))
      (with-open-file (out pending :direction :output :if-exists :error :external-format :latin-1)
        (write-string nonce out)
        (write-line (if styles " sgr" "") out))
      (rename-file pending request)
      (unless (session-cpr session) (grid-readback-fail "screen query unanswered"))
      (let ((deadline (deadline-after 2)))
        (loop until (probe-file ready)
              do (unless (plusp (seconds-until deadline))
                   (grid-readback-fail "screen request timed out"))
                 (sleep 0.005)))
      (when (or (probe-file request) (probe-file part))
        (grid-readback-fail "incomplete screen reply"))
      (multiple-value-prog1 (values (read-link-dump-file ready) nonce)
        (delete-file ready)))))

(defun x11-selected-text (session &optional extra adapter target)
  (let ((controller (session-controller session)))
    (unless (and (control-capability-p controller :mouse-pixel) (control-capability-p controller :key))
      (grid-readback-fail "screen selection requires calibrated keys and mouse"))
    (let* ((ack (control-request controller :screen-selection (when target (list :target target))))
           (observed (getf ack :observed))
           (bytes (getf observed :bytes)))
      (when (eq :error (getf ack :status))
        (control-fail "Screen selection failed: ~A" (getf ack :reason)))
      (unless (and (eq :ok (getf ack :status)) (getf observed :focus)
                   (getf observed :window) (getf observed :released)
                   (vectorp bytes)
                   (equal target (getf observed :target))
                   (<= (if (eq adapter :ghostty) 0 23) (length bytes)
                       (if target 4096 (+ (* 24 80 (if extra 3 1)) 23)))
                   (every (lambda (b)
                            (and (typep b 'octet)
                                 (or extra (eql b 10) (<= 32 b 126)
                                     (and (eql b 9) (tab-selection-view session adapter)))))
                          bytes)
                   (equal "clipboard" (getf observed :selection))
                   (getf (getf observed :delivery) :proved))
        (grid-readback-fail "incomplete or invalid screen selection"))
      ;; Keep the control receipt next to the bytes in the native read.
      (let ((receipt (copy-list observed)))
        (remf receipt :bytes)
        (values (map 'string #'code-char bytes) receipt)))))

(defmethod native-link-dump ((session session) observer)
  (when (and (eq :xterm (first observer)) (eq :text (third observer)))
    (when (or (print-route-refusal session) (not (equal *native-text-graphics* (fourth observer))))
      (grid-readback-fail "no independent character set screen print"))
    (multiple-value-bind (bytes problem) (session-print-screen session)
      (when problem (grid-readback-fail "~A" problem))
      (return-from native-link-dump (map 'string #'code-char bytes))))
  (when (and (member (first observer) '(:st :urxvt)) (member (third observer) '(:text :sgr))
             (or (eq :st (first observer)) (eq :text (third observer))))
    ;; st.c:tdumpline encodes each stored rune, and rxvt-unicode's
    ;; scr_printscreen writes the stored row with wctomb. Keep the
    ;; nonce-bracketed print receipt as well as the exact unwrapped bytes.
    (unless (and (typep session (ecase (first observer)
                                  (:st 'iofile-print-session) (:urxvt 'pipe-print-session)))
                 (or (and (eq :text (third observer)) (equal *print-text-graphics* (fourth observer)))
                     (and *style-chart-view* (eq :st (first observer)) (eq :sgr (third observer))))
                 (zerop (hash-table-count (session-printer-marks session)))
                 (not (print-case-sent-p session #'media-copy-control-p)))
      (grid-readback-fail "no independent character set screen print"))
    (multiple-value-bind (bytes problem) (session-print-screen session)
      (when problem (grid-readback-fail "~A" problem))
      (return-from native-link-dump (map 'string #'code-char bytes))))
  (when (eq :tmux (first observer))
    (let ((transport (session-transport session)))
      (unless (typep transport 'tmux-pane-mixin)
        (grid-readback-fail "tmux copy requires the calibrated pane transport"))
      (multiple-value-bind (raw info) (tmux-verified-capture transport)
        (unless (and (= 24 (getf info :rows)) (= 80 (getf info :cols)))
          (grid-readback-fail "tmux copy requires a 24 by 80 pane"))
        (return-from native-link-dump raw))))
  (when (and (selection-text-adapter-p (first observer))
             (or (eq :text (third observer))
                 (and *style-chart-view* (eq :rio (first observer)) (eq :sgr (third observer)))))
    (return-from native-link-dump
      (x11-selected-text session (or (fourth observer) (eq :acute (fifth observer))) (first observer))))
  (when (eq :ghostty (first observer))
    (return-from native-link-dump (x11-selected-text session nil :ghostty "text/html")))
  (when (eq :foot (first observer))
    (return-from native-link-dump (foot-visible-text session)))
  (when (or (and (member (first observer) '(:common-term :vt100)) (eq :text (third observer)))
            (and (eq (first observer) :vt100) (eq :sgr (third observer))))
    (return-from native-link-dump (request-visible-text session)))
  (when (and (member (first observer) '(:common-term :urxvt)) (eq :sgr (third observer)))
    (return-from native-link-dump (request-visible-text session :styles t)))
  (when (eq :common-term (first observer))
    (let ((root (uiop:getenv "XDG_RUNTIME_DIR")))
      (unless root (grid-readback-fail "missing runtime for common-term"))
      (return-from native-link-dump (read-link-dump-file (merge-pathnames "osc8-screen" (uiop:ensure-directory-pathname root))))))
  (let* ((kitty (eq :kitty (first observer))) (store (second observer))
         (id (uiop:getenv (if kitty "KITTY_WINDOW_ID" "WEZTERM_PANE")))
         (address (uiop:getenv (if kitty "KITTY_LISTEN_ON" "WEZTERM_UNIX_SOCKET")))
         (socket (owned-link-socket (if kitty (and address (uiop:string-prefix-p "unix:" address) (subseq address 5)) address))))
    (unless (and id (plusp (length id)) (every #'digit-char-p id))
      (grid-readback-fail "missing native window or pane identity"))
    (let ((argv (if kitty
                    (append (list (concatenate 'string store "/bin/kitten") "@" "--to" (concatenate 'string "unix:" socket)
                                  "get-text" "--match" (format nil "id:~A" id) "--extent" "screen")
                            (ecase (third observer)
                              (:text '("--add-cursor" "--add-wrap-markers"))
                              (:sgr '("--ansi" "--add-cursor" "--add-wrap-markers"))
                              ((nil) '("--ansi"))))
                    (append (list (concatenate 'string store "/bin/wezterm") "cli" "--no-auto-start")
                            (if (eq (third observer) :cursor)
                                '("list" "--format" "json")
                                (append (list "get-text" "--pane-id" id "--start-line" "0" "--end-line" "23")
                                        (unless (eq (third observer) :text) '("--escapes"))))))))
      (uiop:with-temporary-file (:pathname out)
        (let ((status (handler-case
                          (nth-value 2 (uiop:run-program (list* "timeout" "-k" "1" "4" argv) :output out
                                                         :if-output-exists :supersede :error-output nil :input nil
                                                         :ignore-error-status t))
                        (error () (grid-readback-fail "native dump program could not be run")))))
          (unless (eql 0 status) (grid-readback-fail "native dump exited with status ~A" status)))
        (read-link-dump-file out)))))

;; Ghostty 1.4's rectangular HTML copy trims trailing spaces. The marker in
;; column 80 forces the final row to be present. Read only literal ASCII and
;; the anchor syntax used by the authored cases. Never render or fetch HTML.
(defun parse-ghostty-link-dump (raw)
  (let ((start "<div style=\"font-family: monospace; white-space: pre;\">") (end "</div>")
        (anchor "<a href=\"") (close "</a>") (domain "https://example.invalid/")
        (rows (make-array 24)) (links (make-array '(24 80) :initial-element nil)))
    (unless (and (<= (+ (length start) 23 (length end)) (length raw) 4096)
                 (uiop:string-prefix-p start raw) (uiop:string-suffix-p raw end)
                 (= 23 (count #\Newline raw)))
      (grid-readback-fail "incomplete Ghostty link copy"))
    (dotimes (r 24) (setf (svref rows r) (make-array 80 :initial-element " ")))
    (let ((body (subseq raw (length start) (- (length raw) (length end)))) (row 0) (col 0) (i 0))
      (flet ((put (c uri)
               (cond ((char= c #\Newline) (incf row) (setf col 0))
                     ((and (< col 80) (<= 32 (char-code c) 126) (not (find c "<>&")))
                      (setf (svref (svref rows row) col) (string c) (aref links row col) uri)
                      (incf col))
                     (t (grid-readback-fail "unexpected cell in Ghostty link copy")))))
        (loop while (< i (length body)) for c = (char body i) do
          (if (char/= c #\<)
              (progn (put c nil) (incf i))
              (let* ((url (+ i (length anchor)))
                     (quote (and (uiop:string-prefix-p anchor (subseq body i))
                                 (search "\">" body :start2 url)))
                     (uri (and quote (subseq body url quote)))
                     (stop (and quote (search close body :start2 (+ quote 2)))))
                (unless (and stop (> stop (+ quote 2))
                             (uiop:string-prefix-p domain uri) (> (length uri) (length domain))
                             (every (lambda (x) (find x "0123456789abcdef")) (subseq uri (length domain))))
                  (grid-readback-fail "unexpected anchor in Ghostty link copy"))
                ;; The formatter can delay </a> until the next drawn cell.
                ;; Count intervening line breaks and padding for position,
                ;; without inferring a link on any blank or later letter.
                (loop with padding = nil for p from (+ quote 2) below stop
                      for ch = (char body p) for blank = (member ch '(#\Space #\Newline)) do
                        (when (if blank (= p (+ quote 2)) padding)
                          (grid-readback-fail "ambiguous link span in Ghostty copy"))
                        (when blank (setf padding t))
                        (put ch (unless blank uri)))
                (setf i (+ stop (length close))))))))
    (values (make-grid :rows rows) links)))

(defun draw-link-marker (session nonce uri &optional (row 24))
  (session-send session '(:esc "7") (list :csi (format nil "~D;64" row) #\H) (list :osc (concatenate 'string "8;;" uri))
                (list :text nonce) '(:osc "8;;") '(:text "!") '(:esc "8"))
  (unless (nth-value 1 (session-query session '())) (grid-readback-fail "native dump sentinel unanswered")))

(defun clear-link-marker (session &optional (row 24))
  (session-send session '(:esc "7") (list :csi (format nil "~D;64" row) #\H) '(:csi "0" #\K) '(:esc "8")))

(defun read-link-key (session key &optional row col)
  ;; A copied link consumes the key and changes the private clipboard.
  ;; Contour's declined binding must forward the exact F8 sequence.
  ;; Rio's hint keys, including mode entry, must never reach the child.
  ;; Foot sends the selected URI to both the clipboard and the raw PTY.
  (let ((controller (session-controller session))
        (foot (eq :foot (first *selected-link-observer*)))
        (identity (getf (session-probe-result session) :da1-control))
        (before (session-observation-count session)))
    (unless (and controller identity (control-capability-p controller :key)
                 (if row (and (copy-link-cell-p row col) (eq :f8 key)
                              (control-capability-p controller :mouse-pixel))
                     (or (member key '(:f8 :a :b :c :escape)) (and foot (eq :d key)))))
      (grid-readback-fail "hyperlink copy requires a known identity and calibrated input"))
    (let* ((ack (if row (control-request controller :copy-link (list :row row :col col))
                    (control-request controller :link-hint (list :name key))))
           (obs (getf ack :observed)) (delivery (getf obs :delivery)) (bytes (getf obs :bytes)))
      (when (eq :error (getf ack :status))
        (control-fail "Hyperlink copy failed: ~A" (getf ack :reason)))
      (unless (and (eq :ok (getf ack :status)) (getf obs :focus) (getf obs :released)
                   (getf (getf obs :window) :id)
                   (if foot (equal "gui" (getf obs :input-source))
                       (and (getf delivery :proved) (getf delivery :complete)
                            (eql (getf (getf obs :window) :id) (getf delivery :window))
                            (equal (control-enum-name key) (getf (getf obs :stimulus) :action-key))))
                   (equal "clipboard" (getf obs :selection)) (vectorp bytes)
                   (<= (length bytes) 256) (every (lambda (b) (typep b '(integer 33 126))) bytes))
        (grid-readback-fail "incomplete or invalid hyperlink copy"))
      (session-observe-io session :control :data (if row (list :copy-link row col :receipt obs)
                                                    (list :link-hint key :receipt obs)) nil)
      (let* ((copied (plusp (length bytes)))
             (uri (and copied (map 'string #'code-char bytes)))
             (expected (cond ((and foot copied) (join-octets (list bytes (control-raw identity))))
                             ((and row (not copied))
                              (join-octets (list (octet-vector-of 27 91 49 57 126) (control-raw identity))))
                             (t (control-raw identity)))))
        (unless (and (nth-value 1 (session-query session nil :sentinel :da1))
                     (equalp expected
                             (join-octets (nreverse
                                           (loop for (index . entry) in (session-io session) while (> index before)
                                                 when (eq (getf entry :direction) :rx) collect (getf entry :octets)))))
                     (or row (eq copied (not (member key '(:f8 :escape)))))
                     (or (not copied) (uiop:string-prefix-p "https://example.invalid/" uri)))
          (grid-readback-fail "hyperlink copy and fenced key reply disagree"))
        uri))))

(defun contour-link-copy (session row col)
  (read-link-key session :f8 row col))

(defun contour-link-reading (session row col)
  (let* ((nonce (print-nonce)) (uri (concatenate 'string "https://example.invalid/" nonce)))
    (handler-case
        (multiple-value-prog1
            (unwind-protect
                 (progn
                   (draw-link-marker session nonce uri)
                   (unless (and (equal uri (contour-link-copy session 24 64))
                                (null (contour-link-copy session 24 80)))
                     (grid-readback-fail "hyperlink copy missed the linked or unlinked control"))
                   (let ((actual (contour-link-copy session row col)))
                     (when (equal actual uri) (grid-readback-fail "hyperlink copy retained the control"))
                     (values actual t nil)))
              (clear-link-marker session))
          (unless (nth-value 1 (session-query session '())) (grid-readback-fail "hyperlink marker erase unanswered")))
      (grid-readback-error (condition) (values nil nil (grid-readback-error-message condition))))))

(defun native-link-reading (session require-link)
  (let* ((nonce (print-nonce)) (uri (concatenate 'string "https://example.invalid/" nonce))
         (marker (concatenate 'string nonce "!")))
    (handler-case
        (multiple-value-prog1
            (unwind-protect
                 (progn
                   (draw-link-marker session nonce uri)
                   (multiple-value-bind (raw request) (native-link-dump session *selected-link-observer*)
                     (multiple-value-bind (grid links)
                         (if (eq :ghostty (first *selected-link-observer*))
                             (parse-ghostty-link-dump raw)
                             (parse-native-link-dump raw (first *selected-link-observer*)))
                       (unless (and (equal marker (subseq (grid-row-text grid 24) (min 63 (length (grid-row-text grid 24)))))
                                    (or (not require-link)
                                        (and (loop for c from 63 below 79 always (equal uri (aref links 23 c)))
                                             (null (aref links 23 79)))))
                         (grid-readback-fail "native dump did not reproduce this read's control cells"))
                       (session-observe-io session :control :data
                                           (list* :native-screen (first *selected-link-observer*) :challenge nonce
                                                  :bytes (map 'octet-vector #'char-code raw)
                                                  (when request (list :request request))) nil)
                       (values grid links nil))))
              (clear-link-marker session))
          (unless (nth-value 1 (session-query session '())) (grid-readback-fail "native dump marker erase unanswered")))
      (grid-readback-error (condition) (values nil nil (grid-readback-error-message condition)))
      (file-error () (values nil nil "native dump file unavailable"))
      (sb-posix:syscall-error () (values nil nil "native dump instance disappeared")))))

(defun selected-link-transport-p (transport)
  (and *selected-link-session* (eq transport (session-transport *selected-link-session*))
       (not (session-cleaning-p *selected-link-session*))))

;; Screen text has a different contract from the OSC 8 marker. A margin
;; test can inspect the entire screen, including the bottom right corner.
;; Challenge the private reader before setup, then take non-mutating reads.
(defun native-text-profile-p (adapter profile)
  (case adapter
    (:vt100 (eq :m4-glyph profile))
    ((:alacritty :foot :ghostty :kitty :wezterm :st :urxvt :xterm) (member profile '(:m3-static :m4-glyph)))
    (t (eq :m3-static profile))))

(defun native-text-graphics (adapter case)
  ;; Cases offering a grid alternative must also distinguish a failed
  ;; return to ASCII (e.g. q still draws a horizontal line). Keep the
  ;; repertoire of other text tests and all OSC 8 link reads unchanged.
  (when (or (member adapter '(:common-term :alacritty :rio :foot :kitty :wezterm :tmux :st :urxvt :ghostty :contour :xterm))
            (and (eq adapter :vt100) (demo-case-p case) (not (glyph-case-group (case-steps case)))))
    (let ((steps (case-steps case)))
      (and (or (glyph-case-group steps)
               (loop for step in steps thereis
                 (and (eq :expect-grid (first step))
                      (loop for clause in (rest step)
                            for text = (case (first clause) (:row (third clause)) (:cell (fourth clause)))
                            thereis (and (stringp text) (find-if (lambda (c) (find c *native-text-graphics*)) text))))))
           (if (member adapter '(:st :urxvt)) *print-text-graphics* *native-text-graphics*)))))

(defun text-graphics-control-p (form)
  ;; Only ordinary single-width text and these character set exercises
  ;; are safe here. In particular st's print loses combining characters.
  ;; Keep the general screen print reader's ASCII restriction intact.
  (case (first form)
    (:c0 (every (lambda (code) (member code '(:si :so))) (rest form)))
    (:esc (member (second form) '("(0" ")0" "*0" "+0" "(A" "(B" ")B" "*B" "+B"
                                  "N" "O" "n" "o" "7" "8") :test #'equal))
    (:csi (or (equal form '(:csi "!" #\p)) (equal form '(:csi "2" #\J))
              (and (eql (third form) #\H) (stringp (second form))
                   (every (lambda (c) (find c "0123456789;")) (second form)))))))

(defun native-text-clause-p (clause extra)
  (flet ((readable (text)
           (and (stringp text) (every (lambda (c) (native-text-character-p c extra)) text))))
    (case (first clause)
      (:cursor t)
      (:row (and (= 3 (length clause)) (readable (third clause))))
      (:cell (and (= 4 (length clause)) (readable (fourth clause)) (= 1 (length (fourth clause))))))))

(defun selective-erase-text (clauses)
  ;; Selective erase checks both the text (including cells expected to
  ;; go blank) and stored protection. A plain copy can disprove the
  ;; former. Never offer the copy as an attribute reader.
  (loop with protected and plain
        for clause in clauses
        for cell = (cond ((and (eq (first clause) :cell)
                               (equal (nthcdr 4 clause) '(:attrs (:protected))))
                          (setf protected t)
                          (subseq clause 0 4))
                         (t (setf plain t) clause))
        unless (and (member (first cell) '(:row :cell)) (native-text-clause-p cell nil))
          do (return nil)
        collect cell into text
        finally (return (and protected plain text))))

(defun native-text-vt52-form-p (form)
  ;; Cursor demos write single ASCII markers between VT52 motions.
  (let ((value (second form)))
    (and (stringp value) (print-readable-text-p value)
         (case (first form)
           (:esc (or (member value '("A" "B" "C" "D" "H" "I" "J" "K") :test #'equal)
                     (and (= 3 (length value)) (char= #\Y (char value 0)))))
           (:text (= 1 (length value)))))))

(defun native-text-decanm-reset-p (form)
  ;; Reject a switch to VT52 hidden in a list of mode resets. Only
  ;; the explicit transition below has a verified return to ANSI.
  (and (eq :csi (first form)) (eql #\l (third form))
       (stringp (second form)) (uiop:string-prefix-p "?" (second form))
       (let ((modes (subseq (second form) 1)))
         (or (not (every (lambda (c) (find c "0123456789;")) modes))
             (member 2 (parse-params modes))))))

(defun native-text-vt52-restore-p (entry steps)
  ;; Calibrate before the edge's Enter. These tests leave VT52 mode
  ;; themselves and restore the probed conformance level before reading.
  ;; A live CPR is still required at the instant of the screen copy.
  (and (or (not (resolved-context entry))
           (and (equal (context-key (resolved-context entry))
                       '((:mode :decanm :reset) (:csi "?2" #\l) (:esc #\<)))
                (equal (second (first steps)) '(:esc "<"))
                (decscl-form-p (third (first steps)))))
       (let ((ansi (not (resolved-context entry))) (entered nil) (restored nil))
         (labels ((plain (form)
                    ;; Repetition may contain no control that changes modes.
                    (case (first form)
                      (:text t)
                      (:c0 (every (lambda (c) (member c '(:cr :lf))) (rest form)))
                      (:repeat (every #'plain (cddr form)))))
                  (sent (form)
                    (cond ((equal form '(:esc "<")) (setf restored nil ansi t))
                          ((not ansi) (native-text-vt52-form-p form))
                          ((equal form '(:csi "?2" #\l)) (setf ansi nil restored nil entered t))
                          ((decscl-form-p form) (setf restored t))
                          ((eq :csi (first form))
                           (or (equal form '(:csi "0" #\K))
                               (equal form '(:csi "" #\C))
                               (and (member (third form) '(#\H #\J))
                                    (text-graphics-control-p form))))
                          (t (plain form)))))
           (loop for step in steps always
             (case (first step)
               (:send (every #'sent (rest step)))
               (:expect-cursor ansi)
               (:expect-grid (and entered restored))
               (:snapshot t)))))))

(defun native-absolute-cursor-reader (adapter steps)
  ;; Only pay for pane metadata when a cursor assertion follows DECOM.
  ;; Do not infer an absolute position by adding margins to the CPR.
  (when (member adapter '(:kitty :wezterm))
    (loop with origin = nil
          for step in steps
          when (and (eq :send (first step)) (member '(:csi "?6" #\h) (rest step) :test #'equal))
            do (setf origin t)
          when (and origin (eq :expect-grid (first step)) (assoc :cursor (rest step)))
            return adapter)))

(defun vt100-link-echo (entry case adapter)
  ;; A terminal that draws the OSC payload has never entered an OSC
  ;; string. Predict only this literal echo, including any overwrites.
  ;; Plain link text alone tells us nothing about the stored URI.
  (let ((id (ttest-case-id case)))
    (when (and (eq :vt100 adapter) (null (resolved-context entry))
               (member (subseq id 0 (position #\# id)) *link-cases* :test #'equal)
               (equal '(24 80) (ttest-case-geometry case)))
      (let* ((send (loop for (step next) on (case-steps case)
                         when (and (eq :send (first step)) (eq :expect-link (first next))) return step))
             (row (make-string 80 :initial-element #\Space)) (position 0) (payload nil))
        (when (equal (second send) '(:csi "6;1" #\H))
          (dolist (form (cddr send))
            (cond ((equal form '(:csi "6;1" #\H)) (setf position 0))
                  ((and (stringp (second form))
                        (case (first form)
                          (:text (print-readable-text-p (second form)))
                          (:osc (and (member (second form) '("8;;" "8;;https://example.invalid/a"
                                                             "8;;https://example.invalid/b") :test #'equal)
                                     (setf payload t))))
                        (< (+ position (length (second form))) 80))
                   (replace row (second form) :start1 position)
                   (incf position (length (second form))))
                  (t (return-from vt100-link-echo nil))))
          (when (and payload (search "8;;" row))
            (list (string-right-trim " " row) (list 6 (1+ position)))))))))

(defun native-accent-case-p (entry case adapter)
  ;; Only this drawing leaves a clear row for an independent copy of
  ;; both clusters. A successful calibration must preserve B + U+0301
  ;; separately from B in the very same selection as the cell being read.
  (let ((steps (case-steps case)))
    (and (member adapter '(:contour :foot :ghostty :rio))
         (not (resolved-context entry)) (equal '(24 80) (ttest-case-geometry case))
         (member (ttest-case-id case) '("terminal-unicode-core/width/overwrite#scored"
                                        "terminal-unicode-core/width/overwrite#demo") :test #'equal)
         (equal (ttest-case-setup case) '((:send (:csi "?2027" #\h)) (:expect-mode (:dec 2027) :set)))
         (equal (subseq steps 2 (min 5 (length steps)))
                '((:send (:csi "2" #\J) (:csi "10;10" #\H) (:text "á")) (:expect-cursor 10 11)
                  (:send (:csi "10;10" #\H) (:text "B"))))
         (= 1 (count :via steps :key #'first))
         (if (demo-case-p case)
             (and (equal (sixth steps) '(:expect-cursor 10 11))
                  (eq (first (seventh steps)) :show-observation)
                  (equal (getf (rest (seventh steps)) :at) '(13 1))
                  (equal (eighth steps) '(:via (:grid (:expect-grid (:cell 10 10 "B"))))))
             (equal (nthcdr 5 steps) '((:via (:grid (:expect-grid (:cell 10 10 "B") (:cursor 10 11))))))))))

(defun native-text-case-p (entry case &optional adapter)
  (when (vt100-link-echo entry case adapter) (return-from native-text-case-p t))
  (when (native-accent-case-p entry case adapter) (return-from native-text-case-p t))
  (let* ((steps (case-steps case)) (reads 0) (cursor nil) (reply nil)
         (absolute (native-absolute-cursor-reader adapter steps))
         (extra (native-text-graphics adapter case))
         (chart (and (eq adapter :vt100) extra))
         (graphics-only (or chart (member adapter '(:st :urxvt :ghostty :contour :xterm))))
         (vt52 (and (member adapter '(:alacritty :rio :foot :vt100 :common-term :kitty :wezterm))
                    (native-text-vt52-restore-p entry steps))))
    (labels ((printable (form)
               (and (consp form)
                    (case (first form)
                      (:text (and (stringp (second form)) (print-readable-text-p (second form))))
                      (:repeat (every #'printable (cddr form)))
                      (:decscl (and vt52 (decscl-form-p form)))
                      ;; Only the visible parser check. Link metadata
                      ;; requires its own independent OSC 8 observer.
                      (:osc (and (member adapter '(:alacritty :rio :foot :vt100))
                                 (stringp (second form)) (uiop:string-prefix-p "8;" (second form))
                                 (print-readable-text-p (second form))))
                      ((:csi :esc :c0)
                       (and (or vt52 (not (native-text-decanm-reset-p form)))
                            (or (not graphics-only) (text-graphics-control-p form)))))))
             (eligible (step)
               (case (first step)
                 (:expect-grid (incf reads)
                               (and (not reply)
                                    (or (every (lambda (clause) (native-text-clause-p clause extra)) (rest step))
                                        (and (not extra) (not (assoc :via steps))
                                             (selective-erase-text (rest step))))))
                 (:via (let ((grid (assoc :grid (rest step))))
                         (and (not reply) grid (every #'eligible (rest grid)))))
                 (:send (every #'printable (rest step)))
                 (:expect-cursor (setf cursor t))
                 ;; A report after the last grid is safe only with an
                 ;; independent cursor and a fence that never requests CPR.
                 (:expect-reply
                  (and absolute (plusp reads) (not reply) (consp (second step))
                       (eq :csi (caadr step)) (eql #\R (getf (cdadr step) :final))
                       (setf reply t)))
                 ;; A displayed answer must never feed a later grid,
                 ;; except for the runner's printable cursor text.
                 (:show-observation
                  (and (or reply (and cursor (zerop reads))) (show-observation-arguments-p (rest step))
                       (print-readable-text-p (getf (rest step) :label ""))))
                 (:snapshot t))))
      (and (or vt52 (not (resolved-context entry)))
           ;; These terminals already support checksums. Only use the
           ;; selection for character set tests with a grid alternative
           ;; or a demonstration that explicitly checks graphic characters.
           (or (not (member adapter '(:contour :ghostty)))
               (glyph-case-group steps)
               (and extra (demo-case-p case)))
           ;; The ROM can leave a graphics character where a test expects
           ;; an ASCII letter. The video-line reader will refuse that frame.
           ;; Use the ROM glyph comparison whenever the case offers it.
           (not (and (eq adapter :vt100) (glyph-case-group steps)))
           (or (not chart)
               (and (= 1 (count :expect-grid steps :key #'first))
                    (not (assoc :via steps)) (not (assoc :show-observation steps))
                    (every (lambda (c) (eq :cell (first c))) (rest (assoc :expect-grid steps)))))
           (member (ttest-case-geometry case) '((:probe) (24 80)) :test #'equal)
           (eq (caar steps) :send)
           (or (and (every #'eligible steps) (plusp reads))
               ;; Read the screen outside printer-controller mode only.
               ;; These observers never send Media Copy or read the sink.
               (and (member adapter '(:alacritty :rio :foot :kitty :wezterm :common-term :vt100))
                    (printer-screen-letters steps)))))))

(defun selected-text-observer (subject entry cap probe environment semantic-config)
  (let* ((selection (rest (assoc subject *selection-text-pins* :test #'equal)))
         (adapter (cond (selection (first selection)) ((equal subject "foot") :foot)
                        ((equal subject "terminal-simulator-vt100") :vt100)
                        (t (second (assoc subject *link-scopes* :test #'equal)))))
         (pin (case adapter
                ((:alacritty :rio :contour :ghostty) selection)
                (:foot *foot-text-pin*)
                (:vt100 (list :vt100 *vt100-flat-store*))
                (:common-term (common-term-observer-pin semantic-config))
                (otherwise (assoc adapter *link-pins*))))
         (flags (getf semantic-config :terminal-flags))
         (case (first (resolved-tests entry)))
         (extra (native-text-graphics adapter case))
         (accent (native-accent-case-p entry case adapter))
         (echo (vt100-link-echo entry case adapter))
         (print-encoding (when (and (eq adapter :xterm) extra)
                           (xterm-print-encoding subject case probe environment flags)))
         (mode (cond ((native-text-case-p entry case adapter) :text)
                     ((native-sgr-case-p entry case adapter) :sgr))))
    (when (and pin (not cap) mode
               (eq adapter (getf environment :terminal))
               (native-text-profile-p adapter (getf environment :render-profile))
               (or (not (and (eq mode :sgr) (member adapter '(:st :foot :rio))))
                   (eq :m3-static (getf environment :render-profile)))
               (or (not accent) (eq :m3-static (getf environment :render-profile)))
               (equal (second pin) (getf environment :package-store))
               (case adapter
                 ((:alacritty :rio) (and (eql 0 (getf flags :history)) (eq :steady (getf flags :cursor))))
                 (:contour (and (or extra accent) (contour-copy-policy-p flags)))
                 (:ghostty (and (or accent (and extra (eq :m4-glyph (getf environment :render-profile))))
                                (ghostty-copy-policy-p flags)))
                 (:kitty (eq :socket-only (getf flags :remote-control)))
                 (:foot (eq :pipe-visible (getf flags :text-reader)))
                 (:tmux (and extra (tmux-copy-policy-p probe environment semantic-config)))
                 ((:st :urxvt)
                  (if (and (eq mode :sgr) (eq adapter :urxvt))
                      (and (eq :m3-static (getf environment :render-profile))
                           (equal '(:ttest-attributes) (getf flags :perl-extensions)))
                      (let ((print (print-calibration probe)))
                        (and (or extra (eq mode :sgr))
                             (eq :text (getf print :format)) (eql 24 (getf print :rows))))))
                 (:vt100 (and (eq :video-line (getf flags :text-reader))
                              (eq :terminal-simulator-flat (getf flags :simulator))
                              (null (getf flags :avo :missing))
                              (or (not (eq mode :sgr))
                                  (eq :firmware-blink (getf flags :cursor)))))
                 (:common-term (and (eq :feed-done (getf flags :text-reader))
                                    (or (null extra) (equal extra (getf flags :text-graphics)))))
                 (:xterm print-encoding)
                 (:wezterm t))
               (equal '(24 80) (getf probe :geometry))
               (or (member adapter '(:st :urxvt :xterm)) (not (print-calibration probe)))
               (or (member adapter '(:contour :ghostty :xterm)) (not (decrqcra-calibration probe))))
      (cond (print-encoding (list adapter (second pin) :text extra print-encoding))
            (echo (when (eql 1 (getf probe :level)) (list adapter (second pin) :text nil :osc8 echo)))
            (accent (list adapter (second pin) :text nil :acute))
            ((eq mode :sgr) (list adapter (second pin) :sgr))
            (t (list* adapter (second pin) :text (when extra (list extra))))))))

(defun native-text-characters (raw extra)
  ;; RAW is the original byte string recorded in the control receipt.
  ;; Decode before counting columns only for the calibrated repertoire.
  (unless (and (stringp raw) (every (lambda (c) (< (char-code c) 256)) raw))
    (grid-readback-fail "expected a byte string from the screen observer"))
  (if extra
      (handler-case (sb-ext:octets-to-string (map 'octet-vector #'char-code raw)
                                             :external-format :utf-8)
        (sb-int:character-decoding-error () (grid-readback-fail "invalid UTF-8 cell dump")))
      raw))

(defun kitty-screen-rows (raw &key text-read)
  ;; --add-wrap-markers ends each physical row with CR, and adds LF
  ;; before the next row only for a hard break. --add-cursor protects
  ;; the final blank rows from trailing newline trimming by the kitten.
  (let* ((n (length raw))
         (start (search (format nil "~C[?25" #\Escape) raw))
         (middle (and start (position #\; raw :start start)))
         (end (and middle (position #\H raw :start middle))))
    (unless (and start middle end (<= (+ start 9) middle) (< middle (1- end))
                 (< (+ end 2) n) (char= #\Newline (char raw (1- n)))
                 (member (subseq raw (1+ start) (+ start 6)) '("[?25h" "[?25l") :test #'string=)
                 (char= #\Escape (char raw (+ start 6))) (char= #\[ (char raw (+ start 7)))
                 (char= #\Escape (char raw (1+ end)))
                 (member (subseq raw (+ end 2) (1- n))
                         '("[?12h" "[?12l" "[1 q" "[2 q" "[3 q" "[4 q" "[5 q" "[6 q") :test #'string=))
      (grid-readback-fail "missing kitty screen cursor or unexpected cursor style"))
    (flet ((coord (from to limit)
             (let ((digits (subseq raw from to)))
               (unless (and (<= 1 (length digits) 2) (every #'digit-char-p digits)
                            (<= 1 (parse-integer digits) limit))
                 (grid-readback-fail "invalid kitty screen cursor"))
               (parse-integer digits))))
      (let ((lines (make-array 24)) (pos 0))
        (dotimes (r 24)
          (let ((stop (position #\Return raw :start pos :end start)))
            (unless stop (grid-readback-fail "missing kitty row ~D" (1+ r)))
            (setf (svref lines r) (subseq raw pos stop) pos (1+ stop))
            (when (and (< r 23) (< pos start) (char= #\Newline (char raw pos)))
              (incf pos))))
        (unless (= pos start) (grid-readback-fail "extra data after the last kitty screen row"))
        (let ((row (coord (+ start 8) middle 24))
              (col (coord (1+ middle) end (if text-read 81 80))))
          ;; Kitty's window.as_text serializes the internal x + 1 even
          ;; during pending wrap. The full physical row is still readable.
          ;; Neither column 81 nor a CPR for the next row can establish
          ;; the cursor's physical cell. Keep that observation absent.
          (when (and (= col 81) (/= 80 (length (svref lines (1- row)))))
            (grid-readback-fail "pending wrap without a full kitty screen row"))
          (values lines (when (<= col 80) (list row col))))))))

(defun parse-kitty-text-dump (raw &optional extra text-read)
  (multiple-value-bind (lines cursor) (kitty-screen-rows (native-text-characters raw extra)
                                                        :text-read text-read)
    (let ((rows (make-array 24)))
      (dotimes (r 24)
        (let ((line (svref lines r)) (cells (make-array 80 :initial-element " ")))
          (unless (and (<= (length line) 80) (every (lambda (c) (native-text-character-p c extra)) line))
            (grid-readback-fail "invalid kitty screen row ~D" (1+ r)))
          (map-into cells #'string line)
          (setf (svref rows r) cells)))
      (make-grid :rows rows :cursor cursor))))

(defun parse-foot-text-dump (raw &optional extra)
  ;; Foot 1.28 terminal.c:rows_to_text calls extract_begin with trailing
  ;; empty cells stripped. In extract.c:extract_one the only omitted row
  ;; breaks are after a full row and before a nonempty cell. Only
  ;; single-column characters are admitted here.
  (setf raw (native-text-characters raw extra))
  (unless (and (<= (length raw) (+ (* 24 80) 23))
               (not (and (plusp (length raw)) (char= (char raw (1- (length raw))) #\Newline))))
    (grid-readback-fail "invalid Foot visible text framing"))
  (let ((rows 0))
    (parse-native-link-dump
     (with-output-to-string (out)
       (dolist (line (uiop:split-string raw :separator '(#\Newline)))
         (unless (every (lambda (c) (native-text-character-p c extra)) line)
           (grid-readback-fail "unexpected character in Foot screen copy"))
         (loop for start from 0 by 80
               do (when (> (incf rows) 24) (grid-readback-fail "Foot screen exceeds 24 rows"))
                  (write-string line out :start start :end (min (length line) (+ start 80)))
                  (terpri out)
               until (>= (+ start 80) (length line))))
       (loop repeat (- 24 rows) do (terpri out)))
     :foot :extra extra)))

(defun parse-selection-text-dump (raw &optional extra adapter)
  ;; The rectangular copy has one separator between physical rows.
  ;; Ghostty 1.4's plain formatter defers blank rows until another
  ;; nonempty row. Challenge the bottom row before accepting that format.
  (setf raw (native-text-characters raw extra))
  (let ((omitted (- 23 (count #\Newline raw))))
    (unless (and (or (zerop omitted) (and (eq adapter :ghostty) (plusp omitted)))
                 (every (lambda (line) (and (<= (length line) 80)
                                            (every (lambda (c) (native-text-character-p c extra)) line)))
                        (uiop:split-string raw :separator '(#\Newline))))
      (grid-readback-fail "expected 24 physical rows in the admitted character set"))
    (parse-native-link-dump (concatenate 'string raw (make-string (1+ omitted) :initial-element #\Newline))
                            :selection :extra extra)))

(defun parse-accent-screen (raw terminal)
  ;; The overwrite case and its controls are short, unwrapped lines.
  ;; Decode only the two clusters used here. A copied accent belongs
  ;; to its base cell, never to the next column. Some copies use NFC.
  (let* ((text (native-text-characters raw t))
         (lines (uiop:split-string text :separator '(#\Newline)))
         (rows (make-array 24)))
    (unless (and (<= (length lines) 24)
                 (case terminal
                   (:foot (or (zerop (length text)) (char/= #\Newline (char text (1- (length text))))))
                   (:ghostty t)
                   ((:contour :rio) (= 24 (length lines)))))
      (grid-readback-fail "invalid row count for a cluster copy"))
    (dotimes (i 24)
      (let ((row (make-array 80 :initial-element " ")) (col 0))
        (loop for c across (or (pop lines) "") do
          (cond ((= 769 (char-code c))
                 (unless (and (plusp col) (member (svref row (1- col)) '("a" "B") :test #'equal))
                   (grid-readback-fail "unattached or repeated accent in cluster copy"))
                 (setf (svref row (1- col)) (concatenate 'string (svref row (1- col)) (string c))))
                ((and (< col 80) (or (<= 32 (char-code c) 126) (char= #\á c)))
                 (setf (svref row col) (string c))
                 (incf col))
                (t (grid-readback-fail "unexpected character or column in cluster copy"))))
        (when (and (eq terminal :foot) (= col 80))
          (grid-readback-fail "Foot may join a full row to the next row"))
        (setf (svref rows i) row)))
    (make-grid :rows rows)))

(defun parse-print-text-dump (raw)
  ;; Like the block selection, but each physical row has its own LF,
  ;; including an empty last row. Never merge or split long lines.
  (unless (and (plusp (length raw)) (eql #\Newline (char raw (1- (length raw)))))
    (grid-readback-fail "unterminated character set screen print"))
  (parse-selection-text-dump (subseq raw 0 (1- (length raw))) *print-text-graphics*))

(defun wezterm-text-lines (raw &optional extra)
  ;; get_text.rs prints Line::as_str plus LF once per physical row.
  ;; Unlike the link reader this mode has no SGR or charset escapes.
  (let* ((text (native-text-characters raw extra))
         (lines (readback-split text #\Newline)))
    (unless (and (= 25 (length lines)) (equal "" (car (last lines))))
      (grid-readback-fail "expected 24 terminated WezTerm rows"))
    (loop for line in lines for row below 24
          unless (and (<= (length line) 81) (every (lambda (c) (native-text-character-p c extra)) line))
            do (grid-readback-fail "unexpected WezTerm screen row ~D" (1+ row))
          collect line)))

(defun parse-wezterm-text-dump (raw &optional extra)
  ;; After CUP 999 WezTerm can retain one off-screen cell past
  ;; the verified right edge. Never move that cell to column 80.
  (let ((rows (make-array 24)))
    (loop for row below 24 for line in (wezterm-text-lines raw extra)
          for cells = (make-array 80 :initial-element " ") do
      (loop for i below (min 80 (length line)) do (setf (svref cells i) (string (char line i))))
      (setf (svref rows row) cells))
    (make-grid :rows rows)))

(defun requested-screen-columns (session terminal phase extra)
  ;; DECCOLM can change the display inside a fixed 80-column PTY.
  ;; Only a plain text read after the corresponding mode request may
  ;; return 132 columns. The reply must independently contain them all.
  (let ((columns 80))
    (when (and (eq phase :read) (not extra) (member terminal '(:common-term :vt100)))
      (dolist (control (print-case-controls session))
        (case (control-kind control)
          (:csi (when (and (string= "?" (control-private control))
                           (string= "" (control-intermediate control))
                           (member 3 (control-params control)))
                  (case (control-final control)
                    (#\h (setf columns 132))
                    (#\l (setf columns 80)))))
          (:esc (when (eql #\c (control-final control)) (setf columns 80))))))
    columns))

(defun check-native-text-size (session &optional (columns 80))
  (let* ((transport (session-transport session)) (size (transport-dimensions transport)))
    (when (and (or size (typep transport 'tty-transport))
               (not (and (eql 24 (getf size :rows))
                         (or (eql 80 (getf size :cols))
                             (and (eql 132 columns) (eql 132 (getf size :cols)))))))
      (grid-readback-fail "unexpected dimensions for native screen copy"))
    (getf size :cols)))

(defun parse-requested-text-dump (raw nonce &optional extra (columns 80))
  (setf raw (native-text-characters raw extra))
  (unless (and (stringp nonce) (= 16 (length nonce)) (every (lambda (c) (digit-char-p c 16)) nonce)
               (or (eql columns 80) (and (eql columns 132) (null extra)))
               (= (length raw) (+ 17 (* 24 (1+ columns)))) (string= raw nonce :end1 16)
               (char= (char raw 16) #\Newline)
               (loop for i from 17 below (length raw) for c = (char raw i)
                     always (if (= columns (mod (- i 17) (1+ columns))) (char= c #\Newline)
                                (native-text-character-p c extra))))
    (grid-readback-fail "observer did not return a fresh 24 by ~D screen in the admitted character set" columns))
  (let ((rows (make-array 24)))
    (loop for row below 24 for start from 17 by (1+ columns)
          do (setf (svref rows row) (map 'simple-vector #'string (subseq raw start (+ start columns)))))
    (make-grid :rows rows)))

(defun wezterm-tty-matches-p (transport path)
  ;; The transport opens /dev/tty. Linux TIOCGDEV returns the device
  ;; number of its underlying terminal, even when stdin was redirected.
  (when (and (typep transport 'tty-transport)
             (stringp path) (uiop:string-prefix-p "/dev/pts/" path)
             (< 9 (length path) 24) (every #'digit-char-p (subseq path 9)))
    (let ((dev (make-array 1 :element-type '(unsigned-byte 32))))
      (sb-sys:with-pinned-objects (dev)
        (and (sb-unix:unix-ioctl (tty-open-fd transport) #x80045432 (sb-sys:vector-sap dev))
             (= (aref dev 0) (sb-posix:stat-rdev (sb-posix:stat path))))))))

(defun parse-wezterm-cursor (raw id tty-matches-p &key allow-past-edge)
  ;; The stock CLI subtracts physical_top, not the scrolling margin.
  ;; Keep just the fields used in the check. Titles, cwd and tty names
  ;; from the private socket must not become part of a public run.
  (let* ((panes (handler-case (parse-bounded-json (map 'octet-vector #'char-code raw))
                  (protocol-error () (grid-readback-fail "invalid WezTerm pane JSON"))))
         (pane (and (vectorp panes) (= 1 (length panes)) (aref panes 0)))
         (size (and (hash-table-p pane) (gethash "size" pane))))
    (unless (and (hash-table-p size) (typep id '(integer 0)) (eql id (gethash "pane_id" pane))
                 (eq t (gethash "is_active" pane)) (eq nil (gethash "is_zoomed" pane :absent))
                 (eql 0 (gethash "left_col" pane)) (eql 0 (gethash "top_row" pane))
                 (eql 24 (gethash "rows" size)) (eql 80 (gethash "cols" size))
                 (or (typep (gethash "cursor_x" pane) '(integer 0 79))
                     (and allow-past-edge (eql 80 (gethash "cursor_x" pane))))
                 (typep (gethash "cursor_y" pane) '(integer 0 23))
                 (funcall tty-matches-p (gethash "tty_name" pane)))
      (grid-readback-fail "no unique matching WezTerm pane with a visible screen position"))
    (list :pane-id id :rows 24 :cols 80 :active t :zoomed nil :offset '(0 0) :tty-matched t
          :cursor-x (gethash "cursor_x" pane) :cursor-y (gethash "cursor_y" pane))))

(defun wezterm-cursor-receipt (session &key allow-past-edge)
  (let ((raw (native-link-dump session (list :wezterm (second *selected-text-observer*) :cursor))))
    (parse-wezterm-cursor raw (parse-integer (uiop:getenv "WEZTERM_PANE"))
                          (lambda (path) (wezterm-tty-matches-p (session-transport session) path))
                          :allow-past-edge allow-past-edge)))

(defun native-absolute-fence (session)
  ;; A delayed answer to a DSR 6 here could pass a later authored query.
  (multiple-value-bind (replies seen) (session-query session nil :sentinel :da1 :all-controls t)
    (unless (and seen (not replies))
      (grid-readback-fail "missing or ambiguous DA1 fence for absolute cursor"))))

(defun native-text-copy (session phase &optional challenge)
  (let* ((terminal (first *selected-text-observer*))
         (extra (fourth *selected-text-observer*))
         (columns (requested-screen-columns session terminal phase extra)))
    (flet ((capture ()
             (let ((before (check-native-text-size session columns)))
               (multiple-value-bind (raw request) (native-link-dump session *selected-text-observer*)
                 (session-observe-io session :control :data
                                     (list* :native-text terminal :phase phase :challenge challenge
                                            :bytes (map 'octet-vector #'char-code raw)
                                            (when request (list :request request))) nil)
                 (unless (eql before (check-native-text-size session columns))
                   (grid-readback-fail "PTY width changed during native screen copy"))
                 (values raw request)))))
      (let ((view (and (eq phase :read) (not extra) (tab-selection-view session terminal))))
        (when view (return-from native-text-copy (read-tab-selection view #'capture))))
      (multiple-value-bind (raw request) (capture)
        (when (and (eq :acute (fifth *selected-text-observer*)) (member phase '(:read :accent :restored)))
          (return-from native-text-copy (parse-accent-screen raw terminal)))
        (ecase terminal
          ((:alacritty :rio :contour :ghostty) (parse-selection-text-dump raw extra terminal))
          (:xterm (parse-xterm-graphics-print raw (fifth *selected-text-observer*)))
          ((:st :urxvt) (parse-print-text-dump raw))
          (:kitty (parse-kitty-text-dump raw extra (eq phase :read)))
          (:foot (parse-foot-text-dump raw extra))
          (:tmux
           (let ((proof *tmux-text-proof*) (frame nil))
             (parse-native-link-dump
              (native-text-characters raw extra) :tmux :extra extra
              :alternate-reader
              (when (and (eq phase :read) proof (tmux-text-proof-reference proof))
                (lambda (c row col)
                  (unless frame (setf frame (tmux-text-frame session proof)))
                  (tmux-graphics-character proof frame c row col))))))
          ((:common-term :vt100)
           ;; The firmware can answer a CPR while the video circuit is
           ;; scrolling. Only a nonce-only refusal permits one fresh read
           ;; after a line has had time to settle (six lines per second).
           ;; Keep both receipts. Never retry calibration or a comparison.
           (if (and (eq terminal :vt100) (eq phase :read)
                    (stringp request) (= 16 (length request))
                    (every (lambda (c) (digit-char-p c 16)) request)
                    (equal raw (format nil "~A~%" request)))
               (progn
                 (sleep 0.25)
                 (multiple-value-bind (next nonce) (capture)
                   (when (equal nonce request) (grid-readback-fail "reused screen request"))
                   (parse-requested-text-dump next nonce nil columns)))
               (parse-requested-text-dump raw request extra columns)))
          (:wezterm (parse-wezterm-text-dump raw extra)))))))

(defun native-text-dump (session phase &optional challenge)
  (when (and *xterm-print-view* (eq phase :read))
    (return-from native-text-dump
      (xterm-verified-print *xterm-print-view* (lambda () (native-text-copy session phase)))))
  (if (and (eq *native-absolute-cursor* :wezterm) (eq (first *selected-text-observer*) :wezterm))
      (let* ((before (wezterm-cursor-receipt session))
             (grid (native-text-copy session phase challenge))
             (after (wezterm-cursor-receipt session)))
        (session-observe-io session :control :data
                            (list :wezterm-cursor phase :before before :after after) nil)
        (unless (equal before after)
          (grid-readback-fail "WezTerm cursor changed during screen copy"))
        (setf (grid-cursor grid) (list (1+ (getf before :cursor-y)) (1+ (getf before :cursor-x))))
        grid)
      (native-text-copy session phase challenge)))

(defun call-with-native-readback (read &optional prefix)
  (flet ((wrap (message) (if prefix (concatenate 'string prefix message) message)))
    (handler-case (funcall read)
      (grid-readback-error (condition) (values nil (wrap (grid-readback-error-message condition))))
      (file-error () (values nil (wrap "native dump file unavailable")))
      (sb-posix:syscall-error () (values nil (wrap "native dump instance disappeared"))))))

(defun calibrate-native-text (session)
  (when *xterm-print-view*
    (multiple-value-bind (ok reason) (calibrate-xterm-view *xterm-print-view*)
      (unless ok (return-from calibrate-native-text (values nil reason)))))
  (when (native-sgr-observer-p)
    (multiple-value-bind (ok problem)
        (case (first *selected-text-observer*)
          (:vt100 (if *vt100-grid-proof* (calibrate-text-grid session)
                      (values nil "missing VT100 video calibration")))
          ((:st :foot :rio) (if *style-chart-view* (calibrate-text-grid session)
                           (values nil "no calibrated style chart display")))
          (otherwise (calibrate-native-sgr session)))
      (let ((terminal (first *selected-text-observer*)))
        (setf *native-sgr-probe*
              (if ok (list :calibrated :terminal terminal :attributes (native-sgr-supported-attributes terminal))
                  (list :uncalibrated :terminal terminal :reason problem))))
      (return-from calibrate-native-text (values ok problem))))
  (calibrate-text-grid session))

(defun calibrate-text-grid (session)
  (let ((nonce (print-nonce))
        (bottom (eq :ghostty (first *selected-text-observer*)))
        (control (cond (*tmux-text-proof* *tmux-text-plain-control*)
                       ((member (first *selected-text-observer*) '(:st :urxvt)) *print-text-plain-control*)
                       (t *native-text-plain-control*)))
        (extra (cond (*xterm-print-view* "jklmnqtuvwx}#1ABC")
                     ((not *vt100-grid-proof*) (fourth *selected-text-observer*)))))
    (flet ((check (phase cursor marker)
             (if *native-absolute-cursor*
                 (native-absolute-fence session)
                 (unless (equal cursor (multiple-value-list (session-cpr session)))
                   (grid-readback-fail "native screen cursor check failed")))
             (let ((grid (native-text-dump session phase marker)))
               (unless (and (or (and (not *native-absolute-cursor*) (not (grid-cursor grid)))
                                (equal cursor (grid-cursor grid)))
                            (loop for row from 1 to 24 always
                              (equal (grid-row-text grid row)
                                     (if marker
                                         (case row (1 "A B") (2 (or extra ""))
                                               (3 (if extra control ""))
                                               (4 (cond (*tmux-text-proof* *tmux-text-joins*)
                                                        (*vt100-grid-proof* (first *printable-ascii-rows*)) (t "")))
                                               (5 (if *vt100-grid-proof* (second *printable-ascii-rows*) ""))
                                               (11 (format nil "~79@AR" ""))
                                               (12 (concatenate 'string "   " nonce))
                                               (23 "Z") (24 (if bottom "D" "")) (t ""))
                                         ""))))
                 (grid-readback-fail "native screen copy failed its ~A check" phase))
               (when (and marker *vt100-grid-proof*) (vt100-grid-frame session cursor grid)))))
      (call-with-native-readback
       (lambda ()
         (unwind-protect
              (progn
                (session-send session '(:csi "2" #\J) '(:csi "1;1" #\H) '(:text "A B"))
                ;; Send literal UTF-8 where available. On eight-bit
                ;; xterm use only ASCII controls and independent tiles.
                ;; Never use the designation or shift under test.
                (when extra
                  (session-send session '(:csi "2;1" #\H) (list :text extra))
                  (unless (equal (list 2 (1+ (length extra))) (multiple-value-list (session-cpr session)))
                    (grid-readback-fail "native screen graphics did not occupy one column each"))
                  (session-send session '(:csi "3;1" #\H) (list :text control)))
                (when *vt100-grid-proof*
                  (session-send session '(:csi "4;1" #\H) (list :text (first *printable-ascii-rows*))
                                '(:csi "5;1" #\H) (list :text (second *printable-ascii-rows*))))
                (when *tmux-text-proof*
                  (session-send session '(:csi "4;1" #\H) (list :text *tmux-text-joins*)))
                (session-send session '(:csi "11;80" #\H) '(:text "R")
                              '(:csi "12;4" #\H) (list :text nonce) '(:csi "23;1" #\H) '(:text "Z"))
                (when bottom (session-send session '(:csi "24;1" #\H) '(:text "D")))
                (check :challenge (if bottom '(24 2) '(23 2)) nonce)
                (when *tmux-text-proof*
                  (setf (tmux-text-proof-reference *tmux-text-proof*)
                        (tmux-text-reference (tmux-text-frame session *tmux-text-proof*)
                                             (tmux-text-proof-cell-size *tmux-text-proof*)))))
           (session-send session '(:csi "2" #\J) '(:csi "1;1" #\H)))
         (check :cleared '(1 1) nil)
         t)))))

(defun native-sgr-calibrated-p ()
  (let* ((terminal (first *selected-text-observer*))
         (attributes (native-sgr-supported-attributes terminal)))
    (and attributes (calibrated-p *native-sgr-probe*)
         (eq terminal (getf (rest *native-sgr-probe*) :terminal))
         (equal attributes (getf (rest *native-sgr-probe*) :attributes)))))

(defun check-accent-copy (original copy &optional nonce)
  (loop for row from 1 to 24
        unless (if (and nonce (= row 22))
                   (and (member (grid-cell copy row 1) '("á" "á") :test #'equal)
                        (equal (grid-cell copy row 2) "B́")
                        (equal (grid-cell copy row 3) "a") (equal (grid-cell copy row 4) "B")
                        (equal (grid-row-text copy row)
                               (concatenate 'string (grid-cell copy row 1) "B́aB" nonce)))
                   (every #'equal (svref (grid-rows original) (1- row)) (svref (grid-rows copy) (1- row))))
          do (grid-readback-fail "cluster copy lost its control or changed row ~D" row)))

(defun read-accent-screen (session row col)
  ;; Capture the untouched screen first, then challenge the same copy
  ;; mechanism while mode 2027 is still active. Check all other cells
  ;; again, clear the control and return to the measured cursor.
  (let ((original (native-text-dump session :read)) (nonce (print-nonce)))
    (unless (and (<= 1 row 24) (<= 1 col 80) (equal "" (grid-row-text original 22)))
      (grid-readback-fail "no clear line for the cluster control"))
    (unwind-protect
         (progn
           (session-send session '(:csi "22;1" #\H) (list :text (concatenate 'string "áB́aB" nonce)))
           (unless (equal (list 22 (+ 5 (length nonce))) (multiple-value-list (session-cpr session)))
             (grid-readback-fail "cluster control did not occupy four columns"))
           (check-accent-copy original (native-text-dump session :accent nonce) nonce))
      (session-send session '(:csi "22;1" #\H) '(:csi "2" #\K) (list :csi (format nil "~D;~D" row col) #\H)))
    (unless (equal (list row col) (multiple-value-list (session-cpr session)))
      (grid-readback-fail "cursor did not return after the cluster control"))
    (check-accent-copy original (native-text-dump session :restored))
    original))

(defun native-text-reading (session)
  (when (and (native-sgr-observer-p) (not (native-sgr-calibrated-p)))
    (return-from native-text-reading
      (values nil (or *text-calibration-error* "native screen copy failed: missing style calibration"))))
  (if *text-calibration-error* (values nil *text-calibration-error*)
      (call-with-native-readback
       (lambda ()
         (when *native-absolute-cursor*
           (unless (and (eq *native-absolute-cursor* (first *selected-text-observer*))
                        (eq :text (third *selected-text-observer*)))
             (grid-readback-fail "mismatched absolute cursor reader"))
           (native-absolute-fence session)
           (return-from native-text-reading (values (native-text-dump session :read) nil)))
         (multiple-value-bind (row col) (session-cpr session)
           (unless (and row col) (grid-readback-fail "native screen copy has no cursor fence"))
           (let ((grid (cond (*style-chart-view*
                              (chart-style-grid session *style-chart-view* (list row col) *style-chart-clauses*))
                             ((and *vt100-grid-proof* (native-sgr-observer-p))
                              (vt100-style-grid session (list row col)))
                             (*vt100-grid-proof* (vt100-grid-frame session (list row col)))
                             ((eq :acute (fifth *selected-text-observer*)) (read-accent-screen session row col))
                             ((and *reverse-erase-rows* (eq :kitty (first *selected-text-observer*)))
                              (kitty-erase-grid session (list row col)))
                             ((native-sgr-observer-p) (native-sgr-dump session :read))
                             (t (native-text-dump session :read)))))
             (unless (or (grid-cursor grid) (eq :kitty (first *selected-text-observer*)))
               (setf (grid-cursor grid) (list row col)))
             (values grid nil))))
       (when (native-sgr-observer-p) "native screen copy failed: "))))

(defun selected-text-transport-p (transport)
  (and *selected-text-observer* *selected-text-session*
       (eq transport (session-transport *selected-text-session*))
       (not (session-cleaning-p *selected-text-session*))))

(defmethod transport-grid-routes :around (transport probe)
  (cond ((and (selected-text-transport-p transport) (native-sgr-observer-p))
         (and (native-sgr-calibrated-p) '(:grid :grid-attributes)))
        ((or (and *selected-link-grid* (selected-link-transport-p transport))
             (selected-text-transport-p transport))
         '(:grid))
        (t (call-next-method))))

(defparameter *native-relative-cursor-note*
  "native text readback cannot establish an absolute cursor in origin mode")

(defmethod transport-grid-refusal :around (transport clauses)
  (when (selected-text-transport-p transport)
    (return-from transport-grid-refusal
      (if (native-sgr-observer-p)
          (native-sgr-refusal clauses (first *selected-text-observer*))
          (or (unless (every (lambda (clause) (native-text-clause-p clause (fourth *selected-text-observer*)))
                             clauses)
                (or (print-unreadable-note *selected-text-session* clauses nil)
                    "unsupported native text assertion"))
              (and (member (first *selected-text-observer*) '(:wezterm :foot :common-term :vt100 :alacritty :rio :tmux :st :urxvt :contour :ghostty))
                   (find :cursor clauses :key #'first)
                   (print-origin-set-p *selected-text-session*)
                   (not (eq (first *selected-text-observer*) *native-absolute-cursor*))
                   *native-relative-cursor-note*)))))
  (if (and *selected-link-grid* (selected-link-transport-p transport)
           (not (every (lambda (c) (and (eq :row (first c)) (eql 6 (second c)))) clauses)))
      "native OSC 8 screen observer is limited to the authored text row" (call-next-method)))

(defmethod session-grid-reading :around (transport session)
  (let ((view (ascii-screen-view session)))
    (when view (return-from session-grid-reading (cursor-screen-reading view))))
  (when (and (eq session *selected-text-session*) (selected-text-transport-p transport))
    (return-from session-grid-reading (native-text-reading session)))
  (if (and *selected-link-grid* (eq session *selected-link-session*) (selected-link-transport-p transport))
      (multiple-value-bind (grid links problem) (native-link-reading session nil)
        (declare (ignore links))
        (values grid (and problem (format nil "no route: needs one of :grid; ~A" problem))))
      (call-next-method)))

(defmethod transport-cell-link :around (transport row col)
  (when (and (member (first *selected-link-observer*) '(:rio :contour :foot)) (selected-link-transport-p transport))
    (return-from transport-cell-link
      (if (and (eql row 6) (copy-link-cell-p row col))
          (case (first *selected-link-observer*)
            (:contour (contour-link-reading *selected-link-session* row col))
            ((:rio :foot) (hint-link-reading *selected-link-session* col)))
          (values nil nil "cell outside the hyperlink observation"))))
  (if (and (native-link-observer-p) (selected-link-transport-p transport) (= row 6) (<= 1 col 80))
      (multiple-value-bind (grid links problem) (native-link-reading *selected-link-session* t)
        (if (and grid (eq :ghostty (first *selected-link-observer*)) (equal " " (grid-cell grid row col)))
            (values nil nil "no character in the requested cell of the Ghostty copy")
            (values (and grid (aref links (1- row) (1- col))) (not (null grid)) problem)))
      (call-next-method)))

(defun vt100-printed-link-p (session)
  (and (eq :vt100 (first *selected-text-observer*)) (eq :osc8 (fifth *selected-text-observer*))
       (eq session *selected-text-session*) (not *text-calibration-error*)
       (authored-link-delivered-p session)
       (let ((grid (native-text-reading session)))
         (and grid (equal (sixth *selected-text-observer*) (list (grid-row-text grid 6) (grid-cursor grid)))))))

(defun expect-cell-link (session row col uri required)
  (let ((expected (list :link row col :uri uri)))
    (multiple-value-bind (actual available problem) (transport-cell-link (session-transport session) row col)
      (cond (available (values (if (equal actual uri) :pass :fail) (list :link row col :uri actual) expected nil 2))
            ((and (= row 6) (vt100-printed-link-p session))
             (values (if (eq required t) :unsupported :not-applicable)
                     (list :osc8-printed :row 6 :text (first (sixth *selected-text-observer*))) expected
                     "The VT100 displayed the OSC 8 instructions as text. The row and cursor matched the literal payload." 2))
            ((and (third *selected-link-observer*) (selected-link-transport-p (session-transport session))
                  (authored-link-delivered-p session))
             (values (if (eq required t) :unsupported :not-applicable)
                     (list :osc8-delivered :source (third *selected-link-observer*)) expected
                     (format nil "~A; the terminal answered the processing fence after the authored OSC 8" (third *selected-link-observer*)) 2))
            (t (values :unobservable (list :link row col :uri nil) expected
                       (format nil "cell hyperlink metadata is unavailable~@[; ~A~]" problem) 2))))))
