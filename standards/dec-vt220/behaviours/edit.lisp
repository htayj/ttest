(behaviour :id dec-vt220/edit/ich-leaves-cursor-in-place :origin :dec-vt220
  :title "ICH leaves the cursor at the first inserted blank"
  :description "CSI Pn @ inserts Pn blanks at the cursor and the cursor does not move: it stays at the beginning of the inserted blanks, where ECMA-48 8.3.64 would move it to the line home position."
  :plain-title "Making room for characters leaves the cursor where it is"
  :explain "A program can open a gap of blank spaces at the cursor, pushing the rest of the line to the right, and then type into the gap. That only works if the cursor stays at the start of the gap, which is what DEC terminals do."
  :you-should-see "Row 6 held 0123456789. With the cursor on the 3, a gap of three blanks was opened and then abc was typed. Row 6 must read 012abc3456789: the letters fill the gap exactly. After typing, the terminal was asked where the cursor is; the line \"Terminal answered:\" must match \"Correct answer: row 6, column 7\", just after the c. A terminal that sends the cursor to the start of the line shows abc at the beginning of row 6, followed by the gap and 3456789, and answers column 4."
  :exemplar (:system :xterm-220 :stand-in t
             :caveat "Stand-in: no VT220 emulator runs here without ROMs (MAME vt240 needs them), so this is xterm configured to identify as a VT220 (decTerminalID 220), not DEC VT220 firmware.")
  :sequences ((:csi "Pn" #\@ :name "ICH"))
  :area :edit :level 2 :observability (:cursor :grid) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :dec-vt220-doc :where "Chapter 4, 4.11 Editing, Insert Characters (ICH)")
            (:doc :dec-std-070 :where "Chapter 5, INSERT CHARACTER ICH, Note 3, p. 5-142")
            (:doc :dec-vt510-doc :where "ICH—Insert Character, Description")
            (:doc :ecma-48-5 :where "8.3.64 ICH, p. 46"))
  :status :verified-provisional
  :notes "A DEC concrete choice that departs from ECMA-48 5th edition 8.3.64, which moves the active position to the line home position after ICH; STD 070 Note 3 says the Active Position is not affected. The content side (blanks inserted, the rest shifted right, characters pushed past the margin lost) is ECMA-48's and belongs in ecma-48/edit. The demo checks only the cursor: on xterm 412 a DECRQCRA readback of a row after ICH does not match the picture (it sums the row as if only the cell at the cursor had been blanked and nothing shifted), so a content check there would misreport the row; the picture shows the content."
  :tests ((test :slug :cursor :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:csi "3" #\@))
                    (:expect-cursor 5 10)
                    (:send (:csi "" #\@))
                    (:expect-cursor 5 10)
                    (:send (:csi "200" #\@))
                    (:expect-cursor 5 10)))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Making room for characters leaves the cursor where it is")
                           (:csi "3;1" #\H)
                           (:text "Row 6 held 0123456789. With the cursor on the 3, a gap of three blanks")
                           (:csi "4;1" #\H)
                           (:text "was opened and abc typed into it. Row 6 must read 012abc3456789.")
                           (:csi "6;1" #\H) (:text "0123456789")
                           (:csi "8;1" #\H) (:text "Correct answer:      row 6, column 7")
                           (:csi "6;4" #\H) (:csi "3" #\@) (:text "abc"))
                    (:expect-cursor 6 7)
                    (:show-observation :at (9 1) :label "Terminal answered:   ")
                    (:send (:csi "11;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt220/edit/ich-zero-parameter-inserts-one :origin :dec-vt220
  :title "ICH with a parameter of 0 inserts one blank"
  :description "CSI 0 @ inserts exactly one blank at the cursor, as CSI 1 @ does, shifting the rest of the line one column to the right."
  :plain-title "Making room for \"zero\" characters makes room for one"
  :explain "When a program asks the terminal to open a gap of zero characters, DEC terminals treat the zero as one and open a one-character gap. Programs that compute the size of the gap rely on this being consistent."
  :you-should-see "Row 6 held 0123456789. With the cursor on the 4, a gap of \"0\" characters was opened. Row 6 must read 0123 456789: one blank before the 4, and the line one character longer. A terminal that takes zero literally leaves 0123456789 unchanged."
  :exemplar (:system :ghostty-vt :stand-in t
             :caveat "Stand-in: no VT220 emulator runs here without ROMs, and xterm's checksum report misreads a line after an insertion, so this is ttest's drawing of the screen of libghostty-vt (Ghostty's terminal library), not DEC VT220 firmware and not a screenshot.")
  :sequences ((:csi "Pn" #\@ :name "ICH"))
  :area :edit :level 2 :observability (:grid) :encoding-axis :any :detection :none
  :assumes (ecma-48/edit/ich-inserts-blank-characters)
  :sources ((:doc :dec-vt220-doc :where "Chapter 4, 4.11 Editing, Insert Characters (ICH)")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.11 Editing (\"If you select no parameter or a parameter value of 0, the terminal assumes a parameter value of 1\")")
            (:doc :dec-std-070 :where "Chapter 5, INSERT CHARACTER ICH, p. 5-142")
            (:doc :ecma-48-5 :where "8.3.64 ICH, p. 46"))
  :status :verified-provisional
  :notes "ECMA-48 gives only the default (1) for an omitted parameter; 0 meaning 1 is the VT220 manual's rule (\"A parameter of 0 or 1 inserts one blank character\"), repeated by STD 070 (\"A parameter value of zero or one causes a single empty character to be inserted\"). The omitted-parameter case is ecma-48/edit/ich-inserts-blank-characters's. Grid route only: on xterm 412 a DECRQCRA readback of a row after ICH does not match the picture (it sums the row as if only the cell at the cursor had been blanked and nothing shifted; observed in the 2026-11-15 xterm-420 run, where the screenshot showed 0123 456789 and the checksum read 0123 56789), so the checksum route would report a false failure."
  :tests ((test :slug :zero :kind :grid
            :steps ((:send (:csi "3;1" #\H) (:text "abcdef") (:csi "3;2" #\H) (:csi "0" #\@))
                    (:via (:grid (:expect-grid (:row 3 "a bcdef"))))))
          (test :slug :demo :kind :grid
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Making room for \"zero\" characters makes room for one")
                           (:csi "3;1" #\H)
                           (:text "Row 6 held 0123456789. With the cursor on the 4, a gap of zero")
                           (:csi "4;1" #\H)
                           (:text "characters was opened. Row 6 must read 0123 456789.")
                           (:csi "6;1" #\H) (:text "0123456789")
                           (:csi "6;5" #\H) (:csi "0" #\@))
                    (:via (:grid (:expect-grid (:row 6 "0123 456789"))))
                    (:send (:csi "8;1" #\H))
                    (:snapshot)))))
