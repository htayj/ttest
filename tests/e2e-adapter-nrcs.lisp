(in-package #:ttest)

(defun e2e-adapter-nrcs-catalog (root)
  (let ((catalog (load-catalog (system-root))))
    (flet ((save (relative forms)
             (write-data-forms forms (ensure-directories-exist (merge-pathnames relative root)) :if-exists :error)))
      (save "standards/index.lisp"
            '((standard :id :dialect-fixture :kind :spec :status :draft :name "Xterm dialect admission fixture")))
      (save "standards/sources.lisp"
            '((source :id :xterm-dialect :title "Xterm keyboard dialect implementation"
                      :url "https://invisible-island.net/xterm/manpage/xterm.html"
                      :edition "Pinned xterm keyboardDialect, eightBitMeta and input.c/charsets.c"
                      :retrieved "2026-11-16")))
      (dolist (id '("xterm-220-nrcs" "xterm-220-8bit"))
        (let ((subject (find-subject catalog id)))
          (save (format nil "subjects/~A.lisp" id)
                `((subject :id ,(subject-id subject) :program "xterm" :nixpkgs-attr "xterm"
                           :declared-claims (:dialect-fixture) :config ,(subject-config subject)
                           :plain-title "Isolated xterm dialect probe"
                           :explain "A real modified key is read before, during and after national mode.")))))
      (save "standards/dialect-fixture/behaviours/input.lisp"
            (loop for id in '(dialect-fixture/input/german dialect-fixture/input/us)
                  for national in '(91 68) collect
              `(behaviour :id ,id :origin :dialect-fixture :status :draft
                :title "National mode translates keyboard input using the configured dialect"
                :description "Alt-Shift-D supplies byte 196 through xterm's eight-bit Meta route. German national mode maps it to byte 91; US ASCII applies generic seven-bit masking, giving 68."
                :plain-title "Read the configured keyboard dialect"
                :explain "The same real key is pressed three times, with national mode off, on, then off. This checks input translation, not the appearance of letters."
                :you-should-see ,(format nil "Three observed lines: 0xC4 before, ~A in national mode, and 0xC4 after. Each is collected from the terminal." (if (= national 91) "[" "D"))
                :sequences ((:csi "?42" #\h :name "DECNRCM"))
                :sources ((:doc :xterm-dialect :where "keyboardDialect, eightBitMeta; input.c NATIONAL input branch; charsets.c xtermCharSetIn masks every NRC input to seven bits; charsets.h German mapping converts U+00C4 to 0x5B"))
                :exemplar (:system ,(if (= national 91) :xterm-220-nrcs :xterm-220-8bit)
                           :caveat "Harness configuration regression, not DEC firmware or NRCS glyph conformance.")
                :area :input :observability (:input) :encoding-axis :8-bit :detection :none
                :tests ((test :slug :demo :kind :input :geometry (24 80)
                          :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H)
                                         (:text "Keyboard dialect: off / national / off")
                                         (:csi "?1034" #\h) (:csi "?1036;1039;42" #\l))
                                  (:input (:press :d :mods (:shift :alt) :event :tap)
                                          (:expect-input (:bytes 196)))
                                  (:show-observation :at (3 1) :label "Before (expected 0xC4): ")
                                  (:send (:csi "?42" #\h))
                                  (:input (:press :d :mods (:shift :alt) :event :tap)
                                          (:expect-input (:bytes ,national)))
                                  (:show-observation :at (5 1) :label ,(format nil "National (expected ~A): " (if (= national 91) "[" "D")))
                                  (:send (:csi "?42" #\l))
                                  (:input (:press :d :mods (:shift :alt) :event :tap)
                                          (:expect-input (:bytes 196)))
                                  (:show-observation :at (7 1) :label "After (expected 0xC4): ")
                                  (:send (:csi "?25" #\l))
                                  (:snapshot))
                          :restore ((:send (:csi "?42;1034" #\l) (:csi "?25" #\h)))))))))))
