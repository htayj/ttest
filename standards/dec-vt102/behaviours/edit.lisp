(behaviour :id dec-vt102/edit/dch-clamps-at-line-end :origin :dec-vt102 :level 1
  :title "DCH with a count larger than the rest of the line blanks the line from the cursor to its end"
  :description "When Pn exceeds the number of character positions from the cursor to the right edge, DCH deletes only up to the end of the line: every position from the cursor to the last column becomes blank, and the following line is not touched."
  :plain-title "Deleting more characters than the line has left"
  :explain "A program can ask the terminal to delete characters at the cursor and pull the rest of the line left. When it asks for more characters than the line still holds, the terminal deletes only up to the end of the line, leaving the rest of that line blank. Editors rely on this to clear the tail of a line with one large delete without disturbing the line below."
  :you-should-see "Row 6 first held ABCD followed by a long run of x's reaching the right edge. The cursor went to the first x and the terminal was told to delete 99 characters, more than the row had left. Row 6 now reads only ABCD, every x is gone, and row 7 underneath is unchanged. A terminal that ignores an oversized count leaves the x's in place; one that carries the deletion onto the next row eats the start of row 7."
  :exemplar (:system :xterm-102
             :caveat "Stand-in: no VT102 emulator is available, so this is xterm configured to identify as a VT102 (decTerminalID 102), not DEC VT102 firmware."
             :stand-in t)
  :sequences ((:csi "Pn" #\P :name "DCH"))
  :area :edit :observability (:grid) :encoding-axis :any :detection :none
  :assumes (ecma-48/cursor/cup dec-vt100/cursor/cup-clamps-to-screen)
  :sources ((:doc :dec-std-070 :where "Chapter 5, 5.11 Editing Functions, DELETE CHARACTER (DCH), Levels 1X, 2-4, p. 5-144 and algorithm p. 5-145")
            (:doc :vt102-ug :where "Chapter 5, 5.5.2.21 Computer Editing, Delete Character (DCH)")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.11 Editing, Delete Character (DCH)"))
  :status :verified-provisional
  :notes "Only DEC STD 070 states the clamp: its algorithm limits n to the distance from the cursor to the right margin (n = margin - column + 1). The VT102 User Guide and the VT220 manual describe the deletion and the blanks that enter at the right margin without saying what an oversized count does; they are cited for the base effect only. ECMA-48 8.3.26 leaves the case open, so the rule is DEC's. Content uses grid readback or calibrated checksum readback. Xterm checksum reads select csBYTE to follow shifted cells; capped Level 1/2 runs still hide this later report."
  :tests ((test :slug :past-line-end :kind :grid
            :steps ((:send (:csi "3;1" #\H) (:text "ABCDEFGHIJ")
                           (:csi "4;1" #\H) (:text "next row")
                           (:csi "3;5" #\H) (:csi "99" #\P))
                    (:via (:grid (:expect-grid (:row 3 "ABCD") (:row 4 "next row") (:cursor 3 5)))
                          (:checksum (:expect-grid (:row 3 "ABCD") (:row 4 "next row") (:cursor 3 5))))))
          (test :slug :near-right-edge :kind :grid
            :steps ((:send (:csi "3;999" #\H) (:csi "4" #\D) (:text "ABCDE")
                           (:csi "4;1" #\H) (:text "next row")
                           (:csi "3;999" #\H) (:csi "2" #\D) (:csi "9" #\P))
                    (:via (:grid (:expect-grid (:cell 3 (:cols -3) "B") (:cell 3 (:cols -2) " ")
                                  (:cell 3 (:cols -1) " ") (:cell 3 (:cols) " ")
                                  (:row 4 "next row") (:cursor 3 (:cols -2))))
                          (:checksum (:expect-grid (:cell 3 (:cols -3) "B") (:cell 3 (:cols -2) " ")
                                  (:cell 3 (:cols -1) " ") (:cell 3 (:cols) " ")
                                  (:row 4 "next row") (:cursor 3 (:cols -2)))))))
          (test :slug :demo :kind :grid
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Deleting more characters than the line has left")
                           (:csi "3;1" #\H)
                           (:text "Row 6 held ABCD and then x's up to the right edge. The cursor went to the")
                           (:csi "4;1" #\H)
                           (:text "first x and the terminal was told to delete 99 characters.")
                           (:csi "6;1" #\H) (:text "ABCD") (:repeat 76 (:text "x"))
                           (:csi "7;1" #\H)
                           (:text "Row 7 must stay as it is: the deletion stops at the end of row 6.")
                           (:csi "9;1" #\H)
                           (:text "Correct: row 6 reads only ABCD, no x is left, and the cursor waits on")
                           (:csi "10;1" #\H)
                           (:text "the first blank after the D.")
                           (:csi "12;1" #\H)
                           (:text "If x's remain, or row 7 lost its first letters, the terminal got it wrong."))
                    (:send (:csi "6;5" #\H) (:csi "99" #\P))
                    (:expect-cursor 6 5)
                    (:via (:grid (:expect-grid (:row 6 "ABCD")
                                  (:row 7 "Row 7 must stay as it is: the deletion stops at the end of row 6.")
                                  (:cursor 6 5)))
                          (:checksum (:expect-grid (:row 6 "ABCD")
                                  (:row 7 "Row 7 must stay as it is: the deletion stops at the end of row 6.")
                                  (:cursor 6 5)))
                          (:cpr (:expect-cursor 6 5)))
                    (:snapshot)))))

(behaviour :id dec-vt102/edit/dch-leaves-cursor-in-place :origin :dec-vt102 :level 1
  :title "DCH deletes at the cursor without moving it"
  :description "After DCH deletes characters at the cursor and closes the gap, the cursor stays on the same line and column, so the next character written replaces the character that moved into the cursor position."
  :plain-title "Deleting characters leaves the cursor where it was"
  :explain "When a program deletes characters at the cursor, the rest of the line slides left to close the gap and the cursor stays put, now resting on the first character that slid in. Editors depend on this: after deleting a word they type the replacement at the same spot without moving the cursor again."
  :you-should-see "Row 8 first read \"Hello, XXXXworld\". The cursor went to the first X, the terminal deleted four characters, and a capital W was then written wherever the cursor had stopped. Row 8 now reads \"Hello, World\", and the line \"Terminal answered:\" matches \"Correct answer: row 8, column 8\" above it. A terminal that moves the cursor while deleting puts the W somewhere else on the row and answers a different position."
  :exemplar (:system :xterm-102
             :caveat "Stand-in: no VT102 emulator is available, so this is xterm configured to identify as a VT102 (decTerminalID 102), not DEC VT102 firmware."
             :stand-in t)
  :sequences ((:csi "Pn" #\P :name "DCH"))
  :area :edit :observability (:cursor :grid) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply dec-vt100/cursor/cup-clamps-to-screen)
  :sources ((:doc :dec-std-070 :where "Chapter 5, 5.11 Editing Functions, DELETE CHARACTER (DCH), Levels 1X, 2-4, p. 5-144, Note 4")
            (:doc :vt102-ug :where "Chapter 5, 5.5.2.21 Computer Editing, Delete Character (DCH)"))
  :status :verified-provisional
  :notes "STD 070 states the rule outright (Note 4: the Active Position is not affected); the VT102 User Guide only implies it by describing the deletion as starting at, and the shift as moving characters towards, the cursor position. A ctlseqs citation was dropped by the source audit: its DCH entry names the function and says nothing about the cursor. Content uses grid readback or calibrated checksum readback. Xterm checksum reads select csBYTE to follow shifted cells; capped Level 1/2 runs still hide this later report."
  :tests ((test :slug :mid-line :kind :cursor
            :steps ((:send (:csi "5;1" #\H) (:text "abcdefghij") (:csi "5;3" #\H) (:csi "2" #\P))
                    (:expect-cursor 5 3)
                    (:via (:grid (:expect-grid (:row 5 "abefghij") (:cursor 5 3)))
                          (:checksum (:expect-grid (:row 5 "abefghij") (:cursor 5 3)))
                          (:cpr (:expect-cursor 5 3)))))
          (test :slug :past-line-end :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:csi "200" #\P))
                    (:expect-cursor 5 10)))
          (test :slug :last-column :kind :cursor
            :steps ((:send (:csi "5;999" #\H) (:csi "" #\P))
                    (:expect-cursor 5 (:cols))))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Deleting characters leaves the cursor where it was")
                           (:csi "3;1" #\H)
                           (:text "Row 8 read \"Hello, XXXXworld\". The cursor went to the first X, the")
                           (:csi "4;1" #\H)
                           (:text "terminal deleted four characters, and then a capital W was written")
                           (:csi "5;1" #\H)
                           (:text "wherever the cursor had stopped.")
                           (:csi "6;1" #\H)
                           (:text "Correct: row 8 reads \"Hello, World\", with the W in column 8.")
                           (:csi "8;1" #\H) (:text "Hello, XXXXworld")
                           (:csi "10;1" #\H) (:text "Correct answer:      row 8, column 8"))
                    (:send (:csi "8;8" #\H) (:csi "4" #\P))
                    (:expect-cursor 8 8)
                    (:send (:text "W"))
                    (:show-observation :at (11 1) :label "Terminal answered:   ")
                    (:send (:csi "13;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt102/edit/dch-il-dl-zero-means-one :origin :ecma-48 :level 1
  :title "DCH, IL and DL treat a parameter of 0 as 1"
  :description "An explicit parameter of 0 on DCH, IL or DL acts like the default of 1: one character or one line is deleted or inserted, never none."
  :plain-title "A count of zero deletes or inserts one"
  :explain "Commands that delete characters, insert lines or delete lines take a count. DEC terminals read a count of 0 the same as 1, so the command always does something. Programs that compute the count and send 0 for \"just one\" rely on this; a terminal that treats 0 as \"do nothing\" leaves their screens out of date."
  :you-should-see "Each edit below was sent with a count of 0. On row 5 the X has been deleted, so the digits read 1234 without a gap. Under \"Insert one blank line above B\" a blank row now separates A from B, and C follows B. Under \"Delete the X line\" the X line is gone, so E sits directly under D. A terminal that treats 0 as \"nothing\" still shows 12X34, no blank row between A and B, and the X line between D and E."
  :exemplar (:system :xterm-102
             :caveat "Stand-in: no VT102 emulator is available, so this is xterm configured to identify as a VT102 (decTerminalID 102), not DEC VT102 firmware."
             :stand-in t)
  :sequences ((:csi "0" #\P :name "DCH") (:csi "0" #\L :name "IL") (:csi "0" #\M :name "DL"))
  :area :edit :observability (:grid) :encoding-axis :any :detection :none
  :assumes (ecma-48/cursor/cup)
  :sources ((:doc :dec-std-070 :where "Chapter 5, 5.11 Editing Functions, DELETE CHARACTER (DCH), p. 5-144; INSERT LINE (IL), p. 5-146; DELETE LINE (DL), p. 5-148 (\"A parameter value of zero or one causes a single …\")")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.11 Editing, note on Pn (\"no parameter or a parameter value of 0 … assumes a parameter value of 1\")")
            (:doc :vt102-ug :where "Chapter 5, 5.5.2.6 Cursor Positioning, note on Pn")
            (:doc :ecma-48-5 :where "F.4.2 ZDM, note 1 (zero as default in the first edition)"))
  :status :draft
  :notes "Origin is the ECMA-48 1st-edition rule (a parameter of 0 means the default), withdrawn by the 5th edition but kept by every DEC terminal; the same origin as dec-vt100/cursor/cup-zero-parameter-means-one, and it is homed here because the VT102 is the first DEC terminal with DCH, IL and DL. The VT102 User Guide states the rule only in its cursor-positioning note (its editing section is silent); DEC STD 070 states it for each of DCH, IL and DL at Level 1X, and the VT220 manual repeats it for its editing section. Content uses grid readback or calibrated checksum readback. Xterm checksum reads select csBYTE to follow shifted cells; capped Level 1/2 runs still hide this later report. Retained :draft: the planned xterm-102 reference cannot observe the content and ghostty-vt treats an explicit zero as no edit. A passing unplanned xterm-420 checksum observer alone does not meet the promotion rule."
  :tests ((test :slug :dch :kind :grid
            :steps ((:send (:csi "3;1" #\H) (:text "ABCDEF") (:csi "3;2" #\H) (:csi "0" #\P))
                    (:via (:grid (:expect-grid (:row 3 "ACDEF")))
                          (:checksum (:expect-grid (:row 3 "ACDEF"))))))
          (test :slug :il :kind :grid
            :steps ((:send (:csi "3;1" #\H) (:text "one") (:csi "4;1" #\H) (:text "two")
                           (:csi "5;1" #\H) (:text "three") (:csi "4;1" #\H) (:csi "0" #\L))
                    (:expect-grid (:row 3 "one") (:row 4 "") (:row 5 "two") (:row 6 "three"))))
          (test :slug :dl :kind :grid
            :steps ((:send (:csi "3;1" #\H) (:text "one") (:csi "4;1" #\H) (:text "two")
                           (:csi "5;1" #\H) (:text "three") (:csi "4;1" #\H) (:csi "0" #\M))
                    (:expect-grid (:row 3 "one") (:row 4 "three") (:row 5 ""))))
          (test :slug :demo :kind :grid
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "A count of zero deletes or inserts one")
                           (:csi "3;1" #\H)
                           (:text "Each edit below was sent with a count of 0, which must act like 1.")
                           (:csi "5;1" #\H) (:text "Delete one character at the X:   12X34")
                           (:csi "7;1" #\H) (:text "Insert one blank line above B:")
                           (:csi "8;1" #\H) (:text "    A")
                           (:csi "9;1" #\H) (:text "    B")
                           (:csi "10;1" #\H) (:text "    C")
                           (:csi "12;1" #\H) (:text "Delete the X line between D and E:")
                           (:csi "13;1" #\H) (:text "    D")
                           (:csi "14;1" #\H) (:text "    X")
                           (:csi "15;1" #\H) (:text "    E")
                           (:csi "17;1" #\H)
                           (:text "Correct: 1234 has no gap, a blank row separates A from B, and the X line")
                           (:csi "18;1" #\H)
                           (:text "is gone, so E sits right under D."))
                    (:send (:csi "5;36" #\H) (:csi "0" #\P))
                    (:expect-cursor 5 36)
                    (:send (:csi "9;1" #\H) (:csi "0" #\L)
                           (:csi "15;1" #\H) (:csi "0" #\M))
                    (:via (:grid (:expect-grid (:row 5 "Delete one character at the X:   1234")
                                  (:row 8 "    A") (:row 9 "") (:row 10 "    B") (:row 11 "    C")
                                  (:row 14 "    D") (:row 15 "    E")
                                  (:row 17 "Correct: 1234 has no gap, a blank row separates A from B, and the X line")
                                  (:cursor 15 1)))
                          (:checksum (:expect-grid (:row 5 "Delete one character at the X:   1234")
                                  (:row 8 "    A") (:row 9 "") (:row 10 "    B") (:row 11 "    C")
                                  (:row 14 "    D") (:row 15 "    E")
                                  (:row 17 "Correct: 1234 has no gap, a blank row separates A from B, and the X line")
                                  (:cursor 15 1)))
                          (:cpr (:expect-cursor 15 1)))
                    (:send (:csi "20;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt102/edit/il-dl-move-cursor-to-column-one :origin (:disputed :dec-vt102 :dec-vt220) :level 1
  :title "IL and DL leave the cursor in column 1 of the same line"
  :description "After IL or DL takes effect, the cursor stays on the active line and moves to its first column (the left margin)."
  :plain-title "Inserting or deleting a line sends the cursor to the start of the line"
  :explain "When a program inserts a blank line or deletes a line at the cursor, the cursor stays on that line but moves to its first column, ready for the program to write the new line from the start. A program that assumes this, and writes straight after inserting a line, puts its text in the wrong place on a terminal that leaves the cursor where it was."
  :you-should-see "The cursor was placed in column 40 of row 18 and a blank line was inserted there; the letter I and its label were then written wherever the cursor stood, so they start in column 1 of row 18. Then a line was deleted from column 40 of row 21, and the letter D with its label starts in column 1 of row 21. Both \"Terminal answered:\" lines match the \"Correct answer:\" lines above them. A terminal that leaves the cursor in column 40 answers column 40 and writes the I and D lines halfway across the screen."
  :exemplar (:system :xterm-102
             :caveat "Stand-in: no VT102 emulator is available, so this is xterm configured to identify as a VT102 (decTerminalID 102), not DEC VT102 firmware."
             :stand-in t)
  :sequences ((:csi "Pn" #\L :name "IL") (:csi "Pn" #\M :name "DL"))
  :area :edit :observability (:cursor :grid) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :dec-std-070 :where "Chapter 5, 5.11 Editing Functions, INSERT LINE (IL), p. 5-146, Note 2 and algorithm p. 5-147")
            (:doc :dec-std-070 :where "Chapter 5, 5.11 Editing Functions, DELETE LINE (DL), p. 5-148, Note 2 and algorithm p. 5-149")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.11 Editing, Insert Line (IL) and Delete Line (DL) (\"The cursor is reset to the first column\")")
            (:doc :vt102-ug :where "Chapter 5, 5.5.2.21 Computer Editing, introduction (\"The cursor position does not change when inserting or deleting lines\" — says otherwise)")
            (:doc :ecma-48-5 :where "8.3.67 IL and 8.3.32 DL (\"moved to the line home position in the active line\")"))
  :status :draft
  :notes "Retained :draft because the source audit is contradicted, not because disputed behaviours cannot run (they now run under --include-draft). The home manual conflicts with the asserted rule; the verification policy supports :draft for a contradicted source audit even though both emulators pass the competing reading. For the rule: DEC STD 070 places IL and DL in the Level 1 editing extension (Levels 1X, 2-4) and both its Note 2 and its algorithms set the Active Position to the left margin of the active line; the VT220 manual's IL and DL table entries say the cursor is reset to the first column; ECMA-48 5th edition moves it to the line home position. Against it: the VT102 User Guide's introduction to 5.5.2.21 — the home standard's own document — says the cursor position does not change when inserting or deleting lines, and the VT220 manual copies that sentence into its 4.11 introduction, contradicting its own table; libvterm's state tests assert that IL leaves the cursor where it was and note that xterm and xfce4-terminal do the same (xterm 412 no longer does: util.c InsertLine/DeleteLine set the column to the left margin before shifting, and the xterm-102 stand-in passes). No VT102 firmware run exists to settle it; MAME's vt102 driver with user-supplied ROMs would. The tests assert the STD 070 / VT220 / ECMA-48 reading."
  :tests ((test :slug :il :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:csi "" #\L))
                    (:expect-cursor 5 1)))
          (test :slug :dl :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:csi "" #\M))
                    (:expect-cursor 5 1)))
          (test :slug :il-inside-region :kind :cursor
            :steps ((:send (:csi "3;20" #\r) (:csi "6;30" #\H) (:csi "2" #\L))
                    (:expect-cursor 6 1)))
          (test :slug :dl-inside-region :kind :cursor
            :steps ((:send (:csi "3;20" #\r) (:csi "6;30" #\H) (:csi "2" #\M))
                    (:expect-cursor 6 1)))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H)
                           (:text "Inserting or deleting a line sends the cursor to the start of the line")
                           (:csi "3;1" #\H)
                           (:text "The cursor went to column 40 of row 18 and a blank line was inserted;")
                           (:csi "4;1" #\H)
                           (:text "then it went to column 40 of row 21 and that line was deleted. After")
                           (:csi "5;1" #\H)
                           (:text "each, the terminal was asked where the cursor is, and a line starting")
                           (:csi "6;1" #\H)
                           (:text "with I or D was written wherever the cursor stood.")
                           (:csi "8;1" #\H) (:text "After inserting:")
                           (:csi "9;1" #\H) (:text "Correct answer:      row 18, column 1")
                           (:csi "12;1" #\H) (:text "After deleting:")
                           (:csi "13;1" #\H) (:text "Correct answer:      row 21, column 1")
                           (:csi "16;1" #\H)
                           (:text "Correct: the I and D lines below start at the left edge of the screen."))
                    (:send (:csi "18;40" #\H) (:csi "" #\L))
                    (:expect-cursor 18 1)
                    (:send (:text "I <- written straight after inserting a line"))
                    (:show-observation :at (10 1) :label "Terminal answered:   ")
                    (:send (:csi "21;1" #\H) (:text "this line is deleted again")
                           (:csi "21;40" #\H) (:csi "" #\M))
                    (:expect-cursor 21 1)
                    (:send (:text "D <- written straight after deleting a line"))
                    (:show-observation :at (14 1) :label "Terminal answered:   ")
                    (:expect-grid (:row 18 "I <- written straight after inserting a line")
                                  (:row 21 "D <- written straight after deleting a line"))
                    (:send (:csi "23;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt102/edit/il-stays-inside-scrolling-region :origin :dec-vt102 :level 1
  :title "IL inside the scrolling region shifts lines down only to the bottom margin"
  :description "With the cursor inside the DECSTBM scrolling region, IL inserts Pn blank lines at the cursor line; the lines from the cursor line down move down, lines pushed past the bottom margin are lost, and lines outside the region do not move. A Pn larger than the lines left to the bottom margin blanks the rest of the region."
  :plain-title "Inserting lines inside a scrolling region"
  :explain "A program can fence off a band of rows, called the scrolling region, and work inside it while the rows above and below stay fixed, as a status bar or a pane in a split screen does. Inserting blank lines inside the band pushes the band's lower lines down; the ones that reach the bottom of the band disappear rather than spilling onto the fixed rows below."
  :you-should-see "Rows 10 to 15 formed a scrolling region and two blank lines were inserted at row 12. Rows 12 and 13 are now blank. The lines that said \"moves down two rows\" sit on rows 14 and 15, which is what their text says. The two lines marked \"must vanish\" are gone, and the lines on rows 9, 10, 11 and 16 have not moved. A terminal that ignores the region pushes the row 16 line down to row 18 and keeps the \"must vanish\" lines on the screen."
  :exemplar (:system :xterm-102
             :caveat "Stand-in: no VT102 emulator is available, so this is xterm configured to identify as a VT102 (decTerminalID 102), not DEC VT102 firmware."
             :stand-in t)
  :sequences ((:csi "Pn" #\L :name "IL") (:csi "Pt;Pb" #\r :name "DECSTBM"))
  :area :edit :observability (:grid) :encoding-axis :any :detection :none
  :assumes (ecma-48/cursor/cup dec-vt100/scroll/decstbm-homes-cursor)
  :sources ((:doc :vt102-ug :where "Chapter 5, 5.5.2.21 Computer Editing, Insert Line (IL)")
            (:doc :dec-std-070 :where "Chapter 5, 5.11 Editing Functions, INSERT LINE (IL), p. 5-146 and algorithm p. 5-147")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.11 Editing, Insert Line (IL)"))
  :status :verified-provisional
  :notes "The VT102 User Guide says lines moved past the bottom margin are lost; STD 070's algorithm limits the count to the lines left between the cursor line and the bottom margin and scrolls only the scroll area; the VT220 manual says the lesser number is inserted and that lines within the scrolling region move. The region itself (DECSTBM) is dec-vt100's. Content uses grid or calibrated checksum readback; capped Level 1/2 runs still hide the later checksum report."
  :tests ((test :slug :two-lines :kind :grid
            :steps ((:send (:csi "3;1" #\H) (:text "r3") (:csi "4;1" #\H) (:text "r4")
                           (:csi "5;1" #\H) (:text "r5") (:csi "6;1" #\H) (:text "r6")
                           (:csi "7;1" #\H) (:text "r7") (:csi "8;1" #\H) (:text "r8")
                           (:csi "9;1" #\H) (:text "r9") (:csi "10;1" #\H) (:text "r10")
                           (:csi "11;1" #\H) (:text "r11") (:csi "12;1" #\H) (:text "r12")
                           (:csi "5;10" #\r) (:csi "7;1" #\H) (:csi "2" #\L))
                    (:expect-grid (:row 4 "r4") (:row 5 "r5") (:row 6 "r6") (:row 7 "") (:row 8 "")
                                  (:row 9 "r7") (:row 10 "r8") (:row 11 "r11") (:row 12 "r12"))))
          (test :slug :count-past-bottom-margin :kind :grid
            :steps ((:send (:csi "7;1" #\H) (:text "r7") (:csi "8;1" #\H) (:text "r8")
                           (:csi "9;1" #\H) (:text "r9") (:csi "10;1" #\H) (:text "r10")
                           (:csi "11;1" #\H) (:text "r11")
                           (:csi "5;10" #\r) (:csi "8;1" #\H) (:csi "99" #\L))
                    (:expect-grid (:row 7 "r7") (:row 8 "") (:row 9 "") (:row 10 "") (:row 11 "r11"))))
          (test :slug :demo :kind :grid
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Inserting lines inside a scrolling region")
                           (:csi "3;1" #\H)
                           (:text "Rows 10 to 15 form a scrolling region. Two blank lines were inserted at")
                           (:csi "4;1" #\H)
                           (:text "row 12: the lines below moved down, the two at the bottom of the region")
                           (:csi "5;1" #\H)
                           (:text "fell out of it, and the rows outside it did not move.")
                           (:csi "9;1" #\H) (:text "row  9  above the region: stays here")
                           (:csi "10;1" #\H) (:text "row 10  top of the region: stays here")
                           (:csi "11;1" #\H) (:text "row 11  stays here")
                           (:csi "12;1" #\H) (:text "row 12  moves down two rows, to row 14")
                           (:csi "13;1" #\H) (:text "row 13  moves down two rows, to row 15")
                           (:csi "14;1" #\H) (:text "row 14  pushed out of the region: must vanish")
                           (:csi "15;1" #\H) (:text "row 15  bottom of the region: must vanish")
                           (:csi "16;1" #\H) (:text "row 16  below the region: stays here")
                           (:csi "18;1" #\H)
                           (:text "Correct: rows 12 and 13 are blank, no \"must vanish\" line is left, and")
                           (:csi "19;1" #\H)
                           (:text "every other line sits on the row its text names."))
                    (:send (:csi "10;15" #\r) (:csi "12;1" #\H) (:csi "2" #\L) (:csi "" #\r))
                    (:expect-cursor 1 1)
                    (:expect-grid (:row 11 "row 11  stays here") (:row 12 "") (:row 13 "")
                                  (:row 14 "row 12  moves down two rows, to row 14")
                                  (:row 15 "row 13  moves down two rows, to row 15")
                                  (:row 16 "row 16  below the region: stays here"))
                    (:send (:csi "21;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt102/edit/dl-stays-inside-scrolling-region :origin :dec-vt102 :level 1
  :title "DL inside the scrolling region pulls lines up only from the bottom margin"
  :description "With the cursor inside the DECSTBM scrolling region, DL deletes Pn lines starting at the cursor line; the lines below them up to the bottom margin move up, blank lines enter at the bottom margin, and lines outside the region do not move. A Pn larger than the lines left to the bottom margin blanks the rest of the region."
  :plain-title "Deleting lines inside a scrolling region"
  :explain "Inside a scrolling region, the band of rows a program has fenced off, deleting lines pulls the band's lower lines up to close the gap, and blank lines appear at the bottom of the band. Rows below the band, such as a status line, must not be pulled up into it."
  :you-should-see "Rows 10 to 15 formed a scrolling region and two lines were deleted at row 12. The two lines marked \"must vanish\" are gone. The lines that said \"moves up two rows\" now sit on rows 12 and 13, which is what their text says, rows 14 and 15 are blank, and the lines on rows 9, 10, 11 and 16 have not moved. A terminal that ignores the region pulls the row 16 line up to row 14 and leaves row 16 empty."
  :exemplar (:system :xterm-102
             :caveat "Stand-in: no VT102 emulator is available, so this is xterm configured to identify as a VT102 (decTerminalID 102), not DEC VT102 firmware."
             :stand-in t)
  :sequences ((:csi "Pn" #\M :name "DL") (:csi "Pt;Pb" #\r :name "DECSTBM"))
  :area :edit :observability (:grid) :encoding-axis :any :detection :none
  :assumes (ecma-48/cursor/cup dec-vt100/scroll/decstbm-homes-cursor)
  :sources ((:doc :vt102-ug :where "Chapter 5, 5.5.2.21 Computer Editing, Delete Line (DL)")
            (:doc :dec-std-070 :where "Chapter 5, 5.11 Editing Functions, DELETE LINE (DL), p. 5-148 and algorithm p. 5-149")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.11 Editing, Delete Line (DL)"))
  :status :verified-provisional
  :notes "The VT102 User Guide says the lines added \"to bottom of screen\" are blank (it does not say \"bottom margin\" here, though its IL entry does); the VT220 manual says blank lines are added at the bottom of the scrolling region and the lesser number is deleted, and STD 070's algorithm scrolls up only the scroll area and clamps the count. The region itself (DECSTBM) is dec-vt100's. Content uses grid or calibrated checksum readback; capped Level 1/2 runs still hide the later checksum report."
  :tests ((test :slug :two-lines :kind :grid
            :steps ((:send (:csi "4;1" #\H) (:text "r4") (:csi "5;1" #\H) (:text "r5")
                           (:csi "6;1" #\H) (:text "r6") (:csi "7;1" #\H) (:text "r7")
                           (:csi "8;1" #\H) (:text "r8") (:csi "9;1" #\H) (:text "r9")
                           (:csi "10;1" #\H) (:text "r10") (:csi "11;1" #\H) (:text "r11")
                           (:csi "5;10" #\r) (:csi "7;1" #\H) (:csi "2" #\M))
                    (:expect-grid (:row 4 "r4") (:row 5 "r5") (:row 6 "r6") (:row 7 "r9") (:row 8 "r10")
                                  (:row 9 "") (:row 10 "") (:row 11 "r11"))))
          (test :slug :count-past-bottom-margin :kind :grid
            :steps ((:send (:csi "7;1" #\H) (:text "r7") (:csi "8;1" #\H) (:text "r8")
                           (:csi "9;1" #\H) (:text "r9") (:csi "10;1" #\H) (:text "r10")
                           (:csi "11;1" #\H) (:text "r11")
                           (:csi "5;10" #\r) (:csi "8;1" #\H) (:csi "99" #\M))
                    (:expect-grid (:row 7 "r7") (:row 8 "") (:row 9 "") (:row 10 "") (:row 11 "r11"))))
          (test :slug :demo :kind :grid
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Deleting lines inside a scrolling region")
                           (:csi "3;1" #\H)
                           (:text "Rows 10 to 15 form a scrolling region. Two lines were deleted at row 12:")
                           (:csi "4;1" #\H)
                           (:text "the lines below them moved up, blank lines appeared at the bottom of the")
                           (:csi "5;1" #\H)
                           (:text "region, and the rows outside it did not move.")
                           (:csi "9;1" #\H) (:text "row  9  above the region: stays here")
                           (:csi "10;1" #\H) (:text "row 10  top of the region: stays here")
                           (:csi "11;1" #\H) (:text "row 11  stays here")
                           (:csi "12;1" #\H) (:text "row 12  deleted: must vanish")
                           (:csi "13;1" #\H) (:text "row 13  deleted: must vanish")
                           (:csi "14;1" #\H) (:text "row 14  moves up two rows, to row 12")
                           (:csi "15;1" #\H) (:text "row 15  bottom of the region: moves up to row 13")
                           (:csi "16;1" #\H) (:text "row 16  below the region: stays here")
                           (:csi "18;1" #\H)
                           (:text "Correct: no \"must vanish\" line is left, rows 14 and 15 are blank, and")
                           (:csi "19;1" #\H)
                           (:text "every other line sits on the row its text names."))
                    (:send (:csi "10;15" #\r) (:csi "12;1" #\H) (:csi "2" #\M) (:csi "" #\r))
                    (:expect-cursor 1 1)
                    (:expect-grid (:row 11 "row 11  stays here")
                                  (:row 12 "row 14  moves up two rows, to row 12")
                                  (:row 13 "row 15  bottom of the region: moves up to row 13")
                                  (:row 14 "") (:row 15 "")
                                  (:row 16 "row 16  below the region: stays here"))
                    (:send (:csi "21;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt102/edit/il-dl-ignored-outside-scrolling-region :origin :dec-vt102 :level 1
  :title "IL and DL are ignored when the cursor is outside the scrolling region"
  :description "When the cursor line lies above the top margin or below the bottom margin set by DECSTBM, IL and DL do nothing: no line moves and the cursor keeps its line and column."
  :plain-title "Inserting or deleting lines outside the scrolling region does nothing"
  :explain "When a program has fenced off a band of rows as its scrolling region, the rows outside the band are fixed, for example a title bar or a status line. Asking to insert or delete lines while the cursor is on one of those fixed rows is ignored, so the fixed rows can never be shifted by accident."
  :you-should-see "Rows 6 to 9 formed a scrolling region and the cursor was on row 12, below it, in column 30. The terminal was told to insert one line and then to delete two. Rows 12, 13 and 14 still say they are on rows 12, 13 and 14, and the line \"Terminal answered:\" matches \"Correct answer: row 12, column 30\". A terminal that carries out the commands anyway moves or removes those lines and usually answers column 1."
  :exemplar (:system :xterm-102
             :caveat "Stand-in: no VT102 emulator is available, so this is xterm configured to identify as a VT102 (decTerminalID 102), not DEC VT102 firmware."
             :stand-in t)
  :sequences ((:csi "Pn" #\L :name "IL") (:csi "Pn" #\M :name "DL") (:csi "Pt;Pb" #\r :name "DECSTBM"))
  :area :edit :observability (:cursor :grid) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply dec-vt100/scroll/decstbm-homes-cursor)
  :sources ((:doc :vt102-ug :where "Chapter 5, 5.5.2.21 Computer Editing, Insert Line (IL) and Delete Line (DL)")
            (:doc :dec-std-070 :where "Chapter 5, 5.11 Editing Functions, INSERT LINE (IL), p. 5-146 and algorithm p. 5-147; DELETE LINE (DL), p. 5-148 and algorithm p. 5-149")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.11 Editing, Insert Line (IL) and Delete Line (DL)"))
  :status :verified-provisional
  :notes "All three DEC sources say the sequence is ignored outside the scrolling region; in STD 070's algorithm the cursor column is set only when the line is inside the region, so an ignored IL or DL also leaves the column alone. The cursor check catches a terminal that performs the edit only on terminals that also move the cursor to column 1 (dec-vt102/edit/il-dl-move-cursor-to-column-one); the grid check catches it everywhere a grid can be read."
  :tests ((test :slug :il-below :kind :cursor
            :steps ((:send (:csi "12;1" #\H) (:text "r12") (:csi "13;1" #\H) (:text "r13")
                           (:csi "5;10" #\r) (:csi "12;5" #\H) (:csi "" #\L))
                    (:expect-cursor 12 5)
                    (:expect-grid (:row 12 "r12") (:row 13 "r13") (:cursor 12 5))))
          (test :slug :dl-below :kind :cursor
            :steps ((:send (:csi "12;1" #\H) (:text "r12") (:csi "13;1" #\H) (:text "r13")
                           (:csi "5;10" #\r) (:csi "12;5" #\H) (:csi "" #\M))
                    (:expect-cursor 12 5)
                    (:expect-grid (:row 12 "r12") (:row 13 "r13") (:cursor 12 5))))
          (test :slug :il-above :kind :cursor
            :steps ((:send (:csi "3;1" #\H) (:text "r3") (:csi "4;1" #\H) (:text "r4")
                           (:csi "5;1" #\H) (:text "r5")
                           (:csi "5;10" #\r) (:csi "3;5" #\H) (:csi "2" #\L))
                    (:expect-cursor 3 5)
                    (:expect-grid (:row 3 "r3") (:row 4 "r4") (:row 5 "r5") (:cursor 3 5))))
          (test :slug :dl-above :kind :cursor
            :steps ((:send (:csi "3;1" #\H) (:text "r3") (:csi "4;1" #\H) (:text "r4")
                           (:csi "5;1" #\H) (:text "r5")
                           (:csi "5;10" #\r) (:csi "3;5" #\H) (:csi "2" #\M))
                    (:expect-cursor 3 5)
                    (:expect-grid (:row 3 "r3") (:row 4 "r4") (:row 5 "r5") (:cursor 3 5))))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H)
                           (:text "Inserting or deleting lines outside the scrolling region does nothing")
                           (:csi "3;1" #\H)
                           (:text "Rows 6 to 9 form a scrolling region. With the cursor in column 30 of row 12,")
                           (:csi "4;1" #\H)
                           (:text "below the region, the terminal was told to insert one line, then delete two.")
                           (:csi "6;1" #\H) (:text "row  6  top of the region")
                           (:csi "7;1" #\H) (:text "row  7  inside the region")
                           (:csi "8;1" #\H) (:text "row  8  inside the region")
                           (:csi "9;1" #\H) (:text "row  9  bottom of the region")
                           (:csi "12;1" #\H) (:text "row 12  below the region: must stay on row 12")
                           (:csi "13;1" #\H) (:text "row 13  below the region: must stay on row 13")
                           (:csi "14;1" #\H) (:text "row 14  below the region: must stay on row 14")
                           (:csi "16;1" #\H) (:text "Correct answer:      row 12, column 30")
                           (:csi "19;1" #\H)
                           (:text "Correct: rows 12 to 14 did not move and the cursor stayed in column 30."))
                    (:send (:csi "6;9" #\r) (:csi "12;30" #\H) (:csi "" #\L) (:csi "2" #\M))
                    (:expect-cursor 12 30)
                    (:show-observation :at (17 1) :label "Terminal answered:   ")
                    (:send (:csi "" #\r))
                    (:expect-grid (:row 7 "row  7  inside the region")
                                  (:row 12 "row 12  below the region: must stay on row 12")
                                  (:row 13 "row 13  below the region: must stay on row 13")
                                  (:row 14 "row 14  below the region: must stay on row 14"))
                    (:send (:csi "21;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt102/edit/irm-drops-characters-past-right-edge :origin :dec-vt102 :level 1
  :title "In insert mode, characters shifted past the right edge are lost"
  :description "With IRM set, each graphic character written shifts the rest of the line one column right; the character pushed out of the last column is discarded, not wrapped onto the next line."
  :plain-title "Insert mode drops what is pushed off the right edge"
  :explain "In insert mode, each new character pushes the rest of its line one place to the right instead of writing over it. Whatever is pushed past the right edge of the screen is thrown away; it does not reappear on the next line. Programs that insert text in the middle of a line count on the line below staying as it was."
  :you-should-see "Row 7 ended in ABCDEFGH at the right edge of the screen. In insert mode, 1234 was written just before the A: the letters slid right, so row 7 now ends in 1234ABCD at the right edge, and EFGH were dropped. Row 8 is unchanged. A terminal without insert mode writes over the letters and shows 1234EFGH; one that wraps the pushed letters shows EFGH at the start of row 8."
  :exemplar (:system :xterm-102
             :caveat "Stand-in: no VT102 emulator is available, so this is xterm configured to identify as a VT102 (decTerminalID 102), not DEC VT102 firmware."
             :stand-in t)
  :sequences ((:csi "4" #\h :name "IRM"))
  :area :edit :observability (:grid) :encoding-axis :any :detection :none
  :assumes (ecma-48/cursor/cup dec-vt100/cursor/cup-clamps-to-screen)
  :sources ((:doc :vt102-ug :where "Chapter 5, 5.5.2.22 Inserting and Replacing Characters, Insertion-Replacement Mode (IRM)")
            (:doc :dec-std-070 :where "Chapter 5, 5.11 Editing Functions, INSERT OR REPLACE GRAPHIC CHARACTER, p. 5-139, Note 1 (continued p. 5-140)")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.6.4 Insert/Replace Mode (IRM) (\"Characters moved past the right margin are lost\")"))
  :status :verified-provisional
  :notes "ECMA-48 7.2.10 says only that the character is inserted; that the shifted-out character is lost at the right margin is DEC's (VT102 User Guide: characters moved past the right margin are lost). IRM itself shifting the line is ecma-48's rule. Content uses grid readback or calibrated checksum readback. Xterm checksum reads select csBYTE to follow shifted cells; capped Level 1/2 runs still hide this later report."
  :tests ((test :slug :at-right-edge :kind :grid
            :steps ((:send (:csi "3;999" #\H) (:csi "4" #\D) (:text "ABCDE")
                           (:csi "4;1" #\H) (:text "next row")
                           (:csi "3;999" #\H) (:csi "4" #\D)
                           (:csi "4" #\h) (:text "xy") (:csi "4" #\l))
                    (:via (:grid (:expect-grid (:cell 3 (:cols -4) "x") (:cell 3 (:cols -3) "y")
                                  (:cell 3 (:cols -2) "A") (:cell 3 (:cols -1) "B") (:cell 3 (:cols) "C")
                                  (:row 4 "next row")))
                          (:checksum (:expect-grid (:cell 3 (:cols -4) "x") (:cell 3 (:cols -3) "y")
                                  (:cell 3 (:cols -2) "A") (:cell 3 (:cols -1) "B") (:cell 3 (:cols) "C")
                                  (:row 4 "next row")))))
            :restore ((:send (:csi "4" #\l))))
          (test :slug :full-line :kind :grid
            :steps ((:send (:csi "3;1" #\H) (:text "abc") (:csi "3;999" #\H) (:text "Z")
                           (:csi "4;1" #\H) (:text "next row")
                           (:csi "3;1" #\H) (:csi "4" #\h) (:text "123") (:csi "4" #\l))
                    (:via (:grid (:expect-grid (:cell 3 1 "1") (:cell 3 4 "a") (:cell 3 6 "c") (:cell 3 (:cols) " ")
                                  (:row 4 "next row")))
                          (:checksum (:expect-grid (:cell 3 1 "1") (:cell 3 4 "a") (:cell 3 6 "c") (:cell 3 (:cols) " ")
                                  (:row 4 "next row")))))
            :restore ((:send (:csi "4" #\l))))
          (test :slug :demo :kind :grid
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Insert mode drops what is pushed off the right edge")
                           (:csi "3;1" #\H)
                           (:text "Row 7 ended in ABCDEFGH at the right edge. In insert mode, 1234 was")
                           (:csi "4;1" #\H)
                           (:text "written just before the A: the letters slid right, and the four pushed")
                           (:csi "5;1" #\H)
                           (:text "past the edge were dropped instead of moving to the next row.")
                           (:csi "7;1" #\H) (:text "Row 7 ends at the right edge ->")
                           (:csi "7;73" #\H) (:text "ABCDEFGH")
                           (:csi "8;1" #\H) (:text "Row 8 must stay exactly like this.")
                           (:csi "10;1" #\H)
                           (:text "Correct: row 7 ends in 1234ABCD at the right edge, and no E, F, G or H")
                           (:csi "11;1" #\H)
                           (:text "is anywhere on the screen."))
                    (:send (:csi "7;73" #\H) (:csi "4" #\h) (:text "1234") (:csi "4" #\l))
                    (:expect-cursor 7 77)
                    (:via (:grid (:expect-grid (:row 7 "Row 7 ends at the right edge ->                                         1234ABCD")
                                  (:row 8 "Row 8 must stay exactly like this.")))
                          (:checksum (:expect-grid (:row 7 "Row 7 ends at the right edge ->                                         1234ABCD")
                                  (:row 8 "Row 8 must stay exactly like this.")))
                          (:cpr (:expect-cursor 7 77)))
                    (:send (:csi "13;1" #\H))
                    (:snapshot))
            :restore ((:send (:csi "4" #\l))))))

(behaviour :id dec-vt102/edit/irm-cursor-advances-as-in-replace :origin :dec-vt102 :level 1
  :title "In insert mode the cursor advances and wraps as in replace mode"
  :description "With IRM set, each graphic character written moves the cursor one column right, exactly as in replace mode; at the last column the cursor waits with the pending-wrap flag and the next character wraps to column 1 of the next line."
  :plain-title "Insert mode moves the cursor along as it writes"
  :explain "In insert mode the terminal makes room for each new character, but the cursor still steps one column to the right after every character, just as when typing over text. Programs rely on this to know where the cursor is after inserting a word, so they can carry on writing without asking."
  :you-should-see "Row 8 read \"In insert mode: [] <- ...\" and the cursor went to the ] before the word \"inserted\" was written in insert mode. The word now sits between the brackets, the ] and the rest of the sentence moved right, and the line \"Terminal answered:\" matches \"Correct answer: row 8, column 26\", the column of the ]. A terminal that does not move the cursor while inserting answers column 18; one without insert mode writes over the ] and the text after it."
  :exemplar (:system :xterm-102
             :caveat "Stand-in: no VT102 emulator is available, so this is xterm configured to identify as a VT102 (decTerminalID 102), not DEC VT102 firmware."
             :stand-in t)
  :sequences ((:csi "4" #\h :name "IRM"))
  :area :edit :observability (:cursor :grid) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply dec-vt100/cursor/cup-clamps-to-screen dec-vt100/wrap/decawm-pending-wrap)
  :sources ((:doc :dec-std-070 :where "Chapter 5, 5.11 Editing Functions, INSERT OR REPLACE GRAPHIC CHARACTER, p. 5-139 and algorithm p. 5-141")
            (:doc :vt102-ug :where "Chapter 5, 5.5.2.22 Inserting and Replacing Characters, Insertion-Replacement Mode (IRM)")
            (:doc :dec-std-070 :where "Appendix D, D.6 Auto Wrap Mode, D.6.1 Description (the Last Column Flag), p. D-13"))
  :status :verified-provisional
  :notes "STD 070 uses one procedure for replace and insert: the mode changes only whether the line shifts, then the Active Position advances (or sets the Last Column Flag) the same way. The VT102 User Guide describes insert mode only as moving the old characters right; it does not state the cursor rule, and is cited as the VT102's description of the mode. Content uses grid readback or calibrated checksum readback. Xterm checksum reads select csBYTE to follow shifted cells; capped Level 1/2 runs still hide this later report."
  :tests ((test :slug :advance :kind :cursor
            :steps ((:send (:csi "5;1" #\H) (:text "abcdef") (:csi "5;3" #\H)
                           (:csi "4" #\h) (:text "XYZ") (:csi "4" #\l))
                    (:expect-cursor 5 6)
                    (:via (:grid (:expect-grid (:row 5 "abXYZcdef") (:cursor 5 6)))
                          (:checksum (:expect-grid (:row 5 "abXYZcdef") (:cursor 5 6)))
                          (:cpr (:expect-cursor 5 6))))
            :restore ((:send (:csi "4" #\l))))
          (test :slug :last-column :kind :cursor
            :steps ((:send (:csi "?7" #\h) (:csi "5;999" #\H) (:csi "4" #\h) (:text "x"))
                    (:expect-cursor 5 (:cols))
                    (:send (:text "y") (:csi "4" #\l))
                    (:expect-cursor 6 2)
                    (:via (:grid (:expect-grid (:cell 5 (:cols) "x") (:cell 6 1 "y") (:cursor 6 2)))
                          (:checksum (:expect-grid (:cell 5 (:cols) "x") (:cell 6 1 "y") (:cursor 6 2)))
                          (:cpr (:expect-cursor 6 2))))
            :restore ((:send (:csi "4" #\l))))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Insert mode moves the cursor along as it writes")
                           (:csi "3;1" #\H)
                           (:text "The cursor went to the ] on row 8 and the word \"inserted\" was written")
                           (:csi "4;1" #\H)
                           (:text "in insert mode. Then the terminal was asked where the cursor is.")
                           (:csi "5;1" #\H)
                           (:text "Correct: the word sits between the brackets and the cursor is on the ].")
                           (:csi "8;1" #\H) (:text "In insert mode: [] <- the word goes between the brackets")
                           (:csi "10;1" #\H) (:text "Correct answer:      row 8, column 26"))
                    (:send (:csi "8;18" #\H) (:csi "4" #\h) (:text "inserted"))
                    (:expect-cursor 8 26)
                    (:send (:csi "4" #\l))
                    (:show-observation :at (11 1) :label "Terminal answered:   ")
                    (:send (:csi "13;1" #\H))
                    (:snapshot))
            :restore ((:send (:csi "4" #\l))))))
