(behaviour :id bracketed-paste/modes/bracketed-paste-mode-is-stored :origin :xterm
  :title "Bracketed paste mode 2004 is set and reset by DECSET/DECRST and reported by DECRQM"
  :description "CSI ? 2004 h turns on bracketed paste mode, in which pasted text is sent to the program between CSI 200 ~ and CSI 201 ~; CSI ? 2004 l turns it off. DECRQM reports 2004 set while it is on and reset after. The bracketing of pasted text needs a paste and is not checked here."
  :plain-title "Asking to have pasted text marked as pasted"
  :explain "Shells and editors can ask the terminal to mark text that is pasted, as opposed to typed, with an invisible code before and after it. The program can then insert pasted text as it is, instead of running each pasted line as a command or re-indenting it. Programs switch this on when they start and off when they exit."
  :you-should-see "Marking of pasted text (setting 2004) was switched on, then the terminal was asked whether it is on. The line \"Terminal answered:\" must read \"DECRQM says ?2004 is set (1)\", like the line \"Correct answer:\" above it. \"reset (2)\" means the switch was ignored, \"not recognised (0)\" that the terminal has no such setting, and \"(no answer)\" that it cannot report settings at all."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where bracketed paste comes from, so it is the reference itself; the picture is xterm's own window.")
  :sequences ((:csi "?2004" #\h :name "?2004"))
  :area :modes :observability (:mode) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Functions using CSI, CSI ? Pm h, DECSET, Ps = 2 0 0 4, Set bracketed paste mode")
            (:doc :ctlseqs :where "Bracketed Paste Mode"))
  :status :verified
  :notes "Mode storage only, per m2-design 1.3: the CSI 200 ~ / CSI 201 ~ wrapping needs a paste under the e2e harness (M3)."
  :tests ((test :slug :stored :kind :mode
            :steps ((:send (:csi "?2004" #\h))
                    (:expect-mode (:dec 2004) :set)
                    (:send (:csi "?2004" #\l))
                    (:expect-mode (:dec 2004) :reset))
            :restore ((:send (:csi "?2004" #\l))))
          (test :slug :demo :kind :mode
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking to have pasted text marked as pasted")
                           (:csi "3;1" #\H)
                           (:text "Marking of pasted text (setting 2004) was switched on, then the terminal")
                           (:csi "4;1" #\H) (:text "was asked whether it is on.")
                           (:csi "6;1" #\H) (:text "Correct answer:      DECRQM says ?2004 is set (1)")
                           (:csi "9;1" #\H)
                           (:text "\"reset (2)\" means the switch was ignored; \"not recognised (0)\" means the")
                           (:csi "10;1" #\H) (:text "terminal has no such setting.")
                           (:csi "?2004" #\h))
                    (:expect-mode (:dec 2004) :set)
                    (:show-observation :at (7 1) :label "Terminal answered:   ")
                    (:snapshot))
            :restore ((:send (:csi "?2004" #\l))))))
