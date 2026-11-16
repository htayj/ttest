(behaviour :id kitty-keyboard-protocol/keyboard/alternate-key-identity :origin :kitty
  :title "Including a shifted shortcut identity"
  :description "With alternate reporting and disambiguation enabled, Control-Shift-I may include uppercase I as an alternate identity while keeping lowercase i as its primary identity."
  :plain-title "Including a shifted shortcut identity"
  :explain "A shortcut can have both an ordinary and a shifted identity. The demo taps Control-Shift-I using the US keyboard layout; the report keeps lowercase i as 105 and may also include uppercase I as 73."
  :you-should-see "The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The shifted identity may be absent; a redundant US base identity is also accepted."
  :exemplar (:system :kitty :caveat "Kitty is the originating implementation. An owned virtual X display and pinned US keyboard layout are used; not physical keyboard hardware.")
  :sequences ((:csi "?" #\u :name "KITTY-KEYBOARD-QUERY")
              (:csi "=flags;mode" #\u :name "KITTY-KEYBOARD-FLAGS")
              (:csi ">flags" #\u :name "KITTY-KEYBOARD-PUSH")
              (:csi "<number" #\u :name "KITTY-KEYBOARD-POP"))
  :area :keyboard :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :kitty-keyboard-protocol-doc :where "Report alternate keys") (:doc :kitty-keyboard-protocol-doc :where "Key codes"))
  :status :draft
  :notes "Independently source-audited by V1; pinned US layout. Alternate fields are optional and layout-specific. Accept absent, shifted I, and redundant US base identity i; do not require a non-US layout or fabricate one. Draft: captured bytes pass the library cross-check, but the shared observation formatter displays (no answer) for input observations. Kitty captures confirm this display gap; promotion awaits an honest observed-byte demo."
  :tests ((test :slug :scored :kind :input
            :setup ((:send (:csi "=0" #\u)))
            :steps ((:send (:csi "=5" #\u))
                    (:input (:press :i :mods (:control :shift) :event :tap) (:expect-input (:one-of (:bytes 27 91 49 48 53 59 54 117) (:bytes 27 91 49 48 53 58 55 51 59 54 117) (:bytes 27 91 49 48 53 58 55 51 58 49 48 53 59 54 117) (:bytes 27 91 49 48 53 58 58 49 48 53 59 54 117)))))
            :restore ((:send (:csi "?1049" #\l) (:csi "=0" #\u))))
          (test :slug :demo :kind :input
            :setup ((:send (:csi "=0" #\u)))
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "Including a shifted shortcut identity")
                           (:csi "3;1" #\H) (:text "Gesture: Tap Control-Shift-I on the pinned US layout")
                           (:csi "5;1" #\H) (:text "Expected escaped bytes: ESC [ 1 0 5 : 7 3 ; 6 u (alternates optional)"))
                    (:send (:csi "=5" #\u))
                    (:input (:press :i :mods (:control :shift) :event :tap) (:expect-input (:one-of (:bytes 27 91 49 48 53 59 54 117) (:bytes 27 91 49 48 53 58 55 51 59 54 117) (:bytes 27 91 49 48 53 58 55 51 58 49 48 53 59 54 117) (:bytes 27 91 49 48 53 58 58 49 48 53 59 54 117))))
                    (:show-observation :at (7 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi "?1049" #\l) (:csi "=0" #\u))))))
