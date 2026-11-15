(behaviour :id xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes :origin :xterm
  :title "XTPUSHSGR saves the video attributes on a stack and XTPOPSGR restores them"
  :description "CSI # { (or CSI Pm # { naming the attributes to save, e.g. 4 for underline) pushes the current video attributes onto a stack of up to 10 levels; CSI # } pops the top entry and restores the saved attributes to their state at the push, leaving attributes that were not saved as they are."
  :plain-title "Saving the text style and getting it back later"
  :explain "A program can save the current text style, such as bold or underlined, change it to write something, and then return to exactly the style it had, without having to remember what that style was. This helps when one piece of a program writes inside text styled by another, such as a status line inside a coloured prompt."
  :you-should-see "Row 6 shows three words written one after another: \"bold\" in bold letters, then \"underlined-reverse\" still bold but also underlined and in reverse colours, then \"bold-again\" in bold only, because the style was saved before the middle word and restored after it. If \"bold-again\" is underlined or reversed, the saved style was not restored. Below, the terminal was asked for its current style after the restore; the line \"Terminal answered:\" must match the line \"Correct answer:\" above it."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where XTPUSHSGR comes from, so it is the reference itself; the picture is xterm's own window.")
  :sequences ((:csi "Pm#" #\{ :name "XTPUSHSGR")
              (:csi "#" #\} :name "XTPOPSGR"))
  :area :sgr :observability (:status) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Functions using CSI, CSI # { / CSI Pm # {, Push video attributes onto stack (XTPUSHSGR)")
            (:doc :ctlseqs :where "Functions using CSI, CSI # }, Pop video attributes from stack (XTPOPSGR)"))
  :status :verified
  :notes "The attributes are read back with DECRQSS m. Pushes and pops are balanced within each test. ctlseqs says only that popping restores the attributes that were saved; that attributes left out of a selective push stay as they are follows from that and is what xterm 412 does (the push-underline-only test). libghostty-vt (M2 cross-check) does not implement the stack: the pop leaves the attributes unchanged, so it fails here rather than scoring unsupported."
  :tests ((test :slug :push-all :kind :status
            :steps ((:send (:csi "0" #\m) (:csi "1" #\m) (:csi "#" #\{) (:csi "4;7" #\m))
                    (:expect-status "m" :params (:sgr-set 1 4 7))
                    (:send (:csi "#" #\}))
                    (:expect-status "m" :params (:sgr-set 1)))
            :restore ((:send (:csi "0" #\m))))
          (test :slug :push-underline-only :kind :status
            :steps ((:send (:csi "0" #\m) (:csi "1;4" #\m) (:csi "4#" #\{) (:csi "0" #\m) (:csi "#" #\}))
                    (:expect-status "m" :params (:sgr-set 4)))
            :restore ((:send (:csi "0" #\m))))
          (test :slug :demo :kind :status
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Saving the text style and getting it back later")
                           (:csi "3;1" #\H)
                           (:text "\"bold\" was written in bold, then the style was saved; \"underlined-reverse\"")
                           (:csi "4;1" #\H)
                           (:text "was written in a new style; then the saved style was restored for \"bold-again\".")
                           (:csi "6;1" #\H) (:csi "1" #\m) (:text "bold") (:csi "#" #\{)
                           (:text " ") (:csi "4;7" #\m) (:text "underlined-reverse") (:csi "#" #\})
                           (:text " bold-again"))
                    (:expect-status "m" :params (:sgr-set 1))
                    (:send (:csi "0" #\m)
                           (:csi "8;1" #\H)
                           (:text "\"bold-again\" must be bold only, not underlined or reversed.")
                           (:csi "10;1" #\H) (:text "The style asked for after the restore:")
                           (:csi "11;1" #\H) (:text "Correct answer:      DECRQSS \"m\" answered \"0;1m\" (flag 1)"))
                    (:show-observation :at (12 1) :label "Terminal answered:   ")
                    (:snapshot))
            :restore ((:send (:csi "0" #\m))))))
