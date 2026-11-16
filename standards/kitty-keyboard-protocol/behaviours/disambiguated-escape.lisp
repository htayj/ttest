(behaviour :id kitty-keyboard-protocol/keyboard/disambiguated-escape :origin :kitty
  :title "Telling Escape apart from the start of a command"
  :description "With disambiguation enabled, an Escape tap sends a key report rather than a bare escape byte. Without event reporting, only the press is sent."
  :plain-title "Telling Escape apart from the start of a command"
  :explain "An Escape key can otherwise look like the beginning of a terminal command. The demo requests an unmistakable key report and taps Escape; the report should contain 27 instead of sending a lone escape byte."
  :you-should-see "The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return."
  :exemplar (:system :kitty :caveat "Kitty is the originating implementation. An owned virtual X display and pinned US keyboard layout are used; not physical keyboard hardware.")
  :sequences ((:csi "?" #\u :name "KITTY-KEYBOARD-QUERY")
              (:csi "=flags;mode" #\u :name "KITTY-KEYBOARD-FLAGS")
              (:csi ">flags" #\u :name "KITTY-KEYBOARD-PUSH")
              (:csi "<number" #\u :name "KITTY-KEYBOARD-POP"))
  :area :keyboard :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :kitty-keyboard-protocol-doc :where "Disambiguate escape codes") (:doc :kitty-keyboard-protocol-doc :where "Event types"))
  :status :draft
  :notes "Independently source-audited by V1; pinned US layout.  Draft: captured bytes pass the library cross-check, but the shared observation formatter displays (no answer) for input observations. Kitty captures confirm this display gap; promotion awaits an honest observed-byte demo."
  :tests ((test :slug :scored :kind :input
            :setup ((:send (:csi "=0" #\u)))
            :steps ((:send (:csi "=1" #\u))
                    (:input (:press :escape :mods () :event :tap) (:expect-input (:bytes 27 91 50 55 117))))
            :restore ((:send (:csi "?1049" #\l) (:csi "=0" #\u))))
          (test :slug :demo :kind :input
            :setup ((:send (:csi "=0" #\u)))
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "Telling Escape apart from the start of a command")
                           (:csi "3;1" #\H) (:text "Gesture: Tap Escape")
                           (:csi "5;1" #\H) (:text "Expected escaped bytes: ESC [ 2 7 u"))
                    (:send (:csi "=1" #\u))
                    (:input (:press :escape :mods () :event :tap) (:expect-input (:bytes 27 91 50 55 117)))
                    (:show-observation :at (7 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi "?1049" #\l) (:csi "=0" #\u))))))
