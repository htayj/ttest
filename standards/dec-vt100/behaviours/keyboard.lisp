(behaviour :id dec-vt100/keyboard/decckm-selects-cursor-encoding :origin :dec-vt100 :level 1
  :title "Arrow keys switch their reports"
  :description "The four arrow keys send cursor movements in normal mode and application reports in application mode. The demo taps Up, Down, Right and Left in that order in each mode."
  :plain-title "Arrow keys switch their reports"
  :explain "The four arrow keys send cursor movements in normal mode and application reports in application mode. The demo taps Up, Down, Right and Left in that order in each mode."
  :you-should-see "The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label."
  :exemplar (:system :xterm-102 :stand-in t
             :caveat "Xterm stand-in on an owned display, not DEC firmware. Diagnostic evidence does not establish hardware conformance.")
  :sequences ((:csi "?1" #\h :name "DECCKM"))
  :area :keyboard :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :vt100-ug :where "Chapter 3, Control Sequences, DECCKM; Tables 3-6, 3-7 and 3-8; VT52 Compatible Mode, Enter ANSI Mode"))
  :status :draft
  :notes "VT100 User Guide requires ANSI mode and application keypad for DECCKM; both are explicitly selected. ESC < leaves VT52 without using private mode 2, which selects VT52 on rxvt-unicode even when set. Xterm adapter fixes numLock false and the US layout. Four actual arrows are injected, not typed escape sequences. Firmware reference unavailable in this extraction."
  :tests ((test :slug :scored :kind :input :geometry (24 80)
            :setup ((:send (:esc "<")))
            :steps ((:send (:esc "=") (:csi "?1" #\l))
                    (:input (:press :up :mods () :event :tap) (:press :down :mods () :event :tap) (:press :right :mods () :event :tap) (:press :left :mods () :event :tap) (:expect-input (:bytes 27 91 65 27 91 66 27 91 67 27 91 68)))
                    (:send (:esc "=") (:csi "?1" #\h))
                    (:input (:press :up :mods () :event :tap) (:press :down :mods () :event :tap) (:press :right :mods () :event :tap) (:press :left :mods () :event :tap) (:expect-input (:bytes 27 79 65 27 79 66 27 79 67 27 79 68))))
            :restore ((:send (:esc "<") (:csi "?25" #\h) (:csi "?1" #\l) (:esc ">") (:csi "?67" #\l))))
          (test :slug :demo :kind :input :geometry (24 80)
            :setup ((:send (:esc "<")))
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:text "Arrow keys switch their reports"))
                    (:send (:csi "3;1" #\H) (:text "Gesture: Up, Down, Right, Left; normal") (:csi "4;1" #\H) (:text "Expected escaped bytes: ESC [ A + ESC [ B + ESC [ C + ESC [ D"))
                    (:send (:esc "=") (:csi "?1" #\l))
                    (:input (:press :up :mods () :event :tap) (:press :down :mods () :event :tap) (:press :right :mods () :event :tap) (:press :left :mods () :event :tap) (:expect-input (:bytes 27 91 65 27 91 66 27 91 67 27 91 68)))
                    (:show-observation :at (5 1) :label "Observed escaped bytes: ")
                    (:send (:csi "7;1" #\H) (:text "Gesture: Up, Down, Right, Left; application") (:csi "8;1" #\H) (:text "Expected escaped bytes: ESC O A ESC O B ESC O C ESC O D"))
                    (:send (:esc "=") (:csi "?1" #\h))
                    (:input (:press :up :mods () :event :tap) (:press :down :mods () :event :tap) (:press :right :mods () :event :tap) (:press :left :mods () :event :tap) (:expect-input (:bytes 27 79 65 27 79 66 27 79 67 27 79 68)))
                    (:show-observation :at (9 1) :label "Observed escaped bytes: ")
                    (:send (:csi "?25" #\l))
                    (:snapshot))
            :restore ((:send (:esc "<") (:csi "?25" #\h) (:csi "?1" #\l) (:esc ">") (:csi "?67" #\l))))))

(behaviour :id dec-vt100/keyboard/deckpam-selects-application-keypad :origin :dec-vt100 :level 1
  :title "The keypad can send application reports"
  :description "The demo presses the physical-keypad identities KP_1 and KP_Enter after selecting application mode. They send short escape reports instead of a number and carriage return."
  :plain-title "The keypad can send application reports"
  :explain "The demo presses the physical-keypad identities KP_1 and KP_Enter after selecting application mode. They send short escape reports instead of a number and carriage return."
  :you-should-see "The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label."
  :exemplar (:system :xterm-102 :stand-in t
             :caveat "Xterm stand-in on an owned display, not DEC firmware. Diagnostic evidence does not establish hardware conformance.")
  :sequences ((:esc "=" :name "DECKPAM"))
  :area :keyboard :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :vt100-ug :where "Chapter 3, Control Sequences, DECKPAM; Tables 3-6, 3-7 and 3-8; VT52 Compatible Mode, Enter ANSI Mode"))
  :status :draft
  :notes "Actual KP_1/KP_Enter injections with numLock false; linefeed/newline mode is reset. No top-row digit or ordinary Return substitution."
  :tests ((test :slug :scored :kind :input :geometry (24 80)
            :setup ((:send (:esc "<")))
            :steps ((:send (:csi "20" #\l) (:esc ">") (:esc "="))
                    (:input (:press :kp-1 :mods () :event :tap) (:expect-input (:bytes 27 79 113)))
                    (:send (:csi "20" #\l) (:esc ">") (:esc "="))
                    (:input (:press :kp-enter :mods () :event :tap) (:expect-input (:bytes 27 79 77))))
            :restore ((:send (:esc "<") (:csi "?25" #\h) (:csi "?1" #\l) (:esc ">") (:csi "?67" #\l))))
          (test :slug :demo :kind :input :geometry (24 80)
            :setup ((:send (:esc "<")))
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:text "The keypad can send application reports"))
                    (:send (:csi "3;1" #\H) (:text "Gesture: KP-1") (:csi "4;1" #\H) (:text "Expected escaped bytes: ESC O q"))
                    (:send (:csi "20" #\l) (:esc ">") (:esc "="))
                    (:input (:press :kp-1 :mods () :event :tap) (:expect-input (:bytes 27 79 113)))
                    (:show-observation :at (5 1) :label "Observed escaped bytes: ")
                    (:send (:csi "7;1" #\H) (:text "Gesture: KP-ENTER") (:csi "8;1" #\H) (:text "Expected escaped bytes: ESC O M"))
                    (:send (:csi "20" #\l) (:esc ">") (:esc "="))
                    (:input (:press :kp-enter :mods () :event :tap) (:expect-input (:bytes 27 79 77)))
                    (:show-observation :at (9 1) :label "Observed escaped bytes: ")
                    (:send (:csi "?25" #\l))
                    (:snapshot))
            :restore ((:send (:esc "<") (:csi "?25" #\h) (:csi "?1" #\l) (:esc ">") (:csi "?67" #\l))))))

(behaviour :id dec-vt100/keyboard/deckpnm-restores-numeric-keypad :origin :dec-vt100 :level 1
  :title "The keypad returns to numbers"
  :description "The demo presses the physical-keypad identities KP_1 and KP_Enter after selecting numeric mode. They send the digit 1 and a carriage return instead of application reports."
  :plain-title "The keypad returns to numbers"
  :explain "The demo presses the physical-keypad identities KP_1 and KP_Enter after selecting numeric mode. They send the digit 1 and a carriage return instead of application reports."
  :you-should-see "The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label."
  :exemplar (:system :xterm-102 :stand-in t
             :caveat "Xterm stand-in on an owned display, not DEC firmware. Diagnostic evidence does not establish hardware conformance.")
  :sequences ((:esc ">" :name "DECKPNM"))
  :area :keyboard :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :vt100-ug :where "Chapter 3, Control Sequences, DECKPNM; Tables 3-6, 3-7 and 3-8; VT52 Compatible Mode, Enter ANSI Mode"))
  :status :draft
  :notes "Actual KP_1/KP_Enter injections with numLock false; linefeed/newline mode is reset. No top-row digit or ordinary Return substitution."
  :tests ((test :slug :scored :kind :input :geometry (24 80)
            :setup ((:send (:esc "<")))
            :steps ((:send (:csi "20" #\l) (:esc "=") (:esc ">"))
                    (:input (:press :kp-1 :mods () :event :tap) (:expect-input (:bytes 49)))
                    (:send (:csi "20" #\l) (:esc "=") (:esc ">"))
                    (:input (:press :kp-enter :mods () :event :tap) (:expect-input (:bytes 13))))
            :restore ((:send (:esc "<") (:csi "?25" #\h) (:csi "?1" #\l) (:esc ">") (:csi "?67" #\l))))
          (test :slug :demo :kind :input :geometry (24 80)
            :setup ((:send (:esc "<")))
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:text "The keypad returns to numbers"))
                    (:send (:csi "3;1" #\H) (:text "Gesture: KP-1") (:csi "4;1" #\H) (:text "Expected escaped bytes: 1"))
                    (:send (:csi "20" #\l) (:esc "=") (:esc ">"))
                    (:input (:press :kp-1 :mods () :event :tap) (:expect-input (:bytes 49)))
                    (:show-observation :at (5 1) :label "Observed escaped bytes: ")
                    (:send (:csi "7;1" #\H) (:text "Gesture: KP-ENTER") (:csi "8;1" #\H) (:text "Expected escaped bytes: 0x0D"))
                    (:send (:csi "20" #\l) (:esc "=") (:esc ">"))
                    (:input (:press :kp-enter :mods () :event :tap) (:expect-input (:bytes 13)))
                    (:show-observation :at (9 1) :label "Observed escaped bytes: ")
                    (:send (:csi "?25" #\l))
                    (:snapshot))
            :restore ((:send (:esc "<") (:csi "?25" #\h) (:csi "?1" #\l) (:esc ">") (:csi "?67" #\l))))))
