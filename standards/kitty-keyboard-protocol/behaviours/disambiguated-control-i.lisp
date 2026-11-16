(behaviour :id kitty-keyboard-protocol/keyboard/disambiguated-control-i :origin :kitty
  :title "Telling Control-I apart from Tab"
  :description "With disambiguation enabled, Control-I reports the identity of I and its Control modifier instead of a tab byte."
  :plain-title "Telling Control-I apart from Tab"
  :explain "Control-I and Tab usually send the same character. The demo asks to tell them apart, then taps Control-I; the report should identify lowercase i as 105 and Control as 5."
  :you-should-see "The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return."
  :exemplar (:system :kitty :caveat "Kitty is the originating implementation. An owned virtual X display and pinned US keyboard layout are used; not physical keyboard hardware.")
  :sequences ((:csi "?" #\u :name "KITTY-KEYBOARD-QUERY")
              (:csi "=flags;mode" #\u :name "KITTY-KEYBOARD-FLAGS")
              (:csi ">flags" #\u :name "KITTY-KEYBOARD-PUSH")
              (:csi "<number" #\u :name "KITTY-KEYBOARD-POP"))
  :area :keyboard :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :kitty-keyboard-protocol-doc :where "Disambiguate escape codes") (:doc :kitty-keyboard-protocol-doc :where "Modifiers") (:doc :kitty-keyboard-protocol-doc :where "Key codes"))
  :status :draft
  :notes "Independently source-audited by V1; pinned US layout.  Draft: captured bytes pass the library cross-check, but the shared observation formatter displays (no answer) for input observations. Kitty captures confirm this display gap; promotion awaits an honest observed-byte demo."
  :tests ((test :slug :scored :kind :input
            :setup ((:send (:csi "=0" #\u)))
            :steps ((:send (:csi "=1" #\u))
                    (:input (:press :i :mods (:control) :event :tap) (:expect-input (:bytes 27 91 49 48 53 59 53 117))))
            :restore ((:send (:csi "?1049" #\l) (:csi "=0" #\u))))
          (test :slug :demo :kind :input
            :setup ((:send (:csi "=0" #\u)))
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "Telling Control-I apart from Tab")
                           (:csi "3;1" #\H) (:text "Gesture: Tap Control-I")
                           (:csi "5;1" #\H) (:text "Expected escaped bytes: ESC [ 1 0 5 ; 5 u"))
                    (:send (:csi "=1" #\u))
                    (:input (:press :i :mods (:control) :event :tap) (:expect-input (:bytes 27 91 49 48 53 59 53 117)))
                    (:show-observation :at (7 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi "?1049" #\l) (:csi "=0" #\u))))))
