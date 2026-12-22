(in-package #:ttest/tests)

(define-test control)

(defun control-hello (&optional (run "r"))
  (t::control-json-object "v" 1 "run" run "id" 0 "type" "hello" "nonce" "secret" "pid" 123 "geometry" #(24 80)))

(defun control-test-payload (text)
  (let* ((bytes (sb-ext:string-to-octets text :external-format :utf-8))
         (frame (make-array (+ 4 (length bytes)) :element-type '(unsigned-byte 8))))
    (dotimes (i 4) (setf (aref frame i) (ldb (byte 8 (* 8 (- 3 i))) (length bytes))))
    (replace frame bytes :start1 4)
    frame))

(define-test control-copy-link :parent control
  (flet ((hint (name)
           (t::validate-control-message
            (t::control-json-object "v" 1 "id" 2 "run" "r" "type" "request" "op" "link-hint" "name" name))))
    (dolist (key '("f8" "a" "b" "c" "d" "escape")) (true (hint key)))
    (dolist (key '("enter" "e" "shift" "A" 8)) (fail (hint key) t::protocol-error)))
  (flet ((request (row col)
           (t::validate-control-message
            (t::control-json-object "v" 1 "id" 1 "run" "r" "type" "request" "op" "copy-link"
                                    "row" row "col" col))))
    (dolist (position '((6 1) (6 2) (24 64) (24 80))) (true (apply #'request position)))
    (dolist (position '((1 1) (6 3) (24 1) (6 80) (24 79) ("6" 2) (6 1.0)))
      (fail (apply #'request position) t::protocol-error))))

(define-test control-fragments
  :parent control
  (let ((frame (t::control-encode-frame (control-hello "λ🙂"))))
    (loop for split from 0 to (length frame) do
      (let* ((framer (t::make-control-framer))
             (messages (append (t::control-feed-frames framer (subseq frame 0 split))
                               (t::control-feed-frames framer (subseq frame split) :eof t))))
        (is = 1 (length messages))
        (is equal "λ🙂" (gethash "run" (first messages)))))
    (let ((framer (t::make-control-framer)))
      (is = 2 (length (t::control-feed-frames framer (t::join-octets (list frame frame))))))
    (loop for size from 1 below (length frame) do
      (fail (t::control-feed-frames (t::make-control-framer) (subseq frame 0 size) :eof t) t::protocol-error))))

(define-test control-malformed
  :parent control
  (dolist (bytes '(#(0 0 0 0) #(0 16 0 1) #(255 255 255 255) #(0 0 0 1 255)))
    (fail (t::control-feed-frames (t::make-control-framer) bytes) t::protocol-error))
  (dolist (text '("{\"v\":1,\"v\":1}"
                  "{\"v\":1,\"run\":\"r\",\"id\":0,\"type\":\"hello\",\"nonce\":\"n\",\"pid\":1,\"geometry\":[24,80],\"extra\":0}"
                  "{\"v\":2,\"run\":\"r\",\"id\":0,\"type\":\"hello\",\"nonce\":\"n\",\"pid\":1,\"geometry\":[24,80]}"
                  "{\"v\":1,\"run\":\"r\",\"id\":0,\"type\":\"unknown\"}"
                  "{\"v\":1,\"run\":\"r\",\"id\":1,\"type\":\"request\",\"op\":\"inject\",\"action\":{\"kind\":\"press\",\"key\":\"a\",\"key\":\"b\",\"mods\":[],\"event\":\"tap\"}}"
                  "{\"v\":1,\"run\":\"r\",\"id\":1,\"type\":\"request\",\"op\":\"focus\",\"target\":\"sink\"} {}"))
    (fail (t::control-feed-frames (t::make-control-framer) (control-test-payload text)) t::protocol-error)))

(define-test control-selection-observation
  :parent control
  (dolist (selection '("primary" "clipboard"))
    (true (t::validate-control-observed (t::control-json-object "selection" selection))))
  (true (t::validate-control-observed (t::control-json-object "selection" "clipboard" "target" "text/html")))
  (fail (t::validate-control-observed (t::control-json-object "target" "image/png")) t::protocol-error)
  (fail (t::validate-control-observed (t::control-json-object "selection" "other")) t::protocol-error)
  (fail (t::validate-control-observed (t::control-json-object "selection" 1)) t::protocol-error))

(define-test control-action-roundtrip
  :parent control
  (dolist (action '((:kind :press :key :up :mods () :event :tap)
                    (:kind :mouse :event :move :button nil :at (:cell 2 4) :mods ())
                    (:kind :paste :text "paste-λ" :selection :primary)))
    (let ((json (t::control-action-json action)))
      (true (t::validate-control-action json))
      (is eq (getf action :kind) (getf (t::e2e-decode-action json) :kind))))
  (let ((controller (t::%make-controller :run "r")))
    (fail (t::control-check-envelope controller (control-hello "wrong") 0 "hello") t::protocol-error)
    (fail (t::control-check-envelope controller (control-hello) 1 "hello") t::protocol-error)))

(define-test control-socket-roundtrip
  :parent control
  (let* ((root (merge-pathnames (format nil "control-~A/" (t::e2e-random-nonce))
                                (or (uiop:getenv "TTEST_TEST_SCRATCH") (uiop:temporary-directory))))
         (listener nil) (thread nil) (server-error nil) (pump-count 0))
    (ensure-directories-exist root)
    (unwind-protect
         (progn
           (setf listener (t::make-e2e-listener root "socket-run"))
           (is = #o600 (logand #o777 (sb-posix:stat-mode (sb-posix:stat (namestring (t::e2e-listener-path listener))))))
           (setf thread
                 (sb-thread:make-thread
                  (lambda ()
                    (handler-case
                        (let ((controller (t::e2e-accept-control listener '(:key t :mouse nil))))
                          (unwind-protect
                               (let ((message (t::control-read-message controller (t::deadline-after 5))))
                                 (t::control-check-envelope controller message 1 "request")
                                 (sleep 0.02)
                                 (t::e2e-send-ack controller 1 '(:status :ok :observed (:delivered t))
                                                  (get-internal-real-time) (t::deadline-after 5)))
                            (t::close-control controller)))
                      (error (condition) (setf server-error condition))))))
           (let ((controller (t::open-control (t::e2e-listener-address listener) "socket-run" '(24 80)
                                               :nonce (t::e2e-listener-nonce listener))))
             (unwind-protect
                  (let ((t::*control-input-pump* (lambda () (incf pump-count))))
                    (true (t::control-capability-p controller :key))
                    (false (t::control-capability-p controller :mouse))
                    (is eq :ok (getf (t::control-request controller :inject '(:action (:kind :press :key :a :mods () :event :tap))) :status)))
               (t::close-control controller)))
           (sb-thread:join-thread thread)
           (false server-error)
           (true (plusp pump-count))
           (fail (t::e2e-accept-control listener nil) t::protocol-error))
      (when (and thread (sb-thread:thread-alive-p thread)) (sb-thread:terminate-thread thread))
      (when listener (t::close-e2e-listener listener))
      (uiop:delete-directory-tree root :validate t :if-does-not-exist :ignore))))

(define-test control-timeout-lifetimes
  :parent control
  (dolist (operation '(:inject :finish-input :release-all))
    (let* ((root (merge-pathnames (format nil "control-timeout-~A/" (t::e2e-random-nonce))
                                  (or (uiop:getenv "TTEST_TEST_SCRATCH") (uiop:temporary-directory))))
           (listener nil) (thread nil) (server-error nil) (pump-count 0))
      (ensure-directories-exist root)
      (unwind-protect
           (progn
             (setf listener (t::make-e2e-listener root "timeout"))
             (setf thread
                   (sb-thread:make-thread
                    (lambda ()
                      (handler-case
                          (let ((server (t::e2e-accept-control listener '(:key t))))
                            (unwind-protect
                                 (progn
                                   (t::control-read-message server (t::deadline-after 2))
                                   (sleep 0.08)
                                   (ignore-errors
                                     (t::e2e-send-ack server 1 '(:status :ok :observed nil)
                                                      (get-internal-real-time) (t::deadline-after 1))))
                              (t::close-control server)))
                        (error (condition) (setf server-error condition))))))
             (let ((controller (t::open-control (t::e2e-listener-address listener) "timeout" '(24 80)
                                                 :nonce (t::e2e-listener-nonce listener))))
               (let ((t::*control-input-pump* (lambda () (incf pump-count))))
                 (fail (t::control-request controller operation
                                            (when (eq operation :inject)
                                              '(:action (:kind :press :key :a :mods () :event :tap)))
                                            :timeout 0.02) t::protocol-error))
               (true (t::controller-closed-p controller))
               (false (t::controller-busy-p controller))
               (fail (t::control-request controller :finish-input nil) t::protocol-error)
               (true (plusp pump-count)))
             (sb-thread:join-thread thread)
             (false server-error))
        (when (and thread (sb-thread:thread-alive-p thread)) (sb-thread:terminate-thread thread))
        (when listener (t::close-e2e-listener listener))
        (uiop:delete-directory-tree root :validate t :if-does-not-exist :ignore)))))

(define-test control-idle-geometry-observation
  :parent control
  (let* ((root (merge-pathnames (format nil "control-geometry-~A/" (t::e2e-random-nonce))
                                (or (uiop:getenv "TTEST_TEST_SCRATCH") (uiop:temporary-directory))))
         (listener nil) (thread nil) (server-error nil) (pump-count 0))
    (ensure-directories-exist root)
    (unwind-protect
         (progn
           (setf listener (t::make-e2e-listener root "geometry"))
           (setf thread
                 (sb-thread:make-thread
                  (lambda ()
                    (handler-case
                        (t::e2e-serve-control
                         (t::e2e-accept-control listener nil) :fake
                         (t::make-e2e-context :observe-geometry-events
                                             (lambda (context)
                                               (declare (ignore context))
                                               (when (= 3 (incf pump-count))
                                                 (t::control-fail "Idle geometry event"))))
                         :timeout 2)
                      (error (condition) (setf server-error condition))))))
           (let ((controller (t::open-control (t::e2e-listener-address listener) "geometry" '(24 80)
                                               :nonce (t::e2e-listener-nonce listener))))
             (unwind-protect (sb-thread:join-thread thread)
               (t::close-control controller)))
           (is = 3 pump-count)
           (true (typep server-error 't::protocol-error))
           (true (search "Idle geometry event" (princ-to-string server-error))))
      (when (and thread (sb-thread:thread-alive-p thread)) (sb-thread:terminate-thread thread))
      (when listener (t::close-e2e-listener listener))
      (uiop:delete-directory-tree root :validate t :if-does-not-exist :ignore))))

(define-test control-preflight-schema
  :parent control
  (let ((controller (t::%make-controller :run "preflight")))
    (loop for stage in t::*control-preflight-stages* for sequence from 1 do
      (let* ((data (cond ((member stage '("geometry" "wide-result" "home-result") :test #'equal)
                          (t::control-json-object "geometry" #(24 80) "source" "18t" "winsize" #(24 80 800 456)))
                         ((member stage '("ascii-result" "paste-result") :test #'equal)
                          (t::control-json-object "bytes" #(97)))
                         ((equal stage "palette")
                          (t::control-json-object "palette" (make-array 16 :initial-element "000000")))
                         (t (t::control-json-object))))
             (message (t::e2e-preflight-envelope controller "preflight" sequence stage data))
             (frame (t::control-encode-frame message)))
        (loop for split from 0 to (length frame) do
          (let* ((framer (t::make-control-framer))
                 (messages (append (t::control-feed-frames framer (subseq frame 0 split))
                                   (t::control-feed-frames framer (subseq frame split) :eof t))))
            (is = 1 (length messages))
            (true (t::e2e-preflight-check controller (first messages) "preflight" sequence stage))))
        (setf (gethash "extra" data) t)
        (fail (t::validate-control-message message) t::protocol-error)))
    (dolist (data (list (t::control-json-object "bytes" #(256))
                        (t::control-json-object "bytes" (make-array 257 :initial-element 0))))
      (fail (t::validate-control-preflight "ascii-result" data) t::protocol-error))
    (let ((message (t::e2e-preflight-envelope controller "preflight-ack" 1 "geometry")))
      (fail (t::e2e-preflight-check controller message "preflight-ack" 2 "geometry") t::protocol-error)
      (fail (t::e2e-preflight-check controller message "preflight-ack" 1 "ascii") t::protocol-error)
      (setf (gethash "run" message) "other")
      (fail (t::e2e-preflight-check controller message "preflight-ack" 1 "geometry") t::protocol-error))))

(define-test control-preflight-coalesced-ready
  :parent control
  (let* ((controller (t::%make-controller :run "r"))
         (ack (t::e2e-preflight-envelope controller "preflight-ack" 13 "finished"))
         (ready (t::control-json-object "v" 1 "run" "r" "id" 0 "type" "ready"
                                       "capabilities" (t::control-json-object "key" t) "geometry_epoch" 2))
         (frames (t::join-octets (list (t::control-encode-frame ack) (t::control-encode-frame ready))))
         (messages (t::control-feed-frames (t::controller-framer controller) frames)))
    (setf (t::controller-inbox controller) (rest messages))
    (true (t::e2e-preflight-check controller (first messages) "preflight-ack" 13 "finished"))
    (true (t::control-check-envelope controller (pop (t::controller-inbox controller)) 0 "ready"))
    (setf (t::controller-inbox controller) (list ready))
    (fail (t::e2e-preflight-check controller
                                (t::e2e-preflight-envelope controller "preflight-ack" 1 "geometry")
                                "preflight-ack" 1 "geometry") t::protocol-error)))

(define-test control-preflight-socket
  :parent control
  (dolist (route '(:ok :bad-sequence :disconnect :deadline))
    (let* ((root (merge-pathnames (format nil "preflight-~A/" (t::e2e-random-nonce))
                                  (or (uiop:getenv "TTEST_TEST_SCRATCH") (uiop:temporary-directory))))
           (listener nil) (thread nil) (server-error nil) (server-ready nil) (client-error nil)
           (before-ready nil))
      (ensure-directories-exist root)
      (unwind-protect
           (progn
             (setf listener (t::make-e2e-listener root "preflight"))
             (setf thread
                   (sb-thread:make-thread
                    (lambda ()
                      (handler-case
                          (let ((server
                                  (t::e2e-accept-control
                                   listener nil :preflight
                                   (lambda (connection)
                                     (setf before-ready (null (t::controller-capabilities connection)))
                                     (let ((message (t::control-read-message connection (t::deadline-after 0.2))))
                                       (t::e2e-preflight-check connection message "preflight" 1 "geometry")
                                       (t::control-send-message connection
                                                                (t::e2e-preflight-envelope connection "preflight-ack" 1 "geometry")
                                                                (t::deadline-after 1)))
                                     (t::e2e-preflight-check connection (t::control-read-message connection (t::deadline-after 1))
                                                              "preflight" 13 "finished")
                                     (t::control-send-message connection
                                                              (t::e2e-preflight-envelope connection "preflight-ack" 13 "finished")
                                                              (t::deadline-after 1))
                                     (values '(:key t :mouse nil) 2)))))
                            (setf server-ready t)
                            (t::close-control server))
                        (error (condition) (setf server-error condition))))))
             (handler-case
                 (let ((client
                         (t::open-control
                          (t::e2e-listener-address listener) "preflight" '(24 80)
                          :nonce (t::e2e-listener-nonce listener)
                          :preflight
                          (lambda (connection)
                            (when (t::controller-capabilities connection) (error "Premature capabilities"))
                            (case route
                              (:disconnect (t::close-control connection))
                              (:deadline (sleep 0.3))
                              (otherwise
                               (t::control-send-message
                                connection (t::e2e-preflight-envelope
                                            connection "preflight" (if (eq route :ok) 1 2) "geometry"
                                            (t::control-json-object "geometry" #(24 80) "source" "18t" "winsize" #(24 80 800 456)))
                                (t::deadline-after 1))
                               (t::e2e-preflight-check connection (t::control-read-message connection (t::deadline-after 1))
                                                        "preflight-ack" 1 "geometry")
                               (t::control-send-message connection
                                                        (t::e2e-preflight-envelope connection "preflight" 13 "finished"
                                                                                  (t::control-json-object))
                                                        (t::deadline-after 1))
                               (t::e2e-preflight-check connection (t::control-read-message connection (t::deadline-after 1))
                                                        "preflight-ack" 13 "finished")))))))
                   (true (t::control-capability-p client :key))
                   (false (t::control-capability-p client :mouse))
                   (is = 2 (t::controller-geometry-epoch client))
                   (t::close-control client))
               (error (condition) (setf client-error condition)))
             (sb-thread:join-thread thread)
             (true before-ready)
             (if (eq route :ok)
                 (progn (false server-error) (false client-error) (true server-ready))
                 (progn (true server-error) (true client-error) (false server-ready))))
        (when (and thread (sb-thread:thread-alive-p thread)) (sb-thread:terminate-thread thread))
        (when listener (t::close-e2e-listener listener))
        (uiop:delete-directory-tree root :validate t :if-does-not-exist :ignore)))))

(define-test control-xgeometry-attribution
  :parent control
  (flet ((context ()
           (t::make-e2e-context :geometry '(24 80) :geometry-epoch 0
                                :text-rectangle '(:x 0 :y 0 :width 800 :height 456 :cell-width 10 :cell-height 19))))
    (let ((context (context)))
      (t::e2e-xgeometry-record context "(:type :fence :boundary 0 :sequence 0 :ns 1)")
      (fail (t::e2e-xgeometry-record context
              "(:type :configure :boundary 0 :sequence 1 :ns 2 :width 1320 :height 456 :synthetic nil)")
            t::protocol-error))
    (let ((context (context)))
      (setf (t::e2e-context-value context :geometry-token) (list :token "geometry-1" :deadline (t::deadline-after 5))
            (t::e2e-context-value context :xgeometry-token) "geometry-1"
            (t::e2e-context-value context :xgeometry-boundary) 1)
      (t::e2e-xgeometry-record context
        "(:type :configure :boundary 1 :sequence 1 :ns 1 :width 1320 :height 456 :synthetic nil)")
      (t::e2e-xgeometry-record context
        "(:type :configure :boundary 1 :sequence 2 :ns 2 :width 800 :height 456 :synthetic nil)")
      (is equal '(24 80) (t::e2e-context-value context :geometry))
      (is = 2 (t::e2e-context-value context :geometry-epoch))
      (t::e2e-xgeometry-record context "(:type :fence :boundary 0 :sequence 2 :ns 3)")
      (dolist (line '("(:type :configure :boundary 0 :sequence 3 :ns 4 :width 800 :height 456 :synthetic nil)"
                      "(:type :configure :boundary 1 :sequence 4 :ns 4 :width 800 :height 456 :synthetic nil)"
                      "(:type :configure :boundary 1 :sequence 3 :ns 4 :width 800 :height 456 :synthetic t)"
                      "(:type :fence :boundary 0 :sequence 3 :ns 4)"
                      "(:type :fence :boundary 0 :sequence 2 :ns 0)"))
        (fail (t::e2e-xgeometry-record context line) t::protocol-error)))))

(define-test control-observation-schema
  :parent control
  (dolist (observed (list (t::control-json-object "path" "../escape.png")
                         (t::control-json-object "pixels" #(800))
                         (t::control-json-object "bytes" #(256))
                         (t::control-json-object "focus" 'null)
                         (t::control-json-object "sha256" "short")
                         (t::control-json-object "capture" (t::control-json-object "shell" "false"))))
    (fail (t::validate-control-observed observed) t::protocol-error))
  (true (t::validate-control-observed (t::control-json-object "focus" nil "pixels" #(456 800))))
  (let ((listener (t::%make-e2e-listener :nonce "must-not-appear")))
    (false (search "must-not-appear" (princ-to-string listener)))))
