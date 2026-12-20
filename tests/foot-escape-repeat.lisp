;;; Compare the private diagnostic's PTY samples after Foot has exited.
;;; No run, result or delivery receipt is constructed here.
(require :asdf)
(asdf:load-asd (truename "ttest.asd"))
(let ((*standard-output* (make-broadcast-stream)))
  (asdf:load-system "ttest"))
(in-package #:ttest)

(let ((args (rest sb-ext:*posix-argv*)))
  (unless (and args (zerop (mod (length args) 3)))
    (error "Expected triples of flags, repeat count and captured hex bytes"))
  (loop for (flag count hex) on args by #'cdddr
        for index from 0
        for flags = (parse-integer flag)
        for ticks = (parse-integer count)
        do (unless (typep ticks '(integer 0 40)) (error "Invalid repeat count"))
           (let ((expected (ecase flags
                             ;; Flags zero check the plain Escape control.
                             (0 (cons :bytes (make-list (1+ ticks) :initial-element 27)))
                             ((1 3) (escape-hold-expectation flags ticks)))))
             (unless (match-input expected (ironclad:hex-string-to-byte-array hex))
               (error "Trial ~D with flags ~D did not match ~D repeats" index flags ticks)))))
