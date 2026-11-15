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
  :sources ((:doc :ecma-48-5 :where "8.3.21 CUP")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, CUP")
            (:doc :ctlseqs :where "CSI Ps ; Ps H"))
  :status :verified-provisional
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
  :sources ((:doc :ecma-48-5 :where "5.4.2 e, g, h; 8.3.21 CUP")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, CUP")
            (:doc :dec-std-070 :where "Chapter 5, 5.4.4, CURSOR POSITION (CUP)"))
  :status :verified-provisional
  :notes "A parameter of 0 meaning 1 is the first-edition rule; it is dec-vt100/cursor/cup-zero-parameter-means-one."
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
