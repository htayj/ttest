(behaviour :id ecma-48/edit/ich-inserts-blank-characters :origin :ecma-48 :level 2
  :title "ICH inserts n blank characters at the cursor, shifting the rest of the line right"
  :description "With forward character editing and line-wide editing extent, CSI Pn @ puts the active position and the following Pn-1 positions into the erased state and shifts their previous contents, and what followed, Pn positions to the right; an omitted or empty Pn means 1."
  :plain-title "Opening a gap in a row"
  :explain "A program can open a gap of blank characters at the cursor, pushing the rest of the row to the right. Editors use it when you type in the middle of a line, so that only the shifted part of the line has to move instead of being redrawn."
  :you-should-see "The alphabet was written on the \"Terminal's result\" row and five blanks were inserted in front of the letter J. That row now reads ABCDEFGHI, a five-character gap, then JKLMNOPQRSTUVWXYZ, exactly like the \"Correct result\" row above it. When insertion fails the alphabet is unbroken; when the gap opens in the wrong place or has the wrong width, the two rows no longer line up."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "No emulator of the DEC VT220, the first DEC terminal to offer this ECMA-48 function, is available, so xterm set up to identify as a VT420 stands in for it: a modern reimplementation, not DEC firmware. Neither terminal is the standard itself.")
  :sequences ((:csi "Pn" #\@ :name "ICH"))
  :area :edit :observability (:grid :cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/cursor/cup)
  :sources ((:doc :ecma-48-5 :where "8.3.64 ICH, p. 46")
            (:doc :ecma-48-5 :where "7.2.9 HEM, p. 23")
            (:doc :ecma-48-5 :where "8.3.115 SEE, p. 60")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.11 Editing, Insert Characters (ICH)")
            (:doc :dec-vt510-doc :where "ICH—Insert Character"))
  :status :verified-provisional
  :notes "Only the content is tested. ECMA-48 8.3.64 also moves the active position to the line home position after ICH, while the VT220 and VT510 manuals keep the cursor at the start of the blanks; that disagreement is recorded in the E1 report and the cursor is not checked here. What happens to characters pushed past the end of the line depends on SEE in ECMA-48; DEC's 'they are lost' is dec-vt220's rule. Content is read through the library grid or calibrated DECRQCRA. Xterm checksum reads select the byte recipe, which observes shifted cells rather than stale received-character metadata. On terminals without either content route the demo falls back to a cursor-addressing check solely to capture the picture; the scored content tests remain unobservable there."
  :tests ((test :slug :by-count :kind :grid
            :setup ((:send (:csi "5;1" #\H) (:text "ABCDEFGHIJ")))
            :steps ((:send (:csi "5;3" #\H) (:csi "2" #\@))
                    (:via (:grid (:expect-grid (:row 5 "AB  CDEFGHIJ")))
                          (:checksum (:expect-grid (:row 5 "AB  CDEFGHIJ"))))))
          (test :slug :no-parameter :kind :grid
            :setup ((:send (:csi "5;1" #\H) (:text "ABCDEFGHIJ")))
            :steps ((:send (:csi "5;3" #\H) (:csi "" #\@))
                    (:via (:grid (:expect-grid (:row 5 "AB CDEFGHIJ")))
                          (:checksum (:expect-grid (:row 5 "AB CDEFGHIJ"))))))
          (test :slug :demo :kind :grid
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Opening a gap in a row")
                           (:csi "3;1" #\H) (:text "The alphabet was written on the lower row below, then five blank characters")
                           (:csi "4;1" #\H) (:text "were inserted in front of its letter J, pushing J to Z five columns right.")
                           (:csi "7;1" #\H) (:text "Correct result:      ABCDEFGHI     JKLMNOPQRSTUVWXYZ")
                           (:csi "8;1" #\H) (:text "Terminal's result:   ABCDEFGHIJKLMNOPQRSTUVWXYZ")
                           (:csi "10;1" #\H) (:text "The two lines above should match exactly."))
                    (:send (:csi "8;31" #\H) (:csi "5" #\@))
                    (:via (:grid (:expect-grid (:row 8 "Terminal's result:   ABCDEFGHI     JKLMNOPQRSTUVWXYZ")))
                          (:checksum (:expect-grid (:row 8 "Terminal's result:   ABCDEFGHI     JKLMNOPQRSTUVWXYZ")))
                          (:cpr (:send (:csi "8;31" #\H)) (:expect-cursor 8 31)))
                    (:send (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id ecma-48/edit/dch-deletes-characters :origin :ecma-48 :level 1
  :title "DCH deletes n characters at the cursor, closing the gap from the right"
  :description "With forward character editing and line-wide editing extent, CSI Pn P removes the contents of the active position and the following Pn-1 positions; the characters after them shift left to close the gap and the vacated positions at the other end become erased; an omitted or empty Pn means 1."
  :plain-title "Deleting characters from a row"
  :explain "A program can delete a given number of characters at the cursor, pulling the rest of the row left to close the gap. Editors and shells use it when you press Delete or Backspace in the middle of a line."
  :you-should-see "The alphabet was written on the \"Terminal's result\" row and five characters were deleted starting at its letter J. That row now reads ABCDEFGHI followed directly by OPQRSTUVWXYZ, exactly like the \"Correct result\" row above it. When deletion fails the alphabet is complete; when the wrong number of characters goes, or the gap is not closed, the two rows no longer line up."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "No emulator of the DEC VT102, the first DEC terminal to offer this ECMA-48 function, is available, so xterm set up to identify as a VT420 stands in for it: a modern reimplementation, not DEC firmware. Neither terminal is the standard itself.")
  :sequences ((:csi "Pn" #\P :name "DCH"))
  :area :edit :observability (:grid :cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/cursor/cup)
  :sources ((:doc :ecma-48-5 :where "8.3.26 DCH, p. 38")
            (:doc :ecma-48-5 :where "7.2.9 HEM, p. 23")
            (:doc :ecma-48-5 :where "8.3.115 SEE, p. 60")
            (:doc :vt102-ug :where "Chapter 5, 5.5.2.21 Computer Editing, Delete Character (DCH)")
            (:doc :dec-vt510-doc :where "DCH—Delete Character"))
  :status :verified-provisional
  :notes "Only the content is tested, with nothing on the lines below, so ECMA-48's editing extent (SEE, default: the page) and DEC's line-only extent give the same result. Clamping a count larger than the rest of the line, and the cursor staying put, are DEC rules homed in dec-vt102. Content is read through the library grid or calibrated DECRQCRA. Xterm checksum reads select the byte recipe, which observes shifted cells rather than stale received-character metadata. On terminals without either content route the demo falls back to a cursor-addressing check solely to capture the picture; the scored content tests remain unobservable there."
  :tests ((test :slug :by-count :kind :grid
            :setup ((:send (:csi "5;1" #\H) (:text "ABCDEFGHIJ")))
            :steps ((:send (:csi "5;3" #\H) (:csi "2" #\P))
                    (:via (:grid (:expect-grid (:row 5 "ABEFGHIJ") (:cell 5 10 " ")))
                          (:checksum (:expect-grid (:row 5 "ABEFGHIJ") (:cell 5 10 " "))))))
          (test :slug :no-parameter :kind :grid
            :setup ((:send (:csi "5;1" #\H) (:text "ABCDEFGHIJ")))
            :steps ((:send (:csi "5;3" #\H) (:csi "" #\P))
                    (:via (:grid (:expect-grid (:row 5 "ABDEFGHIJ") (:cell 5 10 " ")))
                          (:checksum (:expect-grid (:row 5 "ABDEFGHIJ") (:cell 5 10 " "))))))
          (test :slug :demo :kind :grid
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Deleting characters from a row")
                           (:csi "3;1" #\H) (:text "The alphabet was written on the lower row below, then five characters were")
                           (:csi "4;1" #\H) (:text "deleted starting at its letter J, pulling O to Z five columns left.")
                           (:csi "7;1" #\H) (:text "Correct result:      ABCDEFGHIOPQRSTUVWXYZ")
                           (:csi "8;1" #\H) (:text "Terminal's result:   ABCDEFGHIJKLMNOPQRSTUVWXYZ")
                           (:csi "10;1" #\H) (:text "The two lines above should match exactly."))
                    (:send (:csi "8;31" #\H) (:csi "5" #\P))
                    (:via (:grid (:expect-grid (:row 8 "Terminal's result:   ABCDEFGHIOPQRSTUVWXYZ")))
                          (:checksum (:expect-grid (:row 8 "Terminal's result:   ABCDEFGHIOPQRSTUVWXYZ")))
                          (:cpr (:send (:csi "8;31" #\H)) (:expect-cursor 8 31)))
                    (:send (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id ecma-48/edit/il-inserts-blank-lines :origin :ecma-48 :level 1
  :title "IL inserts n blank lines at the cursor line, shifting the lines below down"
  :description "With forward line editing and page-wide editing extent, CSI Pn L erases the active line and the following Pn-1 lines after shifting their previous contents, and the lines after them, Pn lines down; lines shifted past the end of the page are removed; an omitted or empty Pn means 1."
  :plain-title "Inserting blank rows"
  :explain "A program can open up a given number of empty rows at the cursor's row, pushing the rows below it down. Editors and mail readers use it to make room for new lines in the middle of the screen without redrawing everything below."
  :you-should-see "Five numbered lines were written on rows 8 to 12 and two blank rows were inserted at row 10. Line 1 and line 2 stay on rows 8 and 9, rows 10 and 11 are empty, and lines 3, 4 and 5 now sit on rows 12, 13 and 14, each still saying the row it was written on. When insertion fails the five lines are still together on rows 8 to 12; when the wrong number of rows opens, the gap has a different height."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "No emulator of the DEC VT102, the first DEC terminal to offer this ECMA-48 function, is available, so xterm set up to identify as a VT420 stands in for it: a modern reimplementation, not DEC firmware. Neither terminal is the standard itself.")
  :sequences ((:csi "Pn" #\L :name "IL"))
  :area :edit :observability (:grid :checksum) :encoding-axis :any :detection :none
  :assumes (ecma-48/cursor/cup)
  :sources ((:doc :ecma-48-5 :where "8.3.67 IL, p. 47")
            (:doc :ecma-48-5 :where "7.2.19 VEM, p. 25")
            (:doc :ecma-48-5 :where "8.3.115 SEE, p. 60")
            (:doc :vt102-ug :where "Chapter 5, 5.5.2.21 Computer Editing, Insert Line (IL)")
            (:doc :dec-vt510-doc :where "IL—Insert Line"))
  :status :verified-provisional
  :notes "Only the content is tested, from column 1 and without scrolling margins. Where the cursor ends up (ECMA-48: the line home position; the VT220 manual: the first column; the VT102 user guide: unchanged) is a DEC cursor-side rule homed in dec-vt102, and IL inside or outside the scrolling margins is dec-vt102's too."
  :tests ((test :slug :by-count :kind :grid
            :setup ((:send (:csi "3;1" #\H) (:text "one") (:csi "4;1" #\H) (:text "two") (:csi "5;1" #\H) (:text "three") (:csi "6;1" #\H) (:text "four")))
            :steps ((:send (:csi "4;1" #\H) (:csi "2" #\L))
                    (:expect-grid (:row 3 "one") (:row 4 "") (:row 5 "") (:row 6 "two") (:row 7 "three") (:row 8 "four"))))
          (test :slug :no-parameter :kind :grid
            :setup ((:send (:csi "3;1" #\H) (:text "one") (:csi "4;1" #\H) (:text "two") (:csi "5;1" #\H) (:text "three") (:csi "6;1" #\H) (:text "four")))
            :steps ((:send (:csi "4;1" #\H) (:csi "" #\L))
                    (:expect-grid (:row 3 "one") (:row 4 "") (:row 5 "two") (:row 6 "three") (:row 7 "four"))))
          (test :slug :demo :kind :grid
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Inserting blank rows")
                           (:csi "3;1" #\H) (:text "Five numbered lines were written on rows 8 to 12, then two blank rows were")
                           (:csi "4;1" #\H) (:text "inserted at row 10. Lines 3, 4 and 5 should have moved two rows down.")
                           (:csi "6;1" #\H) (:text "Correct result: line 1, line 2, two empty rows, then lines 3, 4 and 5.")
                           (:csi "8;1" #\H) (:text "line 1 (written on row 8)")
                           (:csi "9;1" #\H) (:text "line 2 (written on row 9)")
                           (:csi "10;1" #\H) (:text "line 3 (written on row 10)")
                           (:csi "11;1" #\H) (:text "line 4 (written on row 11)")
                           (:csi "12;1" #\H) (:text "line 5 (written on row 12)"))
                    (:send (:csi "10;1" #\H) (:csi "2" #\L))
                    (:expect-grid (:row 9 "line 2 (written on row 9)") (:row 10 "") (:row 11 "") (:row 12 "line 3 (written on row 10)") (:row 14 "line 5 (written on row 12)"))
                    (:send (:csi "18;1" #\H) (:text "The empty rows should be rows 10 and 11, right below line 2.") (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id ecma-48/edit/dl-deletes-lines :origin :ecma-48 :level 1
  :title "DL deletes n lines at the cursor line, pulling the lines below up"
  :description "With forward line editing and page-wide editing extent, CSI Pn M removes the active line and the following Pn-1 lines; the lines after them shift up to close the gap and Pn erased lines appear at the end of the page; an omitted or empty Pn means 1."
  :plain-title "Deleting rows"
  :explain "A program can delete a given number of rows starting at the cursor's row, pulling the rows below it up and leaving empty rows at the bottom. Editors and mail readers use it to remove lines from the middle of the screen without redrawing everything below."
  :you-should-see "Seven numbered lines were written on rows 8 to 14 and two rows were deleted at row 10. Lines 1 and 2 stay on rows 8 and 9, lines 3 and 4 are gone, and lines 5, 6 and 7 now sit on rows 10, 11 and 12, each still saying the row it was written on; rows 13 and 14 are empty. When deletion fails, lines 3 and 4 are still there; when the wrong number of rows goes, a different line follows line 2."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "No emulator of the DEC VT102, the first DEC terminal to offer this ECMA-48 function, is available, so xterm set up to identify as a VT420 stands in for it: a modern reimplementation, not DEC firmware. Neither terminal is the standard itself.")
  :sequences ((:csi "Pn" #\M :name "DL"))
  :area :edit :observability (:grid :checksum) :encoding-axis :any :detection :none
  :assumes (ecma-48/cursor/cup)
  :sources ((:doc :ecma-48-5 :where "8.3.32 DL, p. 39")
            (:doc :ecma-48-5 :where "7.2.19 VEM, p. 25")
            (:doc :ecma-48-5 :where "8.3.115 SEE, p. 60")
            (:doc :vt102-ug :where "Chapter 5, 5.5.2.21 Computer Editing, Delete Line (DL)")
            (:doc :dec-vt510-doc :where "DL—Delete Line"))
  :status :verified-provisional
  :notes "Only the content is tested, from column 1 and without scrolling margins. Where the cursor ends up (ECMA-48: the line home position; the VT220 manual: the first column; the VT102 user guide: unchanged) is a DEC cursor-side rule homed in dec-vt102, and DL inside or outside the scrolling margins is dec-vt102's too."
  :tests ((test :slug :by-count :kind :grid
            :setup ((:send (:csi "3;1" #\H) (:text "one") (:csi "4;1" #\H) (:text "two") (:csi "5;1" #\H) (:text "three") (:csi "6;1" #\H) (:text "four")))
            :steps ((:send (:csi "4;1" #\H) (:csi "2" #\M))
                    (:expect-grid (:row 3 "one") (:row 4 "four") (:row 5 "") (:row 6 ""))))
          (test :slug :no-parameter :kind :grid
            :setup ((:send (:csi "3;1" #\H) (:text "one") (:csi "4;1" #\H) (:text "two") (:csi "5;1" #\H) (:text "three") (:csi "6;1" #\H) (:text "four")))
            :steps ((:send (:csi "4;1" #\H) (:csi "" #\M))
                    (:expect-grid (:row 3 "one") (:row 4 "three") (:row 5 "four") (:row 6 ""))))
          (test :slug :demo :kind :grid
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Deleting rows")
                           (:csi "3;1" #\H) (:text "Seven numbered lines were written on rows 8 to 14, then two rows were deleted")
                           (:csi "4;1" #\H) (:text "at row 10. Lines 3 and 4 should be gone, and line 5 should now be on row 10.")
                           (:csi "6;1" #\H) (:text "Correct result: lines 1, 2, 5, 6 and 7 on rows 8 to 12, then empty rows.")
                           (:csi "8;1" #\H) (:text "line 1 (written on row 8)")
                           (:csi "9;1" #\H) (:text "line 2 (written on row 9)")
                           (:csi "10;1" #\H) (:text "line 3 (written on row 10)")
                           (:csi "11;1" #\H) (:text "line 4 (written on row 11)")
                           (:csi "12;1" #\H) (:text "line 5 (written on row 12)")
                           (:csi "13;1" #\H) (:text "line 6 (written on row 13)")
                           (:csi "14;1" #\H) (:text "line 7 (written on row 14)"))
                    (:send (:csi "10;1" #\H) (:csi "2" #\M))
                    (:expect-grid (:row 9 "line 2 (written on row 9)") (:row 10 "line 5 (written on row 12)") (:row 12 "line 7 (written on row 14)") (:row 13 "") (:row 14 ""))
                    (:send (:csi "18;1" #\H) (:text "Line 5 should be right below line 2, and rows 13 and 14 should be empty.") (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id ecma-48/edit/irm-inserts-written-characters :origin :ecma-48 :level 1
  :title "With IRM set, written characters are inserted at the cursor instead of replacing"
  :description "CSI 4 h sets the insertion replacement mode to INSERT: each graphic character is inserted at the active position and what was there shifts right. CSI 4 l returns to REPLACE, where a character overwrites the one at the active position."
  :plain-title "Typing in insert mode"
  :explain "A terminal can be switched between overwriting text, like a typewriter, and inserting it, where whatever is under the cursor moves right to make room. Some editors and line editors switch insert mode on so that typing in the middle of a line does not destroy the rest of it."
  :you-should-see "The alphabet was written on the \"Terminal's result\" row, insert mode was switched on, and the digits 123 were written at its letter K. That row now reads ABCDEFGHIJ123KLMNOPQRSTUVWXYZ, exactly like the \"Correct result\" row above it. A terminal without insert mode writes the digits over K, L and M instead, so the row shows ABCDEFGHIJ123NOPQRSTUVWXYZ and is three letters short."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "No emulator of the DEC VT102, the first DEC terminal to offer this ECMA-48 function, is available, so xterm set up to identify as a VT420 stands in for it: a modern reimplementation, not DEC firmware. Neither terminal is the standard itself.")
  :sequences ((:csi "4" #\h :name "IRM"))
  :area :edit :observability (:grid :cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/cursor/cup)
  :sources ((:doc :ecma-48-5 :where "7.2.10 IRM, p. 24")
            (:doc :vt102-ug :where "Chapter 5, 5.5.2.22 Inserting and Replacing Characters")
            (:doc :dec-vt510-doc :where "IRM—Insert/Replace Mode"))
  :status :verified-provisional
  :notes "Only the content is tested, in the middle of a row. Characters pushed off the end of the line being lost, and IRM being reset by RIS or DECSTR, are DEC rules homed in dec-vt102. Every test switches insert mode off again afterwards, independently of the common per-test reset. Content is read through the library grid or calibrated DECRQCRA. Xterm checksum reads select the byte recipe, which observes shifted cells rather than stale received-character metadata. On terminals without either content route the demo falls back to a cursor-addressing check solely to capture the picture; the scored content tests remain unobservable there."
  :tests ((test :slug :insert :kind :grid
            :setup ((:send (:csi "5;1" #\H) (:text "ABCDEFGHIJ")))
            :steps ((:send (:csi "4" #\h) (:csi "5;3" #\H) (:text "xy") (:csi "4" #\l))
                    (:via (:grid (:expect-grid (:row 5 "ABxyCDEFGHIJ")))
                          (:checksum (:expect-grid (:row 5 "ABxyCDEFGHIJ")))))
            :restore ((:send (:csi "4" #\l))))
          (test :slug :reset-replaces :kind :grid
            :setup ((:send (:csi "5;1" #\H) (:text "ABCDEFGHIJ")))
            :steps ((:send (:csi "4" #\h) (:csi "4" #\l) (:csi "5;3" #\H) (:text "xy"))
                    (:via (:grid (:expect-grid (:row 5 "ABxyEFGHIJ")))
                          (:checksum (:expect-grid (:row 5 "ABxyEFGHIJ")))))
            :restore ((:send (:csi "4" #\l))))
          (test :slug :demo :kind :grid
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Typing in insert mode")
                           (:csi "3;1" #\H) (:text "The alphabet was written on the lower row below, then insert mode was")
                           (:csi "4;1" #\H) (:text "switched on and the digits 123 were typed at its letter K.")
                           (:csi "7;1" #\H) (:text "Correct result:      ABCDEFGHIJ123KLMNOPQRSTUVWXYZ")
                           (:csi "8;1" #\H) (:text "Terminal's result:   ABCDEFGHIJKLMNOPQRSTUVWXYZ")
                           (:csi "10;1" #\H) (:text "The two lines above should match exactly."))
                    (:send (:csi "4" #\h) (:csi "8;32" #\H) (:text "123") (:csi "4" #\l))
                    (:via (:grid (:expect-grid (:row 8 "Terminal's result:   ABCDEFGHIJ123KLMNOPQRSTUVWXYZ")))
                          (:checksum (:expect-grid (:row 8 "Terminal's result:   ABCDEFGHIJ123KLMNOPQRSTUVWXYZ")))
                          (:cpr (:send (:csi "8;32" #\H)) (:expect-cursor 8 32)))
                    (:send (:csi "22;1" #\H))
                    (:snapshot))
            :restore ((:send (:csi "4" #\l))))))
