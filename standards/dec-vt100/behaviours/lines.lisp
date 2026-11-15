(behaviour :id dec-vt100/lines/decdwl-halves-line-width :origin :dec-vt100
  :title "DECDWL makes the cursor line double-width with half as many columns"
  :description "ESC # 6 makes the line holding the cursor double-width, single-height: it holds only half as many characters (40 in 80-column mode), so a CUP to column 999 on it stops in column 40, and a cursor beyond column 40 moves to column 40. ESC # 5 (DECSWL) makes it single-width again."
  :plain-title "Double-width lines hold half as many characters"
  :explain "A DEC terminal can show a whole line in characters twice as wide, for headings. Such a line holds only half as many characters, so the cursor cannot go past its middle; making the line single-width again restores the full width."
  :you-should-see "Row 5 shows \"WIDE LETTERS\" in double-width characters, ending in a Z that sits in the line's last position, at the right edge of the screen. Row 7 is an ordinary line whose Z, written in its last column, is also at the right edge. When double width is not supported, row 5 has ordinary letters and its Z sits in the middle of the screen, in column 40."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:esc "#6" :name "DECDWL") (:esc "#5" :name "DECSWL"))
  :area :lines :observability (:cursor) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply dec-vt100/cursor/cup-clamps-to-screen)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, DECDWL (the use of double-width characters reduces the number of characters per line by half; the cursor moves to the right margin if it would be beyond it)")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, DECSWL")
            (:doc :dec-std-070 :where "Chapter 5, DOUBLE-WIDTH LINE (DECDWL)"))
  :notes "State only (usable-width pattern); the glyph shapes are deferred to pixel checks (M2 design 1.3). The VT100 firmware (terminal-simulator) clamps a CUP's column against the width of the line the cursor is leaving: from a double-width line, CUP to row 7, column 999 stops in column 40 even when row 7 is single-width. The demo therefore moves to row 7 before jumping to column 999."
  :status :verified
  :tests ((test :slug :usable-width :kind :cursor
            :steps ((:send (:csi "5;1" #\H) (:esc "#6") (:csi "5;999" #\H))
                    (:expect-cursor 5 (:cols -40))))
          (test :slug :cursor-pulled-in :kind :cursor
            :steps ((:send (:csi "5;60" #\H) (:esc "#6"))
                    (:expect-cursor 5 (:cols -40))))
          (test :slug :decswl-restores :kind :cursor
            :steps ((:send (:csi "5;1" #\H) (:esc "#6") (:esc "#5") (:csi "5;999" #\H))
                    (:expect-cursor 5 (:cols))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Double-width lines hold half as many characters")
                           (:csi "3;1" #\H) (:text "Row 5 was made double-width. On each of rows 5 and 7, Z was written after a")
                           (:csi "4;1" #\H) (:text "jump to column 999, so it marks the last position of its line.")
                           (:csi "5;1" #\H) (:esc "#6") (:text "WIDE LETTERS"))
                    (:send (:csi "5;999" #\H))
                    (:expect-cursor 5 40)
                    (:send (:text "Z") (:csi "7;1" #\H) (:text "ordinary line") (:csi "7;999" #\H))
                    (:expect-cursor 7 80)
                    (:send (:text "Z") (:csi "10;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt100/lines/decdhl-halves-line-width :origin :dec-vt100
  :title "DECDHL top and bottom halves have half as many columns"
  :description "ESC # 3 and ESC # 4 make the cursor line the top or bottom half of a double-height, double-width line; each half holds only half as many characters, so a CUP to column 999 on it stops in column 40 of 80."
  :plain-title "Double-height lines hold half as many characters"
  :explain "A DEC terminal can show a heading in characters twice as tall and twice as wide, drawn on two rows: one row shows the top half and the next row the bottom half. Each of those rows holds only half as many characters as an ordinary line."
  :you-should-see "Rows 5 and 6 together show \"BIG\" in double-height letters (the top halves on row 5, the bottom halves on row 6), each row ending in half of a big Z at the right edge of the screen. When double height is not supported, \"BIG\" appears twice in ordinary letters and each Z sits in column 40, the middle of the screen."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in terminal-simulator, not physical hardware. Known drawing discrepancy: the lower Z appears on the next row instead of completing the double-height Z at the right edge, although the cursor checks pass. The picture is retained as firmware evidence, not as a visually correct demonstration; a two-second delay does not fix it.")
  :sequences ((:esc "#3" :name "DECDHL") (:esc "#4" :name "DECDHL"))
  :area :lines :observability (:cursor) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply dec-vt100/cursor/cup-clamps-to-screen)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, DECDHL (double-height double-width line; the use of double-width characters reduces the number of characters per line by half)")
            (:doc :dec-std-070 :where "Chapter 5, DOUBLE-HEIGHT LINE (DECDHLT, DECDHLB)"))
  :notes "State only (usable-width pattern); the glyph shapes are deferred to pixel checks. Firmware/simulator discrepancy (M2c G14): the lower Z appears on the next row instead of completing the double-height Z, although CPR passes. Captures at 200 ms and two seconds are identical; the firmware picture is retained with an explicit visual-discrepancy caveat. The xterm-102 candidate also fails this demo (CUP on the double-height line reports column 80 rather than 40), so it is not substituted."
  :status :verified
  :tests ((test :slug :top-half :kind :cursor
            :steps ((:send (:csi "5;1" #\H) (:esc "#3") (:csi "5;999" #\H))
                    (:expect-cursor 5 (:cols -40))))
          (test :slug :bottom-half :kind :cursor
            :steps ((:send (:csi "6;1" #\H) (:esc "#4") (:csi "6;999" #\H))
                    (:expect-cursor 6 (:cols -40))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Double-height lines hold half as many characters")
                           (:csi "3;1" #\H) (:text "Rows 5 and 6 are the top and bottom halves of one double-height line.")
                           (:csi "5;1" #\H) (:esc "#3") (:text "BIG")
                           (:csi "6;1" #\H) (:esc "#4") (:text "BIG"))
                    (:send (:csi "5;999" #\H))
                    (:expect-cursor 5 40)
                    (:send (:text "Z") (:csi "6;999" #\H))
                    (:expect-cursor 6 40)
                    (:send (:text "Z") (:csi "9;1" #\H) (:text "Z was written after a jump to column 999 on each half; it belongs at the")
                           (:csi "10;1" #\H) (:text "right edge of the screen, the last position of a double-width line.")
                           (:csi "12;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt100/lines/erase-restores-single-width :origin :dec-vt100
  :title "A line completely erased by ED returns to single width"
  :description "ED that erases every position of a double-width line (ED 2, or ED 0 from the start of an earlier line) makes that line single-width again, so a CUP to column 999 on it reaches the last column."
  :plain-title "Clearing the screen makes wide lines normal again"
  :explain "When the screen, or the part holding a double-width line, is erased, the line goes back to ordinary width. A program that clears the screen therefore starts with ordinary lines everywhere and does not inherit a heading's double width."
  :you-should-see "Row 5 was a double-width line before the screen was cleared. After the clear, \"ordinary again\" on row 5 is in normal-width letters and a Z, written after a jump to column 999 on that row, is at the far right of the screen. When the line stays double-width, the text is wide and Z sits where column 40 ends."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:csi "Ps" #\J :name "ED") (:esc "#6" :name "DECDWL"))
  :area :lines :observability (:cursor) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply dec-vt100/lines/decdwl-halves-line-width)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, ED (any complete line erased by this sequence will return that line to single width mode)")
            (:doc :dec-std-070 :where "Chapter 5, ERASE IN DISPLAY (ED), note 1"))
  :status :verified
  :tests ((test :slug :ed-two :kind :cursor
            :steps ((:send (:csi "5;1" #\H) (:esc "#6") (:csi "2" #\J) (:csi "5;999" #\H))
                    (:expect-cursor 5 (:cols))))
          (test :slug :ed-zero-from-above :kind :cursor
            :steps ((:send (:csi "5;1" #\H) (:esc "#6") (:csi "4;1" #\H) (:csi "0" #\J) (:csi "5;999" #\H))
                    (:expect-cursor 5 (:cols))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "5;1" #\H) (:esc "#6") (:text "this was a wide line") (:csi "2" #\J))
                    (:send (:csi "1;1" #\H) (:text "Clearing the screen makes wide lines normal again")
                           (:csi "3;1" #\H) (:text "Row 5 was double-width before the screen was cleared. Z was written after")
                           (:csi "4;1" #\H) (:text "a jump to column 999 on row 5; it belongs at the far right.")
                           (:csi "5;1" #\H) (:text "ordinary again"))
                    (:send (:csi "5;999" #\H))
                    (:expect-cursor 5 80)
                    (:send (:text "Z") (:csi "8;1" #\H))
                    (:snapshot)))))
