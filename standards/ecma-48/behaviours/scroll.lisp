(behaviour :id ecma-48/scroll/su-moves-content-up :origin :ecma-48 :level 4
  :title "SU moves the screen content up by n lines"
  :description "CSI Pn S moves the data in the presentation component up by Pn lines: the top Pn lines leave the screen and Pn erased lines appear at the bottom; an omitted or empty Pn means 1."
  :plain-title "Scrolling the screen content up"
  :explain "A program can make everything on the screen move up by a given number of rows, as if the page were pushed up: the top rows disappear and empty rows appear at the bottom. Programs that show a scrolling log or chat in part of the screen use it to make room for new lines without moving the cursor."
  :you-should-see "Four lines, each saying which row it was written on (rows 10, 12, 14 and 24), were written and the screen content was then moved up 3 rows. Each line now sits 3 rows higher, next to a marker on its right that names the row it is on: row 7, 9, 11 and 21. Rows 22 to 24 are new and empty. When scrolling fails, the lines stay where they were written and do not line up with the markers; a scroll in the wrong direction or by the wrong amount leaves them next to blank space."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "No emulator of the DEC VT420, the first DEC terminal on the VT spine to offer this ECMA-48 function, is available, so xterm set up to identify as a VT420 stands in for it: a modern reimplementation, not DEC firmware. Neither terminal is the standard itself.")
  :sequences ((:csi "Pn" #\S :name "SU"))
  :area :scroll :observability (:grid :checksum) :encoding-axis :any :detection :none
  :assumes (ecma-48/cursor/cup)
  :sources ((:doc :ecma-48-5 :where "8.3.147 SU, p. 71")
            (:doc :dec-vt510-doc :where "SU—Pan Down")
            (:doc :ctlseqs :where "CSI Ps S"))
  :status :verified-provisional
  :notes "Tested without scrolling margins, where the whole screen is the presentation component; SU inside DECSTBM margins is the VT420's rule. ECMA-48 does not say what scrolled-off lines become; terminals with scrollback keep them there, which is not checked."
  :tests ((test :slug :by-count :kind :grid
            :setup ((:send (:csi "3;1" #\H) (:text "Alpha") (:csi "4;1" #\H) (:text "Bravo") (:csi "5;1" #\H) (:text "Charlie") (:csi "20;1" #\H) (:text "Zulu")))
            :steps ((:send (:csi "2" #\S))
                    (:expect-grid (:row 1 "Alpha") (:row 2 "Bravo") (:row 3 "Charlie") (:row 4 "") (:row 18 "Zulu") (:row 19 "") (:row 20 "") (:row (:rows) ""))))
          (test :slug :no-parameter :kind :grid
            :setup ((:send (:csi "3;1" #\H) (:text "Alpha") (:csi "4;1" #\H) (:text "Bravo") (:csi "5;1" #\H) (:text "Charlie") (:csi "20;1" #\H) (:text "Zulu")))
            :steps ((:send (:csi "" #\S))
                    (:expect-grid (:row 2 "Alpha") (:row 3 "Bravo") (:row 4 "Charlie") (:row 5 "") (:row 19 "Zulu") (:row 20 ""))))
          (test :slug :demo :kind :grid :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "10;1" #\H) (:text "This line was written on row 10")
                           (:csi "12;1" #\H) (:text "This line was written on row 12")
                           (:csi "14;1" #\H) (:text "This line was written on row 14")
                           (:csi "24;1" #\H) (:text "This line was written on row 24"))
                    (:send (:csi "3" #\S))
                    (:expect-grid (:row 7 "This line was written on row 10") (:row 9 "This line was written on row 12") (:row 11 "This line was written on row 14") (:row 21 "This line was written on row 24") (:row 10 "") (:row 22 "") (:row 24 ""))
                    (:send (:csi "1;1" #\H) (:text "Scrolling the screen content up")
                           (:csi "2;1" #\H) (:text "Lines were written on rows 10, 12, 14 and 24, then everything on the screen")
                           (:csi "3;1" #\H) (:text "was moved up 3 rows. Each line should sit next to the marker on its right")
                           (:csi "4;1" #\H) (:text "naming the row it is on now, 3 rows above the row it was written on.")
                           (:csi "7;40" #\H) (:text "<- row 7")
                           (:csi "9;40" #\H) (:text "<- row 9")
                           (:csi "11;40" #\H) (:text "<- row 11")
                           (:csi "21;40" #\H) (:text "<- row 21")
                           (:csi "22;40" #\H) (:text "<- row 22, new and empty")
                           (:csi "23;40" #\H) (:text "<- row 23, new and empty")
                           (:csi "24;40" #\H) (:text "<- row 24, new and empty")
                           (:csi "17;1" #\H))
                    (:snapshot)))))

(behaviour :id ecma-48/scroll/sd-moves-content-down :origin :ecma-48 :level 4
  :title "SD moves the screen content down by n lines"
  :description "CSI Pn T moves the data in the presentation component down by Pn lines: the bottom Pn lines leave the screen and Pn erased lines appear at the top; an omitted or empty Pn means 1."
  :plain-title "Scrolling the screen content down"
  :explain "A program can make everything on the screen move down by a given number of rows: the bottom rows disappear and empty rows appear at the top. Pagers and editors use it when you scroll back towards the start of a file, so that only the new top rows have to be drawn."
  :you-should-see "Four lines, each saying which row it was written on (rows 5, 7, 9 and 23), were written and the screen content was then moved down 3 rows. The first three lines now sit 3 rows lower, next to markers on their right naming rows 8, 10 and 12; the line written on row 23 was pushed off the bottom and is gone. When scrolling fails, the lines stay where they were written and do not line up with the markers; a scroll the wrong way or by the wrong amount leaves them next to blank space."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "No emulator of the DEC VT420, the first DEC terminal on the VT spine to offer this ECMA-48 function, is available, so xterm set up to identify as a VT420 stands in for it: a modern reimplementation, not DEC firmware. Neither terminal is the standard itself.")
  :sequences ((:csi "Pn" #\T :name "SD"))
  :area :scroll :observability (:grid :checksum) :encoding-axis :any :detection :none
  :assumes (ecma-48/cursor/cup)
  :sources ((:doc :ecma-48-5 :where "8.3.113 SD, p. 59")
            (:doc :dec-vt510-doc :where "SD—Pan Up")
            (:doc :ctlseqs :where "CSI Ps T"))
  :status :verified-provisional
  :notes "Tested without scrolling margins. xterm treats CSI T with five parameters as a mouse-tracking request, so only the one-parameter form is used. SD inside DECSTBM margins is the VT420's rule."
  :tests ((test :slug :by-count :kind :grid
            :setup ((:send (:csi "1;1" #\H) (:text "Alpha") (:csi "2;1" #\H) (:text "Bravo") (:csi "10;1" #\H) (:text "Charlie")))
            :steps ((:send (:csi "2" #\T))
                    (:expect-grid (:row 1 "") (:row 2 "") (:row 3 "Alpha") (:row 4 "Bravo") (:row 10 "") (:row 12 "Charlie"))))
          (test :slug :no-parameter :kind :grid
            :setup ((:send (:csi "1;1" #\H) (:text "Alpha") (:csi "2;1" #\H) (:text "Bravo") (:csi "10;1" #\H) (:text "Charlie")))
            :steps ((:send (:csi "" #\T))
                    (:expect-grid (:row 1 "") (:row 2 "Alpha") (:row 3 "Bravo") (:row 11 "Charlie"))))
          (test :slug :demo :kind :grid :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "5;1" #\H) (:text "This line was written on row 5")
                           (:csi "7;1" #\H) (:text "This line was written on row 7")
                           (:csi "9;1" #\H) (:text "This line was written on row 9")
                           (:csi "23;1" #\H) (:text "This line was written on row 23"))
                    (:send (:csi "3" #\T))
                    (:expect-grid (:row 8 "This line was written on row 5") (:row 10 "This line was written on row 7") (:row 12 "This line was written on row 9") (:row 5 "") (:row 7 "") (:row 23 "") (:row 24 ""))
                    (:send (:csi "1;1" #\H) (:text "Scrolling the screen content down")
                           (:csi "2;1" #\H) (:text "Lines were written on rows 5, 7, 9 and 23, then everything on the screen")
                           (:csi "3;1" #\H) (:text "was moved down 3 rows. Each line should sit next to the marker on its right;")
                           (:csi "4;1" #\H) (:text "the line written on row 23 was pushed off the bottom and should be gone.")
                           (:csi "8;40" #\H) (:text "<- row 8")
                           (:csi "10;40" #\H) (:text "<- row 10")
                           (:csi "12;40" #\H) (:text "<- row 12")
                           (:csi "17;1" #\H))
                    (:snapshot)))))

(behaviour :id ecma-48/scroll/su-sd-leave-cursor-in-place :origin :ecma-48 :level 4
  :title "SU and SD keep the cursor at its line and column while the data moves"
  :description "After CSI Pn S or CSI Pn T the active position is unchanged: the data moves, the cursor stays on the same line and column."
  :plain-title "Scrolling the content leaves the cursor where it was"
  :explain "When a program moves the screen content up or down, the cursor stays at the same row and column on the screen; only the text moves under it. Programs rely on this to keep writing at the place they expect after scrolling part of the display."
  :you-should-see "The cursor was put on row 12, column 40, the content was moved up 5 rows, and the terminal was asked where the cursor is: the line \"Terminal answered:\" matches \"Correct answer: row 12, column 40\". Then the content was moved up 3 and down 3 rows and an X was written at the cursor; the X sits between the brackets, which were drawn afterwards around row 12, column 40. When the scroll drags the cursor along, the answer names another row and the X lands above or below the brackets."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "No emulator of the DEC VT420, the first DEC terminal on the VT spine to offer this ECMA-48 function, is available, so xterm set up to identify as a VT420 stands in for it: a modern reimplementation, not DEC firmware. Neither terminal is the standard itself.")
  :sequences ((:csi "Pn" #\S :name "SU") (:csi "Pn" #\T :name "SD"))
  :area :scroll :observability (:cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply ecma-48/cursor/cup ecma-48/scroll/su-moves-content-up ecma-48/scroll/sd-moves-content-down)
  :sources ((:doc :ecma-48-5 :where "8.3.147 SU, p. 71")
            (:doc :ecma-48-5 :where "8.3.113 SD, p. 59")
            (:doc :ctlseqs :where "CSI Ps S"))
  :status :verified-provisional
  :notes "Assumes the two content behaviours so that a terminal that ignores SU and SD altogether (its cursor trivially stays) is reported as unobservable here, not as a pass; on a terminal without screen readback this behaviour is therefore unobservable and the picture is the evidence."
  :tests ((test :slug :scroll-up :kind :cursor
            :steps ((:send (:csi "10;20" #\H) (:csi "3" #\S))
                    (:expect-cursor 10 20)))
          (test :slug :scroll-down :kind :cursor
            :steps ((:send (:csi "10;20" #\H) (:csi "3" #\T))
                    (:expect-cursor 10 20)))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "12;40" #\H) (:csi "5" #\S))
                    (:expect-cursor 12 40)
                    (:send (:csi "12;40" #\H) (:csi "3" #\S) (:csi "3" #\T) (:text "X")
                           (:csi "12;39" #\H) (:text "[") (:csi "12;41" #\H) (:text "]")
                           (:csi "12;44" #\H) (:text "<- X should be between the brackets")
                           (:csi "1;1" #\H) (:text "Scrolling the content leaves the cursor where it was")
                           (:csi "3;1" #\H) (:text "The cursor was put on row 12, column 40 and the screen content was moved;")
                           (:csi "4;1" #\H) (:text "afterwards the terminal was asked where the cursor is, and an X was written.")
                           (:csi "15;1" #\H) (:text "Correct answer:      row 12, column 40"))
                    (:show-observation :at (16 1) :label "Terminal answered:   ")
                    (:send (:csi "20;1" #\H))
                    (:snapshot)))))

(behaviour :id ecma-48/scroll/nel-moves-to-start-of-next-line :origin :ecma-48 :level 1
  :title "NEL moves the cursor to the first column of the next line"
  :description "ESC E (NEL) moves the active position to the line home position of the following line, which is column 1 when no line home has been set."
  :plain-title "Going to the start of the next row in one step"
  :explain "A program can move the cursor to the start of the next row with a single code, doing the work of a carriage return and a line feed together. Some systems end their lines with it instead of the usual pair of characters."
  :you-should-see "A was written after one next-line step from row 5, column 40 and covers the dot at the start of row 6. B was written after two next-line steps from row 10, column 40 and covers the dot at the start of row 12. The line \"Terminal answered:\" matches the line above it, \"Correct answer: row 6, column 1\". When the step goes wrong, a dot stays visible and its letter lands elsewhere, often still in column 40 or one row too far."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows. The VT100 is the first widely used implementer of these ECMA-48 / ANSI X3.64 functions, not the standard itself.")
  :sequences ((:esc "E" :name "NEL"))
  :area :scroll :observability (:cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply ecma-48/cursor/cup)
  :sources ((:doc :ecma-48-5 :where "8.3.86 NEL, p. 51")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, NEL – Next Line"))
  :status :verified
  :notes "Not tested on the bottom line: ECMA-48 does not say what NEL does there, and the VT100's scrolling at the bottom margin is dec-vt100's rule."
  :tests ((test :slug :one-step :kind :cursor
            :steps ((:send (:csi "5;20" #\H) (:esc "E"))
                    (:expect-cursor 6 1)))
          (test :slug :two-steps :kind :cursor
            :steps ((:send (:csi "10;40" #\H) (:esc "E") (:esc "E"))
                    (:expect-cursor 12 1)))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Going to the start of the next row in one step")
                           (:csi "3;1" #\H) (:text "Two letters were written after next-line steps that start in column 40.")
                           (:csi "5;40" #\H) (:text "<- A starts here, one step")
                           (:csi "6;1" #\H) (:text ".") (:csi "6;3" #\H) (:text "<- A should cover this dot")
                           (:csi "10;40" #\H) (:text "<- B starts here, two steps")
                           (:csi "12;1" #\H) (:text ".") (:csi "12;3" #\H) (:text "<- B should cover this dot")
                           (:csi "15;1" #\H) (:text "Right after the first step the terminal was asked where the cursor is.")
                           (:csi "16;1" #\H) (:text "Correct answer:      row 6, column 1"))
                    (:send (:csi "5;40" #\H) (:esc "E"))
                    (:expect-cursor 6 1)
                    (:show-observation :at (17 1) :label "Terminal answered:   ")
                    (:send (:csi "5;40" #\H) (:esc "E") (:text "A")
                           (:csi "10;40" #\H) (:esc "E") (:esc "E") (:text "B")
                           (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id ecma-48/scroll/ri-moves-cursor-up-one-line :origin :ecma-48 :level 1
  :title "RI moves the cursor to the same column of the preceding line"
  :description "ESC M (RI, reverse line feed) moves the active position to the corresponding character position of the preceding line."
  :plain-title "Stepping the cursor up one row"
  :explain "A program can step the cursor up one row in the same column with a single code, the reverse of a line feed. Pagers and editors use it, together with its scrolling at the top of the screen, to show the line above when you scroll backwards."
  :you-should-see "A was written after one step up from row 10, column 40 and covers the dot on row 9. B was written after three steps up from row 20, column 10 and covers the dot on row 17. The line \"Terminal answered:\" matches the line above it, \"Correct answer: row 9, column 40\". When the step goes wrong, a dot stays visible and its letter lands in another row or column."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows. The VT100 is the first widely used implementer of these ECMA-48 / ANSI X3.64 functions, not the standard itself.")
  :sequences ((:esc "M" :name "RI"))
  :area :scroll :observability (:cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply ecma-48/cursor/cup)
  :sources ((:doc :ecma-48-5 :where "8.3.104 RI, p. 55")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, RI – Reverse Index"))
  :status :verified
  :notes "Not tested on the top line: ECMA-48 does not say what RI does there, and scrolling down at the top margin is dec-vt100's rule."
  :tests ((test :slug :one-step :kind :cursor
            :steps ((:send (:csi "10;20" #\H) (:esc "M"))
                    (:expect-cursor 9 20)))
          (test :slug :three-steps :kind :cursor
            :steps ((:send (:csi "20;10" #\H) (:esc "M") (:esc "M") (:esc "M"))
                    (:expect-cursor 17 10)))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Stepping the cursor up one row")
                           (:csi "3;1" #\H) (:text "Two letters were written after stepping the cursor up from a start point.")
                           (:csi "9;40" #\H) (:text ".") (:csi "9;42" #\H) (:text "<- A should cover this dot")
                           (:csi "10;40" #\H) (:text "^ A starts here, one step up")
                           (:csi "17;10" #\H) (:text ".") (:csi "17;12" #\H) (:text "<- B should cover this dot")
                           (:csi "20;10" #\H) (:text "^ B starts here, three steps up")
                           (:csi "5;1" #\H) (:text "Right after the first step the terminal was asked where the cursor is.")
                           (:csi "6;1" #\H) (:text "Correct answer:      row 9, column 40"))
                    (:send (:csi "10;40" #\H) (:esc "M"))
                    (:expect-cursor 9 40)
                    (:show-observation :at (7 1) :label "Terminal answered:   ")
                    (:send (:csi "10;40" #\H) (:esc "M") (:text "A")
                           (:csi "20;10" #\H) (:esc "M") (:esc "M") (:esc "M") (:text "B")
                           (:csi "22;1" #\H))
                    (:snapshot)))))
