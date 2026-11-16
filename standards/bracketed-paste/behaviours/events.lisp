(behaviour :id bracketed-paste/events/paste-wraps-when-enabled :origin :xterm
  :title "Marking pasted text"
  :description "A real clipboard paste inserts two leading spaces, paste me, and two trailing spaces. Paste mode adds an opening and closing marker around that exact interior."
  :plain-title "Marking pasted text"
  :explain "A real clipboard paste inserts two leading spaces, paste me, and two trailing spaces. Paste mode adds an opening and closing marker around that exact interior."
  :you-should-see "Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation."
  :exemplar (:system :xterm :caveat "Owned xterm on a virtual X display with pinned US layout; GUI input, not physical hardware.")
  :sequences ((:csi "?2004" #\h :name "?2004"))
  :area :modes :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Bracketed Paste Mode"))
  :status :verified-provisional
  :notes "Independent V6 source audit and two cold xterm scored/demo runs pass. The declared xterm-420 profile fails capture stabilization, while subject xterm is not yet in the shared reference plan. Current policy permits emulator-agreement provisional status. Complete evidence remains in V6 scratch pending M3c import. "
  :tests ((test :slug :scored :kind :input
            :steps ((:send (:csi "?2004" #\h))
                    (:input (:paste "  paste me  " :selection :primary) (:expect-input (:bytes 27 91 50 48 48 126 32 32 112 97 115 116 101 32 109 101 32 32 27 91 50 48 49 126))))
            :restore ((:send (:csi "?2004" #\l))))
          (test :slug :demo :kind :input
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:text "Marking pasted text"))
                    (:send (:csi "?2004" #\h))
                    (:send (:csi "3;1" #\H) (:text "Gesture: Paste two spaces, paste me, two spaces") (:csi "4;1" #\H) (:text "Expected escaped bytes: ESC [ 2 0 0 ~ 0x20 0x20 p a s t e 0x20 m e 0x20 0x20 + ESC [ 2 0 1 ~"))
                    (:input (:paste "  paste me  " :selection :primary) (:expect-input (:bytes 27 91 50 48 48 126 32 32 112 97 115 116 101 32 109 101 32 32 27 91 50 48 49 126)))
                    (:show-observation :at (6 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi "?2004" #\l))))))

(behaviour :id bracketed-paste/events/paste-unwrapped-when-disabled :origin :xterm
  :title "Leaving pasted text unmarked"
  :description "A real clipboard paste inserts two leading spaces, paste me, and two trailing spaces. With paste mode off, only that exact interior is sent, without markers."
  :plain-title "Leaving pasted text unmarked"
  :explain "A real clipboard paste inserts two leading spaces, paste me, and two trailing spaces. With paste mode off, only that exact interior is sent, without markers."
  :you-should-see "Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation."
  :exemplar (:system :xterm :caveat "Owned xterm on a virtual X display with pinned US layout; GUI input, not physical hardware.")
  :sequences ((:csi "?2004" #\h :name "?2004"))
  :area :modes :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Bracketed Paste Mode"))
  :status :verified-provisional
  :notes "Independent V6 source audit and two cold xterm scored/demo runs pass. The declared xterm-420 profile fails capture stabilization, while subject xterm is not yet in the shared reference plan. Current policy permits emulator-agreement provisional status. Complete evidence remains in V6 scratch pending M3c import. "
  :tests ((test :slug :scored :kind :input
            :steps ((:send (:csi "?2004" #\l))
                    (:input (:paste "  paste me  " :selection :primary) (:expect-input (:bytes 32 32 112 97 115 116 101 32 109 101 32 32))))
            :restore ((:send (:csi "?2004" #\l))))
          (test :slug :demo :kind :input
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:text "Leaving pasted text unmarked"))
                    (:send (:csi "?2004" #\l))
                    (:send (:csi "3;1" #\H) (:text "Gesture: Paste two spaces, paste me, two spaces") (:csi "4;1" #\H) (:text "Expected escaped bytes: 0x20 0x20 p a s t e 0x20 m e 0x20 0x20"))
                    (:input (:paste "  paste me  " :selection :primary) (:expect-input (:bytes 32 32 112 97 115 116 101 32 109 101 32 32)))
                    (:show-observation :at (6 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi "?2004" #\l))))))
