(behaviour :id kitty-keyboard-protocol/keyboard/super-hyper-meta-mask :origin :kitty
  :title "Separate bits for Super, Hyper and Meta"
  :description "Super, Hyper and Meta each have their own modifier bit. Pressing them together combines those bits, and reporting all keys also identifies the modifier keys themselves."
  :plain-title "Separate bits for Super, Hyper and Meta"
  :explain "Super, Hyper and Meta each have their own modifier bit. Pressing them together combines those bits, and reporting all keys also identifies the modifier keys themselves. The demo shows one gesture: Tap A while holding Super."
  :you-should-see "The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte."
  :exemplar (:system :kitty :caveat "Kitty runs on an owned virtual display with a US keyboard layout, not physical hardware.")
  :sequences ((:csi "=flags;mode" #\u :name "KITTY-KEYBOARD-FLAGS"))
  :area :keyboard :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :kitty-keyboard-protocol-doc :where "Modifiers")
            (:doc :kitty-keyboard-protocol-doc :where "Report all keys as escape codes"))
  :status :verified
  :required-rows (:super :hyper :meta :super-and-hyper-and-meta)
  :tests ((test :slug :super :kind :input
          :setup ((:send (:csi "?1" #\l) (:csi "=0" #\u)))
          :steps ((:send (:csi "=8" #\u))
                  (:input (:press :a :mods ())
                    (:expect-input (:kitty-tap :a 8 ())))
                  (:input (:press :a :mods (:super))
                    (:expect-input (:kitty-tap :a 8 (:super)))))
          :restore ((:send (:csi "?1" #\l) (:csi "=0" #\u))))
          (test :slug :hyper :kind :input
          :setup ((:send (:csi "?1" #\l) (:csi "=0" #\u)))
          :steps ((:send (:csi "=8" #\u))
                  (:input (:press :a :mods ())
                    (:expect-input (:kitty-tap :a 8 ())))
                  (:input (:keyboard-fixture :hyper-meta)
                    (:press :a :mods (:hyper))
                    (:expect-input (:kitty-tap :a 8 (:hyper) nil :hyper-meta))))
          :restore ((:send (:csi "?1" #\l) (:csi "=0" #\u))))
          (test :slug :meta :kind :input
          :setup ((:send (:csi "?1" #\l) (:csi "=0" #\u)))
          :steps ((:send (:csi "=8" #\u))
                  (:input (:press :a :mods ())
                    (:expect-input (:kitty-tap :a 8 ())))
                  (:input (:keyboard-fixture :hyper-meta)
                    (:press :a :mods (:meta))
                    (:expect-input (:kitty-tap :a 8 (:meta) nil :hyper-meta))))
          :restore ((:send (:csi "?1" #\l) (:csi "=0" #\u))))
          (test :slug :super-and-hyper-and-meta :kind :input
          :setup ((:send (:csi "?1" #\l) (:csi "=0" #\u)))
          :steps ((:send (:csi "=8" #\u))
                  (:input (:press :a :mods ())
                    (:expect-input (:kitty-tap :a 8 ())))
                  (:input (:keyboard-fixture :hyper-meta)
                    (:press :a :mods (:super :hyper :meta))
                    (:expect-input (:kitty-tap :a 8 (:super :hyper :meta) nil :hyper-meta))))
          :restore ((:send (:csi "?1" #\l) (:csi "=0" #\u))))
          (test :slug :demo :kind :input
          :setup ((:send (:csi "?1" #\l) (:csi "=0" #\u)))
          :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "Separate bits for Super, Hyper and Meta")
                    (:csi "3;1" #\H) (:text "Gesture: Tap A while holding Super")
                    (:csi "5;1" #\H) (:text "Kitty reference bytes: ESC [ 5 7 4 4 4 ; 9 u ESC [ 9 7 ; 9 u"))
                  (:send (:csi "=8" #\u))
                  (:input (:press :a :mods (:super))
                    (:expect-input (:kitty-tap :a 8 (:super))))
                  (:show-observation :at (7 1) :label "Captured bytes: ")
                  (:snapshot))
          :restore ((:send (:csi "?1" #\l) (:csi "=0" #\u))))))
