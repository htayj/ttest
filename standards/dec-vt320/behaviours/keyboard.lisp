(behaviour :id dec-vt320/keyboard/decnkm-selects-keypad-encoding :origin :dec-vt320 :level 3
  :title "Two ways to switch the keypad"
  :description "The numeric-keypad mode selects the same application and numeric reports as the older keypad commands. Four trials compare the mode commands and the older commands using actual keypad keys."
  :plain-title "Two ways to switch the keypad"
  :explain "The numeric-keypad mode selects the same application and numeric reports as the older keypad commands. Four trials compare the mode commands and the older commands using actual keypad keys."
  :you-should-see "The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label."
  :exemplar (:system :xterm-320 :stand-in t
             :caveat "Xterm stand-in on an owned display, not DEC firmware. Diagnostic evidence does not establish hardware conformance.")
  :sequences ((:csi "?66" #\h :name "DECNKM") (:esc "=" :name "DECKPAM") (:esc ">" :name "DECKPNM"))
  :area :keyboard :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :dec-std-070 :where "Chapter 6, DECNKM, Levels 2x, 3, printed p. 6-68") (:doc :dec-vt510-doc :where "DECNKM—Numeric Keypad Mode, Available in VT Level 4 mode only"))
  :status :draft
  :notes "Home remains dec-vt320, registry Level 3. STD 070 explicitly says Levels 2x,3; the later VT510 page limits availability to its VT Level 4 emulation. These describe model/extension availability, not an unconditional Level 2 baseline. No rehoming or registry level change inferred. Xterm numLock false."
  :tests ((test :slug :scored :kind :input :geometry (24 80)
            :steps ((:send (:csi "20" #\l) (:csi "?66" #\h))
                    (:input (:press :kp-1 :mods () :event :tap) (:expect-input (:bytes 27 79 113)))
                    (:send (:csi "20" #\l) (:csi "?66" #\l))
                    (:input (:press :kp-enter :mods () :event :tap) (:expect-input (:bytes 13)))
                    (:send (:csi "20" #\l) (:esc "="))
                    (:input (:press :kp-enter :mods () :event :tap) (:expect-input (:bytes 27 79 77)))
                    (:send (:csi "20" #\l) (:esc ">"))
                    (:input (:press :kp-1 :mods () :event :tap) (:expect-input (:bytes 49))))
            :restore ((:send (:csi "?25" #\h) (:csi "?1" #\l) (:esc ">") (:csi "?67" #\l))))
          (test :slug :demo :kind :input :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:text "Two ways to switch the keypad"))
                    (:send (:csi "3;1" #\H) (:text "Gesture: KP-1 after mode set") (:csi "4;1" #\H) (:text "Expected escaped bytes: ESC O q"))
                    (:send (:csi "20" #\l) (:csi "?66" #\h))
                    (:input (:press :kp-1 :mods () :event :tap) (:expect-input (:bytes 27 79 113)))
                    (:show-observation :at (5 1) :label "Observed escaped bytes: ")
                    (:send (:csi "7;1" #\H) (:text "Gesture: KP-ENTER after mode reset") (:csi "8;1" #\H) (:text "Expected escaped bytes: 0x0D"))
                    (:send (:csi "20" #\l) (:csi "?66" #\l))
                    (:input (:press :kp-enter :mods () :event :tap) (:expect-input (:bytes 13)))
                    (:show-observation :at (9 1) :label "Observed escaped bytes: ")
                    (:send (:csi "11;1" #\H) (:text "Gesture: KP-ENTER after ESC =") (:csi "12;1" #\H) (:text "Expected escaped bytes: ESC O M"))
                    (:send (:csi "20" #\l) (:esc "="))
                    (:input (:press :kp-enter :mods () :event :tap) (:expect-input (:bytes 27 79 77)))
                    (:show-observation :at (13 1) :label "Observed escaped bytes: ")
                    (:send (:csi "15;1" #\H) (:text "Gesture: KP-1 after ESC >") (:csi "16;1" #\H) (:text "Expected escaped bytes: 1"))
                    (:send (:csi "20" #\l) (:esc ">"))
                    (:input (:press :kp-1 :mods () :event :tap) (:expect-input (:bytes 49)))
                    (:show-observation :at (17 1) :label "Observed escaped bytes: ")
                    (:send (:csi "?25" #\l))
                    (:snapshot))
            :restore ((:send (:csi "?25" #\h) (:csi "?1" #\l) (:esc ">") (:csi "?67" #\l))))))
