(in-package #:ttest)

(defparameter *kitty-keyboard-source*
  '(:source :kitty-keyboard-protocol-doc
    :revision "fa1d1b40ab8612d4bb244002f9482aff30584401"
    :sha256 "e133a61a46cc31a0a667dc389597eec72a3371849221f0126ecf5aaf4b14b4ab"))

(defparameter *kitty-modifier-bits*
  '((:shift . 1) (:alt . 2) (:control . 4) (:super . 8) (:hyper . 16) (:meta . 32)
    (:caps-lock . 64) (:num-lock . 128)))

(defparameter *kitty-functional-keys*
  '((:escape (27 #\u)) (:enter (13 #\u)) (:tab (9 #\u)) (:backspace (127 #\u))
    (:insert (2 #\~)) (:delete (3 #\~)) (:page-up (5 #\~)) (:page-down (6 #\~))
    (:up (1 #\A)) (:down (1 #\B)) (:right (1 #\C)) (:left (1 #\D))
    (:home (1 #\H) (7 #\~)) (:end (1 #\F) (8 #\~))
    (:caps-lock (57358 #\u)) (:scroll-lock (57359 #\u)) (:num-lock (57360 #\u))
    (:print-screen (57361 #\u)) (:pause (57362 #\u)) (:menu (57363 #\u))
    (:f1 (1 #\P) (11 #\~)) (:f2 (1 #\Q) (12 #\~)) (:f3 (13 #\~)) (:f4 (1 #\S) (14 #\~))
    (:f5 (15 #\~)) (:f6 (17 #\~)) (:f7 (18 #\~)) (:f8 (19 #\~)) (:f9 (20 #\~))
    (:f10 (21 #\~)) (:f11 (23 #\~)) (:f12 (24 #\~))
    (:f13 (57376 #\u)) (:f14 (57377 #\u)) (:f15 (57378 #\u)) (:f16 (57379 #\u))
    (:f17 (57380 #\u)) (:f18 (57381 #\u)) (:f19 (57382 #\u)) (:f20 (57383 #\u))
    (:f21 (57384 #\u)) (:f22 (57385 #\u)) (:f23 (57386 #\u)) (:f24 (57387 #\u))
    (:f25 (57388 #\u)) (:f26 (57389 #\u)) (:f27 (57390 #\u)) (:f28 (57391 #\u))
    (:f29 (57392 #\u)) (:f30 (57393 #\u)) (:f31 (57394 #\u)) (:f32 (57395 #\u))
    (:f33 (57396 #\u)) (:f34 (57397 #\u)) (:f35 (57398 #\u))
    (:kp-0 (57399 #\u)) (:kp-1 (57400 #\u)) (:kp-2 (57401 #\u)) (:kp-3 (57402 #\u))
    (:kp-4 (57403 #\u)) (:kp-5 (57404 #\u)) (:kp-6 (57405 #\u)) (:kp-7 (57406 #\u))
    (:kp-8 (57407 #\u)) (:kp-9 (57408 #\u)) (:kp-decimal (57409 #\u))
    (:kp-divide (57410 #\u)) (:kp-multiply (57411 #\u)) (:kp-subtract (57412 #\u))
    (:kp-add (57413 #\u)) (:kp-enter (57414 #\u)) (:kp-equal (57415 #\u)) (:kp-separator (57416 #\u))
    (:kp-left (57417 #\u)) (:kp-right (57418 #\u)) (:kp-up (57419 #\u)) (:kp-down (57420 #\u))
    (:kp-page-up (57421 #\u)) (:kp-page-down (57422 #\u)) (:kp-home (57423 #\u)) (:kp-end (57424 #\u))
    (:kp-insert (57425 #\u)) (:kp-delete (57426 #\u)) (:kp-begin (1 #\E) (57427 #\~))
    (:media-play (57428 #\u)) (:media-pause (57429 #\u)) (:media-play-pause (57430 #\u))
    (:media-reverse (57431 #\u)) (:media-stop (57432 #\u)) (:media-fast-forward (57433 #\u))
    (:media-rewind (57434 #\u)) (:media-track-next (57435 #\u)) (:media-track-previous (57436 #\u))
    (:media-record (57437 #\u)) (:lower-volume (57438 #\u)) (:raise-volume (57439 #\u)) (:mute-volume (57440 #\u))
    (:shift-left (57441 #\u)) (:control-left (57442 #\u)) (:alt-left (57443 #\u)) (:super-left (57444 #\u))
    (:hyper-left (57445 #\u)) (:meta-left (57446 #\u)) (:shift-right (57447 #\u)) (:control-right (57448 #\u))
    (:alt-right (57449 #\u)) (:super-right (57450 #\u)) (:hyper-right (57451 #\u)) (:meta-right (57452 #\u))
    (:iso-level3-shift (57453 #\u)) (:iso-level5-shift (57454 #\u))))

(defparameter *kitty-keypad-levels*
  '((:kp-0 :kp-insert) (:kp-1 :kp-end) (:kp-2 :kp-down) (:kp-3 :kp-page-down)
    (:kp-4 :kp-left) (:kp-5 :kp-begin) (:kp-6 :kp-right) (:kp-7 :kp-home)
    (:kp-8 :kp-up) (:kp-9 :kp-page-up) (:kp-decimal :kp-delete)))

(defparameter *kitty-keypad-equivalents*
  '((:kp-0 . #\0) (:kp-1 . #\1) (:kp-2 . #\2) (:kp-3 . #\3) (:kp-4 . #\4)
    (:kp-5 . #\5) (:kp-6 . #\6) (:kp-7 . #\7) (:kp-8 . #\8) (:kp-9 . #\9)
    (:kp-decimal . #\.) (:kp-divide . #\/) (:kp-multiply . #\*) (:kp-subtract . #\-)
    (:kp-add . #\+) (:kp-enter . :enter) (:kp-equal . #\=) (:kp-separator . #\,)
    (:kp-left . :left) (:kp-right . :right) (:kp-up . :up) (:kp-down . :down)
    (:kp-page-up . :page-up) (:kp-page-down . :page-down) (:kp-home . :home) (:kp-end . :end)
    (:kp-insert . :insert) (:kp-delete . :delete)))

;; Key, old receipt name, normal form, optional cursor key capability and
;; application form. Schema 1 used cursor *output* capabilities in normal
;; mode. Keep them only to verify what a sealed recording actually checked.
(defparameter *kitty-legacy-functional*
  '((:insert "kich1" "[2~") (:delete "kdch1" "[3~")
    (:page-up "kpp" "[5~") (:page-down "knp" "[6~")
    (:up "cuu1" "[A" "kcuu1" "OA") (:down "cud1" "[B" "kcud1" "OB")
    (:right "cuf1" "[C" "kcuf1" "OC") (:left "cub1" "[D" "kcub1" "OD")
    (:home "home" "[H" "khome" "OH") (:end nil "[F" "kend" "OF")
    (:f1 "kf1" "OP") (:f2 "kf2" "OQ") (:f3 "kf3" "OR") (:f4 "kf4" "OS")
    (:f5 "kf5" "[15~") (:f6 "kf6" "[17~") (:f7 "kf7" "[18~") (:f8 "kf8" "[19~")
    (:f9 "kf9" "[20~") (:f10 "kf10" "[21~") (:f11 "kf11" "[23~") (:f12 "kf12" "[24~")
    (:menu "kf16" "[29~") (:kp-begin nil "[E" "kbeg" "OE")))

(defparameter *kitty-modified-navigation-caps*
  '((:up . "kUP") (:down . "kDN") (:right . "kRIT") (:left . "kLFT")
    (:kp-begin . "kBEG") (:home . "kHOM") (:end . "kEND") (:insert . "kIC")
    (:delete . "kDC") (:page-up . "kPRV") (:page-down . "kNXT")))

(defparameter *kitty-modified-function-offsets* '((1 . 12) (4 . 24) (5 . 36) (2 . 48) (3 . 60)))

(defun kitty-modified-capability (key chord)
  (let ((prefix (cdr (assoc key *kitty-modified-navigation-caps*)))
        (offset (cdr (assoc chord *kitty-modified-function-offsets*)))
        (index (position key '(:f1 :f2 :f3 :f4 :f5 :f6 :f7 :f8 :f9 :f10 :f11 :f12))))
    (cond ((and prefix (<= 1 chord 6)) (format nil "~A~@[~D~]" prefix (unless (= chord 1) (1+ chord))))
          ((and index offset (< (+ index offset) 63)) (format nil "kf~D" (+ 1 offset index))))))

(defparameter *kitty-legacy-chords* '(0 4 2 1 5 3 6))

(defparameter *kitty-legacy-c0*
  '((:enter (13) (13) (27 13) (13) (13) (27 13) (27 13))
    (:escape (27) (27) (27 27) (27) (27) (27 27) (27 27))
    (:backspace (127) (8) (27 127) (127) (8) (27 127) (27 8))
    (:tab (9) (9) (27 9) (27 91 90) (27 91 90) (27 27 91 90) (27 9))
    (:space (32) (0) (27 32) (32) (0) (27 32) (27 0))))

(defparameter *kitty-us-text-keys*
  (append (loop for char across "abcdefghijklmnopqrstuvwxyz" collect
                (list (intern (string (char-upcase char)) :keyword) char (char-upcase char)))
          (loop for char across "0123456789" for shifted across ")!@#$%^&*(" collect
                (list (intern (format nil "DIGIT-~A" char) :keyword) char shifted))
          '((:space #\Space #\Space) (:grave #\` #\~) (:minus #\- #\_) (:equal #\= #\+)
            (:bracket-left #\[ #\{) (:bracket-right #\] #\}) (:backslash #\\ #\|)
            (:semicolon #\; #\:) (:apostrophe #\' #\") (:comma #\, #\<)
            (:period #\. #\>) (:slash #\/ #\?))))

(defparameter *kitty-legacy-control-map*
  (append (loop for char across "abcdefghijklmnopqrstuvwxyz" for byte from 1 collect (cons char byte))
          (pairlis (coerce " /0123456789?@[\\]^_~" 'list)
                   '(0 31 48 49 0 27 28 29 30 31 127 57 127 0 27 28 29 30 31 30))))

(defparameter *kitty-table-provenance*
  '((*kitty-functional-keys* . "Functional key definitions")
    (*kitty-modifier-bits* . "Modifiers")
    (*kitty-keypad-levels* . "Disambiguate escape codes")
    (*kitty-keypad-equivalents* . "Legacy functional keys")
    (*kitty-legacy-functional* . "Legacy functional keys")
    (*kitty-modified-navigation-caps* . "Legacy functional keys; kitty/terminfo.py at the source revision")
    (*kitty-modified-function-offsets* . "Legacy functional keys; kitty/terminfo.py at the source revision")
    (*kitty-legacy-c0* . "Legacy functional keys")
    (*kitty-legacy-chords* . "Legacy functional keys")
    (*kitty-us-text-keys* . "Legacy text keys")
    (*kitty-legacy-control-map* . "Legacy ctrl mapping of ASCII keys")))

(defun kitty-modifier-mask (modifiers)
  (reduce #'logior modifiers :key (lambda (mod) (or (cdr (assoc mod *kitty-modifier-bits*))
                                                   (error "Unknown kitty modifier ~S" mod)))
          :initial-value 0))

(defun kitty-escape-bytes (suffix)
  (cons 27 (map 'list #'char-code suffix)))

(defun kitty-csi-bytes (code final mask event shifted base text)
  (kitty-escape-bytes
   (with-output-to-string (stream)
     (write-char #\[ stream)
     (unless (and (= code 1) (zerop mask) (eq event :press) (not (or shifted base text)))
       (princ code stream))
     (when (or shifted base)
       (write-char #\: stream)
       (when shifted (princ shifted stream))
       (when base (format stream ":~D" base)))
     (cond ((not (eq event :press))
            (format stream ";~D:~D" (1+ mask) (ecase event (:explicit-press 1) (:repeat 2) (:release 3))))
           ((plusp mask) (format stream ";~D" (1+ mask)))
           (text (write-char #\; stream)))
     (when text (format stream ";~{~D~^:~}" (map 'list #'char-code text)))
     (write-char final stream))))

(defun kitty-modifier-key-p (key)
  (member key '(:shift-left :shift-right :control-left :control-right :alt-left :alt-right
                :super-left :super-right :hyper-left :hyper-right :meta-left :meta-right
                :iso-level3-shift :iso-level5-shift :caps-lock :scroll-lock :num-lock)))

(defun kitty-utf8-bytes (text)
  (coerce (sb-ext:string-to-octets text :external-format :utf-8) 'list))

(defconstant +keyboard-terminfo-schema+ 2)

(defun kitty-receipt-capability (receipt name)
  (when (and (member (getf receipt :schema) (list 1 +keyboard-terminfo-schema+))
             (eq :captured (getf receipt :status)))
    (cdr (assoc name (getf receipt :capabilities) :test #'equal))))

(defun kitty-unnamed-function-bytes (key chord receipt)
  ;; Legacy functional keys, lines 475–496. The numbered capabilities
  ;; end at kf63, partway through Shift+Alt. Only continue the protocol's
  ;; modifier rule when the base key and *every* named modified form in
  ;; this entry demonstrate it. Never fill a hole in a named capability.
  ;; In particular, a family using CSI 1;m R for F3 fails this condition.
  (let ((row (assoc key *kitty-legacy-functional*))
        (form (second (assoc key *kitty-functional-keys*))))
    (when (and (eql +keyboard-terminfo-schema+ (getf receipt :schema))
               (member chord '(3 6)) (null (kitty-modified-capability key chord))
               (member key '(:f1 :f2 :f3 :f4 :f5 :f6 :f7 :f8 :f9 :f10 :f11 :f12))
               (equal (kitty-receipt-capability receipt (second row)) (kitty-escape-bytes (third row))))
      (flet ((modified (mask)
               (kitty-csi-bytes (first form) (second form) mask :press nil nil nil)))
        (when (loop for mask in '(1 2 3 4 5)
                    for cap = (kitty-modified-capability key mask)
                    always (or (not cap) (equal (kitty-receipt-capability receipt cap) (modified mask))))
          (modified chord))))))

(defun kitty-normal-navigation-bytes (row bytes receipt)
  ;; terminfo(5) specifies the key while smkx is in force. Only undo
  ;; DECCKM for its exact SS3 form and a matched pair of mode switches.
  (let* ((enter (kitty-receipt-capability receipt "smkx"))
         (leave (kitty-receipt-capability receipt "rmkx"))
         (decckm (or (and (equal enter '(27 91 63 49 104)) (equal leave '(27 91 63 49 108)))
                     (and (equal enter '(27 91 63 49 104 27 61)) (equal leave '(27 91 63 49 108 27 62)))))
         (keypad-only (and (equal enter '(27 61)) (equal leave '(27 62)))))
    (cond ((and decckm (equal bytes (kitty-escape-bytes (fifth row))))
           (kitty-escape-bytes (third row)))
          ((and keypad-only (equal bytes (kitty-escape-bytes (third row)))) bytes)
          ;; The pinned tilde forms of Home and End are mode independent.
          ((and (or decckm keypad-only)
                (case (first row)
                  (:home (member bytes '((27 91 49 126) (27 91 55 126)) :test #'equal))
                  (:end (member bytes '((27 91 52 126) (27 91 56 126)) :test #'equal))))
           bytes))))

(defun kitty-key-event (key &key (flags 0) (level :unshifted) modifiers (event :press)
                              cursor-mode (origin t) terminfo
                              (layout-code nil) (shifted-code nil shifted-supplied-p) base-code
                              (text nil text-supplied-p))
  (let* ((level-row (assoc key *kitty-keypad-levels*))
         (logical (if (and level-row (eq level :num-lock-off)) (second level-row) key))
         (equivalent (cdr (assoc logical *kitty-keypad-equivalents*)))
         (keypad-text (and (characterp equivalent) (zerop flags)
                           (not (and origin (member logical '(:kp-1 :kp-2 :kp-3 :kp-4 :kp-5 :kp-6 :kp-7 :kp-8 :kp-separator))))
                           equivalent))
         (ascii (or (assoc logical *kitty-us-text-keys*)
                    (when keypad-text (list logical keypad-text keypad-text))))
         (functional (cdr (assoc logical *kitty-functional-keys*)))
         (state (kitty-modifier-mask modifiers))
         (mask (if (zerop flags) (logand 63 state) state))
         (chord (logand mask 63))
         (all (logbitp 3 flags))
         (disambiguate (logbitp 0 flags))
         (types (logbitp 1 flags))
         (alts (logbitp 2 flags))
         (shifted (if shifted-supplied-p shifted-code (and ascii (char-code (third ascii)))))
         (unshifted (or layout-code (and ascii (char-code (second ascii)))))
         (caps (and unshifted (<= (char-code #\a) unshifted (char-code #\z)) (logbitp 6 state)))
         (active-code (if (and shifted (not (eq (logbitp 0 chord) caps))) shifted unshifted))
         (legacy-key (if (and (not all) (not disambiguate) (keywordp equivalent) equivalent) equivalent logical))
         (committed (if text-supplied-p (when (plusp (length text)) text)
                        (when (and (member chord '(0 1)) (not (eq event :release)))
                          (cond (active-code (string (code-char active-code)))
                                ((characterp equivalent) (string equivalent)))))))
    (labels ((cell (allowed &key absent capability)
               (list :key key :logical-key logical :level level :flags flags :chord state :event event
                     :allowed (remove-duplicates allowed :test #'equal) :absent absent :terminfo capability))
             (suppressed (kind) (cell '(nil) :absent (list kind)))
             (csi (forms &key alternate-text)
               (let* ((shift (and alts alternate-text (logbitp 0 chord) (not (eql shifted unshifted)) shifted))
                      (base (and alts alternate-text (or base-code (unless (or origin layout-code) unshifted))))
                      (events (cond ((not types) '(:press))
                                    ((and (not origin) (eq event :press)) '(:press :explicit-press))
                                    (t (list event))))
                      (associated (and all (logbitp 4 flags) (not (eq event :release)) committed)))
                 (loop for (code final) in (if origin (subseq forms 0 1) forms) append
                   (loop for action in events append
                     (loop for shifted in (if (and shift (not origin)) (list shift nil) (list shift)) append
                       (loop for layout in (if (and base (not origin)) (list base nil) (list base)) collect
                         (kitty-csi-bytes code final mask action shifted layout associated)))))))
             (legacy (legacy-key)
               (let* ((row (assoc legacy-key *kitty-legacy-functional*))
                      (app (and cursor-mode (fourth row)))
                      (normal-key (and (fourth row) (not cursor-mode) (not origin)
                                       (eql +keyboard-terminfo-schema+ (getf terminfo :schema))))
                      (cap (if (or app normal-key) (fourth row) (second row)))
                      (suffix (if app (fifth row) (third row))))
                 (if (zerop chord)
                     (let* ((received (and cap (kitty-receipt-capability terminfo cap)))
                            (base (cond (origin (kitty-escape-bytes suffix))
                                        (normal-key (kitty-normal-navigation-bytes row received terminfo))
                                        (t received))))
                       (cell (when base
                               (cons base (unless origin (loop for (code final) in (rest (cdr (assoc legacy-key *kitty-functional-keys*)))
                                                              collect (kitty-csi-bytes code final 0 :press nil nil nil)))))
                             :capability (and (not origin) (or cap :unlisted))))
                     (let* ((forms (if (eq legacy-key :menu) '((29 #\~))
                                       (cdr (assoc legacy-key *kitty-functional-keys*))))
                            (name (kitty-modified-capability legacy-key chord))
                            (bytes (cond (origin (kitty-csi-bytes (caar forms) (cadar forms) chord :press nil nil nil))
                                         (name (kitty-receipt-capability terminfo name))
                                         (t (kitty-unnamed-function-bytes legacy-key chord terminfo)))))
                       (cell (when bytes
                               (cons bytes (unless origin (loop for (code final) in (rest forms) collect
                                             (kitty-csi-bytes code final chord :press nil nil nil)))))
                             :capability (unless origin (or name (and bytes :legacy-modifier) :unlisted)))))))
             (legacy-c0 (legacy-key)
               (let* ((column (position chord *kitty-legacy-chords*))
                      (row (assoc legacy-key *kitty-legacy-c0*))
                      (backspace (and (eq legacy-key :backspace) (not origin)))
                      (kbs (when backspace (kitty-receipt-capability terminfo "kbs")))
                      (bytes (nth (1+ column) row)))
                 (cell (cond ((not backspace) (list bytes))
                             ((member kbs '((8) (127)) :test #'equal)
                              (list (append (when (logbitp 1 chord) '(27))
                                            (if (logbitp 2 chord) (if (equal kbs '(8)) '(127) '(8)) kbs)))))
                       :capability (and backspace "kbs")))))
      (when (and committed (some (lambda (char) (or (< (char-code char) 32) (<= 127 (char-code char) 159))) committed))
        (error "Associated text must not contain control code points"))
      (unless (or functional unshifted) (error "No kitty expectation key ~S" key))
      (cond
        ((and (kitty-modifier-key-p logical) (not all)) (suppressed :modifier-key))
        ((and (eq event :release)
              (or (not types) (and (not all) (member legacy-key '(:enter :tab :backspace)))))
         (suppressed :release))
        ((and committed (not all) (not (eq event :release))) (cell (list (kitty-utf8-bytes committed))))
        ((and (not all) (not types) (not disambiguate)
              (assoc legacy-key *kitty-legacy-functional*))
         (legacy legacy-key))
        ((and (not all) (member legacy-key '(:enter :tab :backspace))
              (or (zerop chord) (and (not types) (not disambiguate) (member chord *kitty-legacy-chords*))))
         (legacy-c0 legacy-key))
        ((and (not all) (not types) (not disambiguate)
              (member chord *kitty-legacy-chords*) (assoc logical *kitty-legacy-c0*))
         (legacy-c0 logical))
        ((and (not all) (not types) (not disambiguate) ascii
              (or (member chord '(0 1 2 3 4 6))
                  (and origin (= chord 5) shifted (/= shifted unshifted)
                       (not (<= (char-code #\a) unshifted (char-code #\z))))))
         (let* ((code (if (and shifted (logbitp 0 chord)) shifted unshifted))
                (byte (if (logbitp 2 chord) (or (cdr (assoc (code-char code) *kitty-legacy-control-map*)) code) code)))
           (cell (list (append (when (logbitp 1 chord) '(27)) (list byte))))))
        ((and functional (not keypad-text))
         (cell (append (csi functional) (when (and (not origin) (zerop flags)
                                            (not (assoc logical *kitty-legacy-c0*))) (list nil)))))
        (t (cell (csi (list (list unshifted #\u)) :alternate-text t)))))))

(defun kitty-key-expectation (events &rest common-options)
  (let ((allowed (list nil)) (absent nil) (capabilities nil))
    (dolist (event events)
      (let* ((cell (apply #'kitty-key-event (first event) (append (rest event) common-options)))
             (suffixes (getf cell :allowed)))
        (when (getf cell :terminfo) (pushnew (getf cell :terminfo) capabilities :test #'equal))
        (when (getf cell :absent) (push (list (first event) (getf cell :absent)) absent))
        (setf allowed (loop for prefix in allowed append
                           (loop for suffix in suffixes collect (append prefix suffix))))))
    (list :allowed (remove-duplicates allowed :test #'equal) :absent (nreverse absent)
          :terminfo (nreverse capabilities))))

(defparameter *kitty-chord-keys*
  '((:shift :shift-left :shift-right) (:control :control-left :control-right)
    (:alt :alt-left :alt-right) (:super :super-left :super-right)
    (:hyper :hyper-right :hyper-left) (:meta :meta-right :meta-left)))

(defun kitty-keypad-key-p (key)
  (or (assoc key *kitty-keypad-equivalents*) (eq key :kp-begin)))

(defun kitty-tap-events (key modifiers locks)
  (let (active events)
    (flet ((emit (name &optional (event :press))
             (push (list name :modifiers active :event event) events)))
      (dolist (lock locks)
        (push lock active)
        (emit lock)
        (emit lock :release))
      (dolist (modifier modifiers)
        (push modifier active)
        (emit (second (assoc modifier *kitty-chord-keys*))))
      (let ((self (find-if (lambda (row) (member key (rest row))) *kitty-chord-keys*)))
        (when self (push (first self) active))
        (emit key)
        (when self (setf active (remove (first self) active :count 1)))
        (emit key :release))
      (dolist (modifier (reverse modifiers))
        (setf active (remove modifier active))
        (emit (second (assoc modifier *kitty-chord-keys*)) :release))
      (dolist (lock (reverse locks))
        (setf active (remove lock active))
        (emit lock)
        (emit lock :release)))
    (nreverse events)))

(defun kitty-tap-reference (expectation origin terminfo)
  (destructuring-bind (kind key flags modifiers &optional cursor-mode fixture locks) expectation
    (declare (ignore kind))
    (apply #'kitty-key-expectation (kitty-tap-events key modifiers locks)
           :flags flags :cursor-mode cursor-mode :origin origin :terminfo terminfo
           (cond ((eq fixture :second-group)
                  (list :level :group-2 :layout-code (char-code #\z) :base-code (char-code #\y)))
                 ((kitty-keypad-key-p key)
                  (list :level (if (member :num-lock locks) :num-lock-on :num-lock-off)))))))

(defun resolve-kitty-tap (expectation origin terminfo)
  (let* ((cell (kitty-tap-reference expectation origin terminfo))
         (forms (mapcar (lambda (bytes) (cons :bytes bytes)) (getf cell :allowed))))
    (cond ((rest forms) (cons :one-of forms))
          (forms (first forms)))))
