(behaviour :id kitty-keyboard-protocol/keyboard/release-event :origin :kitty
  :title "Reporting when Escape is released"
  :description "With event reporting enabled, a complete Escape tap reports a press followed by a release with event type 3."
  :plain-title "Reporting when Escape is released"
  :explain "A program can ask when a key is released, not just when it is pressed. The demo taps Escape; the expected bytes contain a press report followed by a release report whose event number is 3."
  :you-should-see "The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return."
  :exemplar (:system :kitty :caveat "Kitty is the originating implementation. An owned virtual X display and pinned US keyboard layout are used; not physical keyboard hardware.")
  :sequences ((:csi "?" #\u :name "KITTY-KEYBOARD-QUERY")
              (:csi "=flags;mode" #\u :name "KITTY-KEYBOARD-FLAGS")
              (:csi ">flags" #\u :name "KITTY-KEYBOARD-PUSH")
              (:csi "<number" #\u :name "KITTY-KEYBOARD-POP"))
  :area :keyboard :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :kitty-keyboard-protocol-doc :where "Event types") (:doc :kitty-keyboard-protocol-doc :where "Report event types") (:doc :kitty-keyboard-protocol-doc :where "Disambiguate escape codes"))
  :status :draft
  :notes "Independently source-audited by V1; pinned US layout.  Draft: captured bytes pass the library cross-check, but the shared observation formatter displays (no answer) for input observations. Kitty captures confirm this display gap; promotion awaits an honest observed-byte demo."
  :tests ((test :slug :scored :kind :input
            :setup ((:send (:csi "=0" #\u)))
            :steps ((:send (:csi "=3" #\u))
                    (:input (:press :escape :mods () :event :tap) (:expect-input (:one-of (:bytes 27 91 50 55 117 27 91 50 55 59 49 58 51 117) (:bytes 27 91 50 55 59 49 58 49 117 27 91 50 55 59 49 58 51 117)))))
            :restore ((:send (:csi "?1049" #\l) (:csi "=0" #\u))))
          (test :slug :demo :kind :input
            :setup ((:send (:csi "=0" #\u)))
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "Reporting when Escape is released")
                           (:csi "3;1" #\H) (:text "Gesture: Tap Escape (press then release)")
                           (:csi "5;1" #\H) (:text "Expected escaped bytes: ESC [ 2 7 u + ESC [ 2 7 ; 1 : 3 u"))
                    (:send (:csi "=3" #\u))
                    (:input (:press :escape :mods () :event :tap) (:expect-input (:one-of (:bytes 27 91 50 55 117 27 91 50 55 59 49 58 51 117) (:bytes 27 91 50 55 59 49 58 49 117 27 91 50 55 59 49 58 51 117))))
                    (:show-observation :at (7 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi "?1049" #\l) (:csi "=0" #\u))))))
