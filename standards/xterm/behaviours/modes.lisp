(behaviour :id xterm/modes/xtsave-xtrestore-private-modes :origin :xterm
  :title "XTSAVE saves the named DEC private modes and XTRESTORE restores them"
  :description "CSI ? Pm s saves the current value of each DEC private mode named in Pm in a one-level cache per mode; CSI ? Pm r restores each named mode to the saved value, whatever it was set to in between."
  :plain-title "Saving terminal settings and putting them back later"
  :explain "A program can save the current value of particular terminal settings, change them for its own needs, and put the saved values back when it is done, without knowing what they were. For example, a program can save whether lines wrap at the right edge, switch wrapping off while it draws, and restore it afterwards."
  :you-should-see "Wrapping at the right edge (setting 7) was on; it was saved, switched off and then restored. Asked afterwards, the terminal must answer \"DECRQM says ?7 is set (1)\" on the line \"Terminal answered:\", like the line \"Correct answer:\" above it. \"reset (2)\" means the saved value was not put back."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where XTSAVE and XTRESTORE come from, so it is the reference itself; the picture is xterm's own window.")
  :sequences ((:csi "?Pm" #\s :name "XTSAVE")
              (:csi "?Pm" #\r :name "XTRESTORE"))
  :area :modes :observability (:mode) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Functions using CSI, CSI ? Pm s, Save DEC Private Mode Values (XTSAVE)")
            (:doc :ctlseqs :where "Functions using CSI, CSI ? Pm r, Restore DEC Private Mode Values (XTRESTORE)"))
  :status :verified
  :notes "Two modes in opposite starting states (DECAWM set, bracketed paste reset) show that restore puts back the saved value rather than setting or resetting. ctlseqs warns that CSI ? Pm s clashes with DEC's later use of CSI s and that the two may be confused; ttest sends the private form only."
  :tests ((test :slug :restores-set :kind :mode
            :steps ((:send (:csi "?7" #\h) (:csi "?7" #\s) (:csi "?7" #\l))
                    (:expect-mode (:dec 7) :reset)
                    (:send (:csi "?7" #\r))
                    (:expect-mode (:dec 7) :set))
            :restore ((:send (:csi "?7" #\h))))
          (test :slug :restores-reset :kind :mode
            :steps ((:send (:csi "?2004" #\l) (:csi "?2004" #\s) (:csi "?2004" #\h) (:csi "?2004" #\r))
                    (:expect-mode (:dec 2004) :reset))
            :restore ((:send (:csi "?2004" #\l))))
          (test :slug :demo :kind :mode
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Saving terminal settings and putting them back later")
                           (:csi "3;1" #\H)
                           (:text "Wrapping at the right edge (setting 7) was on. Its value was saved, then")
                           (:csi "4;1" #\H) (:text "wrapping was switched off, then the saved value was put back.")
                           (:csi "6;1" #\H) (:text "Correct answer:      DECRQM says ?7 is set (1)")
                           (:csi "9;1" #\H) (:text "\"reset (2)\" means the saved value was not put back.")
                           (:csi "?7" #\h) (:csi "?7" #\s) (:csi "?7" #\l) (:csi "?7" #\r))
                    (:expect-mode (:dec 7) :set)
                    (:show-observation :at (7 1) :label "Terminal answered:   ")
                    (:snapshot))
            :restore ((:send (:csi "?7" #\h))))))
