(behaviour :id ecma-48/cursor/cup :origin :ecma-48
  :title "CUP moves the cursor to the addressed line and column"
  :description "CSI Pl ; Pc H places the active position on line Pl and column Pc, both counted from 1 at the top-left corner of the screen."
  :plain-title "Jumping the cursor to a row and column"
  :explain "A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. Full-screen programs such as text editors, file managers and status bars depend on it to put each piece of text exactly where it belongs."
  :you-should-see "A rectangular frame with + corners, - along the top and bottom and | down both sides, with the sentence \"This line should be inside the box\" inside it, and the cursor resting in the gap of the brackets at the end of \"The cursor should rest between these brackets: [ ]\". When jumps go to the wrong place the frame comes out broken or scattered, the sentence lands outside it, and the cursor sits somewhere else."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows. The VT100 is the first widely used implementer of these ECMA-48 / ANSI X3.64 functions, not the standard itself.")
  :sequences ((:csi "Pl;Pc" #\H :name "CUP"))
  :area :cursor :observability (:cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :ecma-48-5 :where "8.3.21 CUP, p. 36")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, CUP")
            (:doc :ctlseqs :where "CSI Ps ; Ps H"))
  :status :verified
  :tests ((test :slug :positions :kind :cursor
            :steps ((:send (:csi "3;7" #\H))
                    (:expect-cursor 3 7)
                    (:send (:csi "10;20" #\H))
                    (:expect-cursor 10 20)
                    (:send (:csi "1;1" #\H))
                    (:expect-cursor 1 1)))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Jumping the cursor to a row and column")
                           (:csi "3;1" #\H)
                           (:text "Each corner and side of the frame below was drawn after a jump to it.")
                           (:csi "5;20" #\H) (:text "+") (:repeat 39 (:text "-")) (:text "+")
                           (:csi "6;20" #\H) (:text "|") (:csi "6;60" #\H) (:text "|")
                           (:csi "7;20" #\H) (:text "|") (:csi "7;60" #\H) (:text "|")
                           (:csi "8;20" #\H) (:text "|") (:csi "8;60" #\H) (:text "|")
                           (:csi "9;20" #\H) (:text "|") (:csi "9;60" #\H) (:text "|")
                           (:csi "10;20" #\H) (:text "|") (:csi "10;60" #\H) (:text "|")
                           (:csi "11;20" #\H) (:text "+") (:repeat 39 (:text "-")) (:text "+")
                           (:csi "8;24" #\H) (:text "This line should be inside the box")
                           (:csi "13;1" #\H)
                           (:text "If the jumps work, the frame is a clean rectangle with the sentence inside.")
                           (:csi "14;1" #\H) (:text "The cursor should rest between these brackets: [ ]"))
                    (:send (:csi "11;60" #\H))
                    (:expect-cursor 11 60)
                    (:send (:csi "14;49" #\H))
                    (:expect-cursor 14 49)
                    (:snapshot)))))

(behaviour :id ecma-48/cursor/cup-default-parameters :origin :ecma-48
  :title "CUP treats an omitted or empty parameter as 1"
  :description "When either CUP parameter is missing or empty, the terminal uses its default of 1, so CSI H homes the cursor and CSI 6 H goes to column 1 of line 6."
  :plain-title "Leaving out the row or column of a cursor jump"
  :explain "When a program leaves a number out of a cursor jump, the terminal uses 1 in its place: with no numbers at all the cursor goes to the top-left corner, and with no column it goes to column 1. Programs and terminal libraries send these short forms all the time, for example to return to the top-left corner before redrawing the screen."
  :you-should-see "On the top row the letters A and B sit in columns 1 and 7, each covering the dot that marked its place, and the letters C and D sit at the start of rows 10 and 12, covering their dots. A legend explains each jump, and the line \"Letters that land here missed their jump:\" has nothing after the colon. When a missing number is not taken as 1, a dot stays visible and its letter turns up somewhere else, often after that line."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows. The VT100 is the first widely used implementer of these ECMA-48 / ANSI X3.64 functions, not the standard itself.")
  :sequences ((:csi "Pl;Pc" #\H :name "CUP"))
  :area :cursor :observability (:cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :ecma-48-5 :where "8.3.21 CUP, p. 36")
            (:doc :ecma-48-5 :where "5.4.2 Parameter string format, e, g, h, p. 12")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, CUP")
            (:doc :dec-std-070 :where "Chapter 5, 5.4.4, CURSOR POSITION (CUP)"))
  :status :verified
  :notes "ECMA-48 fifth edition 5.4.2 distinguishes an empty substring (default) from numeric zero; it does not make zero mean one. Annex F.4.2 ZDM, pp. 87-88, confirms this was the first-edition rule and is now conditional on the deprecated DEFAULT mode. The retained DEC convention is dec-vt100/cursor/cup-zero-parameter-means-one; it is not asserted here."
  :tests ((test :slug :no-parameters :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:csi "" #\H))
                    (:expect-cursor 1 1)))
          (test :slug :empty-line :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:csi ";7" #\H))
                    (:expect-cursor 1 7)))
          (test :slug :empty-column :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:csi "6;" #\H))
                    (:expect-cursor 6 1)))
          (test :slug :trailing-column-omitted :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:csi "6" #\H))
                    (:expect-cursor 6 1)))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text ".") (:csi "1;7" #\H) (:text ".")
                           (:csi "1;10" #\H) (:text "<- an A should cover the first dot and a B the second")
                           (:csi "3;1" #\H) (:text "Leaving out the row or column of a cursor jump")
                           (:csi "5;1" #\H)
                           (:text "A: a jump with no numbers at all          -> row 1, column 1")
                           (:csi "6;1" #\H)
                           (:text "B: a jump with only a column, 7           -> row 1, column 7")
                           (:csi "7;1" #\H)
                           (:text "C: a jump with row 10 and an empty column -> row 10, column 1")
                           (:csi "8;1" #\H)
                           (:text "D: a jump with only a row, 12             -> row 12, column 1")
                           (:csi "10;1" #\H) (:text ".") (:csi "10;4" #\H) (:text "<- C should cover this dot")
                           (:csi "12;1" #\H) (:text ".") (:csi "12;4" #\H) (:text "<- D should cover this dot")
                           (:csi "16;1" #\H) (:text "Letters that land here missed their jump:"))
                    (:send (:csi "16;44" #\H) (:csi "" #\H) (:text "A")
                           (:csi "16;46" #\H) (:csi ";7" #\H) (:text "B")
                           (:csi "16;48" #\H) (:csi "10;" #\H) (:text "C")
                           (:csi "16;50" #\H) (:csi "12" #\H) (:text "D"))
                    (:send (:csi "16;60" #\H) (:csi ";7" #\H))
                    (:expect-cursor 1 7)
                    (:send (:csi "16;60" #\H) (:csi "12" #\H))
                    (:expect-cursor 12 1)
                    (:snapshot)))))

(behaviour :id ecma-48/cursor/cuu-moves-cursor-up :origin :ecma-48 :level 1
  :title "CUU moves the cursor up by n lines in the same column"
  :description "CSI Pn A moves the active position up Pn lines without changing its column; an omitted or empty Pn means 1."
  :plain-title "Moving the cursor up"
  :explain "A program can move the cursor up a given number of rows while it stays in the same column. Editors use it to step back to an earlier line, and progress displays use it to go back up and redraw what they printed before."
  :you-should-see "Two letters were written after moving the cursor up from row 20: A, moved up 5 rows, covers the dot in row 15, and B, moved up with no number given (meaning 1 row), covers the dot in row 19. The line \"Terminal answered:\" matches the line above it, \"Correct answer: row 15, column 10\". When the move goes wrong, a dot stays visible and its letter lands in another row, and the answer names a different row."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows. The VT100 is the first widely used implementer of these ECMA-48 / ANSI X3.64 functions, not the standard itself.")
  :sequences ((:csi "Pn" #\A :name "CUU"))
  :area :cursor :observability (:cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply ecma-48/cursor/cup)
  :sources ((:doc :ecma-48-5 :where "8.3.22 CUU, p. 37")
            (:doc :ecma-48-5 :where "5.4.2 Parameter string format, e, p. 12")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, CUU – Cursor Up"))
  :status :verified
  :notes "Only moves that stay on the screen are tested: ECMA-48 6.1.7 leaves a move past the edge undefined, and the VT100's stop at the margin is dec-vt100's rule, as is a parameter of 0 meaning 1."
  :tests ((test :slug :by-count :kind :cursor
            :steps ((:send (:csi "10;20" #\H) (:csi "3" #\A))
                    (:expect-cursor 7 20)))
          (test :slug :no-parameter :kind :cursor
            :steps ((:send (:csi "10;20" #\H) (:csi "" #\A))
                    (:expect-cursor 9 20)))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Moving the cursor up")
                           (:csi "3;1" #\H)
                           (:text "Two letters were written after moving the cursor up from row 20.")
                           (:csi "5;1" #\H)
                           (:text "Right after the first move the terminal was asked where the cursor is.")
                           (:csi "6;1" #\H) (:text "Correct answer:      row 15, column 10")
                           (:csi "15;10" #\H) (:text ".")
                           (:csi "15;12" #\H) (:text "<- A, moved up 5 rows, should cover this dot")
                           (:csi "19;30" #\H) (:text ".")
                           (:csi "19;32" #\H) (:text "<- B, moved up with no number")
                           (:csi "20;1" #\H) (:text "Both moves start on this row."))
                    (:send (:csi "20;10" #\H) (:csi "5" #\A))
                    (:expect-cursor 15 10)
                    (:show-observation :at (7 1) :label "Terminal answered:   ")
                    (:send (:csi "20;10" #\H) (:csi "5" #\A) (:text "A")
                           (:csi "20;30" #\H) (:csi "" #\A) (:text "B")
                           (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id ecma-48/cursor/cud-moves-cursor-down :origin :ecma-48 :level 1
  :title "CUD moves the cursor down by n lines in the same column"
  :description "CSI Pn B moves the active position down Pn lines without changing its column; an omitted or empty Pn means 1."
  :plain-title "Moving the cursor down"
  :explain "A program can move the cursor down a given number of rows while it stays in the same column. Programs use it to step to a later line without printing anything and without going back to the start of the line."
  :you-should-see "Two letters were written after moving the cursor down from row 8: A, moved down 7 rows, covers the dot in row 15, and B, moved down with no number given (meaning 1 row), covers the dot in row 9. The line \"Terminal answered:\" matches the line above it, \"Correct answer: row 15, column 10\". When the move goes wrong, a dot stays visible and its letter lands in another row, and the answer names a different row."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows. The VT100 is the first widely used implementer of these ECMA-48 / ANSI X3.64 functions, not the standard itself.")
  :sequences ((:csi "Pn" #\B :name "CUD"))
  :area :cursor :observability (:cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply ecma-48/cursor/cup)
  :sources ((:doc :ecma-48-5 :where "8.3.19 CUD, p. 36")
            (:doc :ecma-48-5 :where "5.4.2 Parameter string format, e, p. 12")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, CUD – Cursor Down"))
  :status :verified
  :notes "Only moves that stay on the screen are tested: ECMA-48 6.1.7 leaves a move past the edge undefined, and the VT100's stop at the margin is dec-vt100's rule, as is a parameter of 0 meaning 1."
  :tests ((test :slug :by-count :kind :cursor
            :steps ((:send (:csi "10;20" #\H) (:csi "4" #\B))
                    (:expect-cursor 14 20)))
          (test :slug :no-parameter :kind :cursor
            :steps ((:send (:csi "10;20" #\H) (:csi "" #\B))
                    (:expect-cursor 11 20)))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Moving the cursor down")
                           (:csi "3;1" #\H)
                           (:text "Two letters were written after moving the cursor down from row 8.")
                           (:csi "5;1" #\H)
                           (:text "Right after the first move the terminal was asked where the cursor is.")
                           (:csi "18;1" #\H) (:text "Correct answer:      row 15, column 10")
                           (:csi "8;1" #\H) (:text "Both moves start on this row.")
                           (:csi "9;30" #\H) (:text ".")
                           (:csi "9;32" #\H) (:text "<- B, moved down with no number")
                           (:csi "15;10" #\H) (:text ".")
                           (:csi "15;12" #\H) (:text "<- A, moved down 7 rows, should cover this dot"))
                    (:send (:csi "8;10" #\H) (:csi "7" #\B))
                    (:expect-cursor 15 10)
                    (:show-observation :at (19 1) :label "Terminal answered:   ")
                    (:send (:csi "8;10" #\H) (:csi "7" #\B) (:text "A")
                           (:csi "8;30" #\H) (:csi "" #\B) (:text "B")
                           (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id ecma-48/cursor/cuf-moves-cursor-right :origin :ecma-48 :level 1
  :title "CUF moves the cursor right by n columns on the same line"
  :description "CSI Pn C moves the active position right Pn columns on the same line; an omitted or empty Pn means 1."
  :plain-title "Moving the cursor right"
  :explain "A program can move the cursor a given number of columns to the right on the same row without printing anything, so whatever is already on the screen there stays untouched. Programs use it to skip over text they do not want to rewrite."
  :you-should-see "On row 8, A was written after moving 20 columns right from the bar in column 10 and covers the dot in column 30. On row 12, B was written after moving right with no number given (meaning 1 column) from the bar in column 10 and sits right after the bar, covering the dot. The line \"Terminal answered:\" matches the line above it, \"Correct answer: row 8, column 30\". When the move goes wrong, a dot stays visible and its letter lands elsewhere on the row or covers the bar."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows. The VT100 is the first widely used implementer of these ECMA-48 / ANSI X3.64 functions, not the standard itself.")
  :sequences ((:csi "Pn" #\C :name "CUF"))
  :area :cursor :observability (:cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply ecma-48/cursor/cup)
  :sources ((:doc :ecma-48-5 :where "8.3.20 CUF, p. 36")
            (:doc :ecma-48-5 :where "5.4.2 Parameter string format, e, p. 12")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, CUF – Cursor Forward"))
  :status :verified
  :notes "Only moves that stay on the screen are tested: ECMA-48 6.1.7 leaves a move past the edge undefined, and the VT100's stop at the right margin is dec-vt100's rule, as is a parameter of 0 meaning 1."
  :tests ((test :slug :by-count :kind :cursor
            :steps ((:send (:csi "10;20" #\H) (:csi "15" #\C))
                    (:expect-cursor 10 35)))
          (test :slug :no-parameter :kind :cursor
            :steps ((:send (:csi "10;20" #\H) (:csi "" #\C))
                    (:expect-cursor 10 21)))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Moving the cursor right")
                           (:csi "3;1" #\H)
                           (:text "Two letters were written after moving right from the bar in column 10.")
                           (:csi "5;1" #\H)
                           (:text "Right after the first move the terminal was asked where the cursor is.")
                           (:csi "15;1" #\H) (:text "Correct answer:      row 8, column 30")
                           (:csi "8;10" #\H) (:text "|")
                           (:csi "8;30" #\H) (:text ".")
                           (:csi "8;32" #\H) (:text "<- A, moved 20 columns right")
                           (:csi "12;10" #\H) (:text "|.")
                           (:csi "12;14" #\H) (:text "<- B, moved right with no number, should cover the dot"))
                    (:send (:csi "8;10" #\H) (:csi "20" #\C))
                    (:expect-cursor 8 30)
                    (:show-observation :at (16 1) :label "Terminal answered:   ")
                    (:send (:csi "8;10" #\H) (:csi "20" #\C) (:text "A")
                           (:csi "12;10" #\H) (:csi "" #\C) (:text "B")
                           (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id ecma-48/cursor/cub-moves-cursor-left :origin :ecma-48 :level 1
  :title "CUB moves the cursor left by n columns on the same line"
  :description "CSI Pn D moves the active position left Pn columns on the same line; an omitted or empty Pn means 1."
  :plain-title "Moving the cursor left"
  :explain "A program can move the cursor a given number of columns to the left on the same row. Line editors in shells use it when you press the left arrow key or delete characters, to put the cursor back over text already shown."
  :you-should-see "On row 8, A was written after moving 20 columns left from the bar in column 50 and covers the dot in column 30. On row 12, B was written after moving left with no number given (meaning 1 column) from the bar in column 50 and covers the dot just before the bar. The line \"Terminal answered:\" matches the line above it, \"Correct answer: row 8, column 30\". When the move goes wrong, a dot stays visible and its letter lands elsewhere on the row or covers the bar."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows. The VT100 is the first widely used implementer of these ECMA-48 / ANSI X3.64 functions, not the standard itself.")
  :sequences ((:csi "Pn" #\D :name "CUB"))
  :area :cursor :observability (:cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply ecma-48/cursor/cup)
  :sources ((:doc :ecma-48-5 :where "8.3.18 CUB, p. 36")
            (:doc :ecma-48-5 :where "5.4.2 Parameter string format, e, p. 12")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, CUB – Cursor Backward"))
  :status :verified
  :notes "Only moves that stay on the screen are tested: ECMA-48 6.1.7 leaves a move past the edge undefined, and the VT100's stop at the left margin is dec-vt100's rule, as is a parameter of 0 meaning 1."
  :tests ((test :slug :by-count :kind :cursor
            :steps ((:send (:csi "10;40" #\H) (:csi "15" #\D))
                    (:expect-cursor 10 25)))
          (test :slug :no-parameter :kind :cursor
            :steps ((:send (:csi "10;40" #\H) (:csi "" #\D))
                    (:expect-cursor 10 39)))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Moving the cursor left")
                           (:csi "3;1" #\H)
                           (:text "Two letters were written after moving left from the bar in column 50.")
                           (:csi "5;1" #\H)
                           (:text "Right after the first move the terminal was asked where the cursor is.")
                           (:csi "15;1" #\H) (:text "Correct answer:      row 8, column 30")
                           (:csi "8;30" #\H) (:text ".")
                           (:csi "8;50" #\H) (:text "|")
                           (:csi "8;52" #\H) (:text "<- A starts here")
                           (:csi "9;30" #\H) (:text "^ A, moved 20 left, should cover this dot")
                           (:csi "12;49" #\H) (:text ".|")
                           (:csi "12;52" #\H) (:text "<- B starts here")
                           (:csi "13;15" #\H) (:text "no number: B should cover the dot ^"))
                    (:send (:csi "8;50" #\H) (:csi "20" #\D))
                    (:expect-cursor 8 30)
                    (:show-observation :at (16 1) :label "Terminal answered:   ")
                    (:send (:csi "8;50" #\H) (:csi "20" #\D) (:text "A")
                           (:csi "12;50" #\H) (:csi "" #\D) (:text "B")
                           (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id ecma-48/cursor/hvp-moves-cursor-to-line-and-column :origin :ecma-48 :level 1
  :title "HVP places the cursor at line Pl, character position Pc"
  :description "CSI Pl ; Pc f places the active position on line Pl and column Pc, both counted from 1; an omitted or empty parameter means 1."
  :plain-title "Jumping the cursor to a row and column (second form)"
  :explain "Besides the usual cursor jump, the standard has a second code that also moves the cursor straight to a given row and column. Older programs and some printers' drivers send this form, so a terminal has to understand both."
  :you-should-see "Three letters were written after jumps with the second form: A, sent to row 8, column 40, covers the dot there; B, sent with only a row, 12, covers the dot at the start of row 12; C, sent with only a column, 79, covers the dot at the right end of the top row. The line \"Terminal answered:\" matches the line above it, \"Correct answer: row 8, column 40\". When the jumps go wrong, dots stay visible and the letters land somewhere else."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows. The VT100 is the first widely used implementer of these ECMA-48 / ANSI X3.64 functions, not the standard itself.")
  :sequences ((:csi "Pl;Pc" #\f :name "HVP"))
  :area :cursor :observability (:cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :ecma-48-5 :where "8.3.63 HVP, p. 46")
            (:doc :ecma-48-5 :where "5.4.2 Parameter string format, e, g, h, p. 12")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, HVP – Horizontal and Vertical Position"))
  :status :verified
  :notes "ECMA-48 defines HVP in the data component and CUP in the presentation component; on a terminal without a separate data component they coincide."
  :tests ((test :slug :positions :kind :cursor
            :steps ((:send (:csi "3;7" #\f))
                    (:expect-cursor 3 7)
                    (:send (:csi "10;20" #\f))
                    (:expect-cursor 10 20)))
          (test :slug :no-parameters :kind :cursor
            :steps ((:send (:csi "5;10" #\f) (:csi "" #\f))
                    (:expect-cursor 1 1)))
          (test :slug :empty-line :kind :cursor
            :steps ((:send (:csi "5;10" #\f) (:csi ";7" #\f))
                    (:expect-cursor 1 7)))
          (test :slug :column-omitted :kind :cursor
            :steps ((:send (:csi "5;10" #\f) (:csi "6" #\f))
                    (:expect-cursor 6 1)))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Jumping the cursor with the second form")
                           (:csi "1;79" #\H) (:text ".")
                           (:csi "2;40" #\H) (:text "C, sent only column 79, covers the dot ^")
                           (:csi "4;1" #\H)
                           (:text "Three letters were written after jumps with the second form of the jump.")
                           (:csi "8;40" #\H) (:text ".")
                           (:csi "8;42" #\H) (:text "<- A, sent to row 8, column 40")
                           (:csi "12;1" #\H) (:text ".")
                           (:csi "12;3" #\H) (:text "<- B, sent only row 12")
                           (:csi "15;1" #\H)
                           (:text "Right after the jump of A the terminal was asked where the cursor is.")
                           (:csi "16;1" #\H) (:text "Correct answer:      row 8, column 40"))
                    (:send (:csi "20;1" #\H) (:csi "8;40" #\f))
                    (:expect-cursor 8 40)
                    (:show-observation :at (17 1) :label "Terminal answered:   ")
                    (:send (:csi "20;1" #\H) (:csi "8;40" #\f) (:text "A")
                           (:csi "20;1" #\H) (:csi "12" #\f) (:text "B")
                           (:csi "20;1" #\H) (:csi ";79" #\f) (:text "C")
                           (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id ecma-48/cursor/cha-moves-cursor-to-column :origin :ecma-48 :level 4
  :title "CHA moves the cursor to column n of the current line"
  :description "CSI Pn G moves the active position to column Pn of the active line, keeping the line; an omitted or empty Pn means column 1."
  :plain-title "Jumping the cursor to a column on the same row"
  :explain "A program can move the cursor to a given column while it stays on the same row. Programs that print tables or line up text in columns use it, because they know the column they want but not the row the cursor is on."
  :you-should-see "On row 8, A was written after jumping from column 60 to column 30 and covers the dot there. On row 12, B was written after a jump with no number given (meaning column 1) and covers the dot at the start of that row. The line \"Terminal answered:\" matches the line above it, \"Correct answer: row 8, column 30\". When the jump goes wrong, a dot stays visible and its letter lands elsewhere, often still in column 60."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "No emulator of the DEC VT510, the first DEC terminal to offer this ECMA-48 function, is available, so xterm set up to identify as a VT420 stands in for it: a modern reimplementation, not DEC firmware. Neither terminal is the standard itself.")
  :sequences ((:csi "Pn" #\G :name "CHA"))
  :area :cursor :observability (:cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply ecma-48/cursor/cup)
  :sources ((:doc :ecma-48-5 :where "8.3.9 CHA, p. 34")
            (:doc :dec-vt510-doc :where "CHA—Cursor Horizontal Absolute")
            (:doc :ctlseqs :where "CSI Ps G"))
  :status :verified-provisional
  :tests ((test :slug :to-column :kind :cursor
            :steps ((:send (:csi "5;40" #\H) (:csi "12" #\G))
                    (:expect-cursor 5 12)))
          (test :slug :no-parameter :kind :cursor
            :steps ((:send (:csi "5;40" #\H) (:csi "" #\G))
                    (:expect-cursor 5 1)))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Jumping the cursor to a column on the same row")
                           (:csi "3;1" #\H)
                           (:text "Two letters were written after column jumps that start at column 60.")
                           (:csi "5;1" #\H)
                           (:text "Right after the first jump the terminal was asked where the cursor is.")
                           (:csi "15;1" #\H) (:text "Correct answer:      row 8, column 30")
                           (:csi "8;30" #\H) (:text ".")
                           (:csi "8;32" #\H) (:text "<- A, sent to column 30")
                           (:csi "12;1" #\H) (:text ".")
                           (:csi "12;3" #\H) (:text "<- B, sent with no number (column 1)"))
                    (:send (:csi "8;60" #\H) (:csi "30" #\G))
                    (:expect-cursor 8 30)
                    (:show-observation :at (16 1) :label "Terminal answered:   ")
                    (:send (:csi "8;60" #\H) (:csi "30" #\G) (:text "A")
                           (:csi "12;60" #\H) (:csi "" #\G) (:text "B")
                           (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id ecma-48/cursor/hpa-moves-cursor-to-column :origin :ecma-48 :level 4
  :title "HPA sets the cursor to character position n of the active line"
  :description "CSI Pn ` moves the active position to character position Pn of the active line, keeping the line; an omitted or empty Pn means column 1."
  :plain-title "Jumping the cursor to a column on the same row (second form)"
  :explain "The standard has a second code that also moves the cursor to a given column on the same row. Some programs and terminal libraries send this form instead of the first, so a terminal has to understand both."
  :you-should-see "On row 8, A was written after jumping from column 60 to column 30 with the second form and covers the dot there. On row 12, B was written after a jump with no number given (meaning column 1) and covers the dot at the start of that row. The line \"Terminal answered:\" matches the line above it, \"Correct answer: row 8, column 30\". When the jump goes wrong, a dot stays visible and its letter lands elsewhere, often still in column 60."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "No emulator of the DEC VT510, the first DEC terminal to offer this ECMA-48 function, is available, so xterm set up to identify as a VT420 stands in for it: a modern reimplementation, not DEC firmware. Neither terminal is the standard itself.")
  :sequences ((:csi "Pn" #\` :name "HPA"))
  :area :cursor :observability (:cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply ecma-48/cursor/cup)
  :sources ((:doc :ecma-48-5 :where "8.3.57 HPA, p. 45")
            (:doc :dec-vt510-doc :where "HPA—Horizontal Position Absolute")
            (:doc :ctlseqs :where "CSI Pm `"))
  :status :verified-provisional
  :notes "ECMA-48 defines HPA in the data component and CHA in the presentation component; on a terminal without a separate data component they coincide."
  :tests ((test :slug :to-column :kind :cursor
            :steps ((:send (:csi "5;40" #\H) (:csi "12" #\`))
                    (:expect-cursor 5 12)))
          (test :slug :no-parameter :kind :cursor
            :steps ((:send (:csi "5;40" #\H) (:csi "" #\`))
                    (:expect-cursor 5 1)))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Jumping the cursor to a column on the same row (second form)")
                           (:csi "3;1" #\H)
                           (:text "Two letters were written after column jumps that start at column 60.")
                           (:csi "5;1" #\H)
                           (:text "Right after the first jump the terminal was asked where the cursor is.")
                           (:csi "15;1" #\H) (:text "Correct answer:      row 8, column 30")
                           (:csi "8;30" #\H) (:text ".")
                           (:csi "8;32" #\H) (:text "<- A, sent to column 30")
                           (:csi "12;1" #\H) (:text ".")
                           (:csi "12;3" #\H) (:text "<- B, sent with no number (column 1)"))
                    (:send (:csi "8;60" #\H) (:csi "30" #\`))
                    (:expect-cursor 8 30)
                    (:show-observation :at (16 1) :label "Terminal answered:   ")
                    (:send (:csi "8;60" #\H) (:csi "30" #\`) (:text "A")
                           (:csi "12;60" #\H) (:csi "" #\`) (:text "B")
                           (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id ecma-48/cursor/vpa-moves-cursor-to-line :origin :ecma-48 :level 4
  :title "VPA moves the cursor to line n in the same column"
  :description "CSI Pn d moves the active position to line Pn, keeping its column; an omitted or empty Pn means line 1."
  :plain-title "Jumping the cursor to a row in the same column"
  :explain "A program can move the cursor to a given row while it stays in the same column. Programs that draw vertical bars or columns of figures use it to go to the right row without working out the column again."
  :you-should-see "A was written after jumping from row 20 to row 15 in column 10 and covers the dot there. B was written after a jump with no number given (meaning row 1) from row 20, column 70, and covers the dot at the right of the top row. The line \"Terminal answered:\" matches the line above it, \"Correct answer: row 15, column 10\". When the jump goes wrong, a dot stays visible and its letter lands elsewhere, often still on row 20."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "No emulator of the DEC VT510, the first DEC terminal to offer this ECMA-48 function, is available, so xterm set up to identify as a VT420 stands in for it: a modern reimplementation, not DEC firmware. Neither terminal is the standard itself.")
  :sequences ((:csi "Pn" #\d :name "VPA"))
  :area :cursor :observability (:cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply ecma-48/cursor/cup)
  :sources ((:doc :ecma-48-5 :where "8.3.158 VPA, p. 74")
            (:doc :dec-vt510-doc :where "VPA—Vertical Line Position Absolute")
            (:doc :ctlseqs :where "CSI Pm d"))
  :status :verified-provisional
  :tests ((test :slug :to-line :kind :cursor
            :steps ((:send (:csi "5;40" #\H) (:csi "15" #\d))
                    (:expect-cursor 15 40)))
          (test :slug :no-parameter :kind :cursor
            :steps ((:send (:csi "5;40" #\H) (:csi "" #\d))
                    (:expect-cursor 1 40)))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Jumping the cursor to a row in the same column")
                           (:csi "1;70" #\H) (:text ".")
                           (:csi "2;47" #\H) (:text "B, sent with no number (row 1) ^")
                           (:csi "4;1" #\H)
                           (:text "Two letters were written after row jumps that start on row 20.")
                           (:csi "6;1" #\H)
                           (:text "Right after the first jump the terminal was asked where the cursor is.")
                           (:csi "7;1" #\H) (:text "Correct answer:      row 15, column 10")
                           (:csi "15;10" #\H) (:text ".")
                           (:csi "15;12" #\H) (:text "<- A, sent to row 15")
                           (:csi "20;1" #\H) (:text "Both jumps start on this row."))
                    (:send (:csi "20;10" #\H) (:csi "15" #\d))
                    (:expect-cursor 15 10)
                    (:show-observation :at (8 1) :label "Terminal answered:   ")
                    (:send (:csi "20;10" #\H) (:csi "15" #\d) (:text "A")
                           (:csi "20;70" #\H) (:csi "" #\d) (:text "B")
                           (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id ecma-48/cursor/cnl-moves-to-start-of-later-line :origin :ecma-48 :level 4
  :title "CNL moves the cursor to the first column of the nth following line"
  :description "CSI Pn E moves the active position to the first character position of the line Pn lines below; an omitted or empty Pn means 1."
  :plain-title "Moving the cursor to the start of a later row"
  :explain "A program can move the cursor down a given number of rows and back to the left edge in one step. It saves a program from sending two separate moves when it starts a new block of text further down."
  :you-should-see "A was written after moving 3 rows down from row 5, column 40 and covers the dot at the start of row 8. B was written after the same move with no number given (meaning 1 row) from row 12, column 40, and covers the dot at the start of row 13. The line \"Terminal answered:\" matches the line above it, \"Correct answer: row 8, column 1\". When the move goes wrong, a dot stays visible and its letter lands elsewhere, often in column 40."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "No emulator of the DEC VT510, the first DEC terminal to offer this ECMA-48 function, is available, so xterm set up to identify as a VT420 stands in for it: a modern reimplementation, not DEC firmware. Neither terminal is the standard itself.")
  :sequences ((:csi "Pn" #\E :name "CNL"))
  :area :cursor :observability (:cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply ecma-48/cursor/cup)
  :sources ((:doc :ecma-48-5 :where "8.3.12 CNL, p. 35")
            (:doc :dec-vt510-doc :where "CNL—Cursor Next Line")
            (:doc :ctlseqs :where "CSI Ps E"))
  :status :verified-provisional
  :tests ((test :slug :by-count :kind :cursor
            :steps ((:send (:csi "5;40" #\H) (:csi "3" #\E))
                    (:expect-cursor 8 1)))
          (test :slug :no-parameter :kind :cursor
            :steps ((:send (:csi "5;40" #\H) (:csi "" #\E))
                    (:expect-cursor 6 1)))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Moving the cursor to the start of a later row")
                           (:csi "3;1" #\H)
                           (:text "Two letters were written after moves that start in column 40.")
                           (:csi "5;40" #\H) (:text "<- A starts here, moves 3 rows down")
                           (:csi "8;1" #\H) (:text ".")
                           (:csi "8;3" #\H) (:text "<- A should cover this dot")
                           (:csi "12;40" #\H) (:text "<- B starts here, no number given")
                           (:csi "13;1" #\H) (:text ".")
                           (:csi "13;3" #\H) (:text "<- B should cover this dot")
                           (:csi "16;1" #\H)
                           (:text "Right after the first move the terminal was asked where the cursor is.")
                           (:csi "17;1" #\H) (:text "Correct answer:      row 8, column 1"))
                    (:send (:csi "5;40" #\H) (:csi "3" #\E))
                    (:expect-cursor 8 1)
                    (:show-observation :at (18 1) :label "Terminal answered:   ")
                    (:send (:csi "5;40" #\H) (:csi "3" #\E) (:text "A")
                           (:csi "12;40" #\H) (:csi "" #\E) (:text "B")
                           (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id ecma-48/cursor/cpl-moves-to-start-of-earlier-line :origin :ecma-48 :level 4
  :title "CPL moves the cursor to the first column of the nth preceding line"
  :description "CSI Pn F moves the active position to the first character position of the line Pn lines above; an omitted or empty Pn means 1."
  :plain-title "Moving the cursor to the start of an earlier row"
  :explain "A program can move the cursor up a given number of rows and back to the left edge in one step. Programs that redraw a few lines of status output use it to go back to the start of the first of those lines."
  :you-should-see "A was written after moving 3 rows up from row 11, column 40 and covers the dot at the start of row 8. B was written after the same move with no number given (meaning 1 row) from row 14, column 40, and covers the dot at the start of row 13. The line \"Terminal answered:\" matches the line above it, \"Correct answer: row 8, column 1\". When the move goes wrong, a dot stays visible and its letter lands elsewhere, often in column 40."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "No emulator of the DEC VT510, the first DEC terminal to offer this ECMA-48 function, is available, so xterm set up to identify as a VT420 stands in for it: a modern reimplementation, not DEC firmware. Neither terminal is the standard itself.")
  :sequences ((:csi "Pn" #\F :name "CPL"))
  :area :cursor :observability (:cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply ecma-48/cursor/cup)
  :sources ((:doc :ecma-48-5 :where "8.3.13 CPL, p. 35")
            (:doc :dec-vt510-doc :where "CPL—Cursor Previous Line")
            (:doc :ctlseqs :where "CSI Ps F"))
  :status :verified-provisional
  :tests ((test :slug :by-count :kind :cursor
            :steps ((:send (:csi "10;40" #\H) (:csi "3" #\F))
                    (:expect-cursor 7 1)))
          (test :slug :no-parameter :kind :cursor
            :steps ((:send (:csi "10;40" #\H) (:csi "" #\F))
                    (:expect-cursor 9 1)))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Moving the cursor to the start of an earlier row")
                           (:csi "3;1" #\H)
                           (:text "Two letters were written after moves that start in column 40.")
                           (:csi "8;1" #\H) (:text ".")
                           (:csi "8;3" #\H) (:text "<- A should cover this dot")
                           (:csi "11;40" #\H) (:text "<- A starts here, moves 3 rows up")
                           (:csi "13;1" #\H) (:text ".")
                           (:csi "13;3" #\H) (:text "<- B should cover this dot")
                           (:csi "14;40" #\H) (:text "<- B starts here, no number given")
                           (:csi "17;1" #\H)
                           (:text "Right after the first move the terminal was asked where the cursor is.")
                           (:csi "18;1" #\H) (:text "Correct answer:      row 8, column 1"))
                    (:send (:csi "11;40" #\H) (:csi "3" #\F))
                    (:expect-cursor 8 1)
                    (:show-observation :at (19 1) :label "Terminal answered:   ")
                    (:send (:csi "11;40" #\H) (:csi "3" #\F) (:text "A")
                           (:csi "14;40" #\H) (:csi "" #\F) (:text "B")
                           (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id ecma-48/cursor/hpr-moves-cursor-right :origin :ecma-48 :level 4
  :title "HPR advances the cursor n character positions along the line"
  :description "CSI Pn a moves the active position Pn character positions forward on the active line; an omitted or empty Pn means 1."
  :plain-title "Moving the cursor right (second form)"
  :explain "The standard has a second code for moving the cursor a given number of columns to the right on the same row. Some programs send it instead of the usual one, so a terminal has to understand both."
  :you-should-see "On row 8, A was written after moving 20 columns right with the second form from the bar in column 10 and covers the dot in column 30. On row 12, B was written after the same move with no number given (meaning 1 column) and sits right after the bar, covering the dot. The line \"Terminal answered:\" matches the line above it, \"Correct answer: row 8, column 30\". When the move goes wrong, a dot stays visible and its letter lands elsewhere on the row or covers the bar."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "No emulator of the DEC VT510, the first DEC terminal to offer this ECMA-48 function, is available, so xterm set up to identify as a VT420 stands in for it: a modern reimplementation, not DEC firmware. Neither terminal is the standard itself.")
  :sequences ((:csi "Pn" #\a :name "HPR"))
  :area :cursor :observability (:cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply ecma-48/cursor/cup)
  :sources ((:doc :ecma-48-5 :where "8.3.59 HPR, p. 45")
            (:doc :dec-vt510-doc :where "HPR—Horizontal Position Relative")
            (:doc :ctlseqs :where "CSI Pm a"))
  :status :verified-provisional
  :notes "Only moves that stay on the line are tested: ECMA-48 6.1.7 leaves a move past the edge undefined."
  :tests ((test :slug :by-count :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:csi "7" #\a))
                    (:expect-cursor 5 17)))
          (test :slug :no-parameter :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:csi "" #\a))
                    (:expect-cursor 5 11)))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Moving the cursor right (second form)")
                           (:csi "3;1" #\H)
                           (:text "Two letters were written after moving right from the bar in column 10.")
                           (:csi "5;1" #\H)
                           (:text "Right after the first move the terminal was asked where the cursor is.")
                           (:csi "15;1" #\H) (:text "Correct answer:      row 8, column 30")
                           (:csi "8;10" #\H) (:text "|")
                           (:csi "8;30" #\H) (:text ".")
                           (:csi "8;32" #\H) (:text "<- A, moved 20 columns right")
                           (:csi "12;10" #\H) (:text "|.")
                           (:csi "12;14" #\H) (:text "<- B, moved right with no number, should cover the dot"))
                    (:send (:csi "8;10" #\H) (:csi "20" #\a))
                    (:expect-cursor 8 30)
                    (:show-observation :at (16 1) :label "Terminal answered:   ")
                    (:send (:csi "8;10" #\H) (:csi "20" #\a) (:text "A")
                           (:csi "12;10" #\H) (:csi "" #\a) (:text "B")
                           (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id ecma-48/cursor/vpr-moves-cursor-down :origin :ecma-48 :level 4
  :title "VPR advances the cursor n line positions, keeping its column"
  :description "CSI Pn e moves the active position Pn lines forward, keeping its column; an omitted or empty Pn means 1."
  :plain-title "Moving the cursor down (second form)"
  :explain "The standard has a second code for moving the cursor down a given number of rows in the same column. Some programs send it instead of the usual one, so a terminal has to understand both."
  :you-should-see "Two letters were written after moving down from row 8 with the second form: A, moved down 7 rows, covers the dot in row 15, and B, moved down with no number given (meaning 1 row), covers the dot in row 9. The line \"Terminal answered:\" matches the line above it, \"Correct answer: row 15, column 10\". When the move goes wrong, a dot stays visible and its letter lands in another row."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "No emulator of the DEC VT510, the first DEC terminal to offer this ECMA-48 function, is available, so xterm set up to identify as a VT420 stands in for it: a modern reimplementation, not DEC firmware. Neither terminal is the standard itself.")
  :sequences ((:csi "Pn" #\e :name "VPR"))
  :area :cursor :observability (:cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply ecma-48/cursor/cup)
  :sources ((:doc :ecma-48-5 :where "8.3.160 VPR, p. 74")
            (:doc :dec-vt510-doc :where "VPR—Vertical Position Relative")
            (:doc :ctlseqs :where "CSI Pm e"))
  :status :verified-provisional
  :notes "Only moves that stay on the screen are tested: ECMA-48 6.1.7 leaves a move past the edge undefined."
  :tests ((test :slug :by-count :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:csi "7" #\e))
                    (:expect-cursor 12 10)))
          (test :slug :no-parameter :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:csi "" #\e))
                    (:expect-cursor 6 10)))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Moving the cursor down (second form)")
                           (:csi "3;1" #\H)
                           (:text "Two letters were written after moving the cursor down from row 8.")
                           (:csi "5;1" #\H)
                           (:text "Right after the first move the terminal was asked where the cursor is.")
                           (:csi "18;1" #\H) (:text "Correct answer:      row 15, column 10")
                           (:csi "8;1" #\H) (:text "Both moves start on this row.")
                           (:csi "9;30" #\H) (:text ".")
                           (:csi "9;32" #\H) (:text "<- B, moved down with no number")
                           (:csi "15;10" #\H) (:text ".")
                           (:csi "15;12" #\H) (:text "<- A, moved down 7 rows, should cover this dot"))
                    (:send (:csi "8;10" #\H) (:csi "7" #\e))
                    (:expect-cursor 15 10)
                    (:show-observation :at (19 1) :label "Terminal answered:   ")
                    (:send (:csi "8;10" #\H) (:csi "7" #\e) (:text "A")
                           (:csi "8;30" #\H) (:csi "" #\e) (:text "B")
                           (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id ecma-48/cursor/cht-moves-to-later-tab-stop :origin :ecma-48 :level 4
  :title "CHT moves the cursor forward to the nth following tab stop"
  :description "CSI Pn I moves the active position to the Pn-th character tabulation stop after it on the active line; an omitted or empty Pn means 1."
  :plain-title "Jumping forward several tab stops at once"
  :explain "Tab stops are columns the terminal remembers, like the stops on a typewriter. This code jumps the cursor forward over a given number of them in one step, which helps programs that lay text out in tab-aligned columns skip empty columns."
  :you-should-see "Tab stops were set at columns 10, 20, 30, 40 and 50, marked with | on row 6. On row 8, A was written after jumping 3 stops forward from column 1 and covers the dot under the stop at column 30. On row 12, B was written after a jump with no number given (meaning 1 stop) from column 1 and covers the dot under the stop at column 10. The line \"Terminal answered:\" matches the line above it, \"Correct answer: row 8, column 30\". When the jump goes wrong, a dot stays visible and its letter lands under another stop or at the left edge."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "No emulator of the DEC VT510, the first DEC terminal to offer this ECMA-48 function, is available, so xterm set up to identify as a VT420 stands in for it: a modern reimplementation, not DEC firmware. Neither terminal is the standard itself.")
  :sequences ((:csi "Pn" #\I :name "CHT"))
  :area :cursor :observability (:cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply ecma-48/cursor/cup ecma-48/tabs/hts-sets-tab-stop)
  :sources ((:doc :ecma-48-5 :where "8.3.10 CHT, p. 34")
            (:doc :dec-vt510-doc :where "CHT—Cursor Horizontal Forward Tabulation")
            (:doc :ctlseqs :where "CSI Ps I"))
  :status :verified-provisional
  :notes "Every test clears all stops and sets its own, because ECMA-48 leaves the initial stops to the device; the stops are put back at every 8th column afterwards. A jump past the last stop is not tested: ECMA-48 does not say where it ends."
  :tests ((test :slug :by-count :kind :cursor
            :setup ((:send (:csi "3" #\g) (:csi "1;10" #\H) (:esc "H") (:csi "1;20" #\H) (:esc "H")
                           (:csi "1;30" #\H) (:esc "H") (:csi "1;40" #\H) (:esc "H")))
            :steps ((:send (:csi "5;1" #\H) (:csi "2" #\I))
                    (:expect-cursor 5 20))
            :restore ((:send (:csi "3" #\g) (:csi "1;1" #\H) (:repeat 9 (:csi "8" #\C) (:esc "H")))))
          (test :slug :no-parameter :kind :cursor
            :setup ((:send (:csi "3" #\g) (:csi "1;10" #\H) (:esc "H") (:csi "1;20" #\H) (:esc "H")
                           (:csi "1;30" #\H) (:esc "H") (:csi "1;40" #\H) (:esc "H")))
            :steps ((:send (:csi "5;1" #\H) (:csi "" #\I))
                    (:expect-cursor 5 10)
                    (:send (:csi "5;25" #\H) (:csi "" #\I))
                    (:expect-cursor 5 30))
            :restore ((:send (:csi "3" #\g) (:csi "1;1" #\H) (:repeat 9 (:csi "8" #\C) (:esc "H")))))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "3" #\g) (:csi "1;10" #\H) (:esc "H") (:csi "1;20" #\H) (:esc "H")
                           (:csi "1;30" #\H) (:esc "H") (:csi "1;40" #\H) (:esc "H")
                           (:csi "1;50" #\H) (:esc "H"))
                    (:send (:csi "1;1" #\H) (:text "Jumping forward several tab stops at once")
                           (:csi "3;1" #\H)
                           (:text "Tab stops were set at the columns marked | below; each letter jumped from")
                           (:csi "4;1" #\H) (:text "column 1 of its row.")
                           (:csi "6;10" #\H) (:text "|") (:csi "6;20" #\H) (:text "|")
                           (:csi "6;30" #\H) (:text "|") (:csi "6;40" #\H) (:text "|")
                           (:csi "6;50" #\H) (:text "|")
                           (:csi "8;30" #\H) (:text ".")
                           (:csi "8;52" #\H) (:text "<- A: 3 stops forward")
                           (:csi "12;10" #\H) (:text ".")
                           (:csi "12;52" #\H) (:text "<- B: no number, 1 stop")
                           (:csi "15;1" #\H)
                           (:text "Right after the first jump the terminal was asked where the cursor is.")
                           (:csi "16;1" #\H) (:text "Correct answer:      row 8, column 30"))
                    (:send (:csi "8;1" #\H) (:csi "3" #\I))
                    (:expect-cursor 8 30)
                    (:show-observation :at (17 1) :label "Terminal answered:   ")
                    (:send (:csi "8;1" #\H) (:csi "3" #\I) (:text "A")
                           (:csi "12;1" #\H) (:csi "" #\I) (:text "B")
                           (:csi "22;1" #\H))
                    (:snapshot))
            :restore ((:send (:csi "3" #\g) (:csi "1;1" #\H) (:repeat 9 (:csi "8" #\C) (:esc "H")))))))

(behaviour :id ecma-48/cursor/cbt-moves-to-earlier-tab-stop :origin :ecma-48 :level 4
  :title "CBT moves the cursor back to the nth preceding tab stop"
  :description "CSI Pn Z moves the active position to the Pn-th character tabulation stop before it on the active line; an omitted or empty Pn means 1."
  :plain-title "Jumping back to an earlier tab stop"
  :explain "Tab stops are columns the terminal remembers, like the stops on a typewriter. This code jumps the cursor backwards to an earlier stop, which form-filling programs use when you move back to the previous field with Shift+Tab."
  :you-should-see "Tab stops were set at columns 10, 20, 30, 40 and 50, marked with | on row 6. On row 8, A was written after jumping 2 stops back from column 55 and covers the dot under the stop at column 40. On row 12, B was written after a jump with no number given (meaning 1 stop) from column 35 and covers the dot under the stop at column 30. The line \"Terminal answered:\" matches the line above it, \"Correct answer: row 8, column 40\". When the jump goes wrong, a dot stays visible and its letter lands under another stop or stays where the jump started."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "No emulator of the DEC VT510, the first DEC terminal to offer this ECMA-48 function, is available, so xterm set up to identify as a VT420 stands in for it: a modern reimplementation, not DEC firmware. Neither terminal is the standard itself.")
  :sequences ((:csi "Pn" #\Z :name "CBT"))
  :area :cursor :observability (:cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply ecma-48/cursor/cup ecma-48/tabs/hts-sets-tab-stop)
  :sources ((:doc :ecma-48-5 :where "8.3.7 CBT, p. 34")
            (:doc :dec-vt510-doc :where "CBT—Cursor Backward Tabulation")
            (:doc :ctlseqs :where "CSI Ps Z"))
  :status :verified-provisional
  :notes "Every test clears all stops and sets its own; the stops are put back at every 8th column afterwards. The VT510's rule that a jump past the first stop ends in column 1 is DEC's, not ECMA-48's, and is not tested here."
  :tests ((test :slug :by-count :kind :cursor
            :setup ((:send (:csi "3" #\g) (:csi "1;10" #\H) (:esc "H") (:csi "1;20" #\H) (:esc "H")
                           (:csi "1;30" #\H) (:esc "H") (:csi "1;40" #\H) (:esc "H")))
            :steps ((:send (:csi "5;35" #\H) (:csi "2" #\Z))
                    (:expect-cursor 5 20))
            :restore ((:send (:csi "3" #\g) (:csi "1;1" #\H) (:repeat 9 (:csi "8" #\C) (:esc "H")))))
          (test :slug :no-parameter :kind :cursor
            :setup ((:send (:csi "3" #\g) (:csi "1;10" #\H) (:esc "H") (:csi "1;20" #\H) (:esc "H")
                           (:csi "1;30" #\H) (:esc "H") (:csi "1;40" #\H) (:esc "H")))
            :steps ((:send (:csi "5;35" #\H) (:csi "" #\Z))
                    (:expect-cursor 5 30)
                    (:send (:csi "5;30" #\H) (:csi "" #\Z))
                    (:expect-cursor 5 20))
            :restore ((:send (:csi "3" #\g) (:csi "1;1" #\H) (:repeat 9 (:csi "8" #\C) (:esc "H")))))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "3" #\g) (:csi "1;10" #\H) (:esc "H") (:csi "1;20" #\H) (:esc "H")
                           (:csi "1;30" #\H) (:esc "H") (:csi "1;40" #\H) (:esc "H")
                           (:csi "1;50" #\H) (:esc "H"))
                    (:send (:csi "1;1" #\H) (:text "Jumping back to an earlier tab stop")
                           (:csi "3;1" #\H)
                           (:text "Tab stops were set at the columns marked | below; each letter jumped back")
                           (:csi "4;1" #\H) (:text "from the column marked > on its row.")
                           (:csi "6;10" #\H) (:text "|") (:csi "6;20" #\H) (:text "|")
                           (:csi "6;30" #\H) (:text "|") (:csi "6;40" #\H) (:text "|")
                           (:csi "6;50" #\H) (:text "|")
                           (:csi "8;40" #\H) (:text ".")
                           (:csi "8;55" #\H) (:text "> A: 2 stops back")
                           (:csi "12;30" #\H) (:text ".")
                           (:csi "12;35" #\H) (:text "> B: no number, 1 stop back")
                           (:csi "15;1" #\H)
                           (:text "Right after the first jump the terminal was asked where the cursor is.")
                           (:csi "16;1" #\H) (:text "Correct answer:      row 8, column 40"))
                    (:send (:csi "8;55" #\H) (:csi "2" #\Z))
                    (:expect-cursor 8 40)
                    (:show-observation :at (17 1) :label "Terminal answered:   ")
                    (:send (:csi "8;55" #\H) (:csi "2" #\Z) (:text "A")
                           (:csi "12;35" #\H) (:csi "" #\Z) (:text "B")
                           (:csi "22;1" #\H))
                    (:snapshot))
            :restore ((:send (:csi "3" #\g) (:csi "1;1" #\H) (:repeat 9 (:csi "8" #\C) (:esc "H")))))))
