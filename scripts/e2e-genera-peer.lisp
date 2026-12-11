(let ((*default-pathname-defaults* (merge-pathnames "../src/" *load-truename*)))
  (dolist (name '("package" "conditions" "sequences" "encoding" "framing" "telnet" "supdup"))
    (load (make-pathname :name name :type "lisp"))))

(in-package #:ttest)

(defun mg-option-name (code)
  (case code (0 :binary) (1 :echo) (3 :sga) (24 :terminal-type) (31 :naws) (otherwise :other)))

(defun mg-peer (codec client)
  (let ((framer (if client (make-framer :telnet :role :client) (make-framer codec)))
        (input (sb-sys:make-fd-stream 0 :input t :element-type 'octet))
        (output (sb-sys:make-fd-stream 1 :output t :element-type 'octet))
        (options nil) (complete nil) (echoed nil) (budget 4096))
    (labels ((wire (bytes) (map nil (lambda (b) (write-byte b output)) bytes) (finish-output output))
             (send-event (event) (wire (frame-encode framer event)))
             (data (text) (send-event (list :data (map 'vector #'char-code text))))
             (line (text)
               (ecase codec
                 (:telnet (data text)
                          (if (telnet-option-active-p framer :local +telnet-binary+)
                              (send-event '(:data #(13 10))) (send-event '(:newline))))
                 (:supdup (send-event (list :text text)) (send-event '(:td :crl)))))
             (step-wire ()
               (when (minusp (decf budget)) (error "Negotiation budget"))
               (dolist (event (frame-feed framer (vector (read-byte input))))
                 (case (first event)
                   (:send (wire (second event)))
                   (:option
                    (destructuring-bind (tag side code outcome) event
                      (declare (ignore tag))
                      (pushnew (mg-option-name code) options)
                      (when (and (not client) (eq side :remote) (= code +telnet-terminal-type+))
                        (case outcome
                          (:enabled (send-event '(:subnegotiation 24 #(1))))
                          (:refused (setf complete t))))))
                   (:subnegotiation
                    (when (= (second event) +telnet-terminal-type+)
                      (when client (send-event '(:subnegotiation 24 #(0 88 51 46 54 52))))
                      (setf complete t)))
                   (:parameters (send-event '(:greeting "")) (pushnew :parameters options) (setf complete t))
                   (:data (return-from step-wire (second event)))
                   (:newline (return-from step-wire 10))))
               nil)
             (match-text (text)
               (loop for c across text always
                 (= (char-code c) (loop for byte = (step-wire) when byte return byte)))))
      (unwind-protect
           (sb-ext:with-timeout 12
             (when (and (eq codec :telnet) (not client))
               (wire (telnet-negotiate framer :remote +telnet-terminal-type+)))
             (loop until complete do (when (and (step-wire) client) (error "Early data")))
             (if client
                 (when (match-text "ECHO>  ")
                   (data "MG-ECHO-37")
                   (setf echoed (match-text "MG-ECHO-37")))
                 (with-open-file (s "frames")
                   (loop repeat 6 for row = (read-line s) do
                     (assert (and (<= (length row) 16) (every (lambda (c) (find c "# ")) row)))
                     (line row))
                   (assert (not (read-line s nil nil))))))
        (with-open-file (s "negotiated" :direction :output :if-exists :error)
          (format s "~{~A~%~}~A~%" (reverse options) (if complete :complete :incomplete))
          (when echoed (write-line "ECHOED" s)))))))

(handler-case
    (destructuring-bind (mode) (cdr sb-ext:*posix-argv*)
      (cond ((equal mode "client") (mg-peer :telnet t))
            ((equal mode "telnet") (mg-peer :telnet nil))
            ((equal mode "supdup") (mg-peer :supdup nil))
            (t (error "Invalid protocol"))))
  (error () (sb-ext:exit :code 1)))
