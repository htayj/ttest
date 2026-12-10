(handler-case (run (first (uiop:command-line-arguments)))
  (error (e) (format t "usim surrogate failed: ~A~%" e) (finish-output) (uiop:quit 1)))
