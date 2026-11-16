(behaviour :id kitty-keyboard-protocol/keyboard/modifier-mask :origin :kitty
  :title "Combining Shift and Control in a key report"
  :description "Modifier bits are added and then increased by one. Control plus Shift therefore produces modifier value 6; the primary key identity stays lowercase."
  :plain-title "Combining Shift and Control in a key report"
  :explain "A key report can identify several held modifier keys together. The demo taps Control-Shift-I; it should identify lowercase i as 105 and the two held modifiers together as 6."
  :you-should-see "The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return."
  :exemplar (:system :kitty :caveat "Kitty is the originating implementation. An owned virtual X display and pinned US keyboard layout are used; not physical keyboard hardware.")
  :sequences ((:csi "?" #\u :name "KITTY-KEYBOARD-QUERY")
              (:csi "=flags;mode" #\u :name "KITTY-KEYBOARD-FLAGS")
              (:csi ">flags" #\u :name "KITTY-KEYBOARD-PUSH")
              (:csi "<number" #\u :name "KITTY-KEYBOARD-POP"))
  :area :keyboard :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :kitty-keyboard-protocol-doc :where "Modifiers") (:doc :kitty-keyboard-protocol-doc :where "Key codes"))
  :status :draft
  :notes "Independently source-audited by V1; pinned US layout. The X11 injector may emit separate modifier transitions, but flag 8 is disabled here so those are not reported. Draft: captured bytes pass the library cross-check, but the shared observation formatter displays (no answer) for input observations. Kitty captures confirm this display gap; promotion awaits an honest observed-byte demo."
  :tests ((test :slug :scored :kind :input
            :setup ((:send (:csi "=0" #\u)))
            :steps ((:send (:csi "=1" #\u))
                    (:input (:press :i :mods (:control :shift) :event :tap) (:expect-input (:bytes 27 91 49 48 53 59 54 117))))
            :restore ((:send (:csi "?1049" #\l) (:csi "=0" #\u))))
          (test :slug :demo :kind :input
            :setup ((:send (:csi "=0" #\u)))
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "Combining Shift and Control in a key report")
                           (:csi "3;1" #\H) (:text "Gesture: Tap Control-Shift-I")
                           (:csi "5;1" #\H) (:text "Expected escaped bytes: ESC [ 1 0 5 ; 6 u"))
                    (:send (:csi "=1" #\u))
                    (:input (:press :i :mods (:control :shift) :event :tap) (:expect-input (:bytes 27 91 49 48 53 59 54 117)))
                    (:show-observation :at (7 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi "?1049" #\l) (:csi "=0" #\u))))))
