(behaviour :id kitty-keyboard-protocol/keyboard/repeat-event :origin :kitty
  :title "Distinguishing a repeated key from its first press"
  :description "Event reporting assigns event type 2 to a repeated Escape key while it remains held."
  :plain-title "Distinguishing a repeated key from its first press"
  :explain "Holding Escape sends a first press, then repeats, then a release. With event types enabled a program can tell them apart. The library cross-check encodes explicit events; it does not measure a physical hold."
  :you-should-see "The Gesture line says to hold Escape once. The observed bytes start with ESC [ 27 u (or an explicit first press), followed by one or more reports ending in :2u and a final :3u. The number of repeats can vary. On the repeat-off control there are none."
  :exemplar (:system :kitty :caveat "Kitty is the originating implementation. An owned virtual X display and pinned US keyboard layout are used; not physical keyboard hardware.")
  :sequences ((:csi "?" #\u :name "KITTY-KEYBOARD-QUERY")
              (:csi "=flags;mode" #\u :name "KITTY-KEYBOARD-FLAGS")
              (:csi ">flags" #\u :name "KITTY-KEYBOARD-PUSH")
              (:csi "<number" #\u :name "KITTY-KEYBOARD-POP"))
  :area :keyboard :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :kitty-keyboard-protocol-doc :where "Event types") (:doc :kitty-keyboard-protocol-doc :where "Report event types"))
  :status :draft
  :notes "The native case needs a calibrated owned display. It compares the PTY reports to the repeats passively observed between one key down and one key up; multiple taps cannot substitute. The explicit library encoder is a cross-check only."
  :tests ((test :slug :scored :kind :input
            :setup ((:send (:csi "=0" #\u)))
            :steps ((:send (:csi "=3" #\u))
                    (:input (:press :escape :event :hold-off) (:expect-input (:escape-hold 3) :max-bytes 4096))
                    (:input (:press :escape :event :hold-on) (:expect-input (:escape-hold 3) :max-bytes 4096))
                    (:send (:csi "=1" #\u))
                    (:input (:press :escape :event :hold-on) (:expect-input (:escape-hold 1) :max-bytes 4096)))
            :restore ((:send (:csi "?1049" #\l) (:csi "=0" #\u))))
          (test :slug :demo :kind :input
            :setup ((:send (:csi "=0" #\u)))
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "Distinguishing a repeated key from its first press")
                           (:csi "3;1" #\H) (:text "Gesture: Hold Escape once, then release")
                           (:csi "5;1" #\H) (:text "Expected escaped bytes: ESC [ 27 u, then repeats (:2u), then release (:3u)"))
                    (:send (:csi "=3" #\u))
                    (:input (:press :escape :event :hold-on) (:expect-input (:escape-hold 3) :max-bytes 4096))
                    (:show-observation :at (7 1) :label "Observed escaped bytes: ")
                    (:snapshot))
            :restore ((:send (:csi "?1049" #\l) (:csi "=0" #\u))))))
