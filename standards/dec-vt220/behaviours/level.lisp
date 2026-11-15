(behaviour :id dec-vt220/level/decscl-performs-soft-reset :origin :dec-vt220
  :title "DECSCL resets the terminal: origin mode and margins are reset"
  :description "Selecting a supported conformance level with CSI Pl ; Pc \" p also resets the terminal (a soft reset, DECSTR, per the VT220 manual and DEC STD 070; a hard reset, RIS, per the VT320, VT420, VT510 and VT520 manuals), so either way origin mode is reset and the scrolling region becomes the whole screen."
  :plain-title "Choosing a compatibility level also tidies up the terminal"
  :explain "A DEC terminal can be told to behave like an older model, or like its full self, by choosing a \"conformance level\". Choosing a level also resets the terminal's settings to known defaults, so a program that starts by choosing a level knows exactly what state it is in."
  :you-should-see "Rows 5 to 10 were made a scrolling region with positions counted from its top, then the terminal was told to switch to its own compatibility level. The A covers the dot at the start of row 12 and the B the dot at the start of row 11, because the level switch undid the scrolling region and the relative counting. If the A sits on row 10 instead, or the sentence on row 6 moved up to row 5, the level switch did not reset the terminal."
  :exemplar (:system :xterm-220 :stand-in t
             :caveat "Stand-in: no VT220 emulator runs here without ROMs (MAME vt240 needs them), so this is xterm configured to identify as a VT220 (decTerminalID 220), not DEC VT220 firmware.")
  :sequences ((:csi "Pl;Pc\"" #\p :name "DECSCL") (:csi "?6" #\h :name "DECOM") (:csi "Pt;Pb" #\r :name "DECSTBM"))
  :area :level :level 2 :observability (:cursor :grid) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply dec-vt100/cursor/cup-honours-origin-mode)
  :sources ((:doc :dec-vt220-doc :where "Chapter 4, 4.5 Select C1 Controls, DECSCL soft-reset comparison")
            (:doc :dec-std-070 :where "Chapter 4, SELECT CONFORMANCE LEVEL DECSCL, Note 3, p. 22")
            (:doc :dec-vt510-doc :where "DECSCL—Select Conformance Level, Note (says a hard reset, RIS)")
            (:doc :ctlseqs :where "CSI Pl ; Pc \" p, and the notes on DEC's manuals in the closing sections"))
  :status :verified-provisional
  :notes "Disputed in part: STD 070 (Note 3 and the algorithm, which calls the soft-reset procedure) and the VT220 manual (4.5) say a soft reset; the VT510 manual's note (and, per ctlseqs, the VT320/VT420/VT520 manuals) says a hard reset (RIS). Both reset origin mode and the margins, which is all the tests check; nothing here depends on whether the screen is cleared or the tab stops. xterm performs the soft reset. The level selected is the one the probe found (DECSCL to the terminal's own level, 7-bit replies), so the test never leaves the terminal at a lower level."
  :tests ((test :slug :origin-mode :kind :cursor
            :steps ((:send (:csi "5;10" #\r) (:csi "?6" #\h) (:decscl :probed) (:csi "24;1" #\H))
                    (:expect-cursor 24 1))
            :restore ((:send (:decscl :probed))))
          (test :slug :margins :kind :cursor
            :steps ((:send (:csi "5;10" #\r) (:decscl :probed) (:csi "10;1" #\H) (:c0 :lf))
                    (:expect-cursor 11 1))
            :restore ((:send (:decscl :probed))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Choosing a compatibility level also tidies up the terminal")
                           (:csi "3;1" #\H)
                           (:text "Rows 5-10 became a scrolling region counted from its top; then the")
                           (:csi "4;1" #\H)
                           (:text "terminal was told to switch to its own compatibility level.")
                           (:csi "6;1" #\H)
                           (:text "This sentence is on row 6 and must not move.")
                           (:csi "11;1" #\H) (:text ".")
                           (:csi "11;3" #\H) (:text "<- B covers this dot: a line feed from row 10 must not scroll")
                           (:csi "12;1" #\H) (:text ".")
                           (:csi "12;3" #\H) (:text "<- A covers this dot: row 12 counts from the top of the screen")
                           (:csi "5;10" #\r) (:csi "?6" #\h) (:decscl :probed)
                           (:csi "12;1" #\H) (:text "A")
                           (:csi "10;1" #\H) (:c0 :lf) (:text "B"))
                    (:expect-cursor 11 2)
                    (:expect-grid (:cell 12 1 "A") (:cell 11 1 "B"))
                    (:send (:csi "?6" #\l) (:csi "" #\r) (:csi "15;1" #\H))
                    (:snapshot))
            :restore ((:send (:decscl :probed))))))

(behaviour :id dec-vt220/level/decscl-ignores-unsupported-level :origin :dec-std-070
  :title "DECSCL with an unsupported level is ignored"
  :description "A DECSCL whose first parameter names a conformance level the device does not support (for example 69) is ignored entirely: no level change and no soft reset."
  :plain-title "Asking for a compatibility level that does not exist changes nothing"
  :explain "If a program asks a terminal for a compatibility level it does not have, the request must be ignored, not half-obeyed: in particular the terminal must not reset its settings. Programs written for newer terminals can then ask for their level without upsetting older ones."
  :you-should-see "Rows 5 to 10 were made a scrolling region with positions counted from its top, and the terminal was then asked for compatibility level 69, which no terminal has. Nothing should change: the cursor was then sent to \"row 24\", which inside the region means its last row, row 10, so the A covers the dot on row 10. The line \"Terminal answered:\" must match \"Correct answer: row 6, column 2\", the position after A counted from the top of the region. A terminal that reset itself puts the A on row 24 instead and answers row 24."
  :exemplar (:system :xterm-220 :stand-in t
             :caveat "Stand-in: no VT220 emulator runs here without ROMs (MAME vt240 needs them), so this is xterm configured to identify as a VT220 (decTerminalID 220), not DEC VT220 firmware.")
  :sequences ((:csi "Pl;Pc\"" #\p :name "DECSCL"))
  :area :level :level 2 :observability (:cursor :grid) :encoding-axis :any :detection :none
  :assumes (dec-vt220/level/decscl-performs-soft-reset)
  :sources ((:doc :dec-std-070 :where "Chapter 4, SELECT CONFORMANCE LEVEL DECSCL, Note 4")
            (:doc :ctlseqs :where "CSI Pl ; Pc \" p"))
  :status :verified-provisional
  :notes "The VT220 manual lists supported levels but does not explicitly promise to ignore an unsupported first parameter; DEC STD 070 Note 4 is the earliest cited source stating this rule, so it is the origin. The home remains dec-vt220 because DECSCL is introduced there. Assumes decscl-performs-soft-reset: a terminal that ignores DECSCL altogether would pass trivially, so this is only scored where DECSCL is known to reset."
  :tests ((test :slug :keeps-origin-mode :kind :cursor
            :steps ((:send (:csi "5;10" #\r) (:csi "?6" #\h) (:csi "69;1\"" #\p) (:csi "24;1" #\H))
                    (:expect-cursor 6 1))
            :restore ((:send (:decscl :probed))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking for a compatibility level that does not exist changes nothing")
                           (:csi "3;1" #\H)
                           (:text "Rows 5-10 became a scrolling region counted from its top; then the")
                           (:csi "4;1" #\H)
                           (:text "terminal was asked for level 69 and the cursor sent to \"row 24\".")
                           (:csi "10;1" #\H) (:text ".")
                           (:csi "10;3" #\H) (:text "<- A covers this dot: row 24 inside the region is row 10")
                           (:csi "15;1" #\H) (:text "Correct answer:      row 6, column 2")
                           (:csi "5;10" #\r) (:csi "?6" #\h) (:csi "69;1\"" #\p)
                           (:csi "24;1" #\H) (:text "A"))
                    (:expect-cursor 6 2)
                    (:send (:csi "?6" #\l) (:csi "" #\r))
                    (:show-observation :at (16 1) :label "Terminal answered:   ")
                    (:send (:csi "18;1" #\H))
                    (:snapshot))
            :restore ((:send (:decscl :probed))))))

(behaviour :id dec-vt220/level/decstr-ignored-at-level-one :origin :dec-vt220
  :title "At conformance level 1 (VT100 mode) DECSTR is ignored"
  :description "After DECSCL 61 puts the terminal in VT100 mode, CSI ! p is not a VT100 function and is ignored: origin mode, margins and every other state DECSTR would reset are kept."
  :plain-title "In VT100 mode the soft reset is ignored"
  :explain "When a VT220 is told to behave like a VT100, it must also ignore the VT220's own commands, because a real VT100 does not know them. The soft reset is one of them, so in VT100 mode it must change nothing."
  :you-should-see "The terminal was switched to VT100 mode, rows 5 to 10 were made a scrolling region with positions counted from its top, and then a soft reset was sent, which a VT100 does not know. The cursor was then sent to \"row 24\", which inside the region means row 10, so the A covers the dot on row 10. The line \"Terminal answered:\" must match \"Correct answer: row 6, column 2\". A terminal that obeyed the soft reset puts the A on row 24 and answers row 24."
  :exemplar (:system :xterm-220 :stand-in t
             :caveat "Stand-in: no VT220 emulator runs here without ROMs (MAME vt240 needs them), so this is xterm configured to identify as a VT220 (decTerminalID 220), not DEC VT220 firmware.")
  :sequences ((:csi "Pl;Pc\"" #\p :name "DECSCL") (:csi "!" #\p :name "DECSTR"))
  :area :level :level 2 :observability (:cursor :grid) :encoding-axis :any :detection :none
  :assumes (dec-vt220/level/decscl-performs-soft-reset dec-vt220/reset/decstr-resets-origin-mode-and-margins)
  :sources ((:doc :dec-vt220-doc :where "Chapter 4, 4.18.1 Soft Terminal Reset (DECSTR) (\"When the terminal is in VT100 or VT52 mode, the escape sequence is ignored\")")
            (:doc :dec-std-070 :where "Chapter 4, SOFT TERMINAL RESET DECSTR, Note b")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.3 Compatibility Level (DECSCL)"))
  :status :draft
  :notes "xterm executes DECSTR at every operating level, so xterm stand-ins are expected to fail this."
  :tests ((test :slug :keeps-origin-mode :kind :cursor
            :steps ((:send (:csi "61\"" #\p) (:csi "5;10" #\r) (:csi "?6" #\h) (:csi "!" #\p) (:csi "24;1" #\H))
                    (:expect-cursor 6 1))
            :restore ((:send (:decscl :probed))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "In VT100 mode the soft reset is ignored")
                           (:csi "3;1" #\H)
                           (:text "VT100 mode on; rows 5-10 became a scrolling region counted from its")
                           (:csi "4;1" #\H)
                           (:text "top; a soft reset was sent; the cursor was sent to \"row 24\".")
                           (:csi "10;1" #\H) (:text ".")
                           (:csi "10;3" #\H) (:text "<- A covers this dot: row 24 inside the region is row 10")
                           (:csi "15;1" #\H) (:text "Correct answer:      row 6, column 2")
                           (:csi "61\"" #\p) (:csi "5;10" #\r) (:csi "?6" #\h) (:csi "!" #\p)
                           (:csi "24;1" #\H) (:text "A"))
                    (:expect-cursor 6 2)
                    (:send (:csi "?6" #\l) (:csi "" #\r))
                    (:show-observation :at (16 1) :label "Terminal answered:   ")
                    (:send (:csi "18;1" #\H))
                    (:snapshot))
            :restore ((:send (:decscl :probed))))))

(behaviour :id dec-vt220/level/c1-csi-byte-starts-control-sequence :origin :dec-vt220
  :title "In VT200 mode the 8-bit C1 control CSI (9/11) is accepted as ESC ["
  :description "At conformance level 2 the eighth bit of received characters is significant and the terminal accepts C1 controls in their 8-bit form: the single byte 9/11 introduces a control sequence exactly as ESC [ does."
  :plain-title "The one-byte form of the command prefix works"
  :explain "Most terminal commands start with the two characters ESC and [. VT220-class terminals also accept a single special byte that means the same thing, which 8-bit programs use to save a character per command. A terminal with this ability must treat the one-byte form exactly like the two-character one."
  :you-should-see "The cursor was moved with the one-byte form of the command prefix to row 6, column 40, and a * was written there, so it covers the dot after \"one-byte jump here ->\". The line \"Terminal answered:\" must match \"Correct answer: row 6, column 41\", the place after the *. A terminal that does not accept the one-byte form prints the rest of the command as text, \"6;40H\", near the top-left, and the * lands next to it."
  :exemplar (:system :xterm-220-8bit :stand-in t
             :caveat "Stand-in: xterm configured as a VT220 with UTF-8 disabled for raw eight-bit controls, not DEC VT220 firmware.")
  :sequences ((:bytes 155 :name "CSI"))
  :area :level :level 2 :observability (:cursor :grid) :encoding-axis :8-bit :detection :none
  :assumes (ecma-48/reports/cpr-reply ecma-48/cursor/cup)
  :sources ((:doc :dec-vt220-doc :where "Chapter 4, 4.2 Control Characters, Table 4-2 C1 Control Characters Recognized, CSI")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.3 Compatibility Level (DECSCL), Table 4-3, 7 or 8 bits")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.5 Select C1 Controls (\"The terminal always accepts 7-bit or 8-bit forms for C1 controls\")"))
  :status :verified-provisional
  :notes "The byte is sent raw (8-bit environment). A terminal decoding its input as UTF-8 sees an invalid byte instead of a C1 control, so this behaviour is on the 8-bit encoding axis. The raw byte form names CSI in the registry. Level 1 has only ESC [; this single-byte form requires Level 2, which justifies the higher behaviour level. The xterm-220-8bit reference disables UTF-8 for this input axis."
  :tests ((test :slug :cup :kind :cursor
            :steps ((:send (:csi "1;1" #\H) (:bytes 155) (:text "5;10H"))
                    (:expect-cursor 5 10)))
          (test :slug :cuf :kind :cursor
            :steps ((:send (:csi "7;1" #\H) (:bytes 155) (:text "12C"))
                    (:expect-cursor 7 13)))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "The one-byte form of the command prefix works")
                           (:csi "3;1" #\H)
                           (:text "The cursor was moved with the one-byte command prefix, then a * written.")
                           (:csi "6;18" #\H) (:text "one-byte jump here ->")
                           (:csi "6;40" #\H) (:text ".")
                           (:csi "9;1" #\H) (:text "Correct answer:      row 6, column 41")
                           (:csi "2;1" #\H) (:bytes 155) (:text "6;40H") (:text "*"))
                    (:expect-cursor 6 41)
                    (:show-observation :at (10 1) :label "Terminal answered:   ")
                    (:send (:csi "12;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt220/level/s7c1t-selects-seven-bit-replies :origin :dec-vt220
  :title "S7C1T converts reply prefixes to seven-bit escape sequences"
  :description "S7C1T controls whether replies introduce control sequences with ESC [ or the single CSI byte. The check compares raw introducer bytes as well as the reported cursor position."
  :plain-title "Seven-bit replies use a two-byte command prefix"
  :explain "A terminal can send the same answer with a two-byte command prefix or a one-byte prefix. Programs that expect one form may not understand the other, so the terminal must honor the selected reply format."
  :you-should-see "The heading and explanation remain on screen. The terminal was asked for the cursor position at row 5, column 17; the answer is displayed below. The scored check also verifies its two-byte ESC [ prefix, which is not itself a visible mark on the screen. The displayed answer normalizes both prefix forms to ESC [; only the scored raw-byte check distinguishes them."
  :exemplar (:system :xterm-220-8bit :stand-in t
             :caveat "Stand-in: xterm configured as an eight-bit VT220, not DEC VT220 firmware.")
  :sequences ((:esc " F" :name "S7C1T"))
  :area :level :level 2 :observability (:reply) :encoding-axis :any :detection :none
  :assumes (dec-vt220/level/s8c1t-selects-eight-bit-replies)
  :sources ((:doc :dec-std-070 :where "Chapter 3, S7C1T, p. 3-71")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.5.1"))
  :status :verified-provisional
  :notes "Raw introducer matching distinguishes seven-bit and eight-bit replies independently of parser normalization. STD 070 supplies the bytes: ESC SP F is S7C1T and ESC SP G is S8C1T; the VT220 manual reverses the printed byte-column labels. S8C1T requires an eight-bit host-port environment. Restores return transmission to seven-bit and the probed level."
  :tests ((test :slug :reply-prefix :kind :reply
            :steps ((:send (:esc " G") (:esc " F") (:csi "5;17" #\H))
                    (:send (:csi "6" #\n))
                    (:expect-reply (:csi :params (5 17) :final #\R :introducer :7-bit)))
            :restore ((:send (:esc " F") (:decscl :probed))))

          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Seven-bit replies use a two-byte command prefix")
                           (:csi "3;1" #\H) (:text "Cursor answer requested at row 5, column 17.")
                           (:csi "4;1" #\H) (:text "The scored check also checks the invisible reply prefix.")
                           (:esc " G") (:esc " F") (:csi "5;17" #\H))
                    (:send (:csi "6" #\n))
                    (:expect-reply (:csi :params (5 17) :final #\R :introducer :7-bit))
                    (:show-observation :at (8 1) :label "Terminal answered: ")
                    (:send (:csi "10;1" #\H))
                    (:snapshot))
            :restore ((:send (:esc " F") (:decscl :probed))))))

(behaviour :id dec-vt220/level/s8c1t-selects-eight-bit-replies :origin :dec-vt220
  :title "S8C1T transmits replies using single-byte C1 controls"
  :description "S8C1T controls whether replies introduce control sequences with ESC [ or the single CSI byte. The check compares raw introducer bytes as well as the reported cursor position."
  :plain-title "Eight-bit replies use a one-byte command prefix"
  :explain "A terminal can send the same answer with a two-byte command prefix or a one-byte prefix. Programs that expect one form may not understand the other, so the terminal must honor the selected reply format."
  :you-should-see "The heading and explanation remain on screen. The terminal was asked for the cursor position at row 5, column 17; the answer is displayed below. The scored check also verifies its one-byte CSI prefix, which is not itself a visible mark on the screen. The displayed answer normalizes both prefix forms to ESC [; only the scored raw-byte check distinguishes them."
  :exemplar (:system :xterm-220-8bit :stand-in t
             :caveat "Stand-in: xterm configured as an eight-bit VT220, not DEC VT220 firmware.")
  :sequences ((:esc " G" :name "S8C1T"))
  :area :level :level 2 :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :dec-std-070 :where "Chapter 3, S8C1T, p. 3-72")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.5.2"))
  :status :verified-provisional
  :notes "Raw introducer matching distinguishes seven-bit and eight-bit replies independently of parser normalization. STD 070 supplies the bytes: ESC SP F is S7C1T and ESC SP G is S8C1T; the VT220 manual reverses the printed byte-column labels. S8C1T requires an eight-bit host-port environment. Restores return transmission to seven-bit and the probed level."
  :tests ((test :slug :reply-prefix :kind :reply
            :steps ((:send (:esc " F") (:esc " G") (:csi "5;17" #\H))
                    (:send (:csi "6" #\n))
                    (:expect-reply (:csi :params (5 17) :final #\R :introducer :8-bit)))
            :restore ((:send (:esc " F") (:decscl :probed))))

          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Eight-bit replies use a one-byte command prefix")
                           (:csi "3;1" #\H) (:text "Cursor answer requested at row 5, column 17.")
                           (:csi "4;1" #\H) (:text "The scored check also checks the invisible reply prefix.")
                           (:esc " F") (:esc " G") (:csi "5;17" #\H))
                    (:send (:csi "6" #\n))
                    (:expect-reply (:csi :params (5 17) :final #\R :introducer :8-bit))
                    (:show-observation :at (8 1) :label "Terminal answered: ")
                    (:send (:csi "10;1" #\H))
                    (:snapshot))
            :restore ((:send (:esc " F") (:decscl :probed))))))

(behaviour :id dec-vt220/level/decscl-pc-selects-reply-form :origin :dec-vt220
  :title "DECSCL Pc chooses seven-bit or eight-bit reply encoding"
  :description "DECSCL controls whether replies introduce control sequences with ESC [ or the single CSI byte. The check compares raw introducer bytes as well as the reported cursor position."
  :plain-title "The compatibility command chooses the reply prefix"
  :explain "A terminal can send the same answer with a two-byte command prefix or a one-byte prefix. Programs that expect one form may not understand the other, so the terminal must honor the selected reply format."
  :you-should-see "The heading and explanation remain on screen. The terminal was asked for the cursor position at row 5, column 17; the answer is displayed below. The scored check also verifies its one-byte CSI prefix, which is not itself a visible mark on the screen. The displayed answer normalizes both prefix forms to ESC [; only the scored raw-byte check distinguishes them."
  :exemplar (:system :xterm-220-8bit :stand-in t
             :caveat "Stand-in: xterm configured as an eight-bit VT220, not DEC VT220 firmware.")
  :sequences ((:csi "Pl;Pc\"" #\p :name "DECSCL"))
  :area :level :level 2 :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :dec-std-070 :where "Chapter 4, DECSCL, p. 22")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.3"))
  :status :verified-provisional
  :notes "Raw introducer matching distinguishes seven-bit and eight-bit replies independently of parser normalization. Pc 1 selects seven-bit; Pc 0, 2 and omitted select eight-bit at Level 2. Restores return transmission to seven-bit and the probed level."
  :tests ((test :slug :pc-1 :kind :reply
            :steps ((:send (:csi "62;1\"" #\p) (:csi "5;17" #\H))
                    (:send (:csi "6" #\n))
                    (:expect-reply (:csi :params (5 17) :final #\R :introducer :7-bit)))
            :restore ((:send (:esc " F") (:decscl :probed))))
          (test :slug :pc-0 :kind :reply
            :steps ((:send (:csi "62;0\"" #\p) (:csi "5;17" #\H))
                    (:send (:csi "6" #\n))
                    (:expect-reply (:csi :params (5 17) :final #\R :introducer :8-bit)))
            :restore ((:send (:esc " F") (:decscl :probed))))
          (test :slug :pc-2 :kind :reply
            :steps ((:send (:csi "62;2\"" #\p) (:csi "5;17" #\H))
                    (:send (:csi "6" #\n))
                    (:expect-reply (:csi :params (5 17) :final #\R :introducer :8-bit)))
            :restore ((:send (:esc " F") (:decscl :probed))))
          (test :slug :pc-omitted :kind :reply
            :steps ((:send (:csi "62\"" #\p) (:csi "5;17" #\H))
                    (:send (:csi "6" #\n))
                    (:expect-reply (:csi :params (5 17) :final #\R :introducer :8-bit)))
            :restore ((:send (:esc " F") (:decscl :probed))))

          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "The compatibility command chooses the reply prefix")
                           (:csi "3;1" #\H) (:text "Cursor answer requested at row 5, column 17.")
                           (:csi "4;1" #\H) (:text "The scored check also checks the invisible reply prefix.")
                           (:csi "62;0\"" #\p) (:csi "5;17" #\H))
                    (:send (:csi "6" #\n))
                    (:expect-reply (:csi :params (5 17) :final #\R :introducer :8-bit))
                    (:show-observation :at (8 1) :label "Terminal answered: ")
                    (:send (:csi "10;1" #\H))
                    (:snapshot))
            :restore ((:send (:esc " F") (:decscl :probed))))))
