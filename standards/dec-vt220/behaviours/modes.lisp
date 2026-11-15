(behaviour :id dec-vt220/modes/dectcem-is-a-mode :origin :dec-vt220
  :title "DECTCEM (?25) is a settable DEC mode: set shows the text cursor, reset hides it"
  :description "CSI ? 25 l resets text cursor enable mode (the cursor is not displayed) and CSI ? 25 h sets it (the cursor is displayed); the mode's state is what DECRQM reports for ?25."
  :plain-title "Hiding and showing the cursor"
  :explain "Programs that draw animations, progress bars or full-screen pictures often hide the blinking cursor so it does not flicker around the screen, and show it again when they are done. The terminal keeps a single on/off switch for this."
  :you-should-see "There should be no cursor block at the end of the arrow on row 6. On a terminal that can report the switch, \"Terminal answered:\" must say ?25 is reset, matching \"Correct answer\". A real VT220 cannot send that report, so an unavailable report does not mean hiding failed. The picture shows whether the cursor is hidden; the scored check only reads the switch."
  :exemplar (:system :xterm-220 :stand-in t
             :caveat "Stand-in: no VT220 emulator runs here without ROMs (MAME vt240 needs them), so this is xterm configured to identify as a VT220 (decTerminalID 220), not DEC VT220 firmware. The switch is read back with DECRQM, a VT320 report a real VT220 does not have; on the picture only the missing cursor is VT220 evidence.")
  :sequences ((:csi "?25" #\h :name "DECTCEM"))
  :area :modes :level 2 :observability (:mode :presentation :reports-only) :encoding-axis :any
  :detection :none
  :sources ((:doc :dec-vt220-doc :where "Chapter 4, 4.6.7 Text Cursor Enable Mode (DECTCEM)")
            (:doc :dec-std-070 :where "Chapter 5, DECTCEM, p. 5-21")
            (:doc :dec-vt510-doc :where "DECTCEM—Text Cursor Enable Mode")
            (:doc :ctlseqs :where "CSI ? Pm h, Ps = 2 5"))
  :status :verified-provisional
  :notes "Reports-only: whether the cursor is drawn is a pixel question deferred to M3 (m2-design §1.3), so the state is read back with DECRQM (a Level 3 report). A genuine VT220 cannot be observed this way; an L2 reference run with --max-level 2 leaves the scored tests unobservable, and the demo picture is the only evidence there. Backends that answer DECRQM (xterm without --max-level, ghostty-vt) observe it."
  :tests ((test :slug :round-trip :kind :mode
            :steps ((:send (:csi "?25" #\l))
                    (:expect-mode (:dec 25) :reset)
                    (:send (:csi "?25" #\h))
                    (:expect-mode (:dec 25) :set))
            :restore ((:send (:csi "?25" #\h))))
          (test :slug :demo :kind :mode
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Hiding and showing the cursor")
                           (:csi "3;1" #\H)
                           (:text "The cursor was hidden and left at the end of the arrow on row 6.")
                           (:csi "4;1" #\H)
                           (:text "There must be no cursor block there.")
                           (:csi "8;1" #\H) (:text "Correct answer:      DECRQM says ?25 is reset (2)")
                           (:csi "?25" #\l))
                    (:expect-mode (:dec 25) :reset)
                    (:show-observation :at (9 1) :label "Terminal answered:   ")
                    (:send (:csi "6;1" #\H) (:text "The cursor is hidden; no block here ->  "))
                    (:snapshot))
            :restore ((:send (:csi "?25" #\h))))))

(behaviour :id dec-vt220/modes/decnrcm-is-a-mode :origin :dec-vt220
  :title "DECNRCM (?42) is a settable DEC mode selecting national or multinational character sets"
  :description "CSI ? 42 h sets character set mode (national replacement character sets, 7-bit) and CSI ? 42 l resets it (DEC multinational, 8-bit); the mode's state is what DECRQM reports for ?42."
  :plain-title "Switching between national and international alphabets"
  :explain "VT220s can work with one of several national 7-bit alphabets, in which a few symbols are replaced by letters such as £, Ä or Ø, or with DEC's 8-bit multinational alphabet that has all of them at once. A single switch selects between the two ways of working."
  :you-should-see "The terminal was asked to switch to national alphabets. On a terminal that can report this switch, \"Terminal answered:\" should say ?42 is set, matching \"Correct answer\". A real VT220 cannot send this report. No alphabet sample is drawn here, so this picture does not demonstrate that any letters changed."
  :exemplar (:system :xterm-220 :stand-in t
             :caveat "Stand-in: no VT220 emulator runs here without ROMs (MAME vt240 needs them), so this is xterm configured to identify as a VT220 (decTerminalID 220), not DEC VT220 firmware. The switch is read back with DECRQM, a VT320 report a real VT220 does not have.")
  :sequences ((:csi "?42" #\h :name "DECNRCM"))
  :area :modes :level 2 :observability (:mode :reports-only) :encoding-axis :any :detection :none
  :sources ((:doc :dec-vt220-doc :where "Chapter 4, 4.6.19 Character Set Mode (DECNRCM)")
            (:doc :dec-std-070 :where "Chapter 5, DECNRCM, p. 5-126")
            (:doc :dec-vt510-doc :where "DECNRCM—National Replacement Character Set Mode")
            (:doc :ctlseqs :where "CSI ? Pm h, Ps = 4 2"))
  :status :draft
  :notes "Reports-only: the visible effect is NRCS glyph selection, deferred to M3, so the state is read back with DECRQM (a Level 3 report). A genuine VT220 cannot be observed this way; --max-level 2 runs leave it unobservable. STD 070 Chapter 5 DECNRCM Note 3 additionally permits ignoring this sequence for North American and Dutch keyboard dialects; this harness does not select a keyboard dialect, so a failed round-trip alone cannot establish a conformance defect for those configurations. Retained as draft pending a dialect-aware glyph test."
  :tests ((test :slug :round-trip :kind :mode
            :steps ((:send (:csi "?42" #\h))
                    (:expect-mode (:dec 42) :set)
                    (:send (:csi "?42" #\l))
                    (:expect-mode (:dec 42) :reset))
            :restore ((:send (:csi "?42" #\l))))
          (test :slug :demo :kind :mode
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Switching between national and international alphabets")
                           (:csi "3;1" #\H)
                           (:text "The switch was set to national alphabets; the terminal was asked about it.")
                           (:csi "6;1" #\H) (:text "Correct answer:      DECRQM says ?42 is set (1)")
                           (:csi "?42" #\h))
                    (:expect-mode (:dec 42) :set)
                    (:show-observation :at (7 1) :label "Terminal answered:   ")
                    (:send (:csi "?42" #\l) (:csi "9;1" #\H))
                    (:snapshot))
            :restore ((:send (:csi "?42" #\l))))))
