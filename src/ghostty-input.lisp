(in-package #:ttest)

(cffi:defcstruct ghostty-mode-config
  (mode :uint16)
  (value (:boolean :uint8)))

(cffi:defcstruct ghostty-point-coordinate
  (x :uint16)
  (y :uint32))

(cffi:defcunion ghostty-point-value
  (coordinate (:struct ghostty-point-coordinate))
  (padding :uint64 :count 2))

(cffi:defcstruct ghostty-point
  (tag :int)
  (value (:union ghostty-point-value)))

(cffi:defcstruct ghostty-grid-ref
  (size :size)
  (node :pointer)
  (x :uint16)
  (y :uint16))

(cffi:defcstruct ghostty-mouse-position
  (x :float)
  (y :float))

(cffi:defcstruct ghostty-mouse-size
  (size :size)
  (screen-width :uint32)
  (screen-height :uint32)
  (cell-width :uint32)
  (cell-height :uint32)
  (padding-top :uint32)
  (padding-bottom :uint32)
  (padding-right :uint32)
  (padding-left :uint32))

(cffi:defcfun ("ghostty_key_encoder_new" %ghostty-key-encoder-new) :int
  (allocator :pointer) (out :pointer))
(cffi:defcfun ("ghostty_key_encoder_free" %ghostty-key-encoder-free) :void (encoder :pointer))
(cffi:defcfun ("ghostty_key_encoder_setopt_from_terminal" %ghostty-key-options) :void
  (encoder :pointer) (terminal :pointer))
(cffi:defcfun ("ghostty_key_encoder_encode" %ghostty-key-encode) :int
  (encoder :pointer) (event :pointer) (buffer :pointer) (size :size) (written :pointer))
(cffi:defcfun ("ghostty_key_event_new" %ghostty-key-event-new) :int
  (allocator :pointer) (out :pointer))
(cffi:defcfun ("ghostty_key_event_free" %ghostty-key-event-free) :void (event :pointer))
(cffi:defcfun ("ghostty_key_event_set_action" %ghostty-key-action) :void
  (event :pointer) (action :int))
(cffi:defcfun ("ghostty_key_event_set_key" %ghostty-key-code) :void
  (event :pointer) (key :int))
(cffi:defcfun ("ghostty_key_event_set_mods" %ghostty-key-mods) :void
  (event :pointer) (mods :uint16))
(cffi:defcfun ("ghostty_key_event_set_consumed_mods" %ghostty-key-consumed-mods) :void
  (event :pointer) (mods :uint16))
(cffi:defcfun ("ghostty_key_event_set_utf8" %ghostty-key-utf8) :void
  (event :pointer) (text :pointer) (length :size))
(cffi:defcfun ("ghostty_key_event_set_unshifted_codepoint" %ghostty-key-unshifted) :void
  (event :pointer) (codepoint :uint32))
(cffi:defcfun ("ghostty_mouse_encoder_new" %ghostty-mouse-encoder-new) :int
  (allocator :pointer) (out :pointer))
(cffi:defcfun ("ghostty_mouse_encoder_free" %ghostty-mouse-encoder-free) :void (encoder :pointer))
(cffi:defcfun ("ghostty_mouse_encoder_setopt_from_terminal" %ghostty-mouse-options) :void
  (encoder :pointer) (terminal :pointer))
(cffi:defcfun ("ghostty_mouse_encoder_setopt" %ghostty-mouse-option) :void
  (encoder :pointer) (option :int) (value :pointer))
(cffi:defcfun ("ghostty_mouse_encoder_reset" %ghostty-mouse-reset) :void (encoder :pointer))
(cffi:defcfun ("ghostty_mouse_encoder_encode" %ghostty-mouse-encode) :int
  (encoder :pointer) (event :pointer) (buffer :pointer) (size :size) (written :pointer))
(cffi:defcfun ("ghostty_mouse_event_new" %ghostty-mouse-event-new) :int
  (allocator :pointer) (out :pointer))
(cffi:defcfun ("ghostty_mouse_event_free" %ghostty-mouse-event-free) :void (event :pointer))
(cffi:defcfun ("ghostty_mouse_event_set_action" %ghostty-mouse-action) :void
  (event :pointer) (action :int))
(cffi:defcfun ("ghostty_mouse_event_set_button" %ghostty-mouse-button) :void
  (event :pointer) (button :int))
(cffi:defcfun ("ghostty_mouse_event_set_mods" %ghostty-mouse-mods) :void
  (event :pointer) (mods :uint16))
(cffi:defcfun ("ghostty_mouse_event_set_position" %ghostty-mouse-position) :void
  (event :pointer) (position (:struct ghostty-mouse-position)))
(cffi:defcfun ("ghostty_paste_encode" %ghostty-paste-encode) :int
  (data :pointer) (length :size) (bracketed (:boolean :uint8))
  (buffer :pointer) (size :size) (written :pointer))
(cffi:defcfun ("ghostty_focus_encode" %ghostty-focus-encode) :int
  (event :int) (buffer :pointer) (size :size) (written :pointer))
(cffi:defcfun ("ghostty_terminal_resize" %ghostty-resize) :int
  (terminal :pointer) (cols :uint16) (rows :uint16) (cell-width :uint32) (cell-height :uint32))
(cffi:defcfun ("ghostty_terminal_grid_ref" %ghostty-grid-ref) :int
  (terminal :pointer) (point (:struct ghostty-point)) (ref :pointer))
(cffi:defcfun ("ghostty_grid_ref_cell" %ghostty-grid-ref-cell) :int
  (ref :pointer) (cell :pointer))
(cffi:defcfun ("ghostty_grid_ref_hyperlink_uri" %ghostty-link-uri) :int
  (ref :pointer) (buffer :pointer) (size :size) (written :pointer))

(defparameter *ghostty-input-symbols*
  '((:key "ghostty_key_encoder_new" "ghostty_key_encoder_free"
     "ghostty_key_encoder_setopt_from_terminal" "ghostty_key_encoder_encode"
     "ghostty_key_event_new" "ghostty_key_event_free" "ghostty_key_event_set_action"
     "ghostty_key_event_set_key" "ghostty_key_event_set_mods"
     "ghostty_key_event_set_consumed_mods" "ghostty_key_event_set_utf8"
     "ghostty_key_event_set_unshifted_codepoint")
    (:mouse "ghostty_mouse_encoder_new" "ghostty_mouse_encoder_free"
     "ghostty_mouse_encoder_setopt_from_terminal" "ghostty_mouse_encoder_setopt"
     "ghostty_mouse_encoder_reset" "ghostty_mouse_encoder_encode"
     "ghostty_mouse_event_new" "ghostty_mouse_event_free" "ghostty_mouse_event_set_action"
     "ghostty_mouse_event_set_button" "ghostty_mouse_event_set_mods"
     "ghostty_mouse_event_set_position")
    (:paste "ghostty_paste_encode" "ghostty_terminal_get")
    (:focus "ghostty_focus_encode" "ghostty_terminal_get")
    (:resize "ghostty_terminal_resize")
    (:hyperlink "ghostty_terminal_grid_ref" "ghostty_grid_ref_cell"
     "ghostty_cell_get" "ghostty_grid_ref_hyperlink_uri")))

(defun ghostty-input-diagnostics ()
  (loop for (capability . symbols) in *ghostty-input-symbols*
        for missing = (remove-if (lambda (name) (cffi:foreign-symbol-pointer name)) symbols)
        collect (list :capability capability :available (null missing) :missing missing)))

(defun ghostty-input-available-p (capability)
  (getf (find capability (ghostty-input-diagnostics) :key (lambda (item) (getf item :capability)))
        :available))

(defmethod transport-input-capabilities ((transport ghostty-vt-transport))
  (declare (ignore transport))
  (append (when (ghostty-input-available-p :key) '(:key :key-repeat))
          (when (ghostty-input-available-p :mouse) '(:mouse :mouse-pixel))
          (when (ghostty-input-available-p :paste) '(:paste-primary :paste-clipboard))
          (when (ghostty-input-available-p :focus) '(:focus))
          (when (ghostty-input-available-p :resize) '(:resize))
          (when (ghostty-input-available-p :hyperlink) '(:hyperlink))))

(defun ghostty-mode-p (transport mode)
  (cffi:with-foreign-object (config '(:struct ghostty-mode-config))
    (setf (cffi:foreign-slot-value config '(:struct ghostty-mode-config) 'mode) mode)
    (ghostty-check (%ghostty-terminal-get (ghostty-open-terminal transport) :mode config)
                   "reading an input mode")
    (cffi:foreign-slot-value config '(:struct ghostty-mode-config) 'value)))

(defun ghostty-encoded-octets (encoder)
  (cffi:with-foreign-objects ((buffer :uint8 131104) (written :size))
    (ghostty-check (funcall encoder buffer 131104 written) "encoding input")
    (let ((length (cffi:mem-ref written :size)))
      (unless (<= length 131104) (transport-failure "Invalid libghostty-vt encoded length"))
      (foreign-octets buffer length))))

(defun ghostty-queue-input (transport encoder)
  (let ((octets (ghostty-encoded-octets encoder)))
    (when (plusp (length octets)) (push octets (ghostty-vt-replies-reversed transport)))))

(defun ghostty-modifiers (mods)
  (let ((mask 0))
    (dolist (mod mods mask)
      (setf mask (logior mask (ecase mod (:shift 1) (:control 2) (:alt 4) (:super 8)))))))

(defparameter *ghostty-header-revision* "22d13172cde98a0a4dda05d3d6a3fcb0dd8ed018")

(defparameter *ghostty-key-enum*
  '(:unidentified :backquote :backslash :bracket-left :bracket-right :comma
    :digit-0 :digit-1 :digit-2 :digit-3 :digit-4 :digit-5 :digit-6 :digit-7 :digit-8 :digit-9
    :equal :intl-backslash :intl-ro :intl-yen
    :a :b :c :d :e :f :g :h :i :j :k :l :m :n :o :p :q :r :s :t :u :v :w :x :y :z
    :minus :period :quote :semicolon :slash
    :alt-left :alt-right :backspace :caps-lock :context-menu :control-left :control-right :enter
    :meta-left :meta-right :shift-left :shift-right :space :tab :convert :kana-mode :non-convert
    :delete :end :help :home :insert :page-down :page-up
    :arrow-down :arrow-left :arrow-right :arrow-up
    :num-lock :numpad-0 :numpad-1 :numpad-2 :numpad-3 :numpad-4 :numpad-5 :numpad-6 :numpad-7
    :numpad-8 :numpad-9 :numpad-add :numpad-backspace :numpad-clear :numpad-clear-entry
    :numpad-comma :numpad-decimal :numpad-divide :numpad-enter :numpad-equal :numpad-memory-add
    :numpad-memory-clear :numpad-memory-recall :numpad-memory-store :numpad-memory-subtract
    :numpad-multiply :numpad-paren-left :numpad-paren-right :numpad-subtract :numpad-separator
    :numpad-up :numpad-down :numpad-right :numpad-left :numpad-begin :numpad-home :numpad-end
    :numpad-insert :numpad-delete :numpad-page-up :numpad-page-down
    :escape :f1 :f2 :f3 :f4 :f5 :f6 :f7 :f8 :f9 :f10 :f11 :f12 :f13 :f14 :f15 :f16 :f17 :f18
    :f19 :f20 :f21 :f22 :f23 :f24 :f25 :fn :fn-lock :print-screen :scroll-lock :pause
    :browser-back :browser-favorites :browser-forward :browser-home :browser-refresh
    :browser-search :browser-stop :eject :launch-app-1 :launch-app-2 :launch-mail
    :media-play-pause :media-select :media-stop :media-track-next :media-track-previous
    :power :sleep :audio-volume-down :audio-volume-mute :audio-volume-up :wake-up
    :copy :cut :paste))

(defparameter *ghostty-key-map*
  (append
   (loop for char across "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
         for key = (intern (string char) :keyword) collect (cons key key))
   (loop for n below 10
         for digit = (intern (format nil "DIGIT-~D" n) :keyword)
         collect (cons digit digit)
         collect (cons (intern (format nil "KP-~D" n) :keyword) (intern (format nil "NUMPAD-~D" n) :keyword)))
   (loop for n from 1 to 25 for key = (intern (format nil "F~D" n) :keyword) collect (cons key key))
   '((:space . :space) (:tab . :tab) (:enter . :enter) (:escape . :escape) (:backspace . :backspace)
     (:up . :arrow-up) (:down . :arrow-down) (:left . :arrow-left) (:right . :arrow-right)
     (:home . :home) (:end . :end) (:insert . :insert) (:delete . :delete)
     (:page-up . :page-up) (:page-down . :page-down)
     (:kp-enter . :numpad-enter) (:kp-add . :numpad-add) (:kp-subtract . :numpad-subtract)
     (:kp-multiply . :numpad-multiply) (:kp-divide . :numpad-divide) (:kp-decimal . :numpad-decimal)
     (:kp-equal . :numpad-equal) (:kp-separator . :numpad-separator)
     (:kp-left . :numpad-left) (:kp-right . :numpad-right) (:kp-up . :numpad-up) (:kp-down . :numpad-down)
     (:kp-page-up . :numpad-page-up) (:kp-page-down . :numpad-page-down)
     (:kp-home . :numpad-home) (:kp-end . :numpad-end) (:kp-insert . :numpad-insert)
     (:kp-delete . :numpad-delete) (:kp-begin . :numpad-begin)
     (:shift-left . :shift-left) (:shift-right . :shift-right)
     (:control-left . :control-left) (:control-right . :control-right)
     (:alt-left . :alt-left) (:alt-right . :alt-right)
     (:super-left . :meta-left) (:super-right . :meta-right)
     (:caps-lock . :caps-lock) (:num-lock . :num-lock) (:scroll-lock . :scroll-lock)
     (:print-screen . :print-screen) (:pause . :pause) (:menu . :context-menu)
     (:media-play-pause . :media-play-pause) (:media-stop . :media-stop)
     (:media-track-next . :media-track-next) (:media-track-previous . :media-track-previous)
     (:lower-volume . :audio-volume-down) (:raise-volume . :audio-volume-up)
     (:mute-volume . :audio-volume-mute)
     (:grave . :backquote) (:minus . :minus) (:equal . :equal) (:bracket-left . :bracket-left)
     (:bracket-right . :bracket-right) (:backslash . :backslash) (:semicolon . :semicolon)
     (:apostrophe . :quote) (:comma . :comma) (:period . :period) (:slash . :slash))))

(defparameter *ghostty-inexpressible-keys*
  (append (loop for n from 26 to 35 collect (intern (format nil "F~D" n) :keyword))
          '(:media-play :media-pause :media-reverse :media-fast-forward :media-rewind :media-record
            :hyper-left :hyper-right :meta-left :meta-right :iso-level3-shift :iso-level5-shift)))

(defparameter *ghostty-key-codes*
  (loop for (key . name) in *ghostty-key-map*
        collect (cons key (or (position name *ghostty-key-enum*)
                              (error "No GhosttyKey ~S for ~S" name key)))))

(defparameter *ghostty-mod-bits*
  '((:shift . 1) (:control . 2) (:alt . 4) (:super . 8) (:caps-lock . 16) (:num-lock . 32)))

(defparameter *ghostty-mod-side-bits* '((:shift . 64) (:control . 128) (:alt . 256) (:super . 512)))

(defparameter *ghostty-modifier-keys*
  '((:shift-left :shift nil) (:shift-right :shift t) (:control-left :control nil)
    (:control-right :control t) (:alt-left :alt nil) (:alt-right :alt t)
    (:super-left :super nil) (:super-right :super t)))

(defun ghostty-key-code (key)
  (cdr (assoc key *ghostty-key-codes*)))

(defun ghostty-action-inexpressible (action &optional transport)
  (case (getf action :kind)
    (:keyboard-fixture
     (unless (eq :second-group (getf action :name))
       (format nil "The pinned libghostty-vt key API (~A) takes layout, keymap and repeat from its caller; no ~(~A~) fixture is defined on the library route"
               (subseq *ghostty-header-revision* 0 8) (getf action :name))))
    (:press
     (let ((key (getf action :key))
           (extra (remove-if-not (lambda (mod) (member mod '(:hyper :meta))) (getf action :mods))))
       (cond ((and transport (ghostty-vt-second-group transport)
                   (not (member key '(:y :z))))
              "The library's German layout fixture maps only the US Y and Z positions")
             ((not (ghostty-key-code key))
              (format nil "No GhosttyKey for ~(~A~) in the pinned libghostty-vt header (~A)"
                      key (subseq *ghostty-header-revision* 0 8)))
             ((member key '(:caps-lock :num-lock))
              (format nil "The library has no lock state outside the lock compound action; ~(~A~) is pressed only through :locks"
                      key))
             (extra
              (format nil "GhosttyMods in the pinned libghostty-vt header (~A) has no ~{~(~A~)~^ or ~} bit"
                      (subseq *ghostty-header-revision* 0 8) extra)))))))

(defmethod transport-action-unavailable-reason ((transport ghostty-vt-transport) action)
  (ghostty-action-inexpressible action transport))

(defun ghostty-mod-mask (mods)
  (loop for (mod . bit) in *ghostty-mod-bits* when (member mod mods) sum bit))

(defun ghostty-key-event-mods (transport key mods action locks)
  (let ((sources (append (mapcar (lambda (mod) (cons mod nil)) mods)
                         (loop for (held) in (ghostty-vt-held-keys transport)
                               for row = (assoc held *ghostty-modifier-keys*)
                               when row collect (cons (second row) (third row)))
                         (let ((row (assoc key *ghostty-modifier-keys*)))
                           (when (and row (/= action 0)) (list (cons (second row) (third row))))))))
    (+ (ghostty-mod-mask (append (mapcar #'car sources) locks))
       (loop for (mod . bit) in *ghostty-mod-side-bits*
             for from = (remove mod sources :key #'car :test-not #'eq)
             when (and from (every #'cdr from)) sum bit))))

(defun ghostty-key-text (key shift caps)
  (let ((row (assoc key *kitty-us-text-keys*))
        (keypad (cdr (assoc key *kitty-keypad-equivalents*))))
    (cond (row
           (destructuring-bind (unshifted shifted) (rest row)
             (let ((letter (alpha-char-p unshifted)))
               (values (string (if (if letter (not (eq (not shift) (not caps))) shift) shifted unshifted))
                       (char-code unshifted)
                       (append (when (and shift (char/= unshifted shifted)) '(:shift))
                               (when (and caps letter) '(:caps-lock)))))))
          ((characterp keypad) (values (string keypad) (char-code keypad) nil)))))

(defun ghostty-effective-modifiers (transport mods)
  (remove-duplicates
   (append mods
           (loop for (key) in (ghostty-vt-held-keys transport)
                 for row = (assoc key *ghostty-modifier-keys*)
                 when row collect (second row)))))

(defun ghostty-inject-key-event (transport key mods action &optional locks explicit-text)
  (let* ((code (or (ghostty-key-code key) (transport-failure "Unknown library key ~S" key)))
         (mask (ghostty-key-event-mods transport key mods action locks)))
    (multiple-value-bind (text unshifted consumed)
        (if explicit-text
            (values-list explicit-text)
            ;; The library caller supplies the text and unshifted codepoint.
            ;; Keep the physical GhosttyKey above unchanged. The encoder
            ;; decides which alternate codes to emit from those two inputs.
            (ghostty-key-text (if (ghostty-vt-second-group transport)
                                  (case key (:y :z) (:z :y) (otherwise key))
                                  key)
                              (logbitp 0 mask) (member :caps-lock locks)))
      (with-ghostty-handle (encoder %ghostty-key-encoder-new %ghostty-key-encoder-free
                                    "creating a key encoder")
        (with-ghostty-handle (event %ghostty-key-event-new %ghostty-key-event-free
                                  "creating a key event")
          (%ghostty-key-options encoder (ghostty-open-terminal transport))
          (%ghostty-key-code event code)
          (%ghostty-key-action event action)
          (%ghostty-key-mods event mask)
          (%ghostty-key-consumed-mods event (ghostty-mod-mask consumed))
          (let ((octets (if text (sb-ext:string-to-octets text :external-format :utf-8)
                            (make-array 0 :element-type '(unsigned-byte 8)))))
            (cffi:with-foreign-object (utf8 :uint8 (max 1 (length octets)))
              (dotimes (index (length octets))
                (setf (cffi:mem-aref utf8 :uint8 index) (aref octets index)))
              (when text (%ghostty-key-utf8 event utf8 (length octets)))
              (when unshifted (%ghostty-key-unshifted event unshifted))
              (ghostty-queue-input transport
                                   (lambda (buffer size written)
                                     (%ghostty-key-encode encoder event buffer size written))))))))))

(defun ghostty-inject-key (transport action)
  (let* ((key (getf action :key)) (mods (getf action :mods)) (locks (getf action :locks))
         (identity (list key mods)) (event (getf action :event :tap))
         (held (member identity (ghostty-vt-held-keys transport) :test #'equal))
         (active nil))
    (when (or (and (member event '(:up :repeat)) (not held))
              (and (eq event :down) held))
      (transport-failure "Unmatched library key hold/release"))
    (when (and locks (not (eq event :tap)))
      (transport-failure "Library lock compound actions are taps only"))
    (flet ((tap-lock (lock)
             (ghostty-inject-key-event transport lock nil 1 active)
             (ghostty-inject-key-event transport lock nil 0 active)))
      (dolist (lock locks)
        (push lock active)
        (tap-lock lock))
      (ecase event
        (:tap (ghostty-inject-key-event transport key mods 1 active)
              (ghostty-inject-key-event transport key mods 0 active))
        (:down (ghostty-inject-key-event transport key mods 1)
               (push identity (ghostty-vt-held-keys transport)))
        (:up (setf (ghostty-vt-held-keys transport)
                   (remove identity (ghostty-vt-held-keys transport) :test #'equal :count 1))
             (ghostty-inject-key-event transport key mods 0))
        (:repeat (ghostty-inject-key-event transport key mods 2)))
      (dolist (lock (reverse locks))
        (setf active (remove lock active))
        (tap-lock lock)))))

(defun ghostty-mouse-encoder (transport)
  (or (ghostty-vt-mouse-encoder transport)
      (setf (ghostty-vt-mouse-encoder transport)
            (ghostty-new-handle #'%ghostty-mouse-encoder-new "creating a mouse encoder"))))

(defun ghostty-inject-mouse-event (transport action event-code button)
  (transport-dimensions transport)
  (let* ((encoder (ghostty-mouse-encoder transport))
         (cw (ghostty-vt-cell-width transport)) (ch (ghostty-vt-cell-height transport))
         (at (getf action :at))
         (x (ecase (first at) (:cell (+ (* (1- (third at)) cw) (/ cw 2))) (:pixel (second at))))
         (y (ecase (first at) (:cell (+ (* (1- (second at)) ch) (/ ch 2))) (:pixel (third at)))))
    (unless (and (<= 0 x) (< x (* cw (ghostty-vt-cols transport)))
                 (<= 0 y) (< y (* ch (ghostty-vt-rows transport))))
      (transport-failure "Library mouse coordinates outside the text grid"))
    (%ghostty-mouse-options encoder (ghostty-open-terminal transport))
    (cffi:with-foreign-objects ((size '(:struct ghostty-mouse-size)) (held '(:boolean :uint8)))
      (loop for slot in '(size screen-width screen-height cell-width cell-height
                         padding-top padding-bottom padding-right padding-left)
            for value in (list (cffi:foreign-type-size '(:struct ghostty-mouse-size))
                               (* cw (ghostty-vt-cols transport)) (* ch (ghostty-vt-rows transport))
                               cw ch 0 0 0 0)
            do (setf (cffi:foreign-slot-value size '(:struct ghostty-mouse-size) slot) value))
      (setf (cffi:mem-ref held '(:boolean :uint8)) (not (null (ghostty-vt-held-buttons transport))))
      (%ghostty-mouse-option encoder 2 size)
      (%ghostty-mouse-option encoder 3 held))
    (with-ghostty-handle (event %ghostty-mouse-event-new %ghostty-mouse-event-free
                              "creating a mouse event")
      (%ghostty-mouse-action event event-code)
      (when button (%ghostty-mouse-button event button))
      (%ghostty-mouse-mods event (ghostty-modifiers (ghostty-effective-modifiers transport (getf action :mods))))
      (%ghostty-mouse-position event (list 'x (float x 1.0) 'y (float y 1.0)))
      (ghostty-queue-input transport
                           (lambda (buffer size written)
                             (sb-int:with-float-traps-masked (:invalid)
                               (%ghostty-mouse-encode encoder event buffer size written)))))))

(defun ghostty-inject-mouse (transport action)
  (let* ((event (getf action :event))
         (button (case (getf action :button) (:left 1) (:middle 3) (:right 2)))
         (held (member button (ghostty-vt-held-buttons transport))))
    (when (or (and (eq event :up) (not held)) (and (eq event :down) held))
      (transport-failure "Unmatched library mouse hold/release"))
    (ecase event
      (:move (ghostty-inject-mouse-event transport action 2 (first (ghostty-vt-held-buttons transport))))
      (:down (ghostty-inject-mouse-event transport action 0 button)
             (push button (ghostty-vt-held-buttons transport)))
      (:up (ghostty-inject-mouse-event transport action 1 button)
           (setf (ghostty-vt-held-buttons transport) (remove button (ghostty-vt-held-buttons transport))))
      (:click (ghostty-inject-mouse-event transport action 0 button)
              (ghostty-inject-mouse-event transport action 1 button))
      (:wheel-up (ghostty-inject-mouse-event transport action 0 4))
      (:wheel-down (ghostty-inject-mouse-event transport action 0 5)))))

(defun ghostty-terminal-number (transport data type)
  (cffi:with-foreign-object (out type)
    (ghostty-check (%ghostty-terminal-get (ghostty-open-terminal transport) data out)
                   "reading library geometry")
    (cffi:mem-ref out type)))

(defmethod transport-dimensions ((transport ghostty-vt-transport))
  (list :rows (setf (ghostty-vt-rows transport) (ghostty-terminal-number transport :rows :uint16))
        :cols (setf (ghostty-vt-cols transport) (ghostty-terminal-number transport :cols :uint16))
        :pixel-width (ghostty-terminal-number transport :width-px :uint32)
        :pixel-height (ghostty-terminal-number transport :height-px :uint32)))

(defun ghostty-restore-case (transport)
  (let ((baseline (ghostty-vt-baseline-dimensions transport)))
    (unless baseline (transport-failure "Library startup geometry was not measured"))
    (let ((ack (transport-inject transport '(:kind :release-all))))
      (unless (eq :ok (getf ack :status))
        (transport-failure "Library input release failed: ~A" (getf ack :reason))))
    (unless (equal baseline (transport-dimensions transport))
      (unless (ghostty-input-available-p :resize)
        (transport-failure "Library geometry restoration API unavailable"))
      (ghostty-check (%ghostty-resize (ghostty-open-terminal transport)
                                    (getf baseline :cols) (getf baseline :rows)
                                    (ghostty-vt-cell-width transport) (ghostty-vt-cell-height transport))
                     "restoring library startup geometry"))
    (unless (equal baseline (transport-dimensions transport))
      (transport-failure "Library startup geometry restoration did not match readback"))
    (let ((ack (transport-inject transport '(:kind :focus :target :terminal))))
      (unless (eq :ok (getf ack :status))
        (transport-failure "Library focus restoration failed: ~A" (getf ack :reason))))))

(defmethod transport-finish-case ((transport ghostty-vt-transport))
  (transport-inject transport '(:kind :finish-case)))

(defun ghostty-inject-paste (transport text)
  (let ((octets (babel:string-to-octets text :encoding :utf-8)))
    (when (or (> (length octets) 65536) (position 0 octets))
      (transport-failure "Invalid library paste payload"))
    (cffi:with-foreign-object (data :uint8 (max 1 (length octets)))
      (dotimes (i (length octets)) (setf (cffi:mem-aref data :uint8 i) (aref octets i)))
      (ghostty-queue-input transport
                           (lambda (buffer size written)
                             (%ghostty-paste-encode data (length octets) (ghostty-mode-p transport 2004)
                                                    buffer size written))))))

(defmethod transport-inject ((transport ghostty-vt-transport) action)
  (let* ((kind (getf action :kind))
         (capability (case kind ((:press :keyboard-fixture) :key) (:mouse :mouse) (:paste :paste)
                          (:focus :focus) (:resize :resize))))
    (let ((reason (ghostty-action-inexpressible action transport)))
      (when reason
        (return-from transport-inject
          (list :status :unavailable :observed '(:input-source :library-api) :reason reason))))
    (when (and capability (not (ghostty-input-available-p capability)))
      (return-from transport-inject
        (list :status :unavailable :observed (list :input-source :library-api)
              :reason (format nil "Pinned libghostty-vt ~A API unavailable: ~S"
                              capability (ghostty-input-diagnostics)))))
    (handler-case
        (progn
          (ghostty-open-terminal transport)
          (case kind
            (:keyboard-fixture
             (when (or (ghostty-vt-held-keys transport) (ghostty-vt-second-group transport))
               (transport-failure "Cannot change the library layout with a held key or active fixture"))
             (setf (ghostty-vt-second-group transport) t))
            (:press (ghostty-inject-key transport action))
            (:mouse (ghostty-inject-mouse transport action))
            (:paste (ghostty-inject-paste transport (getf action :text)))
            (:focus
             (let ((focused (ecase (getf action :target) (:terminal t) (:sink nil))))
               (unless (eq focused (ghostty-vt-focused transport))
                 (when (ghostty-mode-p transport 1004)
                   (ghostty-queue-input transport
                                        (lambda (buffer size written)
                                          (%ghostty-focus-encode (if focused 0 1) buffer size written))))
                 (setf (ghostty-vt-focused transport) focused))))
            (:resize
             (let ((rows (getf action :rows)) (cols (getf action :cols)))
               (unless (and (typep rows '(integer 1 200)) (typep cols '(integer 1 300)))
                 (transport-failure "Invalid library resize dimensions"))
               (ghostty-check (%ghostty-resize (ghostty-open-terminal transport) cols rows
                                             (ghostty-vt-cell-width transport)
                                             (ghostty-vt-cell-height transport)) "resizing the terminal")
               (transport-dimensions transport)))
            (:release-all
             (loop while (ghostty-vt-held-keys transport)
                   do (destructuring-bind (key mods) (pop (ghostty-vt-held-keys transport))
                        (ghostty-inject-key-event transport key mods 0)))
             (dolist (button (ghostty-vt-held-buttons transport))
               (ghostty-inject-mouse-event transport '(:at (:cell 1 1)) 1 button))
             (setf (ghostty-vt-held-keys transport) nil (ghostty-vt-held-buttons transport) nil
                   (ghostty-vt-second-group transport) nil))
            (:finish-case (ghostty-restore-case transport))
            (:finish-input nil)
            (otherwise (return-from transport-inject
                         '(:status :unavailable :observed (:input-source :library-api)
                           :reason "Unknown library action"))))
          (list :status :ok
                :observed (append (list :input-source :library-api
                                        :integration "encoder + terminal mode integration")
                                  (when (ghostty-vt-second-group transport)
                                    '(:fixture :second-group :layout :de))
                                  (when (member kind '(:resize :finish-case))
                                    (transport-dimensions transport)))))
      (error (condition)
        (list :status :error :observed '(:input-source :library-api)
              :reason (princ-to-string condition))))))

(defmethod transport-open :before ((transport ghostty-vt-transport))
  (unless (and (typep (ghostty-vt-rows transport) '(integer 1 65535))
               (typep (ghostty-vt-cols transport) '(integer 1 65535))
               (typep (ghostty-vt-cell-width transport) '(integer 1 65535))
               (typep (ghostty-vt-cell-height transport) '(integer 1 65535)))
    (transport-failure "Invalid library grid or cell geometry")))

(defmethod transport-open :after ((transport ghostty-vt-transport))
  (when (ghostty-input-available-p :resize)
    (ghostty-check (%ghostty-resize (ghostty-open-terminal transport)
                                  (ghostty-vt-cols transport) (ghostty-vt-rows transport)
                                  (ghostty-vt-cell-width transport) (ghostty-vt-cell-height transport))
                   "initializing library cell geometry"))
  (setf (ghostty-vt-baseline-dimensions transport) (transport-dimensions transport)))

(defmethod transport-close :before ((transport ghostty-vt-transport))
  (when (ghostty-vt-mouse-encoder transport)
    (%ghostty-mouse-encoder-free (ghostty-vt-mouse-encoder transport))
    (setf (ghostty-vt-mouse-encoder transport) nil))
  (setf (ghostty-vt-held-keys transport) nil (ghostty-vt-held-buttons transport) nil
        (ghostty-vt-second-group transport) nil
        (ghostty-vt-focused transport) t (ghostty-vt-replies-reversed transport) nil))

(defun ghostty-cell-link-text (ref)
  (cffi:with-foreign-object (written :size)
    (let ((result (%ghostty-link-uri ref (cffi:null-pointer) 0 written)))
      (unless (member result '(0 -3)) (ghostty-check result "measuring a cell hyperlink"))
      (let ((length (cffi:mem-ref written :size)))
        (cffi:with-foreign-object (buffer :uint8 (max 1 length))
          (ghostty-check (%ghostty-link-uri ref buffer length written) "reading a cell hyperlink")
          (babel:octets-to-string (foreign-octets buffer (cffi:mem-ref written :size))
                                 :encoding :utf-8))))))

(defmethod transport-cell-link ((transport ghostty-vt-transport) row col)
  (unless (ghostty-input-available-p :hyperlink)
    (return-from transport-cell-link (values nil nil)))
  (transport-dimensions transport)
  (unless (and (typep row '(integer 1)) (<= row (ghostty-vt-rows transport))
               (typep col '(integer 1)) (<= col (ghostty-vt-cols transport)))
    (transport-failure "Hyperlink cell outside the text grid"))
  (cffi:with-foreign-objects ((ref '(:struct ghostty-grid-ref)) (cell :uint64)
                            (linked '(:boolean :uint8)))
    (setf (cffi:foreign-slot-value ref '(:struct ghostty-grid-ref) 'size)
          (cffi:foreign-type-size '(:struct ghostty-grid-ref)))
    (ghostty-check (%ghostty-grid-ref (ghostty-open-terminal transport)
                                    (list 'tag 1 'value (list 'coordinate (list 'x (1- col) 'y (1- row)))) ref)
                   "resolving a hyperlink cell")
    (ghostty-check (%ghostty-grid-ref-cell ref cell) "reading a hyperlink cell")
    (ghostty-check (%ghostty-cell-get (cffi:mem-ref cell :uint64) :has-hyperlink linked)
                   "reading the per-cell hyperlink flag")
    (if (cffi:mem-ref linked '(:boolean :uint8))
        (values (ghostty-cell-link-text ref) t)
        (values nil t))))
