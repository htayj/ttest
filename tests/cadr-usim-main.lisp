(setf *fail-first* '("SUPDUP" "TELNET"))
(handler-case (run (first (uiop:command-line-arguments)) :opengl t :ask-time t :blink 1/4 :banner 5)
  (error (e) (format t "usim surrogate failed: ~A~%" e) (finish-output) (uiop:quit 1)))
