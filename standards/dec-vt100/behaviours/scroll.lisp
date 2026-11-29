(behaviour :id dec-vt100/scroll/decstbm-homes-cursor :origin :dec-vt100
  :title "DECSTBM moves the cursor to the home position"
  :description "Setting the top and bottom margins with origin mode reset moves the cursor to the home position: line 1, column 1. The origin-mode form of the same rule is dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode."
  :plain-title "Setting a scrolling region sends the cursor home"
  :explain "A program can set aside a band of rows as a scrolling region, so that only those rows move when text scrolls. Setting the region also puts the cursor back at the top-left corner, so the program always knows where the cursor is afterwards."
  :you-should-see "The letter H covers the dot at the very start of the top row, just before the title: it was written right after a scrolling region was set while the cursor was near the bottom-right corner. Two bars of = mark the region, rows 5 to 10. When setting a region leaves the cursor where it was, H appears near the bottom of the screen and the dot stays visible."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:csi "Pt;Pb" #\r :name "DECSTBM"))
  :area :scroll :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, DECSTBM (the cursor is placed in the home position)")
            (:doc :vt102-ug :where "Chapter 5, 5.5.2.4 Scrolling Region")
            (:doc :dec-std-070 :where "Chapter 5, SET TOP AND BOTTOM MARGINS (DECSTBM), note 1"))
  :notes "Origin mode is left reset, so the plain cursor report and the grid agree on home. The origin-mode cases moved to decstbm-homes-cursor-in-origin-mode, which carries the assumption that the cursor report honours origin mode; a terminal with an absolute cursor report is therefore not charged twice, and the behaviours that only need a region to be set (single-line rejection, IL and DL outside the region) do not wait on that report."
  :status :verified
  :tests ((test :slug :origin-mode-reset :kind :cursor
            :steps ((:send (:csi "12;40" #\H) (:csi "5;10" #\r))
                    (:expect-cursor 1 1)
                    (:expect-grid (:cursor 1 1))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text ".  Setting a scrolling region sends the cursor home")
                           (:csi "2;1" #\H) (:text "^ H belongs on this dot: the region was set from near the bottom")
                           (:csi "4;1" #\H) (:repeat 23 (:text "=")) (:text " scrolling region: rows 5 to 10 ")
                           (:repeat 23 (:text "="))
                           (:csi "11;1" #\H) (:repeat 23 (:text "=")) (:text " end of the scrolling region ")
                           (:repeat 26 (:text "="))
                           (:csi "13;1" #\H) (:text "Before the region was set, the cursor was near the bottom-right corner."))
                    (:send (:csi "22;70" #\H) (:csi "5;10" #\r))
                    (:expect-cursor 1 1)
                    (:send (:text "H") (:csi "" #\r) (:csi "16;1" #\H))
                    (:expect-grid (:cell 1 1 "H"))
                    (:snapshot)))))

(behaviour :id dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode :origin :dec-vt100
  :title "DECSTBM with origin mode set moves the cursor to the top margin"
  :description "With origin mode set, setting the top and bottom margins moves the cursor to the top margin, column 1, which the cursor report counts as line 1, column 1."
  :plain-title "Setting a scrolling region with origin mode on sends the cursor to the top of the region"
  :explain "Origin mode makes the screen act as if it started at the top of the scrolling region. Setting the region while it is on puts the cursor at the top-left of the region, and the terminal's cursor report then counts rows from the top of the region, so the cursor reads as row 1, column 1 even though it sits on a lower row of the screen."
  :you-should-see "Two bars of = mark a region, rows 5 to 10. The letter O covers the dot at the start of row 5, the first row of the region: it was written right after the region was set with origin mode on while the cursor was near the bottom-right corner. When setting a region leaves the cursor where it was, or homes it to the top of the screen, O appears elsewhere and the dot stays visible."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:csi "Pt;Pb" #\r :name "DECSTBM") (:csi "?6" #\h :name "DECOM"))
  :area :scroll :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply dec-vt100/reports/cpr-honours-origin-mode)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, DECSTBM (the cursor is placed in the home position)")
            (:doc :vt102-ug :where "Chapter 5, 5.5.2.4 Scrolling Region")
            (:doc :dec-std-070 :where "Chapter 5, SET TOP AND BOTTOM MARGINS (DECSTBM), note 1"))
  :notes "With origin mode on, the cursor report counts rows from the top margin, so the cases read home as 1;1. A terminal that reports absolute rows under origin mode would read 5;1 after homing correctly, and 1;1 after homing to the top of the screen instead, so the behaviour assumes the origin-mode cursor report, as cup-honours-origin-mode does. Split from decstbm-homes-cursor so that a defective cursor report blocks only these cases."
  :status :draft
  :tests ((test :slug :origin-mode-set :kind :cursor
            :steps ((:send (:csi "3;20" #\r) (:csi "?6" #\h) (:csi "9;9" #\H) (:csi "5;10" #\r))
                    (:expect-cursor 1 1)
                    (:expect-grid (:cursor 5 1))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Setting a scrolling region with origin mode on")
                           (:csi "4;1" #\H) (:repeat 23 (:text "=")) (:text " scrolling region: rows 5 to 10 ")
                           (:repeat 23 (:text "="))
                           (:csi "5;1" #\H) (:text ".  <- O belongs here: the region was set with origin mode on")
                           (:csi "11;1" #\H) (:repeat 23 (:text "=")) (:text " end of the scrolling region ")
                           (:repeat 26 (:text "="))
                           (:csi "13;1" #\H) (:text "Before the region was set, the cursor was near the bottom-right corner."))
                    (:send (:csi "?6" #\h) (:csi "22;70" #\H) (:csi "5;10" #\r))
                    (:expect-cursor 1 1)
                    (:send (:text "O") (:csi "?6" #\l) (:csi "" #\r) (:csi "16;1" #\H))
                    (:expect-grid (:cell 5 1 "O"))
                    (:snapshot)))))

(behaviour :id dec-vt100/scroll/decstbm-rejects-single-line-region :origin :dec-vt100
  :title "DECSTBM with the bottom margin not below the top margin is ignored"
  :description "A DECSTBM whose bottom margin is less than or equal to its top margin is not executed: the previous margins stay in force and the cursor does not move."
  :plain-title "A scrolling region must be at least two rows"
  :explain "The smallest scrolling region a DEC terminal accepts is two rows. A request for a one-row region, or one whose bottom is above its top, is ignored completely: the old region stays and the cursor stays where it was."
  :you-should-see "Two bars of = mark a region, rows 5 to 10. The letter A covers the dot on row 7, where the cursor was when a one-row region (row 8 only) was requested: the request did nothing. B covers the dot on row 10: it was written after moving the cursor down 20 rows from A, which stops at the old region's last row. When the bad request is obeyed, A lands in the top-left corner, and B lands below the bars."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:csi "Pt;Pb" #\r :name "DECSTBM"))
  :area :scroll :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply dec-vt100/scroll/decstbm-homes-cursor dec-vt100/cursor/cud-stops-at-bottom-margin)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, DECSTBM (the minimum region is two lines; the top margin must be less than the bottom margin)")
            (:doc :dec-std-070 :where "Chapter 5, SET TOP AND BOTTOM MARGINS (DECSTBM), note 2 (ignored, not executed)"))
  :notes "The VT100 User Guide gives the two-line minimum but not what happens otherwise; DEC STD 070 note 2 says the control is ignored, which these tests check (no homing, old margins kept). DEC STD 070 note 3 (bottom margin past the last line ignored) is not tested: xterm clamps it instead."
  :status :verified
  :tests ((test :slug :one-line :kind :cursor
            :steps ((:send (:csi "5;10" #\r) (:csi "7;7" #\H) (:csi "8;8" #\r))
                    (:expect-cursor 7 7)
                    (:send (:csi "99" #\B))
                    (:expect-cursor 10 7)))
          (test :slug :bottom-above-top :kind :cursor
            :steps ((:send (:csi "5;10" #\r) (:csi "7;7" #\H) (:csi "9;6" #\r))
                    (:expect-cursor 7 7)
                    (:send (:csi "99" #\B))
                    (:expect-cursor 10 7)))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "A scrolling region must be at least two rows")
                           (:csi "4;1" #\H) (:repeat 23 (:text "=")) (:text " scrolling region: rows 5 to 10 ")
                           (:repeat 23 (:text "="))
                           (:csi "7;20" #\H) (:text ".")
                           (:csi "7;24" #\H) (:text "<- A belongs here: a one-row region was requested")
                           (:csi "10;20" #\H) (:text ".")
                           (:csi "10;24" #\H) (:text "<- B belongs here: 20 rows down from A")
                           (:csi "11;1" #\H) (:repeat 23 (:text "=")) (:text " end of the scrolling region ")
                           (:repeat 26 (:text "="))
                           (:csi "13;1" #\H) (:text "The request must be ignored: the cursor stays, and rows 5 to 10 stay the")
                           (:csi "14;1" #\H) (:text "region, so moving down stops on row 10."))
                    (:send (:csi "5;10" #\r) (:csi "7;20" #\H) (:csi "8;8" #\r))
                    (:expect-cursor 7 20)
                    (:send (:text "A") (:csi "" #\D) (:csi "20" #\B))
                    (:expect-cursor 10 20)
                    (:send (:text "B") (:csi "" #\r) (:csi "17;1" #\H))
                    (:expect-grid (:cell 7 20 "A") (:cell 10 20 "B"))
                    (:snapshot)))))

(behaviour :id dec-vt100/scroll/decstbm-defaults-to-full-screen :origin :dec-vt100
  :title "DECSTBM parameters default to the first and last line"
  :description "An omitted top margin means line 1 and an omitted bottom margin means the last line, so CSI r with no parameters removes the margins and CSI Pt r keeps the region down to the last line."
  :plain-title "Leaving out the region's limits means the whole screen"
  :explain "When a program sets a scrolling region but leaves out its top or bottom row, the terminal uses the top or bottom of the screen. Sending it with no numbers at all is how programs switch the region off again before they exit."
  :you-should-see "The letters A and B cover the dots on the bottom row and C covers the dot on row 10. Each was written after moving the cursor down 99 rows: after a region was cleared with no limits (A), after a region with only a top row, 5 (B), and after a region with only a bottom row, 10 (C). When a missing limit is not taken as the edge of the screen, a letter stops on an earlier row and its dot stays visible."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:csi "Pt;Pb" #\r :name "DECSTBM"))
  :area :scroll :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply dec-vt100/cursor/cud-stops-at-bottom-margin)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, DECSTBM (default is the entire screen)")
            (:doc :dec-std-070 :where "Chapter 5, SET TOP AND BOTTOM MARGINS (DECSTBM), Format and Description (default Pt 1, default Pb the last line)"))
  :status :verified
  :tests ((test :slug :no-parameters :kind :cursor
            :steps ((:send (:csi "5;10" #\r) (:csi "" #\r) (:csi "7;1" #\H) (:csi "99" #\B))
                    (:expect-cursor (:rows) 1)))
          (test :slug :top-only :kind :cursor
            :steps ((:send (:csi "5" #\r) (:csi "7;1" #\H) (:csi "99" #\B))
                    (:expect-cursor (:rows) 1)
                    (:send (:csi "99" #\A))
                    (:expect-cursor 5 1)))
          (test :slug :bottom-only :kind :cursor
            :steps ((:send (:csi ";10" #\r) (:csi "3;1" #\H) (:csi "99" #\B))
                    (:expect-cursor 10 1)
                    (:send (:csi "99" #\A))
                    (:expect-cursor 1 1)))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Leaving out the region's limits means the whole screen")
                           (:csi "3;1" #\H) (:text "Each letter was written after moving the cursor down 99 rows:")
                           (:csi "4;1" #\H) (:text "  A after the region was cleared with no limits at all,")
                           (:csi "5;1" #\H) (:text "  B after a region with only a top row (5): it reaches the bottom row,")
                           (:csi "6;1" #\H) (:text "  C after a region with only a bottom row (10): it stops on row 10.")
                           (:csi "10;30" #\H) (:text ".") (:csi "10;33" #\H) (:text "<- C belongs here")
                           (:csi "24;10" #\H) (:text ".") (:csi "24;13" #\H) (:text "<- A here")
                           (:csi "24;30" #\H) (:text ".") (:csi "24;33" #\H) (:text "<- B here"))
                    (:send (:csi "5;10" #\r) (:csi "" #\r) (:csi "8;10" #\H) (:csi "99" #\B))
                    (:expect-cursor 24 10)
                    (:send (:text "A") (:csi "5" #\r) (:csi "8;30" #\H) (:csi "99" #\B))
                    (:expect-cursor 24 30)
                    (:send (:text "B") (:csi ";10" #\r) (:csi "8;30" #\H) (:csi "99" #\B))
                    (:expect-cursor 10 30)
                    (:send (:text "C") (:csi "" #\r) (:csi "15;1" #\H))
                    (:expect-grid (:cell 24 10 "A") (:cell 24 30 "B") (:cell 10 30 "C"))
                    (:snapshot)))))

(behaviour :id dec-vt100/scroll/ind-moves-down-one-line :origin :ecma-48
  :title "IND moves the cursor down one line in the same column"
  :description "With new-line mode reset and single-width lines, IND (ESC D) moves the cursor to the same column of the next line; away from the bottom margin nothing scrolls."
  :plain-title "Index: moving down one row"
  :explain "With the terminal's new-line setting off, index moves the cursor straight down one row, keeping its column. Later DEC terminals keep that column even with the setting on, but the VT100 is documented as an exception, so this check uses the setting off."
  :you-should-see "The letters A and B cover the dots on rows 6 and 10, column 20: A was written after one index from row 5, B after two from row 8. When index does not move the cursor, the letters land on rows 5 and 8; when it also returns to the first column, they land at the start of the row."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:esc "D" :name "IND"))
  :area :scroll :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, IND")
            (:doc :vt102-ug :where "Chapter 5, 5.5.2.6 Cursor Positioning, Index (IND)")
            (:doc :dec-std-070 :where "Chapter 5, INDEX (IND), Description, note 2 and Known Deviations (on VT100 and VT125, IND is affected by New Line Mode like LF)"))
  :notes "IND was in ECMA-48 up to the 4th edition and in ANSI X3.64; the 5th edition dropped it (Annex F), so its rules are homed here rather than in ecma-48 (M2a fixer deferral a). Origin stays the registry's ecma-48 until that deferral is decided."
  :status :verified
  :tests ((test :slug :one-step :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:esc "D"))
                    (:expect-cursor 6 10)))
          (test :slug :two-steps :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:esc "D") (:esc "D"))
                    (:expect-cursor 7 10)))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Index: moving down one row")
                           (:csi "3;1" #\H) (:text "A was written after one index from row 5, column 20, and B after two")
                           (:csi "4;1" #\H) (:text "from row 8, column 20. Each should cover the dot in its own column.")
                           (:csi "6;20" #\H) (:text ".") (:csi "6;24" #\H) (:text "<- A belongs here")
                           (:csi "10;20" #\H) (:text ".") (:csi "10;24" #\H) (:text "<- B belongs here"))
                    (:send (:csi "5;20" #\H) (:esc "D"))
                    (:expect-cursor 6 20)
                    (:send (:text "A") (:csi "8;20" #\H) (:esc "D") (:esc "D"))
                    (:expect-cursor 10 20)
                    (:send (:text "B") (:csi "14;1" #\H))
                    (:expect-grid (:cell 6 20 "A") (:cell 10 20 "B"))
                    (:snapshot)))))

(behaviour :id dec-vt100/scroll/ind-stays-on-bottom-margin :origin :dec-vt100
  :title "IND, NEL and LF at the bottom margin leave the cursor on the bottom margin"
  :description "When the cursor is on the bottom margin, IND and LF (new-line mode reset) keep it on that line and column, and NEL keeps it on that line in column 1, while the region scrolls up."
  :plain-title "Moving down at the bottom of the region keeps the cursor there"
  :explain "When the cursor is on the last row of the scrolling region and the program moves down a row, the text in the region scrolls up and the cursor stays on that last row. This is how a terminal keeps showing new output at the bottom of a window."
  :you-should-see "Two bars of = mark the region, rows 5 to 10. The digits 1, 2 and 3 form a staircase inside the region, ending with 3 on row 10, the region's last row: each digit was written after an index at the bottom row, so the earlier ones moved up with the scroll. Nothing is below the lower bar. When the cursor leaves the region, the digits land below the lower bar."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:esc "D" :name "IND") (:esc "E" :name "NEL") (:c0 :lf) (:csi "Pt;Pb" #\r :name "DECSTBM"))
  :area :scroll :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, IND and NEL (at the bottom margin a scroll up is performed)")
            (:doc :vt102-ug :where "Chapter 5, 5.5.2.6 Cursor Positioning, Index (IND) and Next Line (NEL)")
            (:doc :dec-std-070 :where "Chapter 5, LINE FEED (LF), Description and note 6 (LF is IND when new-line mode is reset)"))
  :notes "Cursor side of the bottom-margin rule (CPR); the content side is dec-vt100/scroll/ind-scrolls-only-the-region."
  :status :verified
  :tests ((test :slug :ind :kind :cursor
            :steps ((:send (:csi "5;10" #\r) (:csi "10;7" #\H) (:esc "D"))
                    (:expect-cursor 10 7)))
          (test :slug :nel :kind :cursor
            :steps ((:send (:csi "5;10" #\r) (:csi "10;7" #\H) (:esc "E"))
                    (:expect-cursor 10 1)))
          (test :slug :lf :kind :cursor
            :steps ((:send (:csi "5;10" #\r) (:csi "10;7" #\H) (:c0 :lf))
                    (:expect-cursor 10 7)))
          (test :slug :screen-bottom :kind :cursor
            :steps ((:send (:csi "999;7" #\H) (:esc "D"))
                    (:expect-cursor (:rows) 7)))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Moving down at the bottom of the region keeps the cursor there")
                           (:csi "2;1" #\H) (:text "Rows 5 to 10, between the bars, are the scrolling region.")
                           (:csi "4;1" #\H) (:repeat 23 (:text "=")) (:text " scrolling region: rows 5 to 10 ")
                           (:repeat 23 (:text "="))
                           (:csi "11;1" #\H) (:repeat 23 (:text "=")) (:text " end of the scrolling region ")
                           (:repeat 26 (:text "="))
                           (:csi "13;1" #\H) (:text "From row 10, the region's last row, the cursor moved down one row three")
                           (:csi "14;1" #\H) (:text "times (index, next line, line feed), writing 1, 2 and 3 in columns 20,")
                           (:csi "15;1" #\H) (:text "22 and 24. They should form a staircase ending on row 10, inside the bars."))
                    (:send (:csi "5;10" #\r) (:csi "10;20" #\H) (:esc "D"))
                    (:expect-cursor 10 20)
                    (:send (:text "1") (:esc "E") (:csi "21" #\C))
                    (:expect-cursor 10 22)
                    (:send (:text "2") (:c0 :lf))
                    (:expect-cursor 10 23)
                    (:send (:csi "" #\C) (:text "3") (:csi "" #\r) (:csi "18;1" #\H))
                    (:expect-grid (:cell 8 20 "1") (:cell 9 22 "2") (:cell 10 24 "3") (:cell 12 20 " "))
                    (:snapshot)))))

(behaviour :id dec-vt100/scroll/ind-scrolls-only-the-region :origin :dec-vt100
  :title "IND, NEL and LF at the bottom margin scroll only the scrolling region up"
  :description "At the bottom margin, IND, NEL and LF move the lines between the margins up by one, discard the top margin line and blank the bottom margin line; lines outside the margins do not move. Without margins the whole screen scrolls."
  :plain-title "Scrolling up moves only the rows of the scrolling region"
  :explain "When text scrolls inside a scrolling region, only the rows of the region move up; a header above it and a status line below it stay exactly where they are. Without a region the whole screen scrolls, which is what makes an ordinary command line move up as output arrives."
  :you-should-see "The line \"above the region\" stays on row 4 and \"below the region\" on row 11. Between them the region rows now read \"region row 7\" to \"region row 10\", followed by two empty rows, because the region scrolled up twice. When the whole screen scrolls instead, the outside lines move up too or disappear; when nothing scrolls, the rows still start with \"region row 5\"."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:esc "D" :name "IND") (:esc "E" :name "NEL") (:c0 :lf) (:csi "Pt;Pb" #\r :name "DECSTBM"))
  :area :scroll :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, DECSTBM (the margins define the scrolling region) and IND")
            (:doc :vt102-ug :where "Chapter 5, 5.5.2.4 Scrolling Region (lines outside the region do not move)")
            (:doc :dec-std-070 :where "Chapter 5, LINE FEED (LF), Description (the display scrolls upward at the bottom margin)"))
  :notes "Content side: needs grid readback or DECRQCRA. The cursor side is dec-vt100/scroll/ind-stays-on-bottom-margin."
  :status :verified-provisional
  :tests ((test :slug :ind :kind :screen
            :steps ((:send (:csi "4;1" #\H) (:text "above") (:csi "5;1" #\H) (:text "first") (:csi "6;1" #\H) (:text "second")
                           (:csi "10;1" #\H) (:text "last") (:csi "11;1" #\H) (:text "below")
                           (:csi "5;10" #\r) (:csi "10;1" #\H) (:esc "D"))
                    (:expect-grid (:row 4 "above") (:row 5 "second") (:row 9 "last") (:row 10 "") (:row 11 "below"))))
          (test :slug :nel :kind :screen
            :steps ((:send (:csi "4;1" #\H) (:text "above") (:csi "5;1" #\H) (:text "first") (:csi "6;1" #\H) (:text "second")
                           (:csi "10;1" #\H) (:text "last") (:csi "11;1" #\H) (:text "below")
                           (:csi "5;10" #\r) (:csi "10;1" #\H) (:esc "E"))
                    (:expect-grid (:row 4 "above") (:row 5 "second") (:row 9 "last") (:row 10 "") (:row 11 "below"))))
          (test :slug :lf :kind :screen
            :steps ((:send (:csi "4;1" #\H) (:text "above") (:csi "5;1" #\H) (:text "first") (:csi "6;1" #\H) (:text "second")
                           (:csi "10;1" #\H) (:text "last") (:csi "11;1" #\H) (:text "below")
                           (:csi "5;10" #\r) (:csi "10;1" #\H) (:c0 :lf))
                    (:expect-grid (:row 4 "above") (:row 5 "second") (:row 9 "last") (:row 10 "") (:row 11 "below"))))
          (test :slug :whole-screen :kind :screen
            :steps ((:send (:csi "1;1" #\H) (:text "top") (:csi "2;1" #\H) (:text "next")
                           (:csi "999;1" #\H) (:text "bottom") (:csi "999;1" #\H) (:esc "D"))
                    (:expect-grid (:row 1 "next") (:row (:rows -1) "bottom") (:row (:rows) ""))))
          (test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Scrolling up moves only the rows of the scrolling region")
                           (:csi "2;1" #\H) (:text "Rows 5 to 10 are the scrolling region; it was scrolled up twice.")
                           (:csi "3;1" #\H) (:repeat 79 (:text "="))
                           (:csi "4;1" #\H) (:text "above the region")
                           (:csi "5;1" #\H) (:text "region row 5") (:csi "6;1" #\H) (:text "region row 6")
                           (:csi "7;1" #\H) (:text "region row 7") (:csi "8;1" #\H) (:text "region row 8")
                           (:csi "9;1" #\H) (:text "region row 9") (:csi "10;1" #\H) (:text "region row 10")
                           (:csi "11;1" #\H) (:text "below the region")
                           (:csi "12;1" #\H) (:repeat 79 (:text "="))
                           (:csi "14;1" #\H) (:text "The region should now hold region rows 7 to 10 on rows 5 to 8, then two")
                           (:csi "15;1" #\H) (:text "empty rows. The lines above and below the region must not have moved."))
                    (:send (:csi "5;10" #\r) (:csi "10;1" #\H) (:esc "D") (:esc "D"))
                    (:expect-cursor 10 1)
                    (:send (:csi "" #\r) (:csi "18;1" #\H))
                    (:expect-grid (:row 4 "above the region") (:row 5 "region row 7") (:row 8 "region row 10")
                                  (:row 9 "") (:row 10 "") (:row 11 "below the region"))
                    (:snapshot)))))

(behaviour :id dec-vt100/scroll/ri-stays-on-top-margin :origin :dec-vt100
  :title "RI at the top margin leaves the cursor on the top margin"
  :description "When the cursor is on the top margin, RI (ESC M) keeps it on that line and column while the region scrolls down."
  :plain-title "Moving up at the top of the region keeps the cursor there"
  :explain "Reverse index moves the cursor up one row. When the cursor is already on the first row of the scrolling region, the region's text scrolls down instead and the cursor stays on that first row, which is how programs insert a line at the top of a window."
  :you-should-see "Two bars of = mark the region, rows 5 to 10. The digits 1, 2 and 3 form a staircase inside the region going up to 3 on row 5, the region's first row: each was written after a reverse index on that row, so the earlier ones moved down with the scroll. Nothing is above the upper bar. When the cursor leaves the region, the digits land above the upper bar."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:esc "M" :name "RI") (:csi "Pt;Pb" #\r :name "DECSTBM"))
  :area :scroll :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, RI (at the top margin a scroll down is performed)")
            (:doc :vt102-ug :where "Chapter 5, 5.5.2.6 Cursor Positioning, Reverse Index (RI)")
            (:doc :dec-std-070 :where "Chapter 5, REVERSE INDEX (RI)"))
  :notes "Cursor side (CPR); the content side is dec-vt100/scroll/ri-scrolls-only-the-region."
  :status :verified
  :tests ((test :slug :at-top-margin :kind :cursor
            :steps ((:send (:csi "5;10" #\r) (:csi "5;7" #\H) (:esc "M"))
                    (:expect-cursor 5 7)))
          (test :slug :screen-top :kind :cursor
            :steps ((:send (:csi "1;7" #\H) (:esc "M"))
                    (:expect-cursor 1 7)))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Moving up at the top of the region keeps the cursor there")
                           (:csi "2;1" #\H) (:text "Rows 5 to 10, between the bars, are the scrolling region.")
                           (:csi "4;1" #\H) (:repeat 23 (:text "=")) (:text " scrolling region: rows 5 to 10 ")
                           (:repeat 23 (:text "="))
                           (:csi "11;1" #\H) (:repeat 23 (:text "=")) (:text " end of the scrolling region ")
                           (:repeat 26 (:text "="))
                           (:csi "13;1" #\H) (:text "From row 5, the region's first row, the cursor moved up one row three")
                           (:csi "14;1" #\H) (:text "times (reverse index), writing 1, 2 and 3 in columns 20, 22 and 24.")
                           (:csi "15;1" #\H) (:text "They should form a staircase going up to row 5, inside the bars."))
                    (:send (:csi "5;10" #\r) (:csi "5;20" #\H) (:esc "M"))
                    (:expect-cursor 5 20)
                    (:send (:text "1") (:csi "" #\C) (:esc "M"))
                    (:expect-cursor 5 22)
                    (:send (:text "2") (:csi "" #\C) (:esc "M"))
                    (:expect-cursor 5 24)
                    (:send (:text "3") (:csi "" #\r) (:csi "18;1" #\H))
                    (:expect-grid (:cell 7 20 "1") (:cell 6 22 "2") (:cell 5 24 "3") (:cell 3 20 " "))
                    (:snapshot)))))

(behaviour :id dec-vt100/scroll/ri-scrolls-only-the-region :origin :dec-vt100
  :title "RI at the top margin scrolls only the scrolling region down"
  :description "At the top margin, RI moves the lines between the margins down by one, discards the bottom margin line and blanks the top margin line; lines outside the margins do not move."
  :plain-title "Scrolling down moves only the rows of the scrolling region"
  :explain "Reverse index at the top of a scrolling region pushes the region's rows down by one and opens an empty row at its top; rows outside the region stay where they are. Editors use it to scroll a window backwards while keeping their header and status line fixed."
  :you-should-see "The line \"above the region\" stays on row 4 and \"below the region\" on row 11. Between them rows 5 and 6 are empty and \"region row 5\" to \"region row 8\" now sit on rows 7 to 10, because the region scrolled down twice. When the whole screen scrolls instead, the outside lines move down too; when nothing scrolls, the region still starts with \"region row 5\" on row 5."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:esc "M" :name "RI") (:csi "Pt;Pb" #\r :name "DECSTBM"))
  :area :scroll :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, RI and DECSTBM")
            (:doc :vt102-ug :where "Chapter 5, 5.5.2.4 Scrolling Region (lines outside the region do not move)")
            (:doc :dec-std-070 :where "Chapter 5, REVERSE INDEX (RI)"))
  :notes "Content side: needs grid readback or DECRQCRA. The cursor side is dec-vt100/scroll/ri-stays-on-top-margin."
  :status :verified-provisional
  :tests ((test :slug :inside-region :kind :screen
            :steps ((:send (:csi "4;1" #\H) (:text "above") (:csi "5;1" #\H) (:text "first")
                           (:csi "9;1" #\H) (:text "ninth") (:csi "10;1" #\H) (:text "last") (:csi "11;1" #\H) (:text "below")
                           (:csi "5;10" #\r) (:csi "5;1" #\H) (:esc "M"))
                    (:expect-grid (:row 4 "above") (:row 5 "") (:row 6 "first") (:row 10 "ninth") (:row 11 "below"))))
          (test :slug :whole-screen :kind :screen
            :steps ((:send (:csi "1;1" #\H) (:text "top") (:csi "999;1" #\H) (:text "bottom")
                           (:csi "1;1" #\H) (:esc "M"))
                    (:expect-grid (:row 1 "") (:row 2 "top"))))
          (test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Scrolling down moves only the rows of the scrolling region")
                           (:csi "2;1" #\H) (:text "Rows 5 to 10 are the scrolling region; it was scrolled down twice.")
                           (:csi "3;1" #\H) (:repeat 79 (:text "="))
                           (:csi "4;1" #\H) (:text "above the region")
                           (:csi "5;1" #\H) (:text "region row 5") (:csi "6;1" #\H) (:text "region row 6")
                           (:csi "7;1" #\H) (:text "region row 7") (:csi "8;1" #\H) (:text "region row 8")
                           (:csi "9;1" #\H) (:text "region row 9") (:csi "10;1" #\H) (:text "region row 10")
                           (:csi "11;1" #\H) (:text "below the region")
                           (:csi "12;1" #\H) (:repeat 79 (:text "="))
                           (:csi "14;1" #\H) (:text "Rows 5 and 6 should now be empty, with region rows 5 to 8 on rows 7 to 10.")
                           (:csi "15;1" #\H) (:text "The lines above and below the region must not have moved."))
                    (:send (:csi "5;10" #\r) (:csi "5;1" #\H) (:esc "M") (:esc "M"))
                    (:expect-cursor 5 1)
                    (:send (:csi "" #\r) (:csi "18;1" #\H))
                    (:expect-grid (:row 4 "above the region") (:row 5 "") (:row 6 "") (:row 7 "region row 5")
                                  (:row 10 "region row 8") (:row 11 "below the region"))
                    (:snapshot)))))

(behaviour :id dec-vt100/scroll/index-outside-region-never-scrolls :origin :dec-vt100
  :title "LF below the region and RI above it move the cursor without scrolling"
  :description "With a scrolling region set, a cursor below the bottom margin moves down on LF or IND until the last line and then stays there without scrolling; a cursor above the top margin moves up on RI until line 1 and then stays there without scrolling."
  :plain-title "Outside the scrolling region nothing scrolls"
  :explain "Once a scrolling region is set, only the region scrolls. If the cursor has been placed on a row outside the region, for example on a status line at the bottom, line feeds and reverse index move it but never scroll anything: at the edge of the screen the cursor simply stays put."
  :you-should-see "The title stays on the top row and the line \"bottom row: must stay on row 24\" stays on the bottom row. The letter L covers the dot at the end of the bottom row (written after a line feed there) and R covers the dot at the end of the top row (written after a reverse index there). Two bars of = mark the region, rows 5 to 10, which must be unchanged. When the screen scrolls, the title or the bottom line moves and a letter lands one row away from its dot."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:c0 :lf) (:esc "D" :name "IND") (:esc "M" :name "RI") (:csi "Pt;Pb" #\r :name "DECSTBM"))
  :area :scroll :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :dec-std-070 :where "Chapter 5, LINE FEED (LF), note 2 (below the bottom margin: no scrolling, stops at the bottom line)")
            (:doc :vt102-ug :where "Chapter 5, 5.5.2.4 Scrolling Region (characters added outside the scrolling region do not cause the screen to scroll)")
            (:doc :dec-std-070 :where "Chapter 5, REVERSE INDEX (RI)"))
  :notes "The VT100 User Guide does not state the outside-the-region case; the VT102 User Guide and DEC STD 070 do. The CPR checks show the cursor stayed; whether anything moved needs grid readback or DECRQCRA."
  :status :verified
  :tests ((test :slug :lf-below-region :kind :cursor
            :steps ((:send (:csi "1;1" #\H) (:text "top") (:csi "999;1" #\H) (:text "last")
                           (:csi "5;10" #\r) (:csi "999;1" #\H) (:c0 :lf))
                    (:expect-cursor (:rows) 1)
                    (:expect-grid (:row 1 "top") (:row (:rows) "last"))))
          (test :slug :ind-below-region :kind :cursor
            :steps ((:send (:csi "5;10" #\r) (:csi "15;4" #\H) (:esc "D"))
                    (:expect-cursor 16 4)))
          (test :slug :ri-above-region :kind :cursor
            :steps ((:send (:csi "1;1" #\H) (:text "top") (:csi "2;1" #\H) (:text "next")
                           (:csi "5;10" #\r) (:csi "1;1" #\H) (:esc "M"))
                    (:expect-cursor 1 1)
                    (:expect-grid (:row 1 "top") (:row 2 "next"))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Outside the scrolling region nothing scrolls")
                           (:csi "1;70" #\H) (:text ".") (:csi "1;72" #\H) (:text "<- R")
                           (:csi "2;1" #\H) (:text "Rows 5 to 10, between the bars, are the scrolling region.")
                           (:csi "4;1" #\H) (:repeat 23 (:text "=")) (:text " scrolling region: rows 5 to 10 ")
                           (:repeat 23 (:text "="))
                           (:csi "7;1" #\H) (:text "inside the region")
                           (:csi "11;1" #\H) (:repeat 23 (:text "=")) (:text " end of the scrolling region ")
                           (:repeat 26 (:text "="))
                           (:csi "13;1" #\H) (:text "L was written after a line feed on the bottom row and R after a reverse")
                           (:csi "14;1" #\H) (:text "index on the top row. Both rows are outside the region, so neither may")
                           (:csi "15;1" #\H) (:text "scroll: each letter should cover its dot.")
                           (:csi "24;1" #\H) (:text "bottom row: must stay on row 24")
                           (:csi "24;70" #\H) (:text ".") (:csi "24;72" #\H) (:text "<- L"))
                    (:send (:csi "5;10" #\r) (:csi "24;70" #\H) (:c0 :lf))
                    (:expect-cursor 24 70)
                    (:send (:text "L") (:csi "1;70" #\H) (:esc "M"))
                    (:expect-cursor 1 70)
                    (:send (:text "R") (:csi "" #\r) (:csi "18;1" #\H))
                    (:expect-grid (:cell 1 1 "O") (:cell 1 70 "R") (:cell 24 1 "b") (:cell 24 70 "L") (:row 7 "inside the region"))
                    (:snapshot)))))
