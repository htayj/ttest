(behaviour :id kitty-keyboard-protocol/keyboard/editing-key-release-gated :origin :kitty
  :title "When Enter, Tab and Backspace report releases"
  :description "Turning on event reporting alone does not make the editing keys report releases. They need both escape-code reporting for all keys and event reporting to send the extra release bytes."
  :plain-title "When Enter, Tab and Backspace report releases"
  :explain "Turning on event reporting alone does not make the editing keys report releases. They need both escape-code reporting for all keys and event reporting to send the extra release bytes. The demo uses one key tap: Tap and release Enter with both options on."
  :you-should-see "The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text."
  :exemplar (:system :kitty :caveat "Kitty runs on an owned virtual display with a US keyboard layout, not physical hardware.")
  :sequences ((:csi "=flags;mode" #\u :name "KITTY-KEYBOARD-FLAGS"))
  :area :keyboard :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :kitty-keyboard-protocol-doc :where "Report event types")
            (:doc :kitty-keyboard-protocol-doc :where "Report all keys as escape codes"))
  :status :verified
  :required-rows (:enter :tab :backspace)
  :tests ((test :slug :enter :kind :input
          :setup ((:send (:csi "?1" #\l) (:csi "=0" #\u)))
          :steps ((:send (:csi "=3" #\u))
                  (:input (:press :enter :mods () :event :tap)
                    (:expect-input (:kitty-tap :enter 3 ())))
                  (:send (:csi "=8" #\u))
                  (:input (:press :enter :mods () :event :tap)
                    (:expect-input (:kitty-tap :enter 8 ())))
                  (:send (:csi "=10" #\u))
                  (:input (:press :enter :mods () :event :tap)
                    (:expect-input (:kitty-tap :enter 10 ()))))
          :restore ((:send (:csi "?1" #\l) (:csi "=0" #\u))))
          (test :slug :tab :kind :input
          :setup ((:send (:csi "?1" #\l) (:csi "=0" #\u)))
          :steps ((:send (:csi "=3" #\u))
                  (:input (:press :tab :mods () :event :tap)
                    (:expect-input (:kitty-tap :tab 3 ())))
                  (:send (:csi "=8" #\u))
                  (:input (:press :tab :mods () :event :tap)
                    (:expect-input (:kitty-tap :tab 8 ())))
                  (:send (:csi "=10" #\u))
                  (:input (:press :tab :mods () :event :tap)
                    (:expect-input (:kitty-tap :tab 10 ()))))
          :restore ((:send (:csi "?1" #\l) (:csi "=0" #\u))))
          (test :slug :backspace :kind :input
          :setup ((:send (:csi "?1" #\l) (:csi "=0" #\u)))
          :steps ((:send (:csi "=3" #\u))
                  (:input (:press :backspace :mods () :event :tap)
                    (:expect-input (:kitty-tap :backspace 3 ())))
                  (:send (:csi "=8" #\u))
                  (:input (:press :backspace :mods () :event :tap)
                    (:expect-input (:kitty-tap :backspace 8 ())))
                  (:send (:csi "=10" #\u))
                  (:input (:press :backspace :mods () :event :tap)
                    (:expect-input (:kitty-tap :backspace 10 ()))))
          :restore ((:send (:csi "?1" #\l) (:csi "=0" #\u))))
          (test :slug :demo :kind :input
          :setup ((:send (:csi "?1" #\l) (:csi "=0" #\u)))
          :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "When Enter, Tab and Backspace report releases")
                    (:csi "3;1" #\H) (:text "Gesture: Tap and release Enter with both options on")
                    (:csi "5;1" #\H) (:text "Kitty reference bytes: ESC [ 1 3 u ESC [ 1 3 ; 1 : 3 u"))
                  (:send (:csi "=10" #\u))
                  (:input (:press :enter :mods () :event :tap)
                    (:expect-input (:kitty-tap :enter 10 ())))
                  (:show-observation :at (7 1) :label "Captured bytes: ")
                  (:snapshot))
          :restore ((:send (:csi "?1" #\l) (:csi "=0" #\u))))))
