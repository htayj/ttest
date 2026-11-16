(behaviour :id kitty-keyboard-protocol/keyboard/legacy-enter-exception :origin :kitty
  :title "Keeping Enter usable with disambiguation"
  :description "Disambiguation alone preserves the ordinary carriage-return byte for Enter."
  :plain-title "Keeping Enter usable with disambiguation"
  :explain "Making ambiguous shortcuts distinct should still let Enter submit a command. The demo taps Enter with that feature enabled; it should send the ordinary carriage-return byte, displayed as 0x0D."
  :you-should-see "The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return."
  :exemplar (:system :kitty :caveat "Kitty is the originating implementation. An owned virtual X display and pinned US keyboard layout are used; not physical keyboard hardware.")
  :sequences ((:csi "?" #\u :name "KITTY-KEYBOARD-QUERY")
              (:csi "=flags;mode" #\u :name "KITTY-KEYBOARD-FLAGS")
              (:csi ">flags" #\u :name "KITTY-KEYBOARD-PUSH")
              (:csi "<number" #\u :name "KITTY-KEYBOARD-POP"))
  :area :keyboard :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :kitty-keyboard-protocol-doc :where "Disambiguate escape codes"))
  :status :draft
  :notes "Independently source-audited by V1; pinned US layout.  Draft: captured bytes pass the library cross-check, but the shared observation formatter displays (no answer) for input observations. Kitty captures confirm this display gap; promotion awaits an honest observed-byte demo."
  :tests ((test :slug :scored :kind :input
            :setup ((:send (:csi "=0" #\u)))
            :steps ((:send (:csi "=1" #\u))
                    (:input (:press :enter :mods () :event :tap) (:expect-input (:bytes 13))))
            :restore ((:send (:csi "?1049" #\l) (:csi "=0" #\u))))
          (test :slug :demo :kind :input
            :setup ((:send (:csi "=0" #\u)))
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "Keeping Enter usable with disambiguation")
                           (:csi "3;1" #\H) (:text "Gesture: Tap Enter")
                           (:csi "5;1" #\H) (:text "Expected escaped bytes: 0x0D"))
                    (:send (:csi "=1" #\u))
                    (:input (:press :enter :mods () :event :tap) (:expect-input (:bytes 13)))
                    (:show-observation :at (7 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi "?1049" #\l) (:csi "=0" #\u))))))
