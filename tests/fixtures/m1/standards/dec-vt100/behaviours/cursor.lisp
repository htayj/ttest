(behaviour :id dec-vt100/cursor/cup-clamps-to-screen :origin :unverified
  :title "CUP beyond the screen clamps to the last line/column"
  :description "A CUP whose line or column lies past the edge of the screen leaves the cursor on the last line or last column instead."
  :plain-title "Jumping past the edge of the screen stops at the edge"
  :explain "If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. Programs rely on this to find the size of the screen: they jump to row 999, column 999 and ask where the cursor ended up."
  :you-should-see "The title stays on the top row, the letter R sits in the top-right corner, B in the bottom-left corner and C in the bottom-right corner, with the cursor on C; a legend below the title says where each letter belongs. When a jump past the edge is ignored or wraps around, its letter appears somewhere else; when the screen scrolls, the title and the legend move up or disappear."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:csi "Pl;Pc" #\H :name "CUP"))
  :area :cursor :observability (:cursor :grid) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :dec-std-070 :where "Chapter 5, 5.4.4, CURSOR POSITION (CUP), note 2"))
  :status :verified-provisional
  :notes "DEC STD 070 (CUP page dated 29-Jun-1990) states the clamp for Levels 1-4 with no known deviations, but neither the VT100 nor the VT102 User Guide states it for CUP with DECOM reset, so the origin stays unverified until a VT100-era source such as the VT100 Technical Manual is cited. Whether the screen scrolls is not observable through CPR; on backends with grid readback the overflow tests also check that a marker printed on line 1 stays there."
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
  :area :cursor :observability (:cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, CUP (a value of 0 or 1 moves to the first line or column)")
            (:doc :dec-std-070 :where "Chapter 5, 5.4.4, CURSOR POSITION (CUP)")
            (:doc :ecma-48-5 :where "F.4.2 ZDM, note 1 (zero as default in the first edition)"))
  :status :draft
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
  :area :cursor :observability (:cursor :grid) :encoding-axis :any :detection :none
  :assumes (dec-vt100/reports/cpr-honours-origin-mode)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, CUP and DECOM")
            (:doc :vt102-ug :where "Chapter 5, 5.5.2.5 Origin and 5.5.2.6 Cursor Positioning")
            (:doc :dec-std-070 :where "Chapter 5, 5.4.4, CURSOR POSITION (CUP), notes 1 and 2"))
  :status :verified-provisional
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
