(in-package #:ttest/tests)

(defun parse-chunks (&rest chunks)
  (let ((parser (t::make-reply-parser)))
    (loop for chunk in chunks
          append (t::feed-parser parser chunk))))

(defun parse-bytewise (octets)
  (apply #'parse-chunks (map 'list #'seq-octets octets)))

(defun control-summary (control)
  (list (t::control-kind control)
        (t::control-private control)
        (t::control-params control)
        (t::control-intermediate control)
        (t::control-final control)
        (t::control-payload control)
        (coerce (t::control-raw control) 'list)))

(defun summarize-controls (controls)
  (mapcar #'control-summary controls))

(defun parsed-strings (&rest items)
  (mapcar #'t::control-string (parse-chunks (apply #'seq-octets items))))

(defun parsed-summary (&rest items)
  (summarize-controls (parse-chunks (apply #'seq-octets items))))

(defun merge-text-summaries (summaries)
  (let ((merged '()))
    (dolist (summary summaries (nreverse merged))
      (if (and (eq (first summary) :text) (eq (first (first merged)) :text))
          (let ((previous (pop merged)))
            (push (list :text "" '() "" nil
                        (concatenate 'string (sixth previous) (sixth summary))
                        (append (seventh previous) (seventh summary)))
                  merged))
          (push summary merged)))))

(defun same-when-split-p (octets)
  (flet ((parsed (&rest chunks)
           (merge-text-summaries (summarize-controls (apply #'parse-chunks chunks)))))
    (let ((whole (parsed octets)))
      (and (equal whole (merge-text-summaries (summarize-controls (parse-bytewise octets))))
           (loop for split from 1 below (length octets)
                 always (equal whole (parsed (subseq octets 0 split) (subseq octets split))))))))

(define-test parser)

(define-test parse-csi-7-bit
  :parent parser
  (is equal `((:csi "?" (6) "" #\c nil ,(coerce (seq-octets +test-esc+ "[?6c") 'list)))
      (parsed-summary +test-esc+ "[?6c"))
  (is equal '("CSI 24;80R") (parsed-strings +test-esc+ "[24;80R"))
  (is equal '("CSI >41;412;0c") (parsed-strings +test-esc+ "[>41;412;0c")))

(define-test parse-csi-8-bit
  :parent parser
  (is equal '((:csi "?" (6) "" #\c nil (#x9b 63 54 99)))
      (parsed-summary #x9b "?6c"))
  (is equal '((:csi "" (8 24 80) "" #\t nil (#x9b 56 59 50 52 59 56 48 116)))
      (parsed-summary #x9b "8;24;80t")))

(define-test parse-csi-params
  :parent parser
  (flet ((params (&rest items)
           (t::control-params (first (parse-chunks (apply #'seq-octets +test-esc+ "[" items))))))
    (is equal '() (params "c"))
    (is equal '(0) (params "0c"))
    (is equal '(nil 5) (params ";5H"))
    (is equal '(5 nil) (params "5;H"))
    (is equal '(nil nil) (params ";H"))
    (is equal '(12345678901234567890) (params "12345678901234567890R"))
    (is equal '((38 2 nil 10 20 30)) (params "38:2::10:20:30m"))
    (is equal '((4 3) 1) (params "4:3;1m"))
    (is equal '(1 (58 5 nil)) (params "1;58:5:m"))))

(define-test parse-csi-intermediates-and-private
  :parent parser
  (is equal '((:csi "?" (6 2) "$" #\y)) (mapcar (lambda (s) (subseq s 0 5))
                                                (parsed-summary +test-esc+ "[?6;2$y")))
  (is equal '((:csi "" (0) " " #\q)) (mapcar (lambda (s) (subseq s 0 5))
                                             (parsed-summary +test-esc+ "[0 q")))
  (is equal '((:csi "" () "!" #\p)) (mapcar (lambda (s) (subseq s 0 5))
                                            (parsed-summary +test-esc+ "[!p")))
  (is equal '("CSI ?6;2$y" "CSI 0 q" "CSI >?1c")
      (parsed-strings +test-esc+ "[?6;2$y" +test-esc+ "[0 q" +test-esc+ "[>?1c")))

(define-test parse-csi-ignore-state
  :parent parser
  (is equal '("\"after\"") (parsed-strings +test-esc+ "[1?2c" "after"))
  (is equal '("\"after\"") (parsed-strings +test-esc+ "[1$2c" "after"))
  (is equal '("\"after\"") (parsed-strings +test-esc+ "[$?c" "after"))
  (is equal '("\"after\"") (parsed-strings +test-esc+ "[1" #xc3 #xa9 "H" "after")))

(define-test parse-csi-executes-c0-and-ignores-del
  :parent parser
  (is equal '("CR" "CSI 1;2H") (parsed-strings +test-esc+ "[1" 13 ";2H"))
  (is equal '("CSI 1;2H") (parsed-strings +test-esc+ "[1" 127 ";2H"))
  (is equal `((:c0 "" () "" nil :cr (13))
              (:csi "" (1 2) "" #\H nil ,(coerce (seq-octets +test-esc+ "[1;2H") 'list)))
      (parsed-summary +test-esc+ "[1" 13 ";2H")))

(define-test parse-escape-restarts-sequences
  :parent parser
  (is equal '("CSI 2c") (parsed-strings +test-esc+ "[1" +test-esc+ "[2c"))
  (is equal '("CSI c") (parsed-strings +test-esc+ +test-esc+ "[c"))
  (is equal '("CSI 6c") (parsed-strings +test-esc+ "[1" #x9b "6c"))
  (is equal '("CSI 6c") (parsed-strings +test-esc+ #x9b "6c")))

(define-test parse-esc-sequences
  :parent parser
  (is equal `((:esc "" () "" #\7 nil (,+test-esc+ 55))) (parsed-summary +test-esc+ "7"))
  (is equal `((:esc "" () "(" #\B nil (,+test-esc+ 40 66))) (parsed-summary +test-esc+ "(B"))
  (is equal '("ESC 7" "ESC (B" "ESC #8" "ESC \\") (parsed-strings +test-esc+ "7" +test-esc+ "(B"
                                                                  +test-esc+ "#8" +test-esc+ "\\"))
  (is equal '("BEL" "ESC 7") (parsed-strings +test-esc+ 7 "7"))
  (is equal '("ESC 7") (parsed-strings +test-esc+ 127 "7"))
  (is equal '("\"é\"") (parsed-strings +test-esc+ #xc3 #xa9)))

(define-test parse-other-c1-as-escape
  :parent parser
  (is equal '((:esc "" () "" #\D nil (#x84))) (parsed-summary #x84))
  (is equal '("ESC O" "\"P\"") (parsed-strings #x8f "P"))
  (is equal '("ESC \\") (parsed-strings #x9c)))

(define-test parse-text
  :parent parser
  (is equal '((:text "" () "" nil "hello" (104 101 108 108 111))) (parsed-summary "hello"))
  (is equal '((:text "x") (:c0 :bel) (:text "y"))
      (mapcar (lambda (c) (list (t::control-kind c) (t::control-payload c)))
              (parse-chunks (seq-octets "x" 7 "y"))))
  (is equal '("\"x\"" "CSI 6n" "\"y\"") (parsed-strings "x" +test-esc+ "[6n" "y"))
  (is equal '() (parse-chunks (seq-octets))))

(define-test parse-text-utf8
  :parent parser
  (is equal (list (format nil "é€~C" (code-char #x1f600)))
      (mapcar #'t::control-payload
              (parse-chunks (seq-octets #xc3 #xa9 #xe2 #x82 #xac #xf0 #x9f #x98 #x80))))
  (is equal '((#xc3 #xa9 #xe2 #x82 #xac))
      (mapcar (lambda (c) (coerce (t::control-raw c) 'list))
              (parse-chunks (seq-octets #xc3 #xa9 #xe2 #x82 #xac))))
  (is equal (list (string (code-char #xdb))) (mapcar #'t::control-payload (parse-chunks (seq-octets #xc3 #x9b)))))

(define-test parse-text-invalid-utf8
  :parent parser
  (let ((fffd (string (code-char #xfffd))))
    (flet ((text (&rest items)
             (apply #'concatenate 'string
                    (mapcar #'t::control-payload (parse-chunks (apply #'seq-octets items))))))
      (is string= (concatenate 'string fffd "a") (text #xff "a"))
      (is string= (concatenate 'string fffd "A") (text #xe2 #x82 "A"))
      (is string= (concatenate 'string fffd fffd) (text #xc0 #xaf))
      (is string= (concatenate 'string fffd fffd fffd) (text #xed #xa0 #xa0))
      (is string= (concatenate 'string fffd "x") (text #xa9 "x"))
      (is string= (concatenate 'string fffd fffd) (text #xf4 #xa0)))))

(define-test parse-c1-only-outside-utf8
  :parent parser
  (is equal (list (format nil "~C~C" (code-char #xfffd) (code-char #xfffd)) "ESC @")
      (mapcar (lambda (c) (if (eq (t::control-kind c) :text) (t::control-payload c) (t::control-string c)))
              (parse-chunks (seq-octets #xed #xa0 #x80))))
  (let ((controls (parse-chunks (seq-octets #xe0 #x9b "6c"))))
    (is equal (list (string (code-char #xfffd)) "CSI 6c") (list (t::control-payload (first controls))
                                                              (t::control-string (second controls)))))
  (is equal '(:text) (mapcar #'t::control-kind (parse-chunks (seq-octets #xc2 #x9b "6c"))))
  (is equal '(:text) (mapcar #'t::control-kind (parse-chunks (seq-octets #xe2 #x82 #x9c)))))

(define-test parse-c0-in-ground
  :parent parser
  (is equal '(:bel :cr :lf :del :nul)
      (mapcar #'t::control-payload (parse-chunks (seq-octets 7 13 10 127 0))))
  (is equal '("BEL" "CR" "LF") (parsed-strings 7 13 10)))

(define-test parse-can-and-sub-abort
  :parent parser
  (is equal '("CAN" "\"2H\"") (parsed-strings +test-esc+ "[1;" 24 "2H"))
  (is equal '("SUB" "\"2H\"") (parsed-strings +test-esc+ "[1;" 26 "2H"))
  (is equal '("CAN" "\"x\"" "BEL") (parsed-strings +test-esc+ "]11;rgb" 24 "x" 7))
  (is equal '("SUB" "\"q\"" "ESC \\") (parsed-strings +test-esc+ "P1$r0m" 26 "q" +test-esc+ "\\"))
  (is equal '("CAN" "\"y\"") (parsed-strings +test-esc+ "_G" 24 "y"))
  (is equal '("CAN" "CSI 6c") (parsed-strings #x9b "1" 24 #x9b "6c"))
  (is equal '("\"a\"" "CAN" "\"b\"") (parsed-strings "a" 24 "b")))

(define-test parse-osc
  :parent parser
  (is equal `((:osc "" () "" nil "11;rgb:ffff/0000/8080"
                    ,(coerce (seq-octets +test-esc+ "]11;rgb:ffff/0000/8080" 7) 'list)))
      (parsed-summary +test-esc+ "]11;rgb:ffff/0000/8080" 7))
  (is equal `((:osc "" () "" nil "11;rgb:0/0/0"
                    ,(coerce (seq-octets +test-esc+ "]11;rgb:0/0/0" +test-esc+ "\\") 'list)))
      (parsed-summary +test-esc+ "]11;rgb:0/0/0" +test-esc+ "\\"))
  (is equal '((:osc "" () "" nil "11;x" (#x9d 49 49 59 120 #x9c)))
      (parsed-summary #x9d "11;x" #x9c))
  (is equal '("OSC 11;x") (parsed-strings +test-esc+ "]11;x" #x9c))
  (is equal '("OSC 10;x") (parsed-strings #x9d "10;x" 7))
  (is equal '("OSC ") (parsed-strings +test-esc+ "]" 7))
  (is equal '("OSC 2;ab") (parsed-strings +test-esc+ "]2;a" 13 127 "b" 7)))

(define-test parse-osc-utf8-payload
  :parent parser
  (is equal (list "2;é") (mapcar #'t::control-payload (parse-chunks (seq-octets +test-esc+ "]2;" #xc3 #xa9 7))))
  (is equal (list (format nil "2;~C!" (code-char #xdc)))
      (mapcar #'t::control-payload (parse-chunks (seq-octets +test-esc+ "]2;" #xc3 #x9c "!" 7)))))

(define-test parse-dcs-xtversion
  :parent parser
  (let ((octets (seq-octets +test-esc+ "P>|XTerm(412)" +test-esc+ "\\")))
    (is equal `((:dcs ">" () "" #\| "XTerm(412)" ,(coerce octets 'list)))
        (summarize-controls (parse-chunks octets)))
    (is equal '("DCS >|XTerm(412)") (mapcar #'t::control-string (parse-chunks octets)))
    (true (same-when-split-p octets)))
  (is equal '("DCS >|tmux 3.8") (parsed-strings #x90 ">|tmux 3.8" #x9c)))

(define-test parse-dcs-decrpss
  :parent parser
  (is equal `((:dcs "" (1) "$" #\r "0m" ,(coerce (seq-octets +test-esc+ "P1$r0m" +test-esc+ "\\") 'list)))
      (parsed-summary +test-esc+ "P1$r0m" +test-esc+ "\\"))
  (is equal '("DCS 1$r0m") (parsed-strings +test-esc+ "P1$r0m" +test-esc+ "\\"))
  (is equal '("DCS 1$r1;24r") (parsed-strings #x90 "1$r1;24r" #x9c))
  (is equal '("DCS 0$r") (parsed-strings +test-esc+ "P0$r" +test-esc+ "\\"))
  (is equal '("DCS 1$r0;38:2::1:2:3m") (parsed-strings +test-esc+ "P1$r0;38:2::1:2:3m" +test-esc+ "\\")))

(define-test parse-dcs-payload-keeps-c0
  :parent parser
  (is equal (list (coerce (list #\# #\1 #\Return #\Newline #\- #\~) 'string))
      (mapcar #'t::control-payload (parse-chunks (seq-octets +test-esc+ "Pq#1" 13 10 "-~" +test-esc+ "\\"))))
  (is equal '((2 0 0)) (mapcar #'t::control-params
                               (parse-chunks (seq-octets +test-esc+ "P2;0;0q" +test-esc+ "\\")))))

(define-test parse-dcs-header-colon-and-ignore
  :parent parser
  (is equal '((1 (2 3))) (mapcar #'t::control-params
                                 (parse-chunks (seq-octets +test-esc+ "P1;2:3q" +test-esc+ "\\"))))
  (is equal '("\"after\"") (parsed-strings +test-esc+ "P1?2qdata" +test-esc+ "\\" "after"))
  (is equal '("\"after\"") (parsed-strings #x90 "1$2qdata" #x9c "after"))
  (is equal '("DCS 1$r0m") (parsed-strings +test-esc+ "P1" 13 "$r0m" +test-esc+ "\\")))

(define-test parse-apc
  :parent parser
  (is equal `((:apc "" () "" nil "Gi=1;OK" ,(coerce (seq-octets +test-esc+ "_Gi=1;OK" +test-esc+ "\\") 'list)))
      (parsed-summary +test-esc+ "_Gi=1;OK" +test-esc+ "\\"))
  (is equal '("APC Gi=2;OK") (parsed-strings #x9f "Gi=2;OK" #x9c))
  (is equal '("APC G") (parsed-strings +test-esc+ "_G" 7 +test-esc+ "\\")))

(define-test parse-sos-and-pm-are-dropped
  :parent parser
  (is equal '("\"z\"") (parsed-strings +test-esc+ "Xhidden" +test-esc+ "\\" "z"))
  (is equal '("\"z\"") (parsed-strings +test-esc+ "^hidden" +test-esc+ "\\" "z"))
  (is equal '("\"z\"") (parsed-strings #x98 "hidden" #x9c "z"))
  (is equal '("\"z\"") (parsed-strings #x9e "hidden" #x9c "z")))

(define-test parse-unterminated-strings-are-dropped
  :parent parser
  (is equal '("CSI 6c") (parsed-strings +test-esc+ "]11;x" +test-esc+ "[6c"))
  (is equal '("CSI 6c") (parsed-strings +test-esc+ "P1$r0m" #x9b "6c"))
  (is equal '("ESC 7") (parsed-strings +test-esc+ "_G" +test-esc+ "7"))
  (is equal '("CSI 6c") (parsed-strings +test-esc+ "]2;" +test-esc+ +test-esc+ "[6c"))
  (is equal '("\"é\"") (parsed-strings +test-esc+ "]2;" +test-esc+ #xc3 #xa9)))

(define-test parse-split-feeds
  :parent parser
  (true (same-when-split-p (seq-octets +test-esc+ "[?6c")))
  (true (same-when-split-p (seq-octets #x9b "?1;2;4c")))
  (true (same-when-split-p (seq-octets "ab" #xe2 #x82 #xac "cd" +test-esc+ "[24;80R" "e")))
  (true (same-when-split-p (seq-octets +test-esc+ "]11;rgb:0/0/0" +test-esc+ "\\")))
  (true (same-when-split-p (seq-octets #x9d "11;rgb:0/0/0" #x9c)))
  (true (same-when-split-p (seq-octets +test-esc+ "P1$r0m" +test-esc+ "\\" +test-esc+ "[0n")))
  (true (same-when-split-p (seq-octets +test-esc+ "[38:2::1:2:3m" +test-esc+ "7" #x84)))
  (true (same-when-split-p (seq-octets +test-esc+ "[1;" 24 "2H" #xe0 #x9b "c"))))

(define-test parse-split-text-is-emitted-per-feed
  :parent parser
  (let ((parser (t::make-reply-parser)))
    (is equal '("a") (mapcar #'t::control-payload (t::feed-parser parser (seq-octets "a" #xe2))))
    (is equal '("€b") (mapcar #'t::control-payload (t::feed-parser parser (seq-octets #x82 #xac "b"))))
    (is equal '() (t::feed-parser parser (seq-octets +test-esc+ "[6")))
    (is equal '("CSI 6c") (mapcar #'t::control-string (t::feed-parser parser (seq-octets "c"))))
    (is equal '() (t::feed-parser parser (seq-octets)))))

(define-test parse-raw-is-whole-sequence
  :parent parser
  (let ((transcript (seq-octets "hi" #x9b "?6c" +test-esc+ "]10;x" 7 #x90 ">|v" #x9c 13 +test-esc+ "[1;1R")))
    (is equalp transcript
        (apply #'concatenate '(vector (unsigned-byte 8))
               (mapcar #'t::control-raw (parse-chunks transcript))))
    (of-type (simple-array (unsigned-byte 8) (*)) (t::control-raw (first (parse-chunks transcript))))))

(define-test control-string-forms
  :parent parser
  (flet ((render (&rest arguments)
           (t::control-string (apply #'t::make-control arguments))))
    (is string= "CSI ?6c" (render :kind :csi :private "?" :params '(6) :final #\c))
    (is string= "CSI ;5H" (render :kind :csi :params '(nil 5) :final #\H))
    (is string= "CSI 38:2::1m" (render :kind :csi :params '((38 2 nil 1)) :final #\m))
    (is string= "DCS 1$r0m" (render :kind :dcs :params '(1) :intermediate "$" :final #\r :payload "0m"))
    (is string= "OSC 11;rgb:0/0/0" (render :kind :osc :payload "11;rgb:0/0/0"))
    (is string= "APC Gi=1" (render :kind :apc :payload "Gi=1"))
    (is string= "ESC (B" (render :kind :esc :intermediate "(" :final #\B))
    (is string= "BEL" (render :kind :c0 :payload :bel))
    (is string= "\"a\\\"b\"" (render :kind :text :payload "a\"b"))))
