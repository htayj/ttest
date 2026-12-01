(behaviour :id dec-vt220/reset/decstr-keeps-cursor-position :origin :dec-vt220
  :title "DECSTR leaves the cursor where it is"
  :description "A soft terminal reset (CSI ! p) restores the modes listed in the VT220 soft-reset table but does not change the active position: the cursor stays on the row and column it occupied before the reset."
  :plain-title "A soft reset does not move the cursor"
  :explain "A program can ask the terminal for a \"soft reset\", which puts its settings back to their defaults without clearing the screen. Unlike a full reset, it must leave the cursor where it was, so a program can tidy up the terminal's settings in the middle of drawing and carry on writing at the same place."
  :you-should-see "The cursor was put on the dot after \"Soft reset here ->\" in row 8, and then the terminal got a soft reset. A * was written straight after the reset, so it should cover that dot. The line \"Terminal answered:\" must match the line above it, \"Correct answer: row 8, column 41\", the place just after the *. A terminal that sends the cursor home on a soft reset puts the * in the top-left corner over the first letter of the title, and answers row 1, column 2."
  :exemplar (:system :xterm-220 :stand-in t
             :caveat "Stand-in: no VT220 emulator runs here without ROMs (MAME vt240 needs them), so this is xterm configured to identify as a VT220 (decTerminalID 220), not DEC VT220 firmware.")
  :sequences ((:csi "!" #\p :name "DECSTR"))
  :area :reset :level 2 :observability (:cursor :grid) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply ecma-48/cursor/cup
            dec-vt220/reset/decstr-resets-origin-mode-and-margins)
  :sources ((:doc :dec-vt220-doc :where "Chapter 4, 4.18.1 Soft Terminal Reset (DECSTR), Table 4-10, Save Cursor State footnote")
            (:doc :dec-std-070 :where "Chapter 4, SOFT TERMINAL RESET DECSTR, Note c, p. 32")
            (:doc :dec-vt510-doc :where "DECSTR—Soft Terminal Reset, Table 5–9")
            (:doc :ctlseqs :where "CSI ! p"))
  :status :verified-provisional
  :notes "STD 070 states it outright (\"DECSTR has no affect on the Active Position\"); the VT220 and VT510 tables imply it by listing the cursor only under the saved-cursor state."
  :tests ((test :slug :mid-screen :kind :cursor
            :steps ((:send (:csi "7;15" #\H) (:csi "!" #\p))
                    (:expect-cursor 7 15)))
          (test :slug :bottom-right :kind :cursor
            :steps ((:send (:csi "20;70" #\H) (:csi "!" #\p))
                    (:expect-cursor 20 70)))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "A soft reset does not move the cursor")
                           (:csi "3;1" #\H)
                           (:text "The cursor was put on the dot below, then the terminal got a soft reset.")
                           (:csi "4;1" #\H)
                           (:text "A * was written straight after the reset: it should cover the dot.")
                           (:csi "8;20" #\H) (:text "Soft reset here ->")
                           (:csi "8;40" #\H) (:text ".")
                           (:csi "11;1" #\H)
                           (:text "After the * was written, the terminal was asked where the cursor is.")
                           (:csi "12;1" #\H) (:text "Correct answer:      row 8, column 41")
                           (:csi "8;40" #\H) (:csi "!" #\p) (:text "*"))
                    (:expect-cursor 8 41)
                    (:show-observation :at (13 1) :label "Terminal answered:   ")
                    (:expect-grid (:cell 8 40 "*") (:cell 1 1 "A"))
                    (:send (:csi "15;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt220/reset/decstr-resets-origin-mode-and-margins :origin :dec-vt220
  :title "DECSTR resets origin mode and the top and bottom margins"
  :description "After CSI ! p, origin mode is reset (cursor addressing is absolute) and the scrolling region is the whole screen (top margin 1, bottom margin the last line)."
  :plain-title "A soft reset undoes a scrolling region and relative addressing"
  :explain "Programs can fence off a band of rows as a scrolling region and tell the terminal to count cursor positions from the top of that band. A soft reset must undo both, so the next program finds the whole screen scrolling and row numbers counted from the top of the screen."
  :you-should-see "Rows 5 to 10 were made a scrolling region with positions counted from its top, then the terminal got a soft reset. The A covers the dot at the start of row 12 (counted from the top of the screen), and the B covers the dot at the start of row 11, because a line feed from row 10 simply moved down. The sentence on row 6 has not moved. If origin mode survived, the A lands on row 10 instead; if the scrolling region survived, the line feed scrolls rows 5 to 10 up, the sentence moves to row 5 and the B ends up on row 10."
  :exemplar (:system :xterm-220 :stand-in t
             :caveat "Stand-in: no VT220 emulator runs here without ROMs (MAME vt240 needs them), so this is xterm configured to identify as a VT220 (decTerminalID 220), not DEC VT220 firmware.")
  :sequences ((:csi "!" #\p :name "DECSTR") (:csi "?6" #\h :name "DECOM") (:csi "Pt;Pb" #\r :name "DECSTBM"))
  :area :reset :level 2 :observability (:cursor :grid) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply dec-vt100/cursor/cup-honours-origin-mode)
  :sources ((:doc :dec-vt220-doc :where "Chapter 4, 4.18.1 Soft Terminal Reset (DECSTR), Table 4-10")
            (:doc :dec-std-070 :where "Chapter 4, SOFT TERMINAL RESET DECSTR")
            (:doc :dec-vt510-doc :where "DECSTR—Soft Terminal Reset, Table 5–9"))
  :status :verified-provisional
  :tests ((test :slug :origin-mode :kind :cursor
            :steps ((:send (:csi "5;10" #\r) (:csi "?6" #\h) (:csi "!" #\p) (:csi "24;1" #\H))
                    (:expect-cursor 24 1)))
          (test :slug :margins :kind :cursor
            :steps ((:send (:csi "5;10" #\r) (:csi "!" #\p) (:csi "10;1" #\H) (:c0 :lf))
                    (:expect-cursor 11 1)))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "A soft reset undoes a scrolling region and relative addressing")
                           (:csi "3;1" #\H)
                           (:text "Rows 5-10 became a scrolling region counted from its top; then a soft reset.")
                           (:csi "6;1" #\H)
                           (:text "This sentence is on row 6 and must not move.")
                           (:csi "11;1" #\H) (:text ".")
                           (:csi "11;3" #\H) (:text "<- B covers this dot: a line feed from row 10 must not scroll")
                           (:csi "12;1" #\H) (:text ".")
                           (:csi "12;3" #\H) (:text "<- A covers this dot: row 12 counts from the top of the screen")
                           (:csi "5;10" #\r) (:csi "?6" #\h) (:csi "!" #\p)
                           (:csi "12;1" #\H) (:text "A")
                           (:csi "10;1" #\H) (:c0 :lf) (:text "B"))
                    (:expect-cursor 11 2)
                    (:expect-grid (:cell 12 1 "A") (:cell 11 1 "B")
                                  (:row 6 "This sentence is on row 6 and must not move."))
                    (:send (:csi "?6" #\l) (:csi "" #\r) (:csi "15;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt220/reset/decstr-turns-autowrap-off :origin :dec-vt220
  :title "DECSTR resets DECAWM: characters past the last column overwrite it"
  :description "The VT220 soft-reset table sets auto wrap off (ignoring the stored set-up value), so after CSI ! p a character written in the last column leaves the cursor there and the next one overwrites that column instead of wrapping."
  :plain-title "A soft reset turns automatic wrapping off"
  :explain "With automatic wrapping off, text that reaches the right edge of the screen does not continue on the next line: each further character overwrites the last column. DEC's terminals switch wrapping off on a soft reset, so a program that wants wrapping after a soft reset has to turn it back on."
  :you-should-see "After the soft reset, the letters ABCDE were written starting in column 77 of row 5. With wrapping off, the row ends in ABCE: D and then E both land in the last column, E on top of D, and the dot at the start of row 6 stays visible. A terminal that leaves wrapping on shows ABCD at the end of row 5 and puts the E over the dot on row 6."
  :exemplar (:system :xterm-220 :stand-in t
             :caveat "Stand-in: no VT220 emulator runs here without ROMs (MAME vt240 needs them), so this is xterm configured to identify as a VT220 (decTerminalID 220), not DEC VT220 firmware.")
  :sequences ((:csi "!" #\p :name "DECSTR") (:csi "?7" #\h :name "DECAWM"))
  :area :reset :level 2 :observability (:cursor :grid) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply dec-vt100/wrap/decawm-pending-wrap)
  :sources ((:doc :dec-vt220-doc :where "Chapter 4, 4.18.1 Soft Terminal Reset (DECSTR), Table 4-10, Auto wrap")
            (:doc :dec-std-070 :where "Chapter 4, SOFT TERMINAL RESET DECSTR, Auto Wrap Mode")
            (:doc :dec-vt510-doc :where "DECSTR—Soft Terminal Reset, Table 5–9, Autowrap DECAWM"))
  :status :draft
  :notes "xterm's soft reset copies its autoWrap resource (default on) instead of turning wrapping off (charproc.c ReallyReset, the DECSTR branch), so xterm stand-ins are expected to fail this; that is an xterm deviation from the DEC tables, not the rule. esctest2's DECSTR autowrap test expects xterm's behaviour and marks it as an intentional deviation from the specification. STD 070 words the default as \"Auto Wrap Off (NVM if present)\"; the VT220 table says the stored set-up value is ignored."
  :tests ((test :slug :last-column-overwrites :kind :cursor
            :steps ((:send (:csi "?7" #\h) (:csi "!" #\p) (:csi "5;999" #\H) (:text "ab"))
                    (:expect-cursor 5 (:cols))
                    (:expect-grid (:cell 5 (:cols) "b") (:cell 6 1 " "))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:csi "?7" #\h))
                    (:send (:csi "1;1" #\H) (:text "A soft reset turns automatic wrapping off")
                           (:csi "3;1" #\H)
                           (:text "Wrapping was on; after a soft reset ABCDE was written from column 77.")
                           (:csi "5;1" #\H) (:text "With wrapping off this row ends ABCE, at the far right ->")
                           (:csi "6;1" #\H) (:text ".")
                           (:csi "6;3" #\H) (:text "<- this dot stays: E must not wrap onto this row")
                           (:csi "!" #\p)
                           (:csi "5;77" #\H) (:text "ABCDE"))
                    (:expect-cursor 5 80)
                    (:expect-grid (:cell 5 79 "C") (:cell 5 80 "E") (:cell 6 1 "."))
                    (:send (:csi "?7" #\h) (:csi "9;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt220/reset/decstr-resets-insert-mode :origin :dec-vt220
  :title "DECSTR resets IRM to replace mode"
  :description "After CSI ! p, insert/replace mode is reset: graphic characters overwrite the characters at the cursor instead of pushing them to the right."
  :plain-title "A soft reset switches typing over back on"
  :explain "In insert mode, each new character pushes the rest of the line to the right; in the normal replace mode it simply overwrites what is there. A soft reset must put the terminal back into replace mode, or every later program would scramble its lines by pushing old text along."
  :you-should-see "Row 7 first held 0123456789. Insert mode was turned on, the terminal got a soft reset, and ABC was written at the start of row 7. Row 7 must read ABC3456789: the letters replaced 0, 1 and 2. If insert mode survived the reset, the row reads ABC0123456789 instead."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT220 emulator runs here without ROMs, and reading back what is on the screen needs the VT420's checksum report, so this is xterm configured as a VT420 (decTerminalID 420), not DEC VT220 firmware.")
  :sequences ((:csi "!" #\p :name "DECSTR") (:csi "4" #\h :name "IRM"))
  :area :reset :level 2 :observability (:grid :checksum) :encoding-axis :any :detection :none
  :assumes (ecma-48/edit/irm-inserts-written-characters)
  :sources ((:doc :dec-vt220-doc :where "Chapter 4, 4.18.1 Soft Terminal Reset (DECSTR), Table 4-10, Insert/replace")
            (:doc :dec-std-070 :where "Chapter 4, SOFT TERMINAL RESET DECSTR, Insert/Replacement Mode")
            (:doc :dec-vt510-doc :where "DECSTR—Soft Terminal Reset, Table 5–9, Insert/replace IRM"))
  :status :draft
  :notes "Only screen contents show the difference, so this needs grid readback (ghostty-vt) or the DECRQCRA checksum route (xterm at Level 4); a VT220-level tty run cannot observe it."
  :tests ((test :slug :overwrites :kind :grid
            :steps ((:send (:csi "3;1" #\H) (:text "abcd") (:csi "4" #\h) (:csi "!" #\p)
                           (:csi "3;1" #\H) (:text "X"))
                    (:expect-grid (:row 3 "Xbcd")))
            :restore ((:send (:csi "4" #\l))))
          (test :slug :demo :kind :grid
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "A soft reset switches typing over back on")
                           (:csi "3;1" #\H)
                           (:text "Row 7 held 0123456789. Insert mode was turned on, then a soft reset,")
                           (:csi "4;1" #\H)
                           (:text "then ABC was written at the start of row 7.")
                           (:csi "9;1" #\H)
                           (:text "Row 7 must read ABC3456789 (insert mode would give ABC0123456789).")
                           (:csi "7;1" #\H) (:text "0123456789")
                           (:csi "4" #\h) (:csi "!" #\p)
                           (:csi "7;1" #\H) (:text "ABC"))
                    (:expect-grid (:row 7 "ABC3456789"))
                    (:send (:csi "4" #\l) (:csi "11;1" #\H))
                    (:snapshot))
            :restore ((:send (:csi "4" #\l))))))

(behaviour :id dec-vt220/reset/decstr-resets-character-attributes :origin :dec-vt220
  :title "DECSTR resets SGR to normal rendition and DECSCA to erasable"
  :description "After CSI ! p, characters are written with normal rendition (no bold, underline, blink or reverse) and without the DECSCA protection attribute, so DECSEL/DECSED can erase them."
  :plain-title "A soft reset makes new text plain and erasable again"
  :explain "Text styles such as reverse video, and the \"protected\" mark that keeps text safe from selective erasing, apply to everything written after they are switched on. A soft reset must switch both off, so text written after it looks plain and can be erased."
  :you-should-see "The word BLINKING on row 14 was written before the soft reset and flashes on and off. Row 6, written after the reset, reads \"This line must be plain, not in reverse video.\" in ordinary, steady characters. Row 8 has been selectively erased and is empty. The reset must clear styles for new text, not change the blinking text already drawn."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT220 emulator runs here without ROMs, and reading back what is on the screen needs the VT420's checksum report, so this is xterm configured as a VT420 (decTerminalID 420), not DEC VT220 firmware.")
  :sequences ((:csi "!" #\p :name "DECSTR") (:csi "Pm" #\m :name "SGR") (:csi "Ps\"" #\q :name "DECSCA")
              (:csi "?Ps" #\K :name "DECSEL"))
  :area :reset :level 2 :observability (:grid :checksum) :encoding-axis :any :detection :none
  :assumes (dec-vt220/erase/decsel-skips-protected-cells)
  :sources ((:doc :dec-vt220-doc :where "Chapter 4, 4.18.1 Soft Terminal Reset (DECSTR), Table 4-10, Video character attributes; Selective erase attributes")
            (:doc :dec-std-070 :where "Chapter 4, SOFT TERMINAL RESET DECSTR, Current Rendition; Current Attributes")
            (:doc :dec-vt510-doc :where "DECSTR—Soft Terminal Reset, Table 5–9, SGR; DECSCA"))
  :status :draft
  :notes "The rendition half is readable only through the DECRQCRA checksum route (xterm at Level 4); grid readback on ghostty-vt reports no attributes, so the :rendition test is unobservable there. The protection half is observable on ghostty-vt."
  :tests ((test :slug :protection :kind :grid
            :steps ((:send (:csi "3;1" #\H) (:csi "1\"" #\q) (:csi "!" #\p) (:text "abc")
                           (:csi "3;1" #\H) (:csi "?2" #\K))
                    (:expect-grid (:cell 3 1 " ") (:cell 3 2 " ") (:cell 3 3 " ")))
            :restore ((:send (:csi "0\"" #\q))))
          (test :slug :rendition :kind :grid
            :steps ((:send (:csi "3;1" #\H) (:csi "1;4;5;7" #\m) (:csi "!" #\p) (:text "R"))
                    (:via (:checksum (:expect-grid (:cell 3 1 "R")))))
            :restore ((:send (:csi "0" #\m))))
          (test :slug :demo :kind :grid
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "A soft reset makes new text plain and erasable again")
                           (:csi "3;1" #\H)
                           (:text "Bold, underline, blink, reverse and erase protection were switched on,")
                           (:csi "4;1" #\H)
                           (:text "then a soft reset; everything written after it is plain and erasable.")
                           (:csi "10;1" #\H)
                           (:text "Row 8 held text written after the reset; it was selectively erased")
                           (:csi "11;1" #\H) (:text "and must be empty.")
                           (:csi "14;1" #\H) (:csi "5" #\m) (:text "BLINKING")
                           (:csi "6;1" #\H) (:csi "1;4;5;7" #\m) (:csi "1\"" #\q) (:csi "!" #\p)
                           (:text "This line must be plain, not in reverse video.")
                           (:csi "8;1" #\H) (:text "This text must be erased by the selective erase.")
                           (:csi "8;1" #\H) (:csi "?2" #\K))
                    (:expect-grid (:row 6 "This line must be plain, not in reverse video.") (:row 8 ""))
                    (:send (:csi "0" #\m) (:csi "0\"" #\q) (:csi "13;1" #\H))
                    (:snapshot :animation (:frames 41 :interval-ms 100 :period-ms 2000 :region (2 171 48 13))))
            :restore ((:send (:csi "0" #\m) (:csi "0\"" #\q))))))

(behaviour :id dec-vt220/reset/decstr-resets-saved-cursor :origin :dec-vt220
  :title "DECSTR resets the DECSC save buffer to the home position"
  :description "After CSI ! p, the saved-cursor state is reset to its defaults: a following DECRC with no new DECSC puts the cursor at the home position (row 1, column 1)."
  :plain-title "A soft reset forgets a saved cursor position"
  :explain "A program can save the cursor position and later jump back to it. A soft reset must forget the saved position, so a later \"jump back\" goes to the top-left corner instead of to a place some earlier program chose."
  :you-should-see "The cursor position was saved on the dot after \"saved here ->\" in row 5, the terminal got a soft reset, and then the cursor was told to go back to the saved position. It should go to the top-left corner. The line \"Terminal answered:\" must match the line above it, \"Correct answer: row 1, column 1\". A terminal that kept the saved position answers row 5, column 30."
  :exemplar (:system :xterm-220 :stand-in t
             :caveat "Stand-in: no VT220 emulator runs here without ROMs (MAME vt240 needs them), so this is xterm configured to identify as a VT220 (decTerminalID 220), not DEC VT220 firmware.")
  :sequences ((:csi "!" #\p :name "DECSTR") (:esc "7" :name "DECSC") (:esc "8" :name "DECRC"))
  :area :reset :level 2 :observability (:cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply dec-vt100/cursor/decsc-saves-cursor-position)
  :sources ((:doc :dec-vt220-doc :where "Chapter 4, 4.18.1 Soft Terminal Reset (DECSTR), Table 4-10, Save Cursor State")
            (:doc :dec-std-070 :where "Chapter 4, SOFT TERMINAL RESET DECSTR, Cursor Save Buffer")
            (:doc :dec-std-070 :where "Chapter 5, SAVE CURSOR DECSC, Note 4, p. 5-187")
            (:doc :dec-vt510-doc :where "DECSTR—Soft Terminal Reset, Table 5–9, Save cursor state DECSC"))
  :status :verified-provisional
  :tests ((test :slug :restore-goes-home :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:esc "7") (:csi "!" #\p) (:csi "20;30" #\H) (:esc "8"))
                    (:expect-cursor 1 1)))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "A soft reset forgets a saved cursor position")
                           (:csi "3;1" #\H)
                           (:text "The cursor position was saved on the dot below, then a soft reset;")
                           (:csi "4;1" #\H)
                           (:text "after it the cursor was told to go back to the saved position.")
                           (:csi "5;14" #\H) (:text "saved here ->")
                           (:csi "5;30" #\H) (:text ".")
                           (:csi "8;1" #\H)
                           (:text "It should go to the top-left corner, as if nothing had been saved.")
                           (:csi "10;1" #\H) (:text "Correct answer:      row 1, column 1")
                           (:csi "5;30" #\H) (:esc "7") (:csi "!" #\p) (:csi "20;30" #\H) (:esc "8"))
                    (:expect-cursor 1 1)
                    (:show-observation :at (11 1) :label "Terminal answered:   ")
                    (:send (:csi "13;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt220/reset/decstr-resets-character-sets :origin :dec-vt220
  :title "DECSTR restores ASCII in GL after a graphics designation or locking shift"
  :description "After CSI ! p, the character sets are the power-up defaults: ASCII in G0 invoked into GL, so a DEC special graphics designation or a locking shift made before the reset no longer applies."
  :plain-title "A soft reset brings back ordinary letters"
  :explain "Terminals can switch to a line-drawing alphabet, in which letters such as q and x show up as pieces of boxes. A soft reset must switch back to the ordinary alphabet, or a program that crashed while drawing boxes would leave every later letter turned into lines."
  :you-should-see "Row 2 contains a small box top: the letters lqqk as they look while the line-drawing alphabet is on, before any reset. Rows 4 and 5 must both show the plain letters lqqk. Row 4 was typed after a soft reset that followed redefining the normal alphabet; row 5 after another soft reset that followed switching to a second alphabet. A terminal that keeps the line-drawing alphabet draws box pieces on row 4 or row 5 instead."
  :exemplar (:system :xterm-220 :stand-in t
             :caveat "Stand-in: no VT220 emulator runs here without ROMs (MAME vt240 needs them), so this is xterm configured to identify as a VT220 (decTerminalID 220), not DEC VT220 firmware.")
  :sequences ((:csi "!" #\p :name "DECSTR") (:esc "(0" :name "SCS") (:c0 :so))
  :area :reset :level 2 :observability (:grid :pixels :glyph) :encoding-axis :any :detection :none
  :assumes (ecma-35/designation/scs-into-g0-takes-effect-at-once
            ecma-35/designation/locking-shifts-invoke-g0-and-g1)
  :sources ((:doc :dec-vt220-doc :where "Chapter 4, 4.18.1 Soft Terminal Reset (DECSTR), Table 4-10, Character Sets")
            (:doc :dec-std-070 :where "Chapter 3, 3.6.4 Default Designation and Invocation; Chapter 4, SOFT TERMINAL RESET DECSTR, In Use Table; Designated Sets")
            (:doc :dec-vt510-doc :where "DECSTR—Soft Terminal Reset, Table 5–9, All character sets"))
  :status :draft
  :notes "DECRQCRA reports the character code, not the glyph, so a checksum cannot tell a line-drawing q from a letter q. After the locking-shift reset both G0 and G1 normally contain ASCII. The probe designates graphics in G1 again without invoking it, so a retained shift cannot hide behind identical alphabets. The pinned libghostty-vt ignores DECSTR; that failing route and both designation assumptions remain unchanged. Unmet glyph prerequisites remain explicit blockers; no promotion is implied. For the scored and demo tests, the glyph route compares the drawn cells, pixel for pixel, with the terminal's own rendering of the expected reading and any declared wrong readings in the same capture; it reads appearance, not stored contents. The demo's picture is the capture the glyph route takes of the authored screen before it adds any comparison rows; row 2 of that screen keeps a line-drawing sample written before any reset."
  :tests ((test :slug :g0-designation :kind :grid
            :steps ((:send (:esc "(0") (:csi "!" #\p) (:csi "3;1" #\H) (:text "qx"))
                    (:via (:grid (:expect-grid (:row 3 "qx")))
                          (:glyph (:expect-glyph (:row 3 "qx" :versus ("─│") :about :visible :written-once t))))))
          (test :slug :locking-shift :kind :grid
            :steps ((:send (:esc ")0") (:c0 :so) (:csi "!" #\p) (:esc ")0") (:csi "3;1" #\H) (:text "qx")
                           (:c0 :si) (:esc ")B"))
                    (:via (:grid (:expect-grid (:row 3 "qx")))
                          (:glyph (:expect-glyph (:row 3 "qx" :versus ("─│") :about :visible :written-once t))))))
          (test :slug :designation-and-shift :kind :grid
            :steps ((:send (:csi "8;1" #\H)
                           (:esc "(0") (:csi "!" #\p) (:text "lqqk")
                           (:c0 :si) (:esc "(B")
                           (:csi "9;1" #\H)
                           (:esc ")0") (:c0 :so) (:csi "!" #\p) (:esc ")0") (:text "lqqk")
                           (:c0 :si) (:esc "(B") (:esc ")B") (:csi "13;1" #\H))
                    (:via (:grid (:expect-grid (:row 8 "lqqk")
                                               (:row 9 "lqqk")))
                          (:glyph (:expect-glyph
                                   (:block ((:row 8 "lqqk")
                                            (:row 9 "lqqk"))
                                    :versus ((("┌──┐") ("lqqk"))
                                             (("lqqk") ("┌──┐"))
                                             (("┌──┐") ("┌──┐")))
                                    :about :visible :written-once t))))))
          (test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:c0 :si) (:esc "(B") (:esc ")B") (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "A soft reset brings back ordinary letters")
                           (:csi "2;1" #\H) (:text "With line drawing on, lqqk draws ")
                           (:esc "(0") (:text "lqqk") (:esc "(B")
                           (:text ". Rows 4 and 5: lqqk typed after a reset.")
                           (:csi "4;1" #\H)
                           (:esc "(0") (:csi "!" #\p) (:text "lqqk")
                           (:c0 :si) (:esc "(B")
                           (:csi "5;1" #\H)
                           (:esc ")0") (:c0 :so) (:csi "!" #\p) (:esc ")0") (:text "lqqk")
                           (:c0 :si) (:esc "(B") (:esc ")B"))
                    (:via (:grid (:expect-grid (:row 4 "lqqk")
                                               (:row 5 "lqqk")))
                          (:glyph (:expect-glyph
                                   (:block ((:row 4 "lqqk")
                                            (:row 5 "lqqk"))
                                    :versus ((("┌──┐") ("lqqk"))
                                             (("lqqk") ("┌──┐"))
                                             (("┌──┐") ("┌──┐")))
                                    :about :visible :written-once t))))))))
