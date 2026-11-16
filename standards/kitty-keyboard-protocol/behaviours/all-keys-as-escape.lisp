(behaviour :id kitty-keyboard-protocol/keyboard/all-keys-as-escape :origin :kitty
  :title "Reporting a letter as a key rather than text"
  :description "Flag 8 alone turns an ordinary A key tap into a canonical key report instead of sending the letter as text."
  :plain-title "Reporting a letter as a key rather than text"
  :explain "Instead of receiving a typed letter, a program can ask to receive the identity of the key. The demo taps the A key without Shift; the expected report contains 97, the number for lowercase a."
  :you-should-see "The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return."
  :exemplar (:system :kitty :caveat "Kitty is the originating implementation. An owned virtual X display and pinned US keyboard layout are used; not physical keyboard hardware.")
  :sequences ((:csi "?" #\u :name "KITTY-KEYBOARD-QUERY")
              (:csi "=flags;mode" #\u :name "KITTY-KEYBOARD-FLAGS")
              (:csi ">flags" #\u :name "KITTY-KEYBOARD-PUSH")
              (:csi "<number" #\u :name "KITTY-KEYBOARD-POP"))
  :area :keyboard :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :kitty-keyboard-protocol-doc :where "Report all keys as escape codes"))
  :status :draft
  :notes "Independently source-audited by V1; pinned US layout.  Draft: captured bytes pass the library cross-check, but the shared observation formatter displays (no answer) for input observations. Kitty captures confirm this display gap; promotion awaits an honest observed-byte demo."
  :tests ((test :slug :scored :kind :input
            :setup ((:send (:csi "=0" #\u)))
            :steps ((:send (:csi "=8" #\u))
                    (:input (:press :a :mods () :event :tap) (:expect-input (:bytes 27 91 57 55 117))))
            :restore ((:send (:csi "?1049" #\l) (:csi "=0" #\u))))
          (test :slug :demo :kind :input
            :setup ((:send (:csi "=0" #\u)))
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "Reporting a letter as a key rather than text")
                           (:csi "3;1" #\H) (:text "Gesture: Tap A without modifiers")
                           (:csi "5;1" #\H) (:text "Expected escaped bytes: ESC [ 9 7 u"))
                    (:send (:csi "=8" #\u))
                    (:input (:press :a :mods () :event :tap) (:expect-input (:bytes 27 91 57 55 117)))
                    (:show-observation :at (7 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi "?1049" #\l) (:csi "=0" #\u))))))
