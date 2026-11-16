(behaviour :id kitty-keyboard-protocol/keyboard/functional-key-table :origin :kitty
  :title "Keeping function-key endings distinct"
  :description "Disambiguation retains the functional-key table encoding. F3 uses a tilde-terminated report, not a report ending in u."
  :plain-title "Keeping function-key endings distinct"
  :explain "Not every key report ends in the letter u. The demo taps F3 with unambiguous reporting enabled; its report should contain 13 and end with a tilde."
  :you-should-see "The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return."
  :exemplar (:system :kitty :caveat "Kitty is the originating implementation. An owned virtual X display and pinned US keyboard layout are used; not physical keyboard hardware.")
  :sequences ((:csi "?" #\u :name "KITTY-KEYBOARD-QUERY")
              (:csi "=flags;mode" #\u :name "KITTY-KEYBOARD-FLAGS")
              (:csi ">flags" #\u :name "KITTY-KEYBOARD-PUSH")
              (:csi "<number" #\u :name "KITTY-KEYBOARD-POP"))
  :area :keyboard :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :kitty-keyboard-protocol-doc :where "Functional key definitions") (:doc :kitty-keyboard-protocol-doc :where "Disambiguate escape codes"))
  :status :draft
  :notes "Independently source-audited by V1; pinned US layout.  Draft: captured bytes pass the library cross-check, but the shared observation formatter displays (no answer) for input observations. Kitty captures confirm this display gap; promotion awaits an honest observed-byte demo."
  :tests ((test :slug :scored :kind :input
            :setup ((:send (:csi "=0" #\u)))
            :steps ((:send (:csi "=1" #\u))
                    (:input (:press :f3 :mods () :event :tap) (:expect-input (:bytes 27 91 49 51 126))))
            :restore ((:send (:csi "?1049" #\l) (:csi "=0" #\u))))
          (test :slug :demo :kind :input
            :setup ((:send (:csi "=0" #\u)))
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "Keeping function-key endings distinct")
                           (:csi "3;1" #\H) (:text "Gesture: Tap F3")
                           (:csi "5;1" #\H) (:text "Expected escaped bytes: ESC [ 1 3 ~"))
                    (:send (:csi "=1" #\u))
                    (:input (:press :f3 :mods () :event :tap) (:expect-input (:bytes 27 91 49 51 126)))
                    (:show-observation :at (7 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi "?1049" #\l) (:csi "=0" #\u))))))
