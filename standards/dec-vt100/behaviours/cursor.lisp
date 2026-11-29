(behaviour :id dec-vt100/cursor/cup-clamps-to-screen :origin :dec-vt100
  :title "CUP beyond the screen clamps to the last line/column"
  :description "A CUP whose line or column lies past the edge of the screen leaves the cursor on the last line or last column instead."
  :plain-title "Jumping past the edge of the screen stops at the edge"
  :explain "If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. Programs rely on this to find the size of the screen: they jump to row 999, column 999 and ask where the cursor ended up."
  :you-should-see "The title stays on the top row, the letter R sits in the top-right corner, B in the bottom-left corner and C in the bottom-right corner, with the cursor on C; a legend below the title says where each letter belongs. When a jump past the edge is ignored or wraps around, its letter appears somewhere else; when the screen scrolls, the title and the legend move up or disappear."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:csi "Pl;Pc" #\H :name "CUP"))
  :area :cursor :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt100-tm :where "Appendix D, ANSI Code Extension Techniques, Error Recovery, p. D-7 (a request to move the cursor beyond the right margin leaves it at the right margin)")
            (:doc :dec-std-070 :where "Chapter 5, 5.4.4, CURSOR POSITION (CUP), note 2"))
  :status :verified
  :notes "The VT100 Technical Manual (EK-VT100-TM-003, Appendix D, Error Recovery) gives the VT100 family's rule for out-of-range requests: the terminal does as much of the function as it can, and its example is a cursor move past the right margin stopping at the margin. DEC STD 070 (CUP page dated 29-Jun-1990) states the clamp for both parameters at Levels 1-4 with no known deviations. Neither User Guide states it for CUP. Whether the screen scrolls is not observable through CPR; on backends with grid readback the overflow tests also check that a marker printed on line 1 stays there."
  :tests ((test :slug :row-overflow :kind :cursor
            :steps ((:send (:text "m") (:csi "999;1" #\H))
                    (:expect-cursor (:rows) 1)
                    (:expect-grid (:cell 1 1 "m") (:cursor (:rows) 1))))
          (test :slug :col-overflow :kind :cursor
            :steps ((:send (:csi "1;999" #\H)) (:expect-cursor 1 (:cols))))
          (test :slug :both-overflow :kind :cursor
            :steps ((:send (:text "m") (:csi "999;999" #\H))
                    (:expect-cursor (:rows) (:cols))
                    (:expect-grid (:cell 1 1 "m") (:cursor (:rows) (:cols)))))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Jumping past the edge of the screen stops at the edge")
                           (:csi "3;1" #\H)
                           (:text "Each letter was placed by a jump to row or column 999, far past the edge:")
                           (:csi "4;1" #\H)
                           (:text "  R  row 1, column 999   -> should be in the top-right corner")
                           (:csi "5;1" #\H)
                           (:text "  B  row 999, column 1   -> should be in the bottom-left corner")
                           (:csi "6;1" #\H)
                           (:text "  C  row 999, column 999 -> should be in the bottom-right corner")
                           (:csi "8;1" #\H)
                           (:text "The screen must not scroll: the title stays on the top row."))
                    (:send (:csi "1;999" #\H) (:text "R")
                           (:csi "999;1" #\H) (:text "B")
                           (:csi "999;999" #\H) (:text "C")
                           (:csi "999;999" #\H))
                    (:expect-cursor (:rows) (:cols))
                    (:expect-grid (:cell 1 1 "J") (:cell 1 (:cols) "R") (:cell (:rows) 1 "B")
                                  (:cell (:rows) (:cols) "C") (:cursor (:rows) (:cols)))
                    (:snapshot)))))

(behaviour :id dec-vt100/cursor/cup-zero-parameter-means-one :origin :ecma-48
  :title "CUP treats a zero parameter as 1"
  :description "A CUP line or column parameter of 0 is taken as 1, so CSI 0;0 H homes the cursor and CSI 0;4 H goes to column 4 of line 1."
  :plain-title "A zero row or column in a cursor jump means 1"
  :explain "DEC terminals read a 0 in a cursor jump as 1, so row 0 is the top row and column 0 the first column. The first edition of the ECMA-48 standard said the same and later editions dropped the rule, but software written for DEC terminals still sends 0 and expects this."
  :you-should-see "On the top row the letters A and B sit in columns 1 and 6, each covering the dot that marked its place, and the letter C sits at the start of row 10, covering its dot. A legend explains each jump, and the line \"Letters that land here missed their jump:\" has nothing after the colon. When 0 is not taken as 1, a dot stays visible and its letter turns up somewhere else, often after that line."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:csi "Pl;Pc" #\H :name "CUP"))
  :area :cursor :observability (:cursor) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, CUP (a value of 0 or 1 moves to the first line or column)")
            (:doc :dec-std-070 :where "Chapter 5, 5.4.4, CURSOR POSITION (CUP)")
            (:doc :ecma-48-5 :where "F.4.2 ZDM, note 1 (zero as default in the first edition)"))
  :status :verified
  :notes "Origin is the ECMA-48 1st-edition rule, withdrawn by the 5th edition, which the ecma-48 standard here represents; DEC terminals kept it, so it is homed in dec-vt100. Split from ecma-48/cursor/cup-default-parameters after the M0 source audit."
  :tests ((test :slug :both-zero :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:csi "0;0" #\H))
                    (:expect-cursor 1 1)))
          (test :slug :line-zero :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:csi "0;4" #\H))
                    (:expect-cursor 1 4)))
          (test :slug :column-zero :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:csi "6;0" #\H))
                    (:expect-cursor 6 1)))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text ".") (:csi "1;6" #\H) (:text ".")
                           (:csi "1;10" #\H) (:text "<- an A should cover the first dot and a B the second")
                           (:csi "3;1" #\H) (:text "A zero row or column in a cursor jump means 1")
                           (:csi "5;1" #\H) (:text "A: a jump to row 0, column 0  -> row 1, column 1")
                           (:csi "6;1" #\H) (:text "B: a jump to row 0, column 6  -> row 1, column 6")
                           (:csi "7;1" #\H) (:text "C: a jump to row 10, column 0 -> row 10, column 1")
                           (:csi "10;1" #\H) (:text ".") (:csi "10;4" #\H) (:text "<- C should cover this dot")
                           (:csi "16;1" #\H) (:text "Letters that land here missed their jump:"))
                    (:send (:csi "16;44" #\H) (:csi "0;0" #\H) (:text "A")
                           (:csi "16;46" #\H) (:csi "0;6" #\H) (:text "B")
                           (:csi "16;48" #\H) (:csi "10;0" #\H) (:text "C"))
                    (:send (:csi "16;60" #\H) (:csi "0;6" #\H))
                    (:expect-cursor 1 6)
                    (:send (:csi "16;60" #\H) (:csi "10;0" #\H))
                    (:expect-cursor 10 1)
                    (:snapshot)))))

(behaviour :id dec-vt100/cursor/cup-honours-origin-mode :origin :dec-vt100
  :title "With DECOM set, CUP addresses lines from the top margin and stays in the region"
  :description "While origin mode is set, the CUP line parameter counts from the top margin of the scrolling region, and a line past the bottom margin leaves the cursor on the bottom margin."
  :plain-title "Cursor jumps inside a scrolling region (origin mode)"
  :explain "A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. A program that keeps a fixed header and footer on screen can then draw in the band between them as if it were a small screen of its own."
  :you-should-see "Two bars of = mark the scrolling region, rows 5 to 10. Inside it the letter A covers the dot on row 7, column 4 (row 3 of the region), and B covers the dot at the start of row 10, the region's last row, although B was sent to row 99. When origin mode is ignored, A appears on row 3 of the screen and B on the bottom row of the screen, and both dots stay visible."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:csi "Pl;Pc" #\H :name "CUP")
              (:csi "?6" #\h :name "DECOM")
              (:csi "Pt;Pb" #\r :name "DECSTBM"))
  :area :cursor :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (dec-vt100/reports/cpr-honours-origin-mode)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, CUP and DECOM")
            (:doc :vt102-ug :where "Chapter 5, 5.5.2.5 Origin and 5.5.2.6 Cursor Positioning")
            (:doc :dec-std-070 :where "Chapter 5, 5.4.4, CURSOR POSITION (CUP), notes 1 and 2"))
  :status :verified
  :notes "CPR under DECOM is itself relative to the top margin, so the CPR positions are region-relative; the grid cursor is absolute, so it checks the same position without going through CPR."
  :tests ((test :slug :relative-line :kind :cursor
            :steps ((:send (:csi "5;10" #\r) (:csi "?6" #\h) (:csi "3;4" #\H))
                    (:expect-cursor 3 4)
                    (:expect-grid (:cursor 7 4))
                    (:send (:csi "?6" #\l) (:csi "" #\r))))
          (test :slug :clamped-to-region :kind :cursor
            :steps ((:send (:csi "5;10" #\r) (:csi "?6" #\h) (:csi "99;1" #\H))
                    (:expect-cursor 6 1)
                    (:expect-grid (:cursor 10 1))
                    (:send (:csi "?6" #\l) (:csi "" #\r))))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Cursor jumps inside a scrolling region (origin mode)")
                           (:csi "2;1" #\H)
                           (:text "Rows 5 to 10, between the bars, are the scrolling region; origin mode is on.")
                           (:csi "4;1" #\H) (:repeat 23 (:text "="))
                           (:text " scrolling region: rows 5 to 10 ") (:repeat 23 (:text "="))
                           (:csi "7;4" #\H) (:text ".")
                           (:csi "7;8" #\H) (:text "<- A belongs on this dot: row 3 of the region, column 4")
                           (:csi "10;1" #\H) (:text ".")
                           (:csi "10;8" #\H) (:text "<- B belongs here: row 99 stops on the region's last row")
                           (:csi "11;1" #\H) (:repeat 23 (:text "="))
                           (:text " end of the scrolling region ") (:repeat 26 (:text "="))
                           (:csi "13;1" #\H)
                           (:text "If origin mode is ignored, A lands on row 3 and B on the bottom row."))
                    (:send (:csi "5;10" #\r) (:csi "?6" #\h)
                           (:csi "3;4" #\H) (:text "A")
                           (:csi "99;1" #\H) (:text "B")
                           (:csi "3;4" #\H))
                    (:expect-cursor 3 4)
                    (:expect-grid (:cell 7 4 "A") (:cell 10 1 "B") (:cursor 7 4))
                    (:send (:csi "?6" #\l) (:csi "" #\r) (:csi "15;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt100/cursor/cuu-stops-at-top-margin :origin :dec-vt100
  :title "CUU stops at the top margin, or at line 1 when it starts above the region"
  :description "CUU moves the cursor up in its column but never past the top margin of the scrolling region when it starts at or below that margin, and never past line 1 when it starts above the region. It never scrolls."
  :plain-title "Moving the cursor up stops at the top of the scrolling region"
  :explain "When a program moves the cursor up by more rows than there are, the terminal stops it instead of wrapping around or scrolling. Inside a scrolling region it stops on the region's first row, so a program cannot accidentally leave the area it is drawing in."
  :you-should-see "Two bars of = mark the scrolling region, rows 8 to 14. The letter A covers the dot on row 8, the region's first row, although it was moved up 20 rows from row 12. The letter B covers the dot at the end of the top row: it started on row 5, above the region, and stopped on row 1. When the region is ignored, A lands on row 1 and overwrites part of the title; when the cursor wraps around, a letter turns up near the bottom of the screen and its dot stays visible."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:csi "Pn" #\A :name "CUU") (:csi "Pt;Pb" #\r :name "DECSTBM"))
  :area :cursor :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, CUU (the cursor stops at the top margin)")
            (:doc :dec-std-070 :where "Chapter 5, CURSOR UP (CUU), notes 1-3"))
  :notes "The VT100 User Guide states only the top-margin stop; DEC STD 070 note 2 adds that a cursor above the region stops at line 1, which the above-region case checks."
  :status :verified
  :tests ((test :slug :inside-region :kind :cursor
            :steps ((:send (:csi "5;10" #\r) (:csi "8;7" #\H) (:csi "9" #\A))
                    (:expect-cursor 5 7)))
          (test :slug :screen-top :kind :cursor
            :steps ((:send (:csi "4;7" #\H) (:csi "9" #\A))
                    (:expect-cursor 1 7)))
          (test :slug :above-region :kind :cursor
            :steps ((:send (:csi "10;20" #\r) (:csi "4;7" #\H) (:csi "9" #\A))
                    (:expect-cursor 1 7)))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Moving the cursor up stops at the region's top")
                           (:csi "1;70" #\H) (:text ".")
                           (:csi "2;1" #\H) (:text "B belongs on the dot at the end of the top row:")
                           (:csi "3;1" #\H) (:text "it was moved up 20 rows from row 5, above the scrolling region.")
                           (:csi "5;1" #\H) (:text "Rows 8 to 14, between the bars, are the scrolling region.")
                           (:csi "7;1" #\H) (:repeat 20 (:text "=")) (:text " scrolling region: rows 8 to 14 ")
                           (:repeat 20 (:text "="))
                           (:csi "8;10" #\H) (:text ".")
                           (:csi "8;14" #\H) (:text "<- A belongs here: it was moved up 20 rows from row 12")
                           (:csi "15;1" #\H) (:repeat 20 (:text "=")) (:text " end of the scrolling region ")
                           (:repeat 23 (:text "=")))
                    (:send (:csi "8;14" #\r) (:csi "12;10" #\H) (:csi "20" #\A))
                    (:expect-cursor 8 10)
                    (:send (:text "A") (:csi "5;70" #\H) (:csi "20" #\A))
                    (:expect-cursor 1 70)
                    (:send (:text "B") (:csi "" #\r) (:csi "18;1" #\H))
                    (:expect-grid (:cell 8 10 "A") (:cell 1 70 "B") (:cell 1 1 "M"))
                    (:snapshot)))))

(behaviour :id dec-vt100/cursor/cud-stops-at-bottom-margin :origin :dec-vt100
  :title "CUD stops at the bottom margin, or at the last line when it starts below the region"
  :description "CUD moves the cursor down in its column but never past the bottom margin of the scrolling region when it starts at or above that margin, and never past the last line when it starts below the region. It never scrolls."
  :plain-title "Moving the cursor down stops at the bottom of the scrolling region"
  :explain "When a program moves the cursor down by more rows than there are, the terminal stops it instead of scrolling or wrapping around. Inside a scrolling region it stops on the region's last row, so a status line kept below the region is never overwritten by accident."
  :you-should-see "Two bars of = mark the scrolling region, rows 8 to 14. The letter A covers the dot on row 14, the region's last row, although it was moved down 20 rows from row 9. The letter B covers the dot on the bottom row of the screen: it started on row 18, below the region. When the region is ignored, A lands on the bottom row next to B; when the screen scrolls, the bars and the title move up."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:csi "Pn" #\B :name "CUD") (:csi "Pt;Pb" #\r :name "DECSTBM"))
  :area :cursor :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, CUD (the cursor stops at the bottom margin)")
            (:doc :dec-std-070 :where "Chapter 5, CURSOR DOWN (CUD), notes 1-3"))
  :notes "The below-region case follows DEC STD 070 note 2; the VT100 User Guide states only the bottom-margin stop."
  :status :verified
  :tests ((test :slug :inside-region :kind :cursor
            :steps ((:send (:csi "5;10" #\r) (:csi "7;7" #\H) (:csi "9" #\B))
                    (:expect-cursor 10 7)))
          (test :slug :screen-bottom :kind :cursor
            :steps ((:send (:csi "20;7" #\H) (:csi "99" #\B))
                    (:expect-cursor (:rows) 7)))
          (test :slug :below-region :kind :cursor
            :steps ((:send (:csi "5;10" #\r) (:csi "15;7" #\H) (:csi "99" #\B))
                    (:expect-cursor (:rows) 7)))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Moving the cursor down stops at the region's bottom")
                           (:csi "3;1" #\H) (:text "Rows 8 to 14, between the bars, are the scrolling region. Each letter")
                           (:csi "4;1" #\H) (:text "was moved down 20 rows from above the dot where it belongs.")
                           (:csi "7;1" #\H) (:repeat 20 (:text "=")) (:text " scrolling region: rows 8 to 14 ")
                           (:repeat 20 (:text "="))
                           (:csi "14;10" #\H) (:text ".")
                           (:csi "14;14" #\H) (:text "<- A belongs here: it was moved down 20 rows from row 9")
                           (:csi "15;1" #\H) (:repeat 20 (:text "=")) (:text " end of the scrolling region ")
                           (:repeat 23 (:text "="))
                           (:csi "24;10" #\H) (:text ".")
                           (:csi "24;14" #\H) (:text "<- B belongs here: it started on row 18, below the region"))
                    (:send (:csi "8;14" #\r) (:csi "9;10" #\H) (:csi "20" #\B))
                    (:expect-cursor 14 10)
                    (:send (:text "A") (:csi "18;10" #\H) (:csi "20" #\B))
                    (:expect-cursor 24 10)
                    (:send (:text "B") (:csi "" #\r) (:csi "20;1" #\H))
                    (:expect-grid (:cell 14 10 "A") (:cell 24 10 "B") (:cell 1 1 "M"))
                    (:snapshot)))))

(behaviour :id dec-vt100/cursor/cuf-stops-at-right-margin :origin :dec-vt100
  :title "CUF stops at the right margin and does not wrap"
  :description "CUF moves the cursor right in its line but never past the last column; a larger parameter leaves the cursor on the last column of the same line."
  :plain-title "Moving the cursor right stops at the right edge"
  :explain "When a program moves the cursor right by more columns than are left on the line, the terminal stops it at the last column instead of carrying it on to the next line. Programs use this to reach the right edge without knowing how wide the screen is."
  :you-should-see "The letters A and B sit in the last column of rows 5 and 7, at the far right, each at the end of the arrow that points to its place. A was moved right 200 columns from the start of its row, B 40 columns from column 60. When the cursor wraps instead of stopping, the letters land at the start of rows 6 and 8, under the arrows."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:csi "Pn" #\C :name "CUF"))
  :area :cursor :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, CUF (the cursor stops at the right margin)")
            (:doc :dec-std-070 :where "Chapter 5, CURSOR FORWARD (CUF), notes 1-3"))
  :status :verified
  :tests ((test :slug :from-start-of-line :kind :cursor
            :steps ((:send (:csi "3;1" #\H) (:csi "200" #\C))
                    (:expect-cursor 3 (:cols))))
          (test :slug :near-the-edge :kind :cursor
            :steps ((:send (:csi "3;1" #\H) (:csi "999" #\C) (:csi "4" #\D) (:csi "9" #\C))
                    (:expect-cursor 3 (:cols))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Moving the cursor right stops at the right edge")
                           (:csi "3;1" #\H) (:text "A and B were moved far to the right. Each should stop in the last column.")
                           (:csi "5;1" #\H) (:text "A: moved right 200 columns from column 1. A belongs at the far right ->")
                           (:csi "7;1" #\H) (:text "B: moved right 40 columns from column 60. B belongs at the far right ->")
                           (:csi "6;1" #\H) (:text "  (A letter at the start of the next row means the cursor wrapped.)")
                           (:csi "8;1" #\H) (:text "  (A letter at the start of the next row means the cursor wrapped.)"))
                    (:send (:csi "5;1" #\H) (:csi "200" #\C))
                    (:expect-cursor 5 80)
                    (:send (:text "A") (:csi "7;60" #\H) (:csi "40" #\C))
                    (:expect-cursor 7 80)
                    (:send (:text "B") (:csi "12;1" #\H))
                    (:expect-grid (:cell 5 80 "A") (:cell 7 80 "B") (:cell 6 1 " ") (:cell 8 1 " "))
                    (:snapshot)))))

(behaviour :id dec-vt100/cursor/cub-stops-at-left-margin :origin :dec-vt100
  :title "CUB stops at the left margin and does not wrap back"
  :description "CUB moves the cursor left in its line but never past column 1; a larger parameter leaves the cursor in column 1 of the same line."
  :plain-title "Moving the cursor left stops at the left edge"
  :explain "When a program moves the cursor left by more columns than there are, the terminal stops it in the first column instead of carrying it back to the end of the line above. Programs rely on this to return to the start of a line without counting."
  :you-should-see "The letters A and B cover the dots in the first column of rows 5 and 7. A was moved left 99 columns from column 40, B 3 columns from column 2. When the cursor wraps back instead of stopping, a letter lands at the end of the row above and its dot stays visible."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:csi "Pn" #\D :name "CUB"))
  :area :cursor :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, CUB (the cursor stops at the left margin)")
            (:doc :dec-std-070 :where "Chapter 5, CURSOR BACKWARD (CUB), notes 1-3"))
  :status :verified
  :tests ((test :slug :far-past-the-edge :kind :cursor
            :steps ((:send (:csi "3;40" #\H) (:csi "99" #\D))
                    (:expect-cursor 3 1)))
          (test :slug :just-past-the-edge :kind :cursor
            :steps ((:send (:csi "3;2" #\H) (:csi "3" #\D))
                    (:expect-cursor 3 1)))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Moving the cursor left stops at the left edge")
                           (:csi "3;1" #\H) (:text "A and B were moved far to the left. Each should stop in the first column.")
                           (:csi "5;1" #\H) (:text ".")
                           (:csi "5;4" #\H) (:text "<- A belongs on this dot: it was moved left 99 columns from column 40")
                           (:csi "7;1" #\H) (:text ".")
                           (:csi "7;4" #\H) (:text "<- B belongs on this dot: it was moved left 3 columns from column 2"))
                    (:send (:csi "5;40" #\H) (:csi "99" #\D))
                    (:expect-cursor 5 1)
                    (:send (:text "A") (:csi "7;2" #\H) (:csi "3" #\D))
                    (:expect-cursor 7 1)
                    (:send (:text "B") (:csi "12;1" #\H))
                    (:expect-grid (:cell 5 1 "A") (:cell 7 1 "B"))
                    (:snapshot)))))

(behaviour :id dec-vt100/cursor/cursor-moves-treat-zero-as-one :origin :ecma-48
  :title "Zero-valued CUU, CUD, CUF and CUB each move one position"
  :description "A cursor movement whose parameter is 0 moves the cursor one position, exactly as a parameter of 1 or no parameter does."
  :plain-title "A cursor move of zero steps moves one step"
  :explain "DEC terminals read a 0 in a cursor-movement command as 1, so \"move up 0 rows\" moves up one row. Software written for DEC terminals sometimes sends 0, and on a terminal that reads it literally the cursor would not move at all."
  :you-should-see "A plus sign marks the middle of a small cross on row 10. The letters U, D, R and L cover the dots directly above, below, right and left of it: each was written after moving the cursor 0 steps from the plus sign. When 0 means no movement, the letters all land on the plus sign itself (only the last, L, stays visible there) and the four dots remain."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:csi "0" #\A :name "CUU") (:csi "0" #\B :name "CUD") (:csi "0" #\C :name "CUF") (:csi "0" #\D :name "CUB"))
  :area :cursor :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, CUU, CUD, CUF and CUB (a parameter of zero or one moves one position)")
            (:doc :dec-std-070 :where "Chapter 5, CURSOR UP (CUU), Description (a parameter value of zero or one moves one line)")
            (:doc :ecma-48-5 :where "F.4.2 ZDM, note 1 (zero as default in the first edition)"))
  :notes "Origin is the ECMA-48 1st-edition zero-default rule that DEC kept; the 5th edition dropped it, so the rule is homed in dec-vt100, as for CUP (dec-vt100/cursor/cup-zero-parameter-means-one)."
  :status :verified
  :tests ((test :slug :cuu-zero :kind :cursor
            :steps ((:send (:csi "10;10" #\H) (:csi "0" #\A)) (:expect-cursor 9 10)))
          (test :slug :cud-zero :kind :cursor
            :steps ((:send (:csi "10;10" #\H) (:csi "0" #\B)) (:expect-cursor 11 10)))
          (test :slug :cuf-zero :kind :cursor
            :steps ((:send (:csi "10;10" #\H) (:csi "0" #\C)) (:expect-cursor 10 11)))
          (test :slug :cub-zero :kind :cursor
            :steps ((:send (:csi "10;10" #\H) (:csi "0" #\D)) (:expect-cursor 10 9)))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "A cursor move of zero steps moves one step")
                           (:csi "3;1" #\H) (:text "Each letter was written after a move of 0 steps away from the + sign:")
                           (:csi "4;1" #\H) (:text "U after a move up, D down, R right and L left.")
                           (:csi "5;1" #\H) (:text "Each letter should cover the dot on that side of the +.")
                           (:csi "9;40" #\H) (:text ".") (:csi "11;40" #\H) (:text ".")
                           (:csi "10;39" #\H) (:text ".+.")
                           (:csi "10;45" #\H) (:text "<- the + is the starting point"))
                    (:send (:csi "10;40" #\H) (:csi "0" #\A))
                    (:expect-cursor 9 40)
                    (:send (:text "U") (:csi "10;40" #\H) (:csi "0" #\B))
                    (:expect-cursor 11 40)
                    (:send (:text "D") (:csi "10;40" #\H) (:csi "0" #\C))
                    (:expect-cursor 10 41)
                    (:send (:text "R") (:csi "10;40" #\H) (:csi "0" #\D))
                    (:expect-cursor 10 39)
                    (:send (:text "L") (:csi "14;1" #\H))
                    (:expect-grid (:cell 10 39 "L") (:cell 10 40 "+") (:cell 10 41 "R") (:cell 9 40 "U") (:cell 11 40 "D"))
                    (:snapshot)))))

(behaviour :id dec-vt100/cursor/cursor-moves-never-scroll :origin :dec-vt100
  :title "CUU and CUD at the edge of the screen do not scroll"
  :description "A CUD at the last line or a CUU at the first line leaves the screen contents where they are; cursor movement controls never scroll."
  :plain-title "Moving the cursor never scrolls the screen"
  :explain "Moving the cursor up from the top row or down from the bottom row leaves the text on the screen where it is. Only line feeds and the index commands scroll; full-screen programs depend on this to move around without disturbing what is drawn."
  :you-should-see "The title stays on the top row and the line \"bottom row: this text must stay on row 24\" stays on the bottom row, with the letters T and B covering the dots that mark where the cursor ended after moving 5 rows up from the top and 5 rows down from the bottom. When cursor movement scrolls, the title or the bottom line moves off its row and a blank row appears."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:csi "Pn" #\A :name "CUU") (:csi "Pn" #\B :name "CUD"))
  :area :cursor :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :dec-std-070 :where "Chapter 5, CURSOR DOWN (CUD), note 3 (no scrolling)")
            (:doc :dec-std-070 :where "Chapter 5, CURSOR UP (CUU), note 3 (no scrolling)")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, CUU and CUD (the cursor stops at the margin)"))
  :notes "The content side: whether the screen moved needs grid readback (or a checksum); on a CPR-only terminal the scored tests are unobservable and the demo shows it. The cursor side is dec-vt100/cursor/cuu-stops-at-top-margin and cud-stops-at-bottom-margin."
  :status :verified-provisional
  :tests ((test :slug :cud-at-bottom :kind :screen
            :steps ((:send (:csi "1;1" #\H) (:text "m") (:csi "999;1" #\H) (:text "z") (:csi "999;1" #\H) (:csi "5" #\B))
                    (:expect-grid (:cell 1 1 "m") (:cell (:rows) 1 "z"))))
          (test :slug :cuu-at-top :kind :screen
            :steps ((:send (:csi "1;1" #\H) (:text "m") (:csi "999;1" #\H) (:text "z") (:csi "1;1" #\H) (:csi "5" #\A))
                    (:expect-grid (:cell 1 1 "m") (:cell (:rows) 1 "z"))))
          (test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Moving the cursor never scrolls the screen")
                           (:csi "1;60" #\H) (:text ".")
                           (:csi "1;63" #\H) (:text "<- T here")
                           (:csi "3;1" #\H) (:text "T was written after moving up 5 rows from the top row, and B after")
                           (:csi "4;1" #\H) (:text "moving down 5 rows from the bottom row. Neither move may scroll.")
                           (:csi "24;1" #\H) (:text "bottom row: this text must stay on row 24")
                           (:csi "24;60" #\H) (:text ".")
                           (:csi "24;63" #\H) (:text "<- B here"))
                    (:send (:csi "1;60" #\H) (:csi "5" #\A))
                    (:expect-cursor 1 60)
                    (:send (:text "T") (:csi "24;60" #\H) (:csi "5" #\B))
                    (:expect-cursor 24 60)
                    (:send (:text "B") (:csi "12;1" #\H))
                    (:expect-grid (:cell 1 1 "M") (:cell 1 60 "T") (:cell 24 1 "b") (:cell 24 60 "B"))
                    (:snapshot)))))

(behaviour :id dec-vt100/cursor/bs-stops-at-left-margin :origin :dec-vt100
  :title "BS in column 1 does nothing"
  :description "BS moves the cursor one column left; in column 1 it has no effect, and it never moves the cursor to the end of the previous line."
  :plain-title "Backspace in the first column stays put"
  :explain "Backspace moves the cursor one place to the left. In the first column there is nowhere to go, so a DEC terminal leaves the cursor where it is instead of jumping to the end of the line above; programs that send extra backspaces to be sure they reached the start of a line depend on it."
  :you-should-see "The letters A and B cover the dots in the first column of rows 5 and 7. A was written after five backspaces from column 3, B after three backspaces from column 1. When backspace wraps to the line above, a letter turns up at the end of the row above its dot and the dot stays visible."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:c0 :bs))
  :area :cursor :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.1, Table 3-10 Control Characters, BS (no action at the left margin)")
            (:doc :vt102-ug :where "Chapter 5, 5.4, Table 5-2 Control Characters Recognized by VT102, BS"))
  :notes "Sequences carry no :name because (:c0 …) forms cannot name a registry function yet (M2a fixer deferral b); the behaviour is selected through dec-vt100's own closure, not an ECMA-48 edge."
  :status :verified
  :tests ((test :slug :at-column-one :kind :cursor
            :steps ((:send (:csi "4;1" #\H) (:c0 :bs))
                    (:expect-cursor 4 1)))
          (test :slug :several-past-the-edge :kind :cursor
            :steps ((:send (:csi "4;3" #\H) (:c0 :bs :bs :bs :bs :bs))
                    (:expect-cursor 4 1)))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Backspace in the first column stays put")
                           (:csi "3;1" #\H) (:text "Each letter was written after more backspaces than there was room for.")
                           (:csi "5;1" #\H) (:text ".")
                           (:csi "5;4" #\H) (:text "<- A belongs on this dot: five backspaces from column 3")
                           (:csi "7;1" #\H) (:text ".")
                           (:csi "7;4" #\H) (:text "<- B belongs on this dot: three backspaces from column 1"))
                    (:send (:csi "5;3" #\H) (:c0 :bs :bs :bs :bs :bs))
                    (:expect-cursor 5 1)
                    (:send (:text "A") (:csi "7;1" #\H) (:c0 :bs :bs :bs))
                    (:expect-cursor 7 1)
                    (:send (:text "B") (:csi "12;1" #\H))
                    (:expect-grid (:cell 5 1 "A") (:cell 7 1 "B") (:cell 6 80 " "))
                    (:snapshot)))))

(behaviour :id dec-vt100/cursor/vt-and-ff-act-as-line-feed :origin :dec-vt100
  :title "VT and FF are processed as LF"
  :description "The VT (vertical tab) and FF (form feed) controls move the cursor down one line exactly as LF does, keeping the column while line feed/new line mode is reset; they do not skip to a tab line or clear the screen."
  :plain-title "Vertical tab and form feed act as a line feed"
  :explain "Two old printer controls, vertical tab and form feed, mean \"skip to the next marked line\" and \"start a new page\" on a printer. A DEC terminal simply moves the cursor down one row for each of them, as for an ordinary line feed, so text meant for a printer still comes out readable on the screen."
  :you-should-see "The letters V and F cover the dots on rows 6 and 9, column 20: each was written after one vertical tab or form feed sent from the row above, column 20. The legend stays on screen. When form feed clears the screen, everything above F disappears; when either control jumps elsewhere, its letter lands on another row and its dot stays visible."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:c0 :vt) (:c0 :ff))
  :area :cursor :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.1, Table 3-10 Control Characters, VT and FF (interpreted as LF)")
            (:doc :vt102-ug :where "Chapter 5, 5.4, Table 5-2 Control Characters Recognized by VT102, VT and FF (processed as LF)")
            (:doc :dec-std-070 :where "Chapter 5, VERTICAL TAB (VT) and FORM FEED (FF) (fallback implementation: line feed)"))
  :notes "ECMA-48 gives VT and FF their own meanings (line tabulation, form feed); treating both as LF is DEC's choice. Sequences carry no :name because (:c0 …) forms cannot name a registry function yet (M2a fixer deferral b). New-line mode's effect on them is dec-vt100/modes/lnm-applies-to-vt-and-ff."
  :status :verified
  :tests ((test :slug :vt :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:c0 :vt))
                    (:expect-cursor 6 10)))
          (test :slug :ff :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:c0 :ff))
                    (:expect-cursor 6 10)
                    (:expect-grid (:cursor 6 10))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Vertical tab and form feed act as a line feed")
                           (:csi "3;1" #\H) (:text "V was written after a vertical tab from row 5, column 20, and F after a")
                           (:csi "4;1" #\H) (:text "form feed from row 8, column 20. Each should cover the dot below its start.")
                           (:csi "6;20" #\H) (:text ".") (:csi "6;24" #\H) (:text "<- V belongs here")
                           (:csi "9;20" #\H) (:text ".") (:csi "9;24" #\H) (:text "<- F belongs here"))
                    (:send (:csi "5;20" #\H) (:c0 :vt))
                    (:expect-cursor 6 20)
                    (:send (:text "V") (:csi "8;20" #\H) (:c0 :ff))
                    (:expect-cursor 9 20)
                    (:send (:text "F") (:csi "12;1" #\H))
                    (:expect-grid (:cell 1 1 "V") (:cell 6 20 "V") (:cell 9 20 "F"))
                    (:snapshot)))))

(behaviour :id dec-vt100/cursor/decsc-saves-cursor-position :origin :dec-vt100
  :title "DECRC returns the cursor to the position saved by DECSC"
  :description "DECSC saves the cursor position; after any movement, DECRC puts the cursor back on the saved line and column."
  :plain-title "Saving and restoring the cursor position"
  :explain "A program can ask the terminal to remember where the cursor is, move away to draw something else, such as a clock in a corner, and then ask for the cursor back exactly where it was. Status bars and full-screen programs do this constantly."
  :you-should-see "The letter A covers the dot on row 8, column 30, where the cursor was saved before it moved to the bottom-right corner to write \"far away\". When restoring fails, A appears right after \"far away\" in the bottom-right corner, or at the top-left corner, and the dot stays visible."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:esc "7" :name "DECSC") (:esc "8" :name "DECRC"))
  :area :cursor :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, DECSC and DECRC (cursor position saved and restored)")
            (:doc :dec-std-070 :where "Chapter 5, SAVE CURSOR (DECSC) and RESTORE CURSOR (DECRC)"))
  :status :verified
  :tests ((test :slug :restores-position :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:esc "7") (:csi "20;40" #\H) (:esc "8"))
                    (:expect-cursor 5 10)))
          (test :slug :after-writing :kind :cursor
            :steps ((:send (:csi "7;3" #\H) (:esc "7") (:csi "1;1" #\H) (:text "elsewhere") (:esc "8"))
                    (:expect-cursor 7 3)))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Saving and restoring the cursor position")
                           (:csi "3;1" #\H) (:text "The cursor was saved on the dot below, moved to the bottom-right corner to")
                           (:csi "4;1" #\H) (:text "write \"far away\", then restored. A was written after restoring it.")
                           (:csi "8;30" #\H) (:text ".")
                           (:csi "8;34" #\H) (:text "<- A belongs on this dot (row 8, column 30)"))
                    (:send (:csi "8;30" #\H) (:esc "7") (:csi "24;64" #\H) (:text "far away") (:esc "8"))
                    (:expect-cursor 8 30)
                    (:send (:text "A") (:csi "12;1" #\H))
                    (:expect-grid (:cell 8 30 "A") (:row 24 "                                                               far away"))
                    (:snapshot)))))

(behaviour :id dec-vt100/cursor/decsc-saves-graphic-rendition :origin :dec-vt100
  :title "DECRC restores the graphic rendition saved by DECSC"
  :description "DECSC saves the current graphic rendition (bold, underline, blink, reverse); after SGR changes it, DECRC brings back the saved rendition, so characters written next carry the saved attributes."
  :plain-title "Saving and restoring the text style"
  :explain "Along with the cursor position, the terminal remembers the current text style, such as reverse video, when a program saves the cursor, and brings it back on restore. A program can therefore draw something in a different style elsewhere and return without having to remember how it was writing before."
  :you-should-see "Row 6 shows REVERSE in reversed colours and row 8 shows normal in ordinary letters. Row 10 shows BLINKING flashing on and off. Each word was written after restoring a saved cursor and text style, with a different style selected in between. Missing reverse video, blinking, or plain text means a style was not restored."
  :exemplar (:system :xterm-102 :stand-in t
             :caveat "The terminal-simulator VT100 has no Advanced Video Option and cannot blink text or combine these attributes. xterm identifying as a VT102 stands in to demonstrate them: a modern reimplementation, not DEC firmware.")
  :sequences ((:esc "7" :name "DECSC") (:esc "8" :name "DECRC") (:csi "Ps" #\m :name "SGR"))
  :area :cursor :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, DECSC and DECRC (graphic rendition saved and restored)")
            (:doc :dec-std-070 :where "Chapter 5, SAVE CURSOR (DECSC) and RESTORE CURSOR (DECRC), Current Rendition"))
  :notes "The scored tests need calibrated checksums or a grid backend that exposes cell attributes."
  :status :verified-provisional
  :tests ((test :slug :restores-blink :kind :screen
            :steps ((:send (:csi "3;1" #\H) (:csi "5" #\m) (:esc "7") (:csi "0" #\m) (:csi "10;10" #\H) (:esc "8") (:text "X") (:csi "0" #\m))
                    (:via (:checksum (:expect-grid (:cell 3 1 "X" :attrs (:blink))))
                          (:grid-attributes (:expect-grid (:cell 3 1 "X" :attrs (:blink)))))))
          (test :slug :restores-reverse :kind :screen
            :steps ((:send (:csi "3;1" #\H) (:csi "7" #\m) (:esc "7") (:csi "0" #\m) (:csi "10;10" #\H) (:esc "8") (:text "X") (:csi "0" #\m))
                    (:via (:checksum (:expect-grid (:cell 3 1 "X" :attrs (:reverse))))
                          (:grid-attributes (:expect-grid (:cell 3 1 "X" :attrs (:reverse)))))))
          (test :slug :restores-plain :kind :screen
            :steps ((:send (:csi "3;1" #\H) (:csi "0" #\m) (:esc "7") (:csi "1;4;7" #\m) (:csi "10;10" #\H) (:esc "8") (:text "Y") (:csi "0" #\m))
                    (:via (:checksum (:expect-grid (:cell 3 1 "Y" :attrs ())))
                          (:grid-attributes (:expect-grid (:cell 3 1 "Y" :attrs ()))))))
          (test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Saving and restoring the text style")
                           (:csi "3;1" #\H) (:text "Each word was written right after restoring a saved cursor; the style was")
                           (:csi "4;1" #\H) (:text "changed in between, so only the restore can bring the saved style back.")
                           (:csi "6;1" #\H) (:text "saved with reverse video on  -> ")
                           (:csi "8;1" #\H) (:text "saved with no style          -> "))
                    (:send (:csi "6;34" #\H) (:csi "7" #\m) (:esc "7") (:csi "0" #\m) (:csi "20;1" #\H) (:esc "8")
                           (:text "REVERSE") (:csi "0" #\m)
                           (:csi "8;34" #\H) (:esc "7") (:csi "7" #\m) (:csi "20;1" #\H) (:esc "8")
                           (:text "normal") (:csi "0" #\m))
                    (:expect-cursor 8 40)
                    (:expect-grid (:cell 6 34 "R" :attrs (:reverse)) (:cell 8 34 "n"))
                    (:send (:csi "10;1" #\H) (:text "saved with blinking on       -> ")
                           (:csi "10;34" #\H) (:csi "5" #\m) (:esc "7") (:csi "0" #\m) (:csi "20;1" #\H) (:esc "8")
                           (:text "BLINKING") (:csi "0" #\m) (:csi "12;1" #\H))
                    (:snapshot :animation (:frames 41 :interval-ms 100 :period-ms 2000 :region-cells (10 34 10 41)))))))

(behaviour :id dec-vt100/cursor/decsc-saves-character-set :origin :dec-vt100
  :title "DECRC restores the character set designation saved by DECSC"
  :description "DECSC saves which character set is designated as G0; after SCS designates another set, DECRC brings the saved designation back, so characters written next use the saved set."
  :plain-title "Saving and restoring the character set"
  :explain "The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore. A program can switch to plain letters to write a label and return to drawing lines just by restoring."
  :you-should-see "Row 6 ends in a horizontal line of four line-drawing segments (────) and row 8 ends in the four letters qqqq. The line was written after restoring a cursor saved while the line-drawing set was selected (plain letters were selected in between); the letters after restoring a cursor saved with plain letters selected. When the set is not restored, row 6 shows qqqq, or row 8 shows a line."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:esc "7" :name "DECSC") (:esc "8" :name "DECRC") (:esc "(F" :name "SCS"))
  :area :cursor :observability (:cursor :grid :glyph) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, DECSC and DECRC (character set saved and restored)")
            (:doc :dec-std-070 :where "Chapter 5, SAVE CURSOR (DECSC) and RESTORE CURSOR (DECRC), designated G0-G3 sets"))
  :notes "A checksum reports the character code, not the glyph (q either way), so only the grid route can observe this; xterm via DECRQCRA cannot. For the scored tests, the glyph route compares the drawn cells, pixel for pixel, with the terminal's own rendering of the expected reading and any declared wrong readings in the same capture; it reads appearance, not stored contents."
  :status :verified-provisional
  :tests ((test :slug :restores-line-drawing :kind :screen
            :steps ((:send (:csi "3;1" #\H) (:esc "(0") (:esc "7") (:esc "(B") (:csi "10;10" #\H) (:esc "8") (:text "q") (:esc "(B"))
                    (:via (:grid (:expect-grid (:cell 3 1 "─")))
                          (:glyph (:expect-glyph (:cell 3 1 "─" :versus ("q") :about :visible :written-once t))))))
          (test :slug :restores-ascii :kind :screen
            :steps ((:send (:csi "3;1" #\H) (:esc "(B") (:esc "7") (:esc "(0") (:csi "10;10" #\H) (:esc "8") (:text "q") (:esc "(B"))
                    (:via (:grid (:expect-grid (:cell 3 1 "q")))
                          (:glyph (:expect-glyph (:cell 3 1 "q" :versus ("─") :about :visible :written-once t))))))
          (test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Saving and restoring the character set")
                           (:csi "3;1" #\H) (:text "Each group was written as four q's right after restoring a saved cursor;")
                           (:csi "4;1" #\H) (:text "the set was changed in between, so only the restore can bring it back.")
                           (:csi "6;1" #\H) (:text "saved with line drawing: a line ->")
                           (:csi "8;1" #\H) (:text "saved with plain letters: qqqq   ->"))
                    (:send (:csi "6;37" #\H) (:esc "(0") (:esc "7") (:esc "(B") (:csi "20;1" #\H) (:esc "8")
                           (:text "qqqq") (:esc "(B")
                           (:csi "8;37" #\H) (:esc "7") (:esc "(0") (:csi "20;1" #\H) (:esc "8")
                           (:text "qqqq") (:esc "(B"))
                    (:expect-cursor 8 41)
                    (:expect-grid (:cell 6 37 "─") (:cell 6 40 "─") (:cell 8 37 "q"))
                    (:send (:csi "12;1" #\H))
                    (:snapshot))
            :restore ((:send (:esc "(B") (:esc ")B") (:c0 :si))))))

(behaviour :id dec-vt100/cursor/decsc-saves-origin-mode :origin :dec-vt100
  :title "DECRC restores the origin mode saved by DECSC"
  :description "DECSC saves the state of origin mode (DECOM); after DECOM is changed, DECRC brings the saved state back, so cursor addressing is again relative to the scrolling region if it was when the cursor was saved."
  :plain-title "Saving and restoring origin mode"
  :explain "When origin mode is on, cursor jumps count from the top of the scrolling region. The terminal remembers whether that mode was on when a program saves the cursor and switches it back on restore, so a program that saved its place inside the region can return to it with its counting unchanged."
  :you-should-see "Two bars of = mark the scrolling region, rows 5 to 10. The letter A covers the dot on row 10, the region's last row: it was written after restoring a cursor saved with origin mode on (origin mode was switched off in between) and jumping to row 99, which stops at the region's bottom only while origin mode is on. When origin mode is not restored, A lands on the bottom row of the screen and the dot stays visible."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:esc "7" :name "DECSC") (:esc "8" :name "DECRC") (:csi "?6" #\h :name "DECOM") (:csi "Pt;Pb" #\r :name "DECSTBM"))
  :area :cursor :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply dec-vt100/cursor/cup-honours-origin-mode)
  :sources ((:doc :vt102-ug :where "Chapter 5, 5.5.2.6 Cursor Positioning, Save Cursor (DECSC) and Restore Cursor (DECRC) (origin mode selection saved and restored)")
            (:doc :dec-std-070 :where "Chapter 5, SAVE CURSOR (DECSC), Description (Origin Mode stored at Level 1)"))
  :notes "The VT100 User Guide lists only position, rendition and character set; the VT102 User Guide and DEC STD 070 (Level 1) add origin mode. The VT100 firmware saves it: the terminal-simulator reference run passes every test."
  :status :verified
  :tests ((test :slug :restores-origin-mode-set :kind :cursor
            :steps ((:send (:csi "5;10" #\r) (:csi "?6" #\h) (:esc "7") (:csi "?6" #\l) (:esc "8") (:csi "99;1" #\H))
                    (:expect-cursor 6 1)
                    (:expect-grid (:cursor 10 1))))
          (test :slug :restores-origin-mode-reset :kind :cursor
            :steps ((:send (:csi "5;10" #\r) (:csi "?6" #\l) (:esc "7") (:csi "?6" #\h) (:esc "8") (:csi "99;1" #\H))
                    (:expect-cursor (:rows) 1)))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Saving and restoring origin mode")
                           (:csi "2;1" #\H) (:text "Rows 5 to 10, between the bars, are the scrolling region.")
                           (:csi "4;1" #\H) (:repeat 23 (:text "=")) (:text " scrolling region: rows 5 to 10 ")
                           (:repeat 23 (:text "="))
                           (:csi "10;1" #\H) (:text ".")
                           (:csi "10;4" #\H) (:text "<- A belongs here: row 99 stops on the region's last row")
                           (:csi "11;1" #\H) (:repeat 23 (:text "=")) (:text " end of the scrolling region ")
                           (:repeat 26 (:text "="))
                           (:csi "13;1" #\H) (:text "The cursor was saved with origin mode on; origin mode was then switched")
                           (:csi "14;1" #\H) (:text "off, the cursor restored, and A written after a jump to row 99, column 1.")
                           (:csi "15;1" #\H) (:text "If origin mode is not restored, A lands on the bottom row instead."))
                    (:send (:csi "5;10" #\r) (:csi "?6" #\h) (:esc "7") (:csi "?6" #\l) (:esc "8") (:csi "99;1" #\H))
                    (:expect-cursor 6 1)
                    (:send (:text "A") (:csi "?6" #\l) (:csi "" #\r) (:csi "18;1" #\H))
                    (:expect-grid (:cell 10 1 "A") (:cell 24 1 " "))
                    (:snapshot)))))
