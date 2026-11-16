(behaviour :id dec-vt420/keyboard/decbkm-selects-backarrow-byte :origin :dec-vt420 :level 4
  :title "Backarrow can send Backspace or Delete"
  :description "The demo taps Backspace twice. Backarrow mode set sends byte 8; mode reset sends byte 127. Neither byte is printed directly: the page spells out the captured bytes."
  :plain-title "Backarrow can send Backspace or Delete"
  :explain "The demo taps Backspace twice. Backarrow mode set sends byte 8; mode reset sends byte 127. Neither byte is printed directly: the page spells out the captured bytes."
  :you-should-see "The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Xterm stand-in on an owned display, not DEC firmware. Diagnostic evidence does not establish hardware conformance.")
  :sequences ((:csi "?67" #\h :name "DECBKM"))
  :area :keyboard :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :dec-vt420-doc :where "Chapter 11, Backarrow Key Mode (DECBKM), printed pp. 188–189") (:doc :dec-vt510-doc :where "DECBKM—Backarrow Key Mode") (:doc :dec-host-interface-checklist :where "SM/RM DEC Private 67=DECBKM, first used VT340, VT420"))
  :status :draft
  :notes "VT420 per-name primary description confirms BS/DEL semantics. Checklist names VT340 and VT420, so a broad VT3xx header cannot establish VT320 origin. Home/Level 4 retained pending model-specific VT340 audit. The VT420 description misspells the reset name DECKBKM; the heading and wire parameter identify DECBKM."
  :tests ((test :slug :scored :kind :input :geometry (24 80)
            :steps ((:send (:csi "?67" #\h))
                    (:input (:press :backspace :mods () :event :tap) (:expect-input (:bytes 8)))
                    (:send (:csi "?67" #\l))
                    (:input (:press :backspace :mods () :event :tap) (:expect-input (:bytes 127))))
            :restore ((:send (:csi "?25" #\h) (:csi "?1" #\l) (:esc ">") (:csi "?67" #\l))))
          (test :slug :demo :kind :input :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:text "Backarrow can send Backspace or Delete"))
                    (:send (:csi "3;1" #\H) (:text "Gesture: Backspace; mode set") (:csi "4;1" #\H) (:text "Expected escaped bytes: 0x08"))
                    (:send (:csi "?67" #\h))
                    (:input (:press :backspace :mods () :event :tap) (:expect-input (:bytes 8)))
                    (:show-observation :at (5 1) :label "Observed escaped bytes: ")
                    (:send (:csi "7;1" #\H) (:text "Gesture: Backspace; mode reset") (:csi "8;1" #\H) (:text "Expected escaped bytes: 0x7F"))
                    (:send (:csi "?67" #\l))
                    (:input (:press :backspace :mods () :event :tap) (:expect-input (:bytes 127)))
                    (:show-observation :at (9 1) :label "Observed escaped bytes: ")
                    (:send (:csi "?25" #\l))
                    (:snapshot))
            :restore ((:send (:csi "?25" #\h) (:csi "?1" #\l) (:esc ">") (:csi "?67" #\l))))))
