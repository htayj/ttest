(behaviour :id ecma-48/erase/ed-zero-erases-to-end-of-screen :origin :ecma-48 :level 1
  :title "ED 0 erases from the cursor to the end of the screen"
  :description "CSI 0 J, and CSI J (parameter default 0), puts the active position and every position after it on the page into the erased state; positions before it are kept."
  :plain-title "Erasing from the cursor to the end of the screen"
  :explain "A program can wipe everything from the cursor position to the bottom of the screen in one step, including the character under the cursor, while everything before it stays. Full-screen programs use it to clear the rest of the screen before redrawing it."
  :you-should-see "Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the screen was erased from there to the end. Rows 5 and 6 are still full of E, row 7 keeps exactly 29 E (columns 1 to 29), and rows 8 and 9 are empty, as is everything below. When the erase fails, E is left after column 29 on row 7 or on rows 8 and 9; when it erases too much, rows 5 and 6 or the start of row 7 are missing letters."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows. The VT100 is the first widely used implementer of these ECMA-48 / ANSI X3.64 functions, not the standard itself.")
  :sequences ((:csi "Ps" #\J :name "ED"))
  :area :erase :observability (:grid :checksum :cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply ecma-48/cursor/cup)
  :sources ((:doc :ecma-48-5 :where "8.3.39 ED, p. 41")
            (:doc :ecma-48-5 :where "6.1.3 Data component, p. 15")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, ED – Erase In Display"))
  :status :verified-provisional
  :notes "Erased positions must read as blank; ECMA-48 6.1.3 lets a device treat an erased position and a SPACE alike, so either passes. Whether the cursor moves is not checked: ED and EL leaving the cursor in place is dec-vt100's rule. The demo's cursor check only confirms where the erase starts, so a terminal without screen readback still yields a scored picture."
  :tests ((test :slug :no-parameter :kind :grid
            :setup ((:send (:csi "3;1" #\H) (:text "ABCDEFGHIJ") (:csi "4;1" #\H) (:text "ABCDEFGHIJ")
                           (:csi "5;1" #\H) (:text "ABCDEFGHIJ") (:csi "2;70" #\H) (:text "Z")
                           (:csi "20;70" #\H) (:text "Z")))
            :steps ((:send (:csi "4;5" #\H) (:csi "" #\J))
                    (:expect-grid (:row 3 "ABCDEFGHIJ") (:cell 2 70 "Z") (:row 4 "ABCD") (:cell 4 10 " ") (:cell 5 1 " ") (:cell 5 10 " ") (:cell 20 70 " "))))
          (test :slug :zero-parameter :kind :grid
            :setup ((:send (:csi "3;1" #\H) (:text "ABCDEFGHIJ") (:csi "4;1" #\H) (:text "ABCDEFGHIJ")
                           (:csi "5;1" #\H) (:text "ABCDEFGHIJ") (:csi "2;70" #\H) (:text "Z")
                           (:csi "20;70" #\H) (:text "Z")))
            :steps ((:send (:csi "4;5" #\H) (:csi "0" #\J))
                    (:expect-grid (:row 3 "ABCDEFGHIJ") (:cell 2 70 "Z") (:row 4 "ABCD") (:cell 4 10 " ") (:cell 5 1 " ") (:cell 5 10 " ") (:cell 20 70 " "))))
          (test :slug :demo :kind :grid
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Erasing from the cursor to the end of the screen")
                           (:csi "2;1" #\H) (:text "Rows 5 to 9 were filled with E, then everything from row 7, column 30 to the")
                           (:csi "3;1" #\H) (:text "end of the screen was erased. (The cursor was first checked to be there.)"))
                    (:send (:csi "5;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:csi "6;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:csi "7;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:csi "8;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:csi "9;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE"))
                    (:send (:csi "7;30" #\H))
                    (:expect-cursor 7 30)
                    (:send (:csi "" #\J))
                    (:expect-grid (:row 6 "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:row 7 "EEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:cell 7 60 " ") (:cell 8 1 " ") (:cell 8 60 " ") (:cell 9 60 " "))
                    (:send (:csi "11;1" #\H) (:text "Rows 5 and 6 should still be full of E, and row 7 should keep exactly 29 E.")
                           (:csi "12;1" #\H) (:text "No E may remain after column 29 on row 7, or anywhere on rows 8 and 9.")
                           (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id ecma-48/erase/ed-one-erases-from-start-of-screen :origin :ecma-48 :level 1
  :title "ED 1 erases from the start of the screen up to and including the cursor"
  :description "CSI 1 J puts every position from the first position of the page up to and including the active position into the erased state; positions after it are kept."
  :plain-title "Erasing from the top of the screen to the cursor"
  :explain "A program can wipe everything from the top-left corner of the screen up to the cursor, including the character under the cursor, while everything after it stays. It is the mirror image of erasing to the end of the screen."
  :you-should-see "Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the screen was erased from the top down to that position; the explanations were written afterwards. Rows 5 and 6 are empty, row 7 starts with 30 blanks followed by 30 E, and rows 8 and 9 are still full of E. When the erase fails, E is left on rows 5 and 6 or in the first 30 columns of row 7; when it erases too much, letters are missing from column 31 on row 7 or from rows 8 and 9."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows. The VT100 is the first widely used implementer of these ECMA-48 / ANSI X3.64 functions, not the standard itself.")
  :sequences ((:csi "1" #\J :name "ED"))
  :area :erase :observability (:grid :checksum :cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply ecma-48/cursor/cup)
  :sources ((:doc :ecma-48-5 :where "8.3.39 ED, p. 41")
            (:doc :ecma-48-5 :where "6.1.3 Data component, p. 15")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, ED – Erase In Display"))
  :status :verified-provisional
  :notes "Erased positions must read as blank; ECMA-48 6.1.3 lets a device treat an erased position and a SPACE alike, so either passes. Whether the cursor moves is not checked: ED and EL leaving the cursor in place is dec-vt100's rule. The demo's cursor check only confirms where the erase starts, so a terminal without screen readback still yields a scored picture."
  :tests ((test :slug :erases-before :kind :grid
            :setup ((:send (:csi "3;1" #\H) (:text "ABCDEFGHIJ") (:csi "4;1" #\H) (:text "ABCDEFGHIJ")
                           (:csi "5;1" #\H) (:text "ABCDEFGHIJ") (:csi "2;70" #\H) (:text "Z")
                           (:csi "20;70" #\H) (:text "Z")))
            :steps ((:send (:csi "4;5" #\H) (:csi "1" #\J))
                    (:expect-grid (:cell 2 70 " ") (:cell 3 1 " ") (:cell 3 10 " ") (:cell 4 1 " ") (:cell 4 5 " ") (:cell 4 6 "F") (:cell 4 10 "J") (:row 5 "ABCDEFGHIJ") (:cell 20 70 "Z"))))
          (test :slug :demo :kind :grid
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "5;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:csi "6;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:csi "7;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:csi "8;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:csi "9;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE"))
                    (:send (:csi "7;30" #\H))
                    (:expect-cursor 7 30)
                    (:send (:csi "1" #\J))
                    (:expect-grid (:cell 5 1 " ") (:cell 5 60 " ") (:cell 6 60 " ") (:cell 7 1 " ") (:cell 7 30 " ") (:cell 7 31 "E") (:cell 7 60 "E") (:row 8 "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:row 9 "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE"))
                    (:send (:csi "1;1" #\H) (:text "Erasing from the top of the screen to the cursor")
                           (:csi "2;1" #\H) (:text "Rows 5 to 9 were filled with E, then everything from the top of the screen to")
                           (:csi "3;1" #\H) (:text "row 7, column 30 was erased. This text was written afterwards.")
                           (:csi "11;1" #\H) (:text "Rows 5 and 6 should be empty, row 7 should start with 30 blanks and then E,")
                           (:csi "12;1" #\H) (:text "and rows 8 and 9 should still be full of E.")
                           (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id ecma-48/erase/ed-two-erases-whole-screen :origin :ecma-48 :level 1
  :title "ED 2 erases the whole screen"
  :description "CSI 2 J puts every character position of the page into the erased state, wherever the active position is."
  :plain-title "Clearing the whole screen"
  :explain "A program can wipe the entire screen in one step. This is what the clear command and full-screen programs do when they start, so that they draw on an empty screen."
  :you-should-see "Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the whole screen was erased; the explanations were written afterwards. No E remains anywhere. When the erase fails or stops short, rows of E (or parts of them) are still visible."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows. The VT100 is the first widely used implementer of these ECMA-48 / ANSI X3.64 functions, not the standard itself.")
  :sequences ((:csi "2" #\J :name "ED"))
  :area :erase :observability (:grid :checksum :cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply ecma-48/cursor/cup)
  :sources ((:doc :ecma-48-5 :where "8.3.39 ED, p. 41")
            (:doc :ecma-48-5 :where "6.1.3 Data component, p. 15")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, ED – Erase In Display"))
  :status :verified-provisional
  :notes "Erased positions must read as blank; ECMA-48 6.1.3 lets a device treat an erased position and a SPACE alike, so either passes. Whether the cursor moves is not checked: ED and EL leaving the cursor in place is dec-vt100's rule. The demo's cursor check only confirms where the erase starts, so a terminal without screen readback still yields a scored picture."
  :tests ((test :slug :erases-all :kind :grid
            :setup ((:send (:csi "3;1" #\H) (:text "ABCDEFGHIJ") (:csi "4;1" #\H) (:text "ABCDEFGHIJ")
                           (:csi "5;1" #\H) (:text "ABCDEFGHIJ") (:csi "2;70" #\H) (:text "Z")
                           (:csi "20;70" #\H) (:text "Z")))
            :steps ((:send (:csi "4;5" #\H) (:csi "2" #\J))
                    (:expect-grid (:cell 2 70 " ") (:cell 3 1 " ") (:cell 3 10 " ") (:cell 4 1 " ") (:cell 4 5 " ") (:cell 4 10 " ") (:cell 5 10 " ") (:cell 20 70 " "))))
          (test :slug :demo :kind :grid
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "5;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:csi "6;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:csi "7;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:csi "8;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:csi "9;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE"))
                    (:send (:csi "7;30" #\H))
                    (:expect-cursor 7 30)
                    (:send (:csi "2" #\J))
                    (:expect-grid (:cell 5 1 " ") (:cell 5 60 " ") (:cell 7 1 " ") (:cell 7 30 " ") (:cell 7 60 " ") (:cell 9 1 " ") (:cell 9 60 " "))
                    (:send (:csi "1;1" #\H) (:text "Clearing the whole screen")
                           (:csi "2;1" #\H) (:text "Rows 5 to 9 were filled with E, then the whole screen was erased with the")
                           (:csi "3;1" #\H) (:text "cursor on row 7, column 30. This text was written afterwards.")
                           (:csi "11;1" #\H) (:text "No E should remain anywhere on the screen.")
                           (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id ecma-48/erase/el-zero-erases-to-end-of-line :origin :ecma-48 :level 1
  :title "EL 0 erases from the cursor to the end of the line"
  :description "CSI 0 K, and CSI K (parameter default 0), puts the active position and the rest of the active line into the erased state; earlier positions and other lines are kept."
  :plain-title "Erasing from the cursor to the end of the row"
  :explain "A program can wipe the rest of the row from the cursor onwards, including the character under the cursor, without touching other rows. Shells and editors use it constantly to clear what is left of a line after rewriting its start."
  :you-should-see "Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that row was erased from there to its end. Row 7 keeps exactly 29 E (columns 1 to 29); rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still runs to column 60; when it erases too much, other rows or the start of row 7 lose letters."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows. The VT100 is the first widely used implementer of these ECMA-48 / ANSI X3.64 functions, not the standard itself.")
  :sequences ((:csi "Ps" #\K :name "EL"))
  :area :erase :observability (:grid :checksum :cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply ecma-48/cursor/cup)
  :sources ((:doc :ecma-48-5 :where "8.3.41 EL, p. 42")
            (:doc :ecma-48-5 :where "6.1.3 Data component, p. 15")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, EL – Erase In Line"))
  :status :verified-provisional
  :notes "Erased positions must read as blank; ECMA-48 6.1.3 lets a device treat an erased position and a SPACE alike, so either passes. Whether the cursor moves is not checked: ED and EL leaving the cursor in place is dec-vt100's rule. The demo's cursor check only confirms where the erase starts, so a terminal without screen readback still yields a scored picture."
  :tests ((test :slug :no-parameter :kind :grid
            :setup ((:send (:csi "3;1" #\H) (:text "ABCDEFGHIJ") (:csi "4;1" #\H) (:text "ABCDEFGHIJ")
                           (:csi "5;1" #\H) (:text "ABCDEFGHIJ") (:csi "2;70" #\H) (:text "Z")
                           (:csi "20;70" #\H) (:text "Z")))
            :steps ((:send (:csi "4;5" #\H) (:csi "" #\K))
                    (:expect-grid (:row 3 "ABCDEFGHIJ") (:row 4 "ABCD") (:cell 4 10 " ") (:row 5 "ABCDEFGHIJ"))))
          (test :slug :zero-parameter :kind :grid
            :setup ((:send (:csi "3;1" #\H) (:text "ABCDEFGHIJ") (:csi "4;1" #\H) (:text "ABCDEFGHIJ")
                           (:csi "5;1" #\H) (:text "ABCDEFGHIJ") (:csi "2;70" #\H) (:text "Z")
                           (:csi "20;70" #\H) (:text "Z")))
            :steps ((:send (:csi "4;5" #\H) (:csi "0" #\K))
                    (:expect-grid (:row 3 "ABCDEFGHIJ") (:row 4 "ABCD") (:cell 4 10 " ") (:row 5 "ABCDEFGHIJ"))))
          (test :slug :demo :kind :grid
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Erasing from the cursor to the end of the row")
                           (:csi "2;1" #\H) (:text "Rows 5 to 9 were filled with E, then row 7 was erased from column 30 to its")
                           (:csi "3;1" #\H) (:text "end. (The cursor was first checked to be there.)"))
                    (:send (:csi "5;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:csi "6;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:csi "7;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:csi "8;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:csi "9;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE"))
                    (:send (:csi "7;30" #\H))
                    (:expect-cursor 7 30)
                    (:send (:csi "" #\K))
                    (:expect-grid (:row 6 "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:row 7 "EEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:cell 7 60 " ") (:row 8 "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE"))
                    (:send (:csi "11;1" #\H) (:text "Row 7 should keep exactly 29 E; every other row of E should be complete.")
                           (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id ecma-48/erase/el-one-erases-from-start-of-line :origin :ecma-48 :level 1
  :title "EL 1 erases from the start of the line up to and including the cursor"
  :description "CSI 1 K puts the positions from the start of the active line up to and including the active position into the erased state; later positions and other lines are kept."
  :plain-title "Erasing from the start of the row to the cursor"
  :explain "A program can wipe the start of the row up to the cursor, including the character under the cursor, while the rest of the row and the other rows stay. It is the mirror image of erasing to the end of the row."
  :you-should-see "Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that row was erased from its start to the cursor. Row 7 shows 30 blanks followed by 30 E; rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still starts with E; when it erases too much, letters are missing after column 30 or from other rows."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows. The VT100 is the first widely used implementer of these ECMA-48 / ANSI X3.64 functions, not the standard itself.")
  :sequences ((:csi "1" #\K :name "EL"))
  :area :erase :observability (:grid :checksum :cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply ecma-48/cursor/cup)
  :sources ((:doc :ecma-48-5 :where "8.3.41 EL, p. 42")
            (:doc :ecma-48-5 :where "6.1.3 Data component, p. 15")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, EL – Erase In Line"))
  :status :verified-provisional
  :notes "Erased positions must read as blank; ECMA-48 6.1.3 lets a device treat an erased position and a SPACE alike, so either passes. Whether the cursor moves is not checked: ED and EL leaving the cursor in place is dec-vt100's rule. The demo's cursor check only confirms where the erase starts, so a terminal without screen readback still yields a scored picture."
  :tests ((test :slug :erases-before :kind :grid
            :setup ((:send (:csi "3;1" #\H) (:text "ABCDEFGHIJ") (:csi "4;1" #\H) (:text "ABCDEFGHIJ")
                           (:csi "5;1" #\H) (:text "ABCDEFGHIJ") (:csi "2;70" #\H) (:text "Z")
                           (:csi "20;70" #\H) (:text "Z")))
            :steps ((:send (:csi "4;5" #\H) (:csi "1" #\K))
                    (:expect-grid (:row 3 "ABCDEFGHIJ") (:cell 4 1 " ") (:cell 4 5 " ") (:cell 4 6 "F") (:cell 4 10 "J") (:row 5 "ABCDEFGHIJ"))))
          (test :slug :demo :kind :grid
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Erasing from the start of the row to the cursor")
                           (:csi "2;1" #\H) (:text "Rows 5 to 9 were filled with E, then row 7 was erased from its start up to")
                           (:csi "3;1" #\H) (:text "column 30. (The cursor was first checked to be there.)"))
                    (:send (:csi "5;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:csi "6;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:csi "7;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:csi "8;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:csi "9;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE"))
                    (:send (:csi "7;30" #\H))
                    (:expect-cursor 7 30)
                    (:send (:csi "1" #\K))
                    (:expect-grid (:row 6 "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:cell 7 1 " ") (:cell 7 30 " ") (:cell 7 31 "E") (:cell 7 60 "E") (:row 8 "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE"))
                    (:send (:csi "11;1" #\H) (:text "Row 7 should show 30 blanks, then E; every other row of E should be complete.")
                           (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id ecma-48/erase/el-two-erases-whole-line :origin :ecma-48 :level 1
  :title "EL 2 erases the whole line the cursor is on"
  :description "CSI 2 K puts every position of the active line into the erased state, wherever the active position is on it; other lines are kept."
  :plain-title "Erasing the whole row"
  :explain "A program can wipe the entire row the cursor is on without touching any other row. Programs that update a status line or a progress bar in place use it to clear the old text first."
  :you-should-see "Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that whole row was erased. Row 7 is empty; rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still shows E (all of it, or one side of column 30); when it erases too much, other rows lose letters."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows. The VT100 is the first widely used implementer of these ECMA-48 / ANSI X3.64 functions, not the standard itself.")
  :sequences ((:csi "2" #\K :name "EL"))
  :area :erase :observability (:grid :checksum :cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply ecma-48/cursor/cup)
  :sources ((:doc :ecma-48-5 :where "8.3.41 EL, p. 42")
            (:doc :ecma-48-5 :where "6.1.3 Data component, p. 15")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, EL – Erase In Line"))
  :status :verified-provisional
  :notes "Erased positions must read as blank; ECMA-48 6.1.3 lets a device treat an erased position and a SPACE alike, so either passes. Whether the cursor moves is not checked: ED and EL leaving the cursor in place is dec-vt100's rule. The demo's cursor check only confirms where the erase starts, so a terminal without screen readback still yields a scored picture."
  :tests ((test :slug :erases-line :kind :grid
            :setup ((:send (:csi "3;1" #\H) (:text "ABCDEFGHIJ") (:csi "4;1" #\H) (:text "ABCDEFGHIJ")
                           (:csi "5;1" #\H) (:text "ABCDEFGHIJ") (:csi "2;70" #\H) (:text "Z")
                           (:csi "20;70" #\H) (:text "Z")))
            :steps ((:send (:csi "4;5" #\H) (:csi "2" #\K))
                    (:expect-grid (:row 3 "ABCDEFGHIJ") (:row 4 "") (:cell 4 5 " ") (:cell 4 10 " ") (:row 5 "ABCDEFGHIJ"))))
          (test :slug :demo :kind :grid
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Erasing the whole row")
                           (:csi "2;1" #\H) (:text "Rows 5 to 9 were filled with E, then row 7 was erased while the cursor was on")
                           (:csi "3;1" #\H) (:text "its column 30. (The cursor was first checked to be there.)"))
                    (:send (:csi "5;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:csi "6;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:csi "7;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:csi "8;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:csi "9;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE"))
                    (:send (:csi "7;30" #\H))
                    (:expect-cursor 7 30)
                    (:send (:csi "2" #\K))
                    (:expect-grid (:row 6 "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:row 7 "") (:cell 7 30 " ") (:cell 7 60 " ") (:row 8 "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE"))
                    (:send (:csi "11;1" #\H) (:text "Row 7 should be empty; every other row of E should be complete.")
                           (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id ecma-48/erase/ech-erases-characters-at-cursor :origin :ecma-48 :level 2
  :title "ECH erases n characters starting at the cursor"
  :description "CSI Pn X puts the active position and the Pn-1 positions after it into the erased state, without shifting the rest of the line; an omitted or empty Pn means 1."
  :plain-title "Blanking out a few characters"
  :explain "A program can blank out a given number of characters from the cursor onwards, without moving the rest of the row. Editors and screen libraries use it to clear a short field quickly instead of printing spaces over it."
  :you-should-see "Rows 5 to 9 were filled with the letter E, and on row 7 ten characters were erased starting at column 20. Row 7 shows 19 E, a gap of 10 blanks, then the remaining 31 E, which have not moved; the other rows are complete. When erasing fails, row 7 has no gap; when the gap has the wrong width, the E after it start in the wrong place or the letters after the gap have moved left."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "No emulator of the DEC VT220, the first DEC terminal to offer this ECMA-48 function, is available, so xterm set up to identify as a VT420 stands in for it: a modern reimplementation, not DEC firmware. Neither terminal is the standard itself.")
  :sequences ((:csi "Pn" #\X :name "ECH"))
  :area :erase :observability (:grid :checksum :cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply ecma-48/cursor/cup)
  :sources ((:doc :ecma-48-5 :where "8.3.38 ECH, p. 41")
            (:doc :ecma-48-5 :where "6.1.3 Data component, p. 15")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.12 Erasing, Erase Character (ECH)")
            (:doc :dec-vt510-doc :where "ECH—Erase Character"))
  :status :verified-provisional
  :notes "Erased positions must read as blank; ECMA-48 6.1.3 lets a device treat an erased position and a SPACE alike, so either passes. That ECH leaves the cursor in place is DEC's rule (dec-vt220). The demo's cursor check only confirms where the erase starts."
  :tests ((test :slug :by-count :kind :grid
            :setup ((:send (:csi "3;1" #\H) (:text "ABCDEFGHIJ") (:csi "4;1" #\H) (:text "ABCDEFGHIJ")
                           (:csi "5;1" #\H) (:text "ABCDEFGHIJ") (:csi "2;70" #\H) (:text "Z")
                           (:csi "20;70" #\H) (:text "Z")))
            :steps ((:send (:csi "4;3" #\H) (:csi "4" #\X))
                    (:expect-grid (:row 3 "ABCDEFGHIJ") (:row 4 "AB    GHIJ") (:row 5 "ABCDEFGHIJ"))))
          (test :slug :no-parameter :kind :grid
            :setup ((:send (:csi "3;1" #\H) (:text "ABCDEFGHIJ") (:csi "4;1" #\H) (:text "ABCDEFGHIJ")
                           (:csi "5;1" #\H) (:text "ABCDEFGHIJ") (:csi "2;70" #\H) (:text "Z")
                           (:csi "20;70" #\H) (:text "Z")))
            :steps ((:send (:csi "4;3" #\H) (:csi "" #\X))
                    (:expect-grid (:row 4 "AB DEFGHIJ"))))
          (test :slug :demo :kind :grid
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Blanking out a few characters")
                           (:csi "2;1" #\H) (:text "Rows 5 to 9 were filled with E, then ten characters were erased on row 7,")
                           (:csi "3;1" #\H) (:text "starting at column 20. (The cursor was first checked to be there.)"))
                    (:send (:csi "5;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:csi "6;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:csi "7;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:csi "8;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:csi "9;1" #\H) (:text "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE"))
                    (:send (:csi "7;20" #\H))
                    (:expect-cursor 7 20)
                    (:send (:csi "10" #\X))
                    (:expect-grid (:row 6 "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:row 7 "EEEEEEEEEEEEEEEEEEE          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE") (:row 8 "EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE"))
                    (:send (:csi "11;1" #\H) (:text "Row 7 should show 19 E, a gap of 10 blanks, then 31 E that have not moved;")
                           (:csi "12;1" #\H) (:text "every other row of E should be complete.")
                           (:csi "22;1" #\H))
                    (:snapshot)))))
