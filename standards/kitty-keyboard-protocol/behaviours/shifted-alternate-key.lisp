(behaviour :id kitty-keyboard-protocol/keyboard/shifted-alternate-key :origin :kitty
  :title "How Shift changes a shortcut report"
  :description "Kitty reports both lowercase i and uppercase I for Ctrl+Shift+I, but only lowercase i for Ctrl+I. Other terminals may omit the uppercase letter."
  :plain-title "How Shift changes a shortcut report"
  :explain "Kitty reports both lowercase i and uppercase I for Ctrl+Shift+I, but only lowercase i for Ctrl+I. Other terminals may omit the uppercase letter. The demo uses one key tap: Tap and release I while holding Ctrl and Shift."
  :you-should-see "The gesture is shown above two byte lines. The reference line lists the bytes expected from Kitty, and the captured line lists the bytes the terminal sent. ESC names the escape byte."
  :exemplar (:system :kitty :caveat "Kitty runs on an owned virtual display with a US keyboard layout, not physical hardware.")
  :sequences ((:csi "=flags;mode" #\u :name "KITTY-KEYBOARD-FLAGS"))
  :area :keyboard :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :kitty-keyboard-protocol-doc :where "Report alternate keys")
            (:doc :kitty-keyboard-protocol-doc :where "Key codes"))
  :status :verified
  :required-rows (:i)
  :tests ((test :slug :i :kind :input
          :setup ((:send (:csi "?1" #\l) (:csi "=0" #\u)))
          :steps ((:send (:csi "=5" #\u))
                  (:input (:press :i :mods (:control) :event :tap)
                    (:expect-input (:kitty-tap :i 5 (:control))))
                  (:input (:press :i :mods (:control :shift) :event :tap)
                    (:expect-input (:kitty-tap :i 5 (:control :shift)))))
          :restore ((:send (:csi "?1" #\l) (:csi "=0" #\u))))
          (test :slug :demo :kind :input
          :setup ((:send (:csi "?1" #\l) (:csi "=0" #\u)))
          :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "How Shift changes a shortcut report")
                    (:csi "3;1" #\H) (:text "Gesture: Tap and release I while holding Ctrl and Shift")
                    (:csi "5;1" #\H) (:text "Kitty reference bytes: ESC [ 1 0 5 : 7 3 ; 6 u"))
                  (:send (:csi "=5" #\u))
                  (:input (:press :i :mods (:control :shift) :event :tap)
                    (:expect-input (:kitty-tap :i 5 (:control :shift))))
                  (:show-observation :at (7 1) :label "Captured bytes: ")
                  (:snapshot))
          :restore ((:send (:csi "?1" #\l) (:csi "=0" #\u))))))
