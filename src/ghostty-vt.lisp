(in-package #:ttest)

(eval-when (:compile-toplevel :load-toplevel :execute)
  (defparameter *ghostty-vt-library-variable* "TTEST_LIBGHOSTTY_VT")

  (defun ghostty-vt-library ()
    (or (uiop:getenv *ghostty-vt-library-variable*) "libghostty-vt.so.0"))

  (defun load-ghostty-vt-library ()
    (handler-case (cffi:load-foreign-library (ghostty-vt-library))
      (cffi:load-foreign-library-error (condition)
        (error 'transport-error
               :message (format nil "Cannot load libghostty-vt from ~A (set ~A to its path): ~A"
                                (ghostty-vt-library) *ghostty-vt-library-variable* condition)))))

  (load-ghostty-vt-library))

(cffi:defcenum ghostty-terminal-option
  (:userdata 0)
  (:write-pty 1))

(cffi:defcenum ghostty-terminal-data
  (:cols 1)
  (:rows 2)
  (:width-px 16)
  (:height-px 17)
  (:cursor-x 3)
  (:cursor-y 4)
  (:mode 37))

(cffi:defcenum ghostty-render-state-data
  (:row-iterator 4))

(cffi:defcenum ghostty-render-state-row-data
  (:cells 3))

(cffi:defcenum ghostty-render-state-row-cells-data
  (:raw 1)
  (:style 2)
  (:graphemes-len 3)
  (:graphemes-buf 4))

(cffi:defcenum ghostty-cell-data
  (:wide 3)
  (:has-hyperlink 7)
  (:protected 8))

(cffi:defcstruct ghostty-style-color
  (tag :int)
  (value :uint64))

(cffi:defcstruct ghostty-style
  (size :size)
  (fg-color (:struct ghostty-style-color))
  (bg-color (:struct ghostty-style-color))
  (underline-color (:struct ghostty-style-color))
  (bold :uint8)
  (italic :uint8)
  (faint :uint8)
  (blink :uint8)
  (inverse :uint8)
  (invisible :uint8)
  (strikethrough :uint8)
  (overline :uint8)
  (underline :int))

(cffi:defcenum ghostty-cell-wide
  (:narrow 0)
  (:wide 1)
  (:spacer-tail 2)
  (:spacer-head 3))

(cffi:defcfun ("ghostty_terminal_new" %ghostty-terminal-new) :int
  (allocator :pointer) (terminal :pointer) (cols :uint16) (rows :uint16))

(cffi:defcfun ("ghostty_terminal_free" %ghostty-terminal-free) :void
  (terminal :pointer))

(cffi:defcfun ("ghostty_terminal_set" %ghostty-terminal-set) :int
  (terminal :pointer) (option ghostty-terminal-option) (value :pointer))

(cffi:defcfun ("ghostty_terminal_vt_write" %ghostty-terminal-vt-write) :void
  (terminal :pointer) (data :pointer) (length :size))

(cffi:defcfun ("ghostty_terminal_get" %ghostty-terminal-get) :int
  (terminal :pointer) (data ghostty-terminal-data) (out :pointer))

(cffi:defcfun ("ghostty_render_state_new" %ghostty-render-state-new) :int
  (allocator :pointer) (state :pointer))

(cffi:defcfun ("ghostty_render_state_free" %ghostty-render-state-free) :void
  (state :pointer))

(cffi:defcfun ("ghostty_render_state_update" %ghostty-render-state-update) :int
  (state :pointer) (terminal :pointer))

(cffi:defcfun ("ghostty_render_state_get" %ghostty-render-state-get) :int
  (state :pointer) (data ghostty-render-state-data) (out :pointer))

(cffi:defcfun ("ghostty_render_state_row_iterator_new" %ghostty-row-iterator-new) :int
  (allocator :pointer) (iterator :pointer))

(cffi:defcfun ("ghostty_render_state_row_iterator_free" %ghostty-row-iterator-free) :void
  (iterator :pointer))

(cffi:defcfun ("ghostty_render_state_row_iterator_next" %ghostty-row-iterator-next) (:boolean :uint8)
  (iterator :pointer))

(cffi:defcfun ("ghostty_render_state_row_get" %ghostty-row-get) :int
  (iterator :pointer) (data ghostty-render-state-row-data) (out :pointer))

(cffi:defcfun ("ghostty_render_state_row_cells_new" %ghostty-row-cells-new) :int
  (allocator :pointer) (cells :pointer))

(cffi:defcfun ("ghostty_render_state_row_cells_free" %ghostty-row-cells-free) :void
  (cells :pointer))

(cffi:defcfun ("ghostty_render_state_row_cells_next" %ghostty-row-cells-next) (:boolean :uint8)
  (cells :pointer))

(cffi:defcfun ("ghostty_render_state_row_cells_get" %ghostty-row-cells-get) :int
  (cells :pointer) (data ghostty-render-state-row-cells-data) (out :pointer))

(cffi:defcfun ("ghostty_cell_get" %ghostty-cell-get) :int
  (cell :uint64) (data ghostty-cell-data) (out :pointer))

(defvar *ghostty-vt-transports* (make-hash-table))

(defvar *ghostty-vt-next-handle* 0)

(defclass ghostty-vt-transport ()
  ((rows :initarg :rows :initform 24 :accessor ghostty-vt-rows)
   (cols :initarg :cols :initform 80 :accessor ghostty-vt-cols)
   (baseline-dimensions :initform nil :accessor ghostty-vt-baseline-dimensions)
   (cell-width :initarg :cell-width :initform 10 :reader ghostty-vt-cell-width)
   (cell-height :initarg :cell-height :initform 19 :reader ghostty-vt-cell-height)
   (mouse-encoder :initform nil :accessor ghostty-vt-mouse-encoder)
   (held-keys :initform nil :accessor ghostty-vt-held-keys)
   (second-group :initform nil :accessor ghostty-vt-second-group)
   (held-buttons :initform nil :accessor ghostty-vt-held-buttons)
   (focused :initform t :accessor ghostty-vt-focused)
   (terminal :initform nil :accessor ghostty-vt-terminal)
   (handle :initform nil :accessor ghostty-vt-handle)
   (replies :initform '() :accessor ghostty-vt-replies-reversed)))

(defun ghostty-check (result operation)
  (unless (zerop result)
    (transport-failure "libghostty-vt failed ~A (GhosttyResult ~D)" operation result)))

(defun ghostty-new-handle (constructor operation)
  (cffi:with-foreign-object (out :pointer)
    (ghostty-check (funcall constructor (cffi:null-pointer) out) operation)
    (cffi:mem-ref out :pointer)))

(defmacro with-ghostty-handle ((var constructor destructor operation) &body body)
  `(let ((,var (ghostty-new-handle #',constructor ,operation)))
     (unwind-protect (progn ,@body)
       (,destructor ,var))))

(defun ghostty-populate (getter source data target operation)
  (cffi:with-foreign-object (slot :pointer)
    (setf (cffi:mem-ref slot :pointer) target)
    (ghostty-check (funcall getter source data slot) operation)))

(defun foreign-octets (pointer length)
  (let ((octets (make-array length :element-type '(unsigned-byte 8))))
    (dotimes (index length octets)
      (setf (aref octets index) (cffi:mem-aref pointer :uint8 index)))))

(cffi:defcallback ghostty-write-pty :void
    ((terminal :pointer) (userdata :pointer) (data :pointer) (length :size))
  (declare (ignore terminal))
  (let ((transport (gethash (cffi:pointer-address userdata) *ghostty-vt-transports*)))
    (when transport
      (push (foreign-octets data length) (ghostty-vt-replies-reversed transport)))))

(defun ghostty-open-terminal (transport)
  (or (ghostty-vt-terminal transport)
      (transport-failure "The libghostty-vt terminal is not open")))

(defmethod transport-open ((transport ghostty-vt-transport))
  (when (ghostty-vt-terminal transport)
    (transport-failure "The libghostty-vt terminal is already open"))
  (let ((terminal (cffi:with-foreign-object (out :pointer)
                    (ghostty-check (%ghostty-terminal-new (cffi:null-pointer) out
                                                          (ghostty-vt-cols transport)
                                                          (ghostty-vt-rows transport))
                                   "creating a terminal")
                    (cffi:mem-ref out :pointer)))
        (handle (incf *ghostty-vt-next-handle*)))
    (setf (ghostty-vt-terminal transport) terminal
          (ghostty-vt-handle transport) handle
          (gethash handle *ghostty-vt-transports*) transport)
    (ghostty-check (%ghostty-terminal-set terminal :userdata (cffi:make-pointer handle))
                   "setting the userdata")
    (ghostty-check (%ghostty-terminal-set terminal :write-pty (cffi:callback ghostty-write-pty))
                   "setting the write_pty effect")
    transport))

(defmethod transport-close ((transport ghostty-vt-transport))
  (let ((terminal (ghostty-vt-terminal transport)))
    (when terminal
      (setf (ghostty-vt-terminal transport) nil)
      (remhash (ghostty-vt-handle transport) *ghostty-vt-transports*)
      (%ghostty-terminal-free terminal))
    transport))

(defmethod transport-write ((transport ghostty-vt-transport) octets)
  (let ((terminal (ghostty-open-terminal transport))
        (buffer (coerce octets '(simple-array (unsigned-byte 8) (*)))))
    (when (plusp (length buffer))
      (cffi:with-pointer-to-vector-data (data buffer)
        (%ghostty-terminal-vt-write terminal data (length buffer))))
    (length buffer)))

(defmethod transport-read ((transport ghostty-vt-transport) timeout)
  (declare (ignore timeout))
  (ghostty-open-terminal transport)
  (join-octets (reverse (shiftf (ghostty-vt-replies-reversed transport) '()))))

(defun ghostty-cell-text (cells)
  (cffi:with-foreign-object (count :uint32)
    (ghostty-check (%ghostty-row-cells-get cells :graphemes-len count) "reading a cell")
    (let ((length (cffi:mem-ref count :uint32)))
      (if (zerop length)
          " "
          (cffi:with-foreign-object (codepoints :uint32 length)
            (ghostty-check (%ghostty-row-cells-get cells :graphemes-buf codepoints) "reading a cell")
            (let ((text (make-string length)))
              (dotimes (index length text)
                (setf (char text index) (code-char (cffi:mem-aref codepoints :uint32 index))))))))))

(defun ghostty-cell-width (raw)
  (cffi:with-foreign-object (wide 'ghostty-cell-wide)
    (ghostty-check (%ghostty-cell-get raw :wide wide) "reading a cell's width")
    (cffi:mem-ref wide 'ghostty-cell-wide)))

(defun ghostty-cell-attributes (cells raw style)
  (setf (cffi:foreign-slot-value style '(:struct ghostty-style) 'size)
        (cffi:foreign-type-size '(:struct ghostty-style)))
  (ghostty-check (%ghostty-row-cells-get cells :style style) "reading a cell's style")
  (cffi:with-foreign-object (protected :uint8)
    (ghostty-check (%ghostty-cell-get raw :protected protected) "reading a cell's protection")
    (append (loop for (slot attribute) in '((bold :bold) (underline :underline) (blink :blink)
                                          (inverse :reverse) (invisible :invisible))
                  unless (zerop (cffi:foreign-slot-value style '(:struct ghostty-style) slot))
                    collect attribute)
            (unless (zerop (cffi:mem-ref protected :uint8)) '(:protected)))))

(defun ghostty-row-cells (iterator cells)
  (ghostty-populate #'%ghostty-row-get iterator :cells cells "reading a row")
  (cffi:with-foreign-objects ((raw :uint64) (style '(:struct ghostty-style)))
    (loop while (%ghostty-row-cells-next cells)
          for cell = (progn
                       (ghostty-check (%ghostty-row-cells-get cells :raw raw) "reading a cell")
                       (cffi:mem-ref raw :uint64))
          collect (if (eq :spacer-tail (ghostty-cell-width cell)) "" (ghostty-cell-text cells)) into text
          collect (ghostty-cell-attributes cells cell style) into attributes
          finally (return (values (coerce text 'simple-vector) (coerce attributes 'simple-vector))))))

(defun ghostty-cursor-coordinate (terminal data)
  (cffi:with-foreign-object (value :uint16)
    (ghostty-check (%ghostty-terminal-get terminal data value) "reading the cursor")
    (1+ (cffi:mem-ref value :uint16))))

(defmethod checksum-grid-reader ((transport ghostty-vt-transport) probe steps)
  ;; The pinned library exposes both the individual style flags and
  ;; protection. Only replace checks of plain, single-column cells.
  (declare (ignore probe))
  (and (every (lambda (step)
                (and (eq :expect-grid (first step)) (rest step)
                     (every (lambda (clause)
                              (and (eq :cell (first clause)) (native-text-clause-p clause nil)))
                            (rest step))))
              steps)
       "libghostty-vt's cell attributes"))

(defmethod transport-grid ((transport ghostty-vt-transport))
  (let ((terminal (ghostty-open-terminal transport)))
    (with-ghostty-handle (state %ghostty-render-state-new %ghostty-render-state-free
                                "creating a render state")
      (with-ghostty-handle (iterator %ghostty-row-iterator-new %ghostty-row-iterator-free
                                     "creating a row iterator")
        (with-ghostty-handle (cells %ghostty-row-cells-new %ghostty-row-cells-free
                                    "creating a row cells iterator")
          (ghostty-check (%ghostty-render-state-update state terminal) "updating the render state")
          (ghostty-populate #'%ghostty-render-state-get state :row-iterator iterator
                            "reading the rows")
          (loop while (%ghostty-row-iterator-next iterator)
                for (text styles) = (multiple-value-list (ghostty-row-cells iterator cells))
                collect text into rows
                collect styles into attributes
                finally (return (make-grid :rows (coerce rows 'simple-vector)
                                           :attributes (coerce attributes 'simple-vector)
                                           :cursor (list (ghostty-cursor-coordinate terminal :cursor-y)
                                                         (ghostty-cursor-coordinate terminal :cursor-x))))))))))
