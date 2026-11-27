(behaviour :id kitty-keyboard-protocol/keyboard/base-layout-alternate-key :origin :kitty
  :title "A shortcut can report its US key position"
  :description "Alternate key reporting can include both the key in the active layout and the key at the same position in a US layout. Ctrl with the US Y position reports Y on the US layout, but with German active it reports Z and gives Y as the base key."
  :plain-title "A shortcut can report its US key position"
  :explain "Changing the active layout changes which letter the key produces. The demo holds Ctrl and taps the US Y position while German is active. The report gives both letters, even though Shift is not held."
  :you-should-see "The first byte line shows Kitty's expected report: 122 names lowercase Z and 121 names lowercase Y. The empty slot between the two colons means there is no shifted letter. The second line shows what the terminal actually sent. ESC names the escape byte."
  :exemplar (:system :kitty :caveat "Kitty uses an owned virtual display with German in the second keyboard group, not physical hardware.")
  :sequences ((:csi "=flags;mode" #\u :name "KITTY-KEYBOARD-FLAGS"))
  :area :keyboard :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :kitty-keyboard-protocol-doc :where "Report alternate keys")
            (:doc :kitty-keyboard-protocol-doc :where "Key codes"))
  :status :verified
  :required-rows (:y)
  :tests ((test :slug :y :kind :input
          :setup ((:send (:csi "=0" #\u)))
          :steps ((:send (:csi "=5" #\u))
                  (:input (:press :y :mods (:control))
                    (:expect-input (:kitty-tap :y 5 (:control))))
                  (:input (:keyboard-fixture :second-group)
                    (:press :y :mods (:control))
                    (:expect-input (:kitty-tap :y 5 (:control) nil :second-group))))
          :restore ((:send (:csi "=0" #\u))))
          (test :slug :demo :kind :input
          :setup ((:send (:csi "=0" #\u)))
          :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "A shortcut can report its US key position")
                    (:csi "3;1" #\H) (:text "Gesture: Ctrl and the US Y position, with German active")
                    (:csi "5;1" #\H) (:text "Kitty reference bytes: ESC [ 1 2 2 : : 1 2 1 ; 5 u"))
                  (:send (:csi "=5" #\u))
                  (:input (:keyboard-fixture :second-group)
                    (:press :y :mods (:control))
                    (:expect-input (:kitty-tap :y 5 (:control) nil :second-group)))
                  (:show-observation :at (7 1) :label "Captured bytes: ")
                  (:snapshot))
          :restore ((:send (:csi "=0" #\u))))))
