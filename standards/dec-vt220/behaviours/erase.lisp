(behaviour :id dec-vt220/erase/decsed-skips-protected-cells :origin :dec-vt220
  :title "DECSED erases only characters not protected by DECSCA"
  :description "CSI ? Ps J erases, in the area ED Ps would erase (0 cursor to end of screen, 1 start of screen to cursor, 2 whole screen), only the characters written while DECSCA was 0 or 2; characters written with DECSCA 1 stay."
  :plain-title "Selective erase of the screen spares protected text"
  :explain "A program can mark text as protected as it writes it, for example the labels of a form, and later ask the terminal to erase everything else on the screen. This lets a form-filling program clear the user's answers in one step while the labels stay on screen."
  :you-should-see "The title, the explanation and the form labels \"Name:\" and \"City:\" were written as protected text; the answers after them were written unprotected. Then the whole screen was selectively erased. Everything protected is still there and the answers are gone, so the two labels stand alone with nothing after the colons. If the answers \"Ada Lovelace\" and \"London\" are still visible, the terminal ignored the selective erase; if the screen is blank, it erased the protected text too."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT220 emulator runs here without ROMs, and reading back what is on the screen needs the VT420's checksum report, so this is xterm configured as a VT420 (decTerminalID 420), not DEC VT220 firmware.")
  :sequences ((:csi "?Ps" #\J :name "DECSED") (:csi "Ps\"" #\q :name "DECSCA"))
  :area :erase :level 2 :observability (:grid :checksum) :encoding-axis :any :detection :none
  :sources ((:doc :dec-vt220-doc :where "Chapter 4, 4.12 Erasing, Selective Erase In Display (DECSED)")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.9.2 Select Character Attributes (DECSCA)")
            (:doc :dec-std-070 :where "Chapter 5, SELECTIVE ERASE IN DISPLAY DECSED, p. 5-162")
            (:doc :dec-vt510-doc :where "DECSED—Selective Erase in Display")
            (:doc :ctlseqs :where "CSI ? Ps J"))
  :status :verified-provisional
  :tests ((test :slug :below :kind :grid
            :steps ((:send (:csi "2;1" #\H) (:text "zz")
                           (:csi "3;1" #\H) (:text "ab") (:csi "1\"" #\q) (:text "CD") (:csi "0\"" #\q) (:text "ef")
                           (:csi "4;1" #\H) (:text "gh")
                           (:csi "3;2" #\H) (:csi "?" #\J))
                    (:expect-grid (:row 2 "zz") (:cell 3 1 "a") (:cell 3 2 " ") (:cell 3 3 "C" :attrs (:protected)) (:cell 3 4 "D" :attrs (:protected))
                                  (:cell 3 5 " ") (:cell 3 6 " ") (:row 4 ""))))
          (test :slug :above :kind :grid
            :steps ((:send (:csi "2;1" #\H) (:text "zz")
                           (:csi "3;1" #\H) (:text "ab") (:csi "1\"" #\q) (:text "CD") (:csi "0\"" #\q) (:text "ef")
                           (:csi "4;1" #\H) (:text "gh")
                           (:csi "3;5" #\H) (:csi "?1" #\J))
                    (:expect-grid (:row 2 "") (:cell 3 1 " ") (:cell 3 2 " ") (:cell 3 3 "C" :attrs (:protected)) (:cell 3 4 "D" :attrs (:protected))
                                  (:cell 3 5 " ") (:cell 3 6 "f") (:row 4 "gh"))))
          (test :slug :all :kind :grid
            :steps ((:send (:csi "2;1" #\H) (:text "zz")
                           (:csi "3;1" #\H) (:text "ab") (:csi "2\"" #\q) (:text "cd") (:csi "1\"" #\q) (:text "EF")
                           (:csi "0\"" #\q)
                           (:csi "4;1" #\H) (:text "gh")
                           (:csi "?2" #\J))
                    (:expect-grid (:row 2 "") (:cell 3 1 " ") (:cell 3 4 " ") (:cell 3 5 "E" :attrs (:protected)) (:cell 3 6 "F" :attrs (:protected))
                                  (:row 4 ""))))
          (test :slug :demo :kind :grid
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1\"" #\q)
                           (:csi "1;1" #\H) (:text "Selective erase of the screen spares protected text")
                           (:csi "3;1" #\H)
                           (:text "The labels below were written protected, the answers unprotected; then")
                           (:csi "4;1" #\H)
                           (:text "the whole screen was selectively erased. The answers must be gone.")
                           (:csi "6;1" #\H) (:text "Name:")
                           (:csi "7;1" #\H) (:text "City:")
                           (:csi "0\"" #\q)
                           (:csi "6;7" #\H) (:text "Ada Lovelace")
                           (:csi "7;7" #\H) (:text "London")
                           (:csi "?2" #\J))
                    (:expect-grid (:cell 1 1 "S" :attrs (:protected)) (:cell 6 1 "N" :attrs (:protected))
                                  (:cell 6 5 ":" :attrs (:protected)) (:cell 6 7 " ") (:cell 6 18 " ")
                                  (:cell 7 1 "C" :attrs (:protected)) (:cell 7 7 " ") (:cell 7 12 " "))
                    (:send (:csi "9;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt220/erase/decsel-skips-protected-cells :origin :dec-vt220
  :title "DECSEL erases only characters on the line not protected by DECSCA"
  :description "CSI ? Ps K erases, in the part of the cursor's line EL Ps would erase (0 cursor to end, 1 start to cursor, 2 whole line), only the characters written while DECSCA was 0 or 2; protected characters and the other lines are untouched."
  :plain-title "Selective erase of a line spares protected text"
  :explain "Like selective erase of the screen, but limited to the line the cursor is on: unprotected text on that line disappears, protected text on it stays, and other lines are not touched. A form-filling program uses it to clear one answer field without redrawing its label."
  :you-should-see "Rows 6 and 7 each hold a protected label and an unprotected answer. Only row 6 was selectively erased. Row 6 must show just \"Name:\" and the protected \"(required)\" after the gap where the answer was; row 7 must still read \"City: London\", because erasing a line must not touch other lines. If \"Ada Lovelace\" is still on row 6, the erase did nothing; if \"Name:\" or \"(required)\" is gone, it erased protected text; if \"London\" is gone, it erased more than one line."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT220 emulator runs here without ROMs, and reading back what is on the screen needs the VT420's checksum report, so this is xterm configured as a VT420 (decTerminalID 420), not DEC VT220 firmware.")
  :sequences ((:csi "?Ps" #\K :name "DECSEL") (:csi "Ps\"" #\q :name "DECSCA"))
  :area :erase :level 2 :observability (:grid :checksum) :encoding-axis :any :detection :none
  :sources ((:doc :dec-vt220-doc :where "Chapter 4, 4.12 Erasing, Selective Erase In Line (DECSEL)")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.9.2 Select Character Attributes (DECSCA)")
            (:doc :dec-std-070 :where "Chapter 5, SELECTIVE ERASE IN LINE DECSEL, p. 5-159")
            (:doc :dec-vt510-doc :where "DECSEL—Selective Erase in Line")
            (:doc :ctlseqs :where "CSI ? Ps K"))
  :status :verified-provisional
  :tests ((test :slug :to-end :kind :grid
            :steps ((:send (:csi "3;1" #\H) (:text "ab") (:csi "1\"" #\q) (:text "CD") (:csi "0\"" #\q) (:text "ef")
                           (:csi "4;1" #\H) (:text "gh")
                           (:csi "3;2" #\H) (:csi "?" #\K))
                    (:expect-grid (:cell 3 1 "a") (:cell 3 2 " ") (:cell 3 3 "C" :attrs (:protected)) (:cell 3 4 "D" :attrs (:protected))
                                  (:cell 3 5 " ") (:cell 3 6 " ") (:row 4 "gh"))))
          (test :slug :from-start :kind :grid
            :steps ((:send (:csi "3;1" #\H) (:text "ab") (:csi "1\"" #\q) (:text "CD") (:csi "0\"" #\q) (:text "ef")
                           (:csi "3;5" #\H) (:csi "?1" #\K))
                    (:expect-grid (:cell 3 1 " ") (:cell 3 2 " ") (:cell 3 3 "C" :attrs (:protected)) (:cell 3 4 "D" :attrs (:protected))
                                  (:cell 3 5 " ") (:cell 3 6 "f"))))
          (test :slug :whole-line :kind :grid
            :steps ((:send (:csi "2;1" #\H) (:text "zz")
                           (:csi "3;1" #\H) (:text "ab") (:csi "1\"" #\q) (:text "CD") (:csi "2\"" #\q) (:text "ef")
                           (:csi "3;4" #\H) (:csi "?2" #\K))
                    (:expect-grid (:row 2 "zz") (:cell 3 1 " ") (:cell 3 2 " ") (:cell 3 3 "C" :attrs (:protected)) (:cell 3 4 "D" :attrs (:protected))
                                  (:cell 3 5 " ") (:cell 3 6 " "))))
          (test :slug :demo :kind :grid
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Selective erase of a line spares protected text")
                           (:csi "3;1" #\H)
                           (:text "Labels and \"(required)\" were written protected, answers unprotected;")
                           (:csi "4;1" #\H)
                           (:text "then only row 6 was selectively erased. Row 7 must keep its answer.")
                           (:csi "1\"" #\q)
                           (:csi "6;1" #\H) (:text "Name:")
                           (:csi "6;30" #\H) (:text "(required)")
                           (:csi "7;1" #\H) (:text "City:")
                           (:csi "0\"" #\q)
                           (:csi "6;7" #\H) (:text "Ada Lovelace")
                           (:csi "7;7" #\H) (:text "London")
                           (:csi "6;1" #\H) (:csi "?2" #\K))
                    (:expect-grid (:cell 6 1 "N" :attrs (:protected)) (:cell 6 5 ":" :attrs (:protected))
                                  (:cell 6 7 " ") (:cell 6 18 " ") (:cell 6 30 "(" :attrs (:protected))
                                  (:cell 7 1 "C" :attrs (:protected)) (:cell 7 7 "L") (:cell 7 12 "n"))
                    (:send (:csi "9;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt220/erase/ed-and-el-ignore-protection :origin :dec-vt220
  :title "ED and EL erase characters protected by DECSCA"
  :description "The DECSCA protection attribute only restrains the selective erases DECSED and DECSEL; ordinary ED and EL erase protected characters like any others."
  :plain-title "Ordinary erasing removes protected text too"
  :explain "Protecting text only shields it from the special \"selective\" erase. The ordinary erase-line and erase-screen commands must still remove everything, protected or not, so a program can always wipe the screen clean."
  :you-should-see "Rows 6 and 8 held protected text. Row 6 was erased with an ordinary erase-line and everything from row 8 down with an ordinary erase-screen; both must be empty now, and only the title and the explanation remain. If you can read \"PROTECTED TEXT\" on row 6 or row 8, the terminal let the protection block an ordinary erase."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT220 emulator runs here without ROMs, and reading back what is on the screen needs the VT420's checksum report, so this is xterm configured as a VT420 (decTerminalID 420), not DEC VT220 firmware.")
  :sequences ((:csi "Ps\"" #\q :name "DECSCA") (:csi "Ps" #\J :name "ED") (:csi "Ps" #\K :name "EL"))
  :area :erase :level 2 :observability (:grid :checksum) :encoding-axis :any :detection :none
  :sources ((:doc :dec-vt220-doc :where "Chapter 4, 4.9.2 Select Character Attributes (DECSCA)")
            (:doc :dec-std-070 :where "Chapter 5, ERASE IN DISPLAY ED, p. 5-156")
            (:doc :dec-std-070 :where "Chapter 5, ERASE IN LINE EL, p. 5-154")
            (:doc :dec-vt510-doc :where "DECSCA—Select Character Protection Attribute")
            (:doc :ctlseqs :where "CSI Ps \" q"))
  :status :verified-provisional
  :notes "The VT220 manual says DECSCA marks characters as not erasable \"by DECSEL/DECSED\" only, and STD 070's ED and EL set every position in their range to the empty state (empty character, rendition and attribute) with no protection test. ECMA-48's ERM/SPA guarded areas are a different mechanism and are not involved."
  :tests ((test :slug :el :kind :grid
            :steps ((:send (:csi "3;1" #\H) (:csi "1\"" #\q) (:text "PROT") (:csi "0\"" #\q)
                           (:csi "3;1" #\H) (:csi "2" #\K))
                    (:expect-grid (:row 3 ""))))
          (test :slug :ed :kind :grid
            :steps ((:send (:csi "3;1" #\H) (:csi "1\"" #\q) (:text "PROT")
                           (:csi "4;1" #\H) (:text "MORE") (:csi "0\"" #\q)
                           (:csi "3;1" #\H) (:csi "" #\J))
                    (:expect-grid (:row 3 "") (:row 4 ""))))
          (test :slug :demo :kind :grid
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Ordinary erasing removes protected text too")
                           (:csi "3;1" #\H)
                           (:text "Rows 6 and 8 held protected text. Row 6 got an ordinary erase-line and")
                           (:csi "4;1" #\H)
                           (:text "row 8 onwards an ordinary erase-screen: both rows must now be empty.")
                           (:csi "1\"" #\q)
                           (:csi "6;1" #\H) (:text "PROTECTED TEXT on row 6 must be erased")
                           (:csi "8;1" #\H) (:text "PROTECTED TEXT on row 8 must be erased")
                           (:csi "0\"" #\q)
                           (:csi "6;1" #\H) (:csi "2" #\K)
                           (:csi "8;1" #\H) (:csi "" #\J))
                    (:expect-grid (:row 6 "") (:row 8 ""))
                    (:send (:csi "10;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt220/erase/decsc-saves-protection-state :origin :dec-vt220
  :title "DECSC saves and DECRC restores the DECSCA protection state"
  :description "The selective-erase attribute in effect is part of the state DECSC saves; after DECRC, characters are written protected or erasable as they would have been when the cursor was saved."
  :plain-title "Saving the cursor also saves whether new text is protected"
  :explain "When a program saves the cursor, the terminal also remembers whether text written next should be protected from selective erasing. Restoring the cursor brings that setting back, so a routine that saves the cursor, writes something elsewhere and restores it does not change how the main program's text is protected."
  :you-should-see "Two words were written after restoring a saved cursor: KEPT on row 6, where protection was on when the cursor was saved, and \"gone\" on row 8, where it was off. After a selective erase of both rows, row 6 must still read KEPT and row 8 must be empty. If KEPT vanished, restoring the cursor did not bring protection back; if \"gone\" is still there, restoring the cursor left protection switched on."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT220 emulator runs here without ROMs, and reading back what is on the screen needs the VT420's checksum report, so this is xterm configured as a VT420 (decTerminalID 420), not DEC VT220 firmware.")
  :sequences ((:csi "Ps\"" #\q :name "DECSCA") (:esc "7" :name "DECSC") (:esc "8" :name "DECRC"))
  :area :erase :level 2 :observability (:grid :checksum) :encoding-axis :any :detection :none
  :assumes (dec-vt220/erase/decsel-skips-protected-cells)
  :sources ((:doc :dec-vt220-doc :where "Chapter 4, 4.7 Cursor Positioning, Save Cursor (DECSC), state of selective erase")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.18.1 Soft Terminal Reset (DECSTR), Table 4-10, Save Cursor State, Selective erase attribute bit write state")
            (:doc :dec-std-070 :where "Chapter 5, SAVE CURSOR DECSC, p. 5-187"))
  :status :verified-provisional
  :tests ((test :slug :protection-restored :kind :grid
            :steps ((:send (:csi "3;1" #\H) (:csi "1\"" #\q) (:esc "7") (:csi "0\"" #\q) (:csi "10;1" #\H)
                           (:esc "8") (:text "abc") (:csi "0\"" #\q)
                           (:csi "3;1" #\H) (:csi "?2" #\K))
                    (:expect-grid (:cell 3 1 "a" :attrs (:protected)) (:cell 3 3 "c" :attrs (:protected))
                                  (:cell 3 4 " "))))
          (test :slug :erasable-restored :kind :grid
            :steps ((:send (:csi "3;1" #\H) (:csi "0\"" #\q) (:esc "7") (:csi "1\"" #\q) (:csi "10;1" #\H)
                           (:esc "8") (:text "abc") (:csi "0\"" #\q)
                           (:csi "3;1" #\H) (:csi "?2" #\K))
                    (:expect-grid (:row 3 ""))))
          (test :slug :demo :kind :grid
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Saving the cursor also saves whether new text is protected")
                           (:csi "3;1" #\H)
                           (:text "KEPT was written after restoring a cursor saved with protection on,")
                           (:csi "4;1" #\H)
                           (:text "\"gone\" after one saved with it off. Rows 6 and 8 were then selectively")
                           (:csi "5;1" #\H)
                           (:text "erased: KEPT must stay and row 8 must be empty.")
                           (:csi "6;1" #\H) (:csi "1\"" #\q) (:esc "7") (:csi "0\"" #\q) (:csi "20;1" #\H)
                           (:esc "8") (:text "KEPT")
                           (:csi "8;1" #\H) (:csi "0\"" #\q) (:esc "7") (:csi "1\"" #\q) (:csi "20;1" #\H)
                           (:esc "8") (:text "gone") (:csi "0\"" #\q)
                           (:csi "6;1" #\H) (:csi "?2" #\K)
                           (:csi "8;1" #\H) (:csi "?2" #\K))
                    (:expect-grid (:cell 6 1 "K" :attrs (:protected)) (:cell 6 4 "T" :attrs (:protected))
                                  (:cell 6 5 " ") (:row 8 ""))
                    (:send (:csi "10;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt220/erase/selective-erase-leaves-cursor-in-place :origin :dec-vt220
  :title "DECSED and DECSEL do not move the cursor"
  :description "Like ED and EL, the selective erases change only character positions; after CSI ? Ps J or CSI ? Ps K the cursor is where it was."
  :plain-title "Selective erasing leaves the cursor where it is"
  :explain "Erasing parts of the screen must not move the cursor: a program that clears the rest of a form field expects to keep typing at the same place afterwards."
  :you-should-see "The cursor was put on the dot after \"cursor here ->\" in row 6, and the rest of the line and then the rest of the screen were selectively erased. A * was written afterwards and should cover the dot. The line \"Terminal answered:\" must match the line above it, \"Correct answer: row 6, column 40\". A terminal whose erase moved the cursor puts the * somewhere else and answers a different position."
  :exemplar (:system :xterm-220 :stand-in t
             :caveat "Stand-in: no VT220 emulator runs here without ROMs (MAME vt240 needs them), so this is xterm configured to identify as a VT220 (decTerminalID 220), not DEC VT220 firmware.")
  :sequences ((:csi "?Ps" #\J :name "DECSED") (:csi "?Ps" #\K :name "DECSEL"))
  :area :erase :level 2 :observability (:cursor :grid) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :dec-vt220-doc :where "Chapter 4, 4.12 Erasing (\"The cursor position does not change when erasing characters or lines\")")
            (:doc :dec-std-070 :where "Chapter 5, SELECTIVE ERASE IN DISPLAY DECSED, p. 5-162")
            (:doc :dec-std-070 :where "Chapter 5, SELECTIVE ERASE IN LINE DECSEL, p. 5-159"))
  :status :verified-provisional
  :tests ((test :slug :decsed :kind :cursor
            :steps ((:send (:csi "7;20" #\H) (:csi "?" #\J))
                    (:expect-cursor 7 20)
                    (:send (:csi "?1" #\J))
                    (:expect-cursor 7 20)
                    (:send (:csi "?2" #\J))
                    (:expect-cursor 7 20)))
          (test :slug :decsel :kind :cursor
            :steps ((:send (:csi "9;33" #\H) (:csi "?" #\K))
                    (:expect-cursor 9 33)
                    (:send (:csi "?1" #\K))
                    (:expect-cursor 9 33)
                    (:send (:csi "?2" #\K))
                    (:expect-cursor 9 33)))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1\"" #\q)
                           (:csi "1;1" #\H) (:text "Selective erasing leaves the cursor where it is")
                           (:csi "3;1" #\H)
                           (:text "The cursor was put on the dot below; the rest of the line and the rest")
                           (:csi "4;1" #\H)
                           (:text "of the screen were selectively erased; then a * was written.")
                           (:csi "6;24" #\H) (:text "cursor here ->")
                           (:csi "6;40" #\H) (:text ".")
                           (:csi "8;1" #\H)
                           (:text "After the erases the terminal was asked where the cursor is.")
                           (:csi "9;1" #\H) (:text "Correct answer:      row 6, column 40")
                           (:csi "0\"" #\q)
                           (:csi "6;40" #\H) (:csi "?" #\K) (:csi "?" #\J))
                    (:expect-cursor 6 40)
                    (:send (:text "*"))
                    (:show-observation :at (10 1) :label "Terminal answered:   ")
                    (:send (:csi "12;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt220/erase/ech-leaves-cursor-in-place :origin :dec-vt220
  :title "ECH erases at the cursor without moving it"
  :description "CSI Pn X erases Pn characters starting at the cursor and leaves the cursor at the first erased position."
  :plain-title "Erasing a few characters leaves the cursor where it is"
  :explain "A program can blank out a few characters starting at the cursor, for example to clear the old contents of a short field before typing new ones. The cursor must stay at the start of the blanked area, so the new text goes where the old one was."
  :you-should-see "Row 6 held 0123456789ABCDEF. The cursor was put on the 4, four characters were erased, and then a * was written. Row 6 must read 0123*   89ABCDEF: the * sits where the 4 was, followed by three blanks. After the * was written the terminal was asked where the cursor is; the line \"Terminal answered:\" must match \"Correct answer: row 6, column 6\", just after the *. A terminal that moved the cursor past the erased characters shows 0123    *9ABCDEF and answers column 10."
  :exemplar (:system :xterm-220 :stand-in t
             :caveat "Stand-in: no VT220 emulator runs here without ROMs (MAME vt240 needs them), so this is xterm configured to identify as a VT220 (decTerminalID 220), not DEC VT220 firmware.")
  :sequences ((:csi "Pn" #\X :name "ECH"))
  :area :erase :level 2 :observability (:cursor :grid) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :dec-vt220-doc :where "Chapter 4, 4.12 Erasing, Erase Character (ECH)")
            (:doc :dec-std-070 :where "Chapter 5, ERASE CHARACTER ECH, p. 5-152")
            (:doc :ecma-48-5 :where "8.3.38 ECH, p. 41"))
  :status :verified-provisional
  :notes "ECMA-48 8.3.38 says only which positions become erased; the VT220 manual adds that the cursor remains in the same position, and STD 070 that the Active Position does not move. The VT510 manual's ECH page says nothing about the cursor, so it is not cited for this rule."
  :tests ((test :slug :cursor :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:csi "3" #\X))
                    (:expect-cursor 5 10)
                    (:send (:csi "" #\X))
                    (:expect-cursor 5 10)
                    (:send (:csi "200" #\X))
                    (:expect-cursor 5 10)))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Erasing a few characters leaves the cursor where it is")
                           (:csi "3;1" #\H)
                           (:text "Row 6 held 0123456789ABCDEF. Four characters were erased starting at")
                           (:csi "4;1" #\H)
                           (:text "the 4, then a * was written. Row 6 must read 0123*   89ABCDEF.")
                           (:csi "6;1" #\H) (:text "0123456789ABCDEF")
                           (:csi "8;1" #\H) (:text "Correct answer:      row 6, column 6")
                           (:csi "6;5" #\H) (:csi "4" #\X) (:text "*"))
                    (:expect-cursor 6 6)
                    (:show-observation :at (9 1) :label "Terminal answered:   ")
                    (:expect-grid (:row 6 "0123*   89ABCDEF"))
                    (:send (:csi "11;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt220/erase/ech-zero-parameter-erases-one :origin :dec-vt220
  :title "ECH with a parameter of 0 erases one character"
  :description "CSI 0 X erases exactly one character, the one at the cursor, as CSI 1 X does."
  :plain-title "Erasing \"zero\" characters erases one"
  :explain "When a program asks to erase zero characters, DEC terminals treat the zero as one and erase the character at the cursor. Programs that compute the count and sometimes produce a zero rely on this being consistent."
  :you-should-see "Row 6 held 0123456789. The cursor was put on the 4 and an erase of \"0\" characters was sent. Row 6 must read 0123 56789: exactly one blank where the 4 was. A terminal that takes zero literally leaves 0123456789 unchanged; one that misreads it may erase more."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT220 emulator runs here without ROMs, and reading back what is on the screen needs the VT420's checksum report, so this is xterm configured as a VT420 (decTerminalID 420), not DEC VT220 firmware.")
  :sequences ((:csi "Pn" #\X :name "ECH"))
  :area :erase :level 2 :observability (:grid :checksum) :encoding-axis :any :detection :none
  :assumes (ecma-48/erase/ech-erases-characters-at-cursor)
  :sources ((:doc :dec-vt220-doc :where "Chapter 4, 4.12 Erasing, Erase Character (ECH)")
            (:doc :dec-std-070 :where "Chapter 5, ERASE CHARACTER ECH, p. 5-152")
            (:doc :dec-vt510-doc :where "ECH—Erase Character, Parameters")
            (:doc :ecma-48-5 :where "8.3.38 ECH, p. 41"))
  :status :verified-provisional
  :notes "ECMA-48 gives only the default (1) for an omitted parameter; 0 meaning 1 is the VT220 manual's rule (\"A parameter of 0 or 1 erases a single character\"), repeated by STD 070 and the VT510 manual. The omitted-parameter case is ecma-48/erase/ech-erases-characters-at-cursor's."
  :tests ((test :slug :zero :kind :grid
            :steps ((:send (:csi "3;1" #\H) (:text "abcdef") (:csi "3;2" #\H) (:csi "0" #\X))
                    (:expect-grid (:row 3 "a cdef"))))
          (test :slug :demo :kind :grid
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Erasing \"zero\" characters erases one")
                           (:csi "3;1" #\H)
                           (:text "Row 6 held 0123456789. With the cursor on the 4, an erase of zero")
                           (:csi "4;1" #\H)
                           (:text "characters was sent. Row 6 must read 0123 56789.")
                           (:csi "6;1" #\H) (:text "0123456789")
                           (:csi "6;5" #\H) (:csi "0" #\X))
                    (:expect-grid (:row 6 "0123 56789"))
                    (:send (:csi "8;1" #\H))
                    (:snapshot)))))
