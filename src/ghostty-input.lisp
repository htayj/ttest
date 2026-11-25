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

(defparameter *ghostty-key-codes*
  '(
    (:digit-0 . 6)
    (:digit-1 . 7)
    (:digit-2 . 8)
    (:digit-3 . 9)
    (:digit-4 . 10)
    (:digit-5 . 11)
    (:digit-6 . 12)
    (:digit-7 . 13)
    (:digit-8 . 14)
    (:digit-9 . 15)
    (:a . 20)
    (:b . 21)
    (:c . 22)
    (:d . 23)
    (:e . 24)
    (:f . 25)
    (:g . 26)
    (:h . 27)
    (:i . 28)
    (:j . 29)
    (:k . 30)
    (:l . 31)
    (:m . 32)
    (:n . 33)
    (:o . 34)
    (:p . 35)
    (:q . 36)
    (:r . 37)
    (:s . 38)
    (:t . 39)
    (:u . 40)
    (:v . 41)
    (:w . 42)
    (:x . 43)
    (:y . 44)
    (:z . 45)
    (:alt-left . 51)
    (:backspace . 53)
    (:control-left . 56)
    (:enter . 58)
    (:super-left . 59)
    (:shift-left . 61)
    (:space . 63)
    (:tab . 64)
    (:delete . 68)
    (:end . 69)
    (:home . 71)
    (:insert . 72)
    (:page-down . 73)
    (:page-up . 74)
    (:down . 75)
    (:left . 76)
    (:right . 77)
    (:up . 78)
    (:kp-0 . 80)
    (:kp-1 . 81)
    (:kp-2 . 82)
    (:kp-3 . 83)
    (:kp-4 . 84)
    (:kp-5 . 85)
    (:kp-6 . 86)
    (:kp-7 . 87)
    (:kp-8 . 88)
    (:kp-9 . 89)
    (:kp-add . 90)
    (:kp-decimal . 95)
    (:kp-divide . 96)
    (:kp-enter . 97)
    (:kp-multiply . 104)
    (:kp-subtract . 107)
    (:escape . 120)
    (:f1 . 121)
    (:f2 . 122)
    (:f3 . 123)
    (:f4 . 124)
    (:f5 . 125)
    (:f6 . 126)
    (:f7 . 127)
    (:f8 . 128)
    (:f9 . 129)
    (:f10 . 130)
    (:f11 . 131)
    (:f12 . 132)
    (:f13 . 133)
    (:f14 . 134)
    (:f15 . 135)
    (:f16 . 136)
    (:f17 . 137)
    (:f18 . 138)
    (:f19 . 139)
    (:f20 . 140)
    (:f21 . 141)
    (:f22 . 142)
    (:f23 . 143)
    (:f24 . 144)
    (:f25 . 145)))

(defun ghostty-key-text (key mods)
  (let* ((name (symbol-name key))
         (base (cond ((= (length name) 1) (char-downcase (char name 0)))
                     ((and (= (length name) 7) (string= name "DIGIT-" :end1 6)) (char name 6))
                     ((eq key :space) #\Space)
                     ((and (= (length name) 4) (string= name "KP-" :end1 3)
                           (digit-char-p (char name 3))) (char name 3))
                     (t (case key (:kp-enter #\Return) (:kp-add #\+)
                              (:kp-subtract #\-) (:kp-multiply #\*)
                              (:kp-divide #\/) (:kp-decimal #\.))))))
    (when base
      (values (string (if (member :shift mods)
                          (if (digit-char-p base)
                              (char ")!@#$%^&*(" (digit-char-p base))
                              (char-upcase base))
                          base))
              (char-code base)))))

(defun ghostty-effective-modifiers (transport mods)
  (remove-duplicates
   (append mods
           (loop for (key) in (ghostty-vt-held-keys transport)
                 for mod = (case key (:shift-left :shift) (:control-left :control)
                                      (:alt-left :alt) (:super-left :super))
                 when mod collect mod))))

(defun ghostty-inject-key-event (transport key mods action)
  (setf mods (ghostty-effective-modifiers transport mods))
  (with-ghostty-handle (encoder %ghostty-key-encoder-new %ghostty-key-encoder-free
                                "creating a key encoder")
    (with-ghostty-handle (event %ghostty-key-event-new %ghostty-key-event-free
                              "creating a key event")
      (%ghostty-key-options encoder (ghostty-open-terminal transport))
      (%ghostty-key-code event (or (cdr (assoc key *ghostty-key-codes*))
                                  (transport-failure "Unknown library key ~S" key)))
      (%ghostty-key-action event action)
      (%ghostty-key-mods event (ghostty-modifiers mods))
      (%ghostty-key-consumed-mods event 0)
      (multiple-value-bind (text unshifted) (ghostty-key-text key mods)
        (when text
          (cffi:with-foreign-string (utf8 text :encoding :utf-8)
            (%ghostty-key-utf8 event utf8 (length text))
            (%ghostty-key-unshifted event unshifted)
            (ghostty-queue-input transport
                                 (lambda (buffer size written)
                                   (%ghostty-key-encode encoder event buffer size written)))))
        (unless text
          (ghostty-queue-input transport
                               (lambda (buffer size written)
                                 (%ghostty-key-encode encoder event buffer size written))))))))

(defun ghostty-inject-key (transport action)
  (let* ((key (getf action :key)) (mods (getf action :mods))
         (identity (list key mods)) (event (getf action :event :tap))
         (held (member identity (ghostty-vt-held-keys transport) :test #'equal)))
    (when (or (and (member event '(:up :repeat)) (not held))
              (and (eq event :down) held))
      (transport-failure "Unmatched library key hold/release"))
    (ecase event
      (:tap (ghostty-inject-key-event transport key mods 1)
            (ghostty-inject-key-event transport key mods 0))
      (:down (ghostty-inject-key-event transport key mods 1)
             (push identity (ghostty-vt-held-keys transport)))
      (:up (ghostty-inject-key-event transport key mods 0)
           (setf (ghostty-vt-held-keys transport)
                 (remove identity (ghostty-vt-held-keys transport) :test #'equal)))
      (:repeat (ghostty-inject-key-event transport key mods 2)))))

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
         (capability (case kind (:press :key) (:mouse :mouse) (:paste :paste)
                          (:focus :focus) (:resize :resize))))
    (when (getf action :locks)
      (return-from transport-inject
        '(:status :unavailable :observed (:input-source :library-api)
          :reason "Lock compound actions have no admitted library route")))
    (when (and capability (not (ghostty-input-available-p capability)))
      (return-from transport-inject
        (list :status :unavailable :observed (list :input-source :library-api)
              :reason (format nil "Pinned libghostty-vt ~A API unavailable: ~S"
                              capability (ghostty-input-diagnostics)))))
    (handler-case
        (progn
          (ghostty-open-terminal transport)
          (case kind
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
             (dolist (identity (ghostty-vt-held-keys transport))
               (ghostty-inject-key-event transport (first identity) (second identity) 0))
             (dolist (button (ghostty-vt-held-buttons transport))
               (ghostty-inject-mouse-event transport '(:at (:cell 1 1)) 1 button))
             (setf (ghostty-vt-held-keys transport) nil (ghostty-vt-held-buttons transport) nil))
            (:finish-case (ghostty-restore-case transport))
            (:finish-input nil)
            (otherwise (return-from transport-inject
                         '(:status :unavailable :observed (:input-source :library-api)
                           :reason "Unknown library action"))))
          (list :status :ok
                :observed (append (list :input-source :library-api
                                        :integration "encoder + terminal mode integration")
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
