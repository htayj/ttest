(behaviour :id dec-vt100/modes/deccolm-selects-column-count :origin :dec-vt100
  :title "DECCOLM set gives 132 columns per line and reset gives 80"
  :description "Setting column mode (CSI ? 3 h) makes lines 132 columns long, so a CUP to column 999 stops in column 132; resetting it (CSI ? 3 l) returns to 80 columns."
  :plain-title "Switching between 80 and 132 columns"
  :explain "A DEC terminal can show either 80 or 132 characters per line, and programs switch to 132 columns to fit wide tables or listings. After the switch the cursor can reach the 132nd column; switching back gives the usual 80."
  :you-should-see "The screen is in 132-column mode, so the characters are narrower and the ruler of digits along row 5 reaches the right edge. The letter Z sits at the far right of row 7, in column 132, where a jump to column 999 stopped. When the terminal stays at 80 columns, the ruler wraps onto row 6 and Z sits in column 80, in the middle of the line of dots."
  :exemplar (:system :xterm-102 :stand-in t :caveat "Stand-in: xterm in VT102 mode, not genuine VT100 firmware. The terminal-simulator VT100 firmware capture passes its cursor checks but the 132-column ruler is visibly short; xterm draws this demo correctly. The discrepancy persists after a two-second capture delay.")
  :sequences ((:csi "?3" #\h :name "DECCOLM"))
  :area :modes :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply dec-vt100/cursor/cup-clamps-to-screen)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, DECCOLM (set: 132 columns; reset: 80 columns)")
            (:doc :dec-std-070 :where "Chapter 5, SET/RESET COLUMN MODE (DECCOLM)"))
  :notes "Observed with the usable-width pattern (CUP to column 999, then CPR). xterm honours DECCOLM only with its allowColumns/c132 resource, which the xterm stand-ins now set; DEC STD 070 treats 132-column mode as a Level 1 extension (1.6.3.3). A base VT100 without the Advanced Video Option has only 14 lines in 132-column mode (VT100 User Guide, Chapter 1, SET-UP features, Characters Per Line; seen on terminal-simulator), so nothing here goes below row 14. Firmware/simulator discrepancy (M2c G14): the 132-column ruler is visibly short, although CPR passes. Captures at 200 ms and two seconds are identical; the xterm-102 stand-in supplies the exemplar instead."
  :status :verified
  :tests ((test :slug :set-gives-132 :kind :cursor
            :steps ((:send (:csi "?3" #\h) (:csi "1;999" #\H))
                    (:expect-cursor 1 132))
            :restore ((:send (:csi "?3" #\l))))
          (test :slug :reset-gives-80 :kind :cursor
            :steps ((:send (:csi "?3" #\h) (:csi "?3" #\l) (:csi "1;999" #\H))
                    (:expect-cursor 1 80))
            :restore ((:send (:csi "?3" #\l))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:csi "?3" #\h))
                    (:send (:csi "1;1" #\H) (:text "Switching between 80 and 132 columns")
                           (:csi "3;1" #\H) (:text "The terminal was switched to 132 columns. The ruler below runs to column 132,")
                           (:csi "4;1" #\H) (:text "and Z was written after a jump to column 999, which stops in the last column.")
                           (:csi "5;1" #\H) (:repeat 13 (:text "1234567890")) (:text "12")
                           (:csi "7;1" #\H) (:repeat 131 (:text ".")))
                    (:send (:csi "7;999" #\H))
                    (:expect-cursor 7 132)
                    (:send (:text "Z") (:csi "10;1" #\H))
                    (:snapshot))
            :restore ((:send (:csi "?3" #\l))))))

(behaviour :id dec-vt100/modes/deccolm-clears-screen-and-homes :origin :dec-vt100
  :title "Changing DECCOLM clears the screen, removes the margins and homes the cursor"
  :description "Setting or resetting column mode erases the display, sets the scrolling region to the full screen and moves the cursor to line 1, column 1."
  :plain-title "Switching the line width clears the screen"
  :explain "Switching between 80 and 132 columns wipes the screen, cancels any scrolling region and puts the cursor in the top-left corner. Programs that switch width must redraw everything afterwards, and they can rely on starting from a clean screen."
  :you-should-see "The screen is in 132-column mode and shows only this explanation: the rows of x's drawn before the switch are gone. The letter H is in the top-left corner (written right after the switch, so the cursor was at home), and the letter B is four places to its right on the same top row: it was written after moving up 99 rows from row 7, which shows that the scrolling region set before the switch (rows 5 to 10) is gone. When the screen is not cleared, x's remain; when the cursor stays put, H appears in the middle of the screen; when the scrolling region survives, B stops on row 5."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:csi "?3" #\h :name "DECCOLM") (:csi "Pt;Pb" #\r :name "DECSTBM"))
  :area :modes :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply dec-vt100/modes/deccolm-selects-column-count)
  :sources ((:doc :vt102-ug :where "Chapter 5, 5.5.2.7 Columns Per Line, note (the screen is erased and the scrolling region set to the full screen)")
            (:doc :dec-std-070 :where "Chapter 5, SET/RESET COLUMN MODE (DECCOLM), Description (display cleared, scrolling region eliminated, cursor to (1,1))"))
  :notes "The VT100 User Guide does not mention the side effects; the VT102 User Guide and DEC STD 070 do. DEC STD 070 adds that this happens even when the terminal was already in the selected mode; that case is not tested here. A base VT100 without the Advanced Video Option shows only 14 lines in 132-column mode (terminal-simulator), so the tests and demo stay within the first 14 rows. The clear itself needs grid or checksum readback together with working DECCOLM. The xterm stand-ins now enable *c132: true; xterm-420 at Level 4 can observe the content as well as the cursor. Ghostty-vt does not switch to 132 columns; terminal-simulator observes only the cursor."
  :status :verified-provisional
  :tests ((test :slug :homes-cursor :kind :cursor
            :steps ((:send (:csi "10;10" #\H) (:csi "?3" #\h))
                    (:expect-cursor 1 1))
            :restore ((:send (:csi "?3" #\l))))
          (test :slug :removes-margins :kind :cursor
            :steps ((:send (:csi "5;10" #\r) (:csi "?3" #\h) (:csi "7;1" #\H) (:csi "99" #\A))
                    (:expect-cursor 1 1))
            :restore ((:send (:csi "?3" #\l))))
          (test :slug :clears-screen :kind :screen
            :steps ((:send (:csi "5;5" #\H) (:text "m") (:csi "?3" #\h))
                    (:expect-grid (:cell 5 5 " ") (:cursor 1 1)))
            :restore ((:send (:csi "?3" #\l))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:repeat 20 (:repeat 79 (:text "x")) (:c0 :cr :lf)))
                    (:send (:csi "5;10" #\r) (:csi "12;40" #\H) (:csi "?3" #\h))
                    (:expect-cursor 1 1)
                    (:send (:text "H") (:csi "7;5" #\H) (:csi "99" #\A))
                    (:expect-cursor 1 5)
                    (:send (:text "B")
                           (:csi "3;1" #\H) (:text "Switching the line width clears the screen")
                           (:csi "5;1" #\H) (:text "Before the switch to 132 columns the screen was full of x's, rows 5 to 10")
                           (:csi "6;1" #\H) (:text "were a scrolling region and the cursor was on row 12. H was written right")
                           (:csi "7;1" #\H) (:text "after the switch: it belongs in the top-left corner. B was written after")
                           (:csi "8;1" #\H) (:text "moving up 99 rows from row 7: it belongs on the top row. No x may remain.")
                           (:csi "10;1" #\H))
                    (:snapshot))
            :restore ((:send (:csi "?3" #\l))))))

(behaviour :id dec-vt100/modes/lnm-applies-to-vt-and-ff :origin :dec-vt100
  :title "With LNM set, VT and FF also move to column 1 of the next line"
  :description "On a VT100 in new-line mode (LNM set), a received VT or FF, like LF, moves the cursor to the first column of the next line."
  :plain-title "New-line mode also applies to vertical tab and form feed"
  :explain "On a DEC terminal in new-line mode, a line feed also returns the cursor to the start of the line. The terminal treats vertical tab and form feed as line feeds, so in this mode they too go to the start of the next line."
  :you-should-see "The letters V and F cover the dots at the start of rows 6 and 9: each was written after one vertical tab or form feed sent from column 30 of the row above, with new-line mode on. When new-line mode does not apply to them, the letters land in column 30 of those rows and the dots stay visible."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:csi "20" #\h :name "LNM") (:c0 :vt) (:c0 :ff))
  :area :modes :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt102-ug :where "Chapter 5, 5.5.2.10 Linefeed/New Line, Table 5-8 (LF, FF, VT: cursor moves to the left margin of the next line)")
            (:doc :vt100-ug :where "Chapter 3, 3.3.1, Table 3-10 Control Characters (VT and FF interpreted as LF)")
            (:doc :dec-std-070 :where "Chapter 5, LINE FEED (LF), note 4, and VERTICAL TAB (VT), FORM FEED (FF) (both call the line feed algorithm)")
            (:doc :ecma-48-5 :where "Annex F.5.2 (LF/NL interpretation removed in the fifth edition; historical context only)"))
  :notes "The LF/NL interpretation belonged to older editions of ECMA-48; fifth-edition Annex F.5.2 removes it. This behaviour states the DEC-specific LNM rule and its consequence for VT and FF, based on the DEC manuals, not a fifth-edition ECMA-48 requirement."
  :status :verified
  :tests ((test :slug :vt :kind :cursor
            :steps ((:send (:csi "20" #\h) (:csi "5;10" #\H) (:c0 :vt))
                    (:expect-cursor 6 1))
            :restore ((:send (:csi "20" #\l))))
          (test :slug :ff :kind :cursor
            :steps ((:send (:csi "20" #\h) (:csi "5;10" #\H) (:c0 :ff))
                    (:expect-cursor 6 1))
            :restore ((:send (:csi "20" #\l))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "New-line mode also applies to vertical tab and form feed")
                           (:csi "3;1" #\H) (:text "With new-line mode on, V was written after a vertical tab from row 5,")
                           (:csi "4;1" #\H) (:text "column 30, and F after a form feed from row 8, column 30.")
                           (:csi "6;1" #\H) (:text ".") (:csi "6;4" #\H) (:text "<- V belongs here, at the start of the row")
                           (:csi "9;1" #\H) (:text ".") (:csi "9;4" #\H) (:text "<- F belongs here, at the start of the row"))
                    (:send (:csi "20" #\h) (:csi "5;30" #\H) (:c0 :vt))
                    (:expect-cursor 6 1)
                    (:send (:text "V") (:csi "8;30" #\H) (:c0 :ff))
                    (:expect-cursor 9 1)
                    (:send (:text "F") (:csi "20" #\l) (:csi "12;1" #\H))
                    (:expect-grid (:cell 6 1 "V") (:cell 9 1 "F"))
                    (:snapshot))
            :restore ((:send (:csi "20" #\l))))))

(behaviour :id dec-vt100/modes/decscnm-is-a-mode :origin :dec-vt100
  :title "DECSCNM is a settable and resettable mode"
  :description "CSI ? 5 h sets screen mode (reverse screen: dark characters on a light background) and CSI ? 5 l resets it; the state is read back with DECRQM where the terminal answers it."
  :plain-title "Switching the whole screen to dark-on-light"
  :explain "A DEC terminal can turn its whole screen to dark letters on a light background and back. Programs use it as a visual bell, flashing the screen instead of beeping. This checks that the terminal keeps track of the setting; how the screen actually looks is checked from the pictures."
  :you-should-see "The whole screen is light with dark letters, and the text says so. When the screen stays dark with light letters, the setting was ignored."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:csi "?5" #\h :name "DECSCNM"))
  :area :modes :observability (:mode :reports-only) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, DECSCNM")
            (:doc :dec-std-070 :where "Chapter 5, DECSCNM"))
  :notes "Reports-only: the mode can be read back only through DECRQM (a Level 3 report), so a genuine VT100 is not observable and its picture is the evidence; the rendering itself is deferred to pixel checks (M2 design 1.3). The demo's cursor check only confirms the drawing ran."
  :status :verified-provisional
  :tests ((test :slug :set :kind :mode
            :steps ((:send (:csi "?5" #\h))
                    (:expect-mode (:dec 5) :set))
            :restore ((:send (:csi "?5" #\l))))
          (test :slug :reset :kind :mode
            :steps ((:send (:csi "?5" #\h) (:csi "?5" #\l))
                    (:expect-mode (:dec 5) :reset))
            :restore ((:send (:csi "?5" #\l))))
          (test :slug :demo :kind :mode :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:csi "?5" #\h))
                    (:send (:csi "1;1" #\H) (:text "Switching the whole screen to dark-on-light")
                           (:csi "3;1" #\H) (:text "The terminal was asked for a light screen with dark letters (reverse screen).")
                           (:csi "4;1" #\H) (:text "If this text is light on a dark background, the request was ignored.")
                           (:csi "6;1" #\H))
                    (:expect-cursor 6 1)
                    (:snapshot))
            :restore ((:send (:csi "?5" #\l))))))

(behaviour :id dec-vt100/modes/decanm-reset-enters-vt52-mode :origin :dec-vt100
  :title "Resetting DECANM switches to VT52 mode"
  :description "CSI ? 2 l makes the terminal interpret only VT52 escape sequences: ESC A then moves the cursor up, as on a VT52, until ESC < returns to ANSI mode."
  :plain-title "Switching to the older VT52 command set"
  :explain "A VT100 can pretend to be its predecessor, the VT52, which used a different and simpler set of commands, so that older programs keep working. After the switch, a VT52 command such as \"cursor up\" is obeyed; switching back restores the normal commands."
  :you-should-see "The letter A covers the dot on row 8, column 20. It was written after the switch to VT52 commands, two VT52 \"cursor up\" commands from row 10, and the switch back. When the switch is ignored, the VT52 commands do nothing and A lands on row 10, under the dot; stray characters may also appear there."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:csi "?2" #\l :name "DECANM"))
  :area :modes :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, DECANM (reset: only VT52-compatible sequences are interpreted)")
            (:doc :vt100-ug :where "Chapter 3, 3.3.5 Valid VT52 Mode Control Sequences, Cursor Up and Enter ANSI Mode")
            (:doc :vt102-ug :where "Chapter 5, 5.5.2.2 ANSI/VT52 Compatibility, VT52 Mode (DECANM)"))
  :notes "The VT52 commands themselves are dec-vt52's behaviours, reached from dec-vt100 through the DECANM context; this one only checks that the switch happens. Leaving VT52 mode with ESC < returns a DEC terminal to Level 1 operation (DEC STD 070, Appendix A, EXIT VT52 EMULATION MODE; xterm does the same), which would hide the Level 3-4 reports for the rest of a run, so each test restores the terminal's own level with DECSCL above Level 1. At Level 1 the restore emits no DECSCL, avoiding a stray p on genuine VT100 firmware."
  :status :verified
  :tests ((test :slug :esc-a-moves-up :kind :cursor
            :steps ((:send (:csi "10;10" #\H) (:csi "?2" #\l) (:esc "A") (:esc "A") (:esc "<"))
                    (:expect-cursor 8 10))
            :restore ((:send (:decscl :probed))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Switching to the older VT52 command set")
                           (:csi "3;1" #\H) (:text "The cursor was put on row 10, column 20. The terminal was switched to VT52")
                           (:csi "4;1" #\H) (:text "commands, sent two VT52 cursor-up commands, switched back, and wrote A.")
                           (:csi "8;20" #\H) (:text ".") (:csi "8;23" #\H) (:text "<- A belongs here, two rows up")
                           (:csi "10;23" #\H) (:text "<- the cursor started here"))
                    (:send (:csi "10;20" #\H) (:csi "?2" #\l) (:esc "A") (:esc "A") (:esc "<"))
                    (:expect-cursor 8 20)
                    (:send (:text "A") (:csi "14;1" #\H))
                    (:send (:decscl :probed))
                    (:expect-grid (:cell 8 20 "A"))
                    (:snapshot))
            :restore ((:send (:decscl :probed))))))
