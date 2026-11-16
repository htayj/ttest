(behaviour :id xterm-modified-keys/encoding/modify-other-keys-level-one :origin :xterm
  :title "Spelling out Control-1"
  :description "The program selects xterm keyboard level 1 and its usual report format. Holding Control while tapping 1 sends a report containing 49 for the digit and 5 for Control. Holding Control while tapping Space still sends its familiar invisible zero byte, shown as 0x00. The two comparisons demonstrate which combinations level 1 changes. This is xterm modifyOtherKeys, not the kitty keyboard protocol."
  :plain-title "Spelling out Control-1"
  :explain "The program selects xterm keyboard level 1 and its usual report format. Holding Control while tapping 1 sends a report containing 49 for the digit and 5 for Control. Holding Control while tapping Space still sends its familiar invisible zero byte, shown as 0x00. The two comparisons demonstrate which combinations level 1 changes. This is xterm modifyOtherKeys, not the kitty keyboard protocol."
  :you-should-see "Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation."
  :exemplar (:system :xterm :caveat "Owned xterm on a virtual X display with pinned US layout; GUI input, not physical hardware.")
  :sequences ((:csi ">4;1" #\m :name "XTMODKEYS") (:csi ">4;0" #\f :name "XTFMTKEYS"))
  :area :keyboard :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Alt and Meta Keys, modifyOtherKeys levels 1 and 2 and formatOtherKeys") (:doc :ctlseqs :where "CSI > Pp ; Pv f, XTFMTKEYS") (:doc :xterm-man :where "VT100 Widget Resources, modifyOtherKeys levels 1/2 and formatOtherKeys values 0/1"))
  :status :draft
  :notes "Independent V6 source audit and two cold xterm scored/demo runs pass. The declared xterm-420 profile fails capture stabilization, while subject xterm is not yet in the shared reference plan. The library cross-check fails, so current policy leaves this draft. Complete evidence remains in V6 scratch pending M3c import.  The ctlseqs Alt-Tab and Shift-Tab examples conflict with the man page exclusion of labeled special keys and with admitted xterm 412 (Alt-Tab produced C2 89, Shift-Tab CSI Z). These fixtures use ordinary Control-1 and the documented Control-Space collision instead. Level 3 is deliberately outside this extraction."
  :tests ((test :slug :scored :kind :input
            :steps ((:send (:csi ">4;0" #\f) (:csi ">4;1" #\m))
                    (:input (:press :digit-1 :mods (:control)) (:expect-input (:bytes 27 91 50 55 59 53 59 52 57 126)))
                    (:input (:press :space :mods (:control)) (:expect-input (:bytes 0))))
            :restore ((:send (:csi ">4" #\m) (:csi ">4" #\f))))
          (test :slug :demo :kind :input
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:text "Spelling out Control-1"))
                    (:send (:csi ">4;0" #\f) (:csi ">4;1" #\m))
                    (:send (:csi "3;1" #\H) (:text "Gesture: Tap Control-1") (:csi "4;1" #\H) (:text "Expected escaped bytes: ESC [ 2 7 ; 5 ; 4 9 ~"))
                    (:input (:press :digit-1 :mods (:control)) (:expect-input (:bytes 27 91 50 55 59 53 59 52 57 126)))
                    (:show-observation :at (6 1) :label "Observed escaped bytes: ")
                    (:send (:csi "9;1" #\H) (:text "Gesture: Tap Control-Space (familiar zero-byte alias)") (:csi "10;1" #\H) (:text "Expected escaped bytes: 0x00"))
                    (:input (:press :space :mods (:control)) (:expect-input (:bytes 0)))
                    (:show-observation :at (12 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi ">4" #\m) (:csi ">4" #\f))))))

(behaviour :id xterm-modified-keys/encoding/modify-other-keys-level-two :origin :xterm
  :title "Telling Control-Space apart from a zero byte"
  :description "The program selects xterm keyboard level 2 and its usual report format. Holding Control while tapping Space now sends a report containing 32 for Space and 5 for Control, instead of its usual invisible zero byte. The screen compares that report with the bytes actually received. This is xterm modifyOtherKeys, not the kitty keyboard protocol."
  :plain-title "Telling Control-Space apart from a zero byte"
  :explain "The program selects xterm keyboard level 2 and its usual report format. Holding Control while tapping Space now sends a report containing 32 for Space and 5 for Control, instead of its usual invisible zero byte. The screen compares that report with the bytes actually received. This is xterm modifyOtherKeys, not the kitty keyboard protocol."
  :you-should-see "Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation."
  :exemplar (:system :xterm :caveat "Owned xterm on a virtual X display with pinned US layout; GUI input, not physical hardware.")
  :sequences ((:csi ">4;2" #\m :name "XTMODKEYS") (:csi ">4;0" #\f :name "XTFMTKEYS"))
  :area :keyboard :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Alt and Meta Keys, modifyOtherKeys levels 1 and 2 and formatOtherKeys") (:doc :ctlseqs :where "CSI > Pp ; Pv f, XTFMTKEYS") (:doc :xterm-man :where "VT100 Widget Resources, modifyOtherKeys levels 1/2 and formatOtherKeys values 0/1"))
  :status :draft
  :notes "Independent V6 source audit and two cold xterm scored/demo runs pass. The declared xterm-420 profile fails capture stabilization, while subject xterm is not yet in the shared reference plan. The library cross-check fails, so current policy leaves this draft. Complete evidence remains in V6 scratch pending M3c import.  The ctlseqs Alt-Tab and Shift-Tab examples conflict with the man page exclusion of labeled special keys and with admitted xterm 412 (Alt-Tab produced C2 89, Shift-Tab CSI Z). These fixtures use ordinary Control-1 and the documented Control-Space collision instead. Level 3 is deliberately outside this extraction."
  :tests ((test :slug :scored :kind :input
            :steps ((:send (:csi ">4;0" #\f) (:csi ">4;2" #\m))
                    (:input (:press :space :mods (:control)) (:expect-input (:bytes 27 91 50 55 59 53 59 51 50 126))))
            :restore ((:send (:csi ">4" #\m) (:csi ">4" #\f))))
          (test :slug :demo :kind :input
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:text "Telling Control-Space apart from a zero byte"))
                    (:send (:csi ">4;0" #\f) (:csi ">4;2" #\m))
                    (:send (:csi "3;1" #\H) (:text "Gesture: Tap Control-Space") (:csi "4;1" #\H) (:text "Expected escaped bytes: ESC [ 2 7 ; 5 ; 3 2 ~"))
                    (:input (:press :space :mods (:control)) (:expect-input (:bytes 27 91 50 55 59 53 59 51 50 126)))
                    (:show-observation :at (6 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi ">4" #\m) (:csi ">4" #\f))))))

(behaviour :id xterm-modified-keys/encoding/format-other-keys-selects-csi-u :origin :xterm
  :title "Changing the spelling of Control-1"
  :description "The program selects xterm keyboard level 1 and its alternate report format. Holding Control while tapping 1 sends a report containing 49 for the digit, then 5 for Control, ending in lowercase u. The screen compares that spelling with the bytes actually received. This is xterm formatOtherKeys, not the kitty keyboard protocol."
  :plain-title "Changing the spelling of Control-1"
  :explain "The program selects xterm keyboard level 1 and its alternate report format. Holding Control while tapping 1 sends a report containing 49 for the digit, then 5 for Control, ending in lowercase u. The screen compares that spelling with the bytes actually received. This is xterm formatOtherKeys, not the kitty keyboard protocol."
  :you-should-see "Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation."
  :exemplar (:system :xterm :caveat "Owned xterm on a virtual X display with pinned US layout; GUI input, not physical hardware.")
  :sequences ((:csi ">4;1" #\m :name "XTMODKEYS") (:csi ">4;1" #\f :name "XTFMTKEYS"))
  :area :keyboard :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Alt and Meta Keys, modifyOtherKeys levels 1 and 2 and formatOtherKeys") (:doc :ctlseqs :where "CSI > Pp ; Pv f, XTFMTKEYS") (:doc :xterm-man :where "VT100 Widget Resources, modifyOtherKeys levels 1/2 and formatOtherKeys values 0/1"))
  :status :draft
  :notes "Independent V6 source audit and two cold xterm scored/demo runs pass. The declared xterm-420 profile fails capture stabilization, while subject xterm is not yet in the shared reference plan. The library cross-check fails, so current policy leaves this draft. Complete evidence remains in V6 scratch pending M3c import.  The ctlseqs Alt-Tab and Shift-Tab examples conflict with the man page exclusion of labeled special keys and with admitted xterm 412 (Alt-Tab produced C2 89, Shift-Tab CSI Z). These fixtures use ordinary Control-1 and the documented Control-Space collision instead. Level 3 is deliberately outside this extraction."
  :tests ((test :slug :scored :kind :input
            :steps ((:send (:csi ">4;1" #\f) (:csi ">4;1" #\m))
                    (:input (:press :digit-1 :mods (:control)) (:expect-input (:bytes 27 91 52 57 59 53 117))))
            :restore ((:send (:csi ">4" #\m) (:csi ">4" #\f))))
          (test :slug :demo :kind :input
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:text "Changing the spelling of Control-1"))
                    (:send (:csi ">4;1" #\f) (:csi ">4;1" #\m))
                    (:send (:csi "3;1" #\H) (:text "Gesture: Tap Control-1") (:csi "4;1" #\H) (:text "Expected escaped bytes: ESC [ 4 9 ; 5 u"))
                    (:input (:press :digit-1 :mods (:control)) (:expect-input (:bytes 27 91 52 57 59 53 117)))
                    (:show-observation :at (6 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi ">4" #\m) (:csi ">4" #\f))))))
