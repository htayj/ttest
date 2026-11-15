(behaviour :id dec-vt100/erase/ed-leaves-cursor-in-place :origin :dec-vt100
  :title "ED 0 and ED 1 do not move the cursor"
  :description "Erasing from the cursor to the end of the screen (ED 0, the default) or from the start of the screen to the cursor (ED 1) leaves the cursor on the same line and column."
  :plain-title "Erasing part of the screen leaves the cursor where it is"
  :explain "A program can erase everything after the cursor, or everything before it, to clear part of the screen before redrawing. The cursor does not move, so the program can carry on writing at the same place."
  :you-should-see "The rows above row 8 and the start of row 8 were erased, then the letter B was written: it sits right after the arrow on row 8. Rows 9 to 15 still show their x's. Everything after row 16, column 40 was erased, then A was written: it sits right after the arrow on row 16. When an erase moves the cursor, B or A appears somewhere else, often in a corner."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:csi "Ps" #\J :name "ED"))
  :area :erase :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, ED")
            (:doc :dec-std-070 :where "Chapter 5, ERASE IN DISPLAY (ED), State Affected (display and line rendition only, not the active position)"))
  :notes "Cursor side of ED (CPR). What ED erases is ecma-48's (content rules); ED 2 is dec-vt100/erase/ed-two-leaves-cursor-in-place, split because some terminals home the cursor on ED 2 only."
  :status :verified
  :tests ((test :slug :ed-default :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:csi "" #\J)) (:expect-cursor 5 10)))
          (test :slug :ed-zero :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:csi "0" #\J)) (:expect-cursor 5 10)))
          (test :slug :ed-one :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:csi "1" #\J)) (:expect-cursor 5 10)))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:repeat 20 (:repeat 79 (:text "x")) (:c0 :cr :lf)))
                    (:send (:csi "8;40" #\H) (:csi "1" #\J))
                    (:expect-cursor 8 40)
                    (:send (:text "B") (:csi "16;40" #\H) (:csi "0" #\J))
                    (:expect-cursor 16 40)
                    (:send (:text "A")
                           (:csi "1;1" #\H) (:text "Erasing part of the screen leaves the cursor where it is")
                           (:csi "3;1" #\H) (:text "Everything up to row 8, column 40 was erased, then B was written.")
                           (:csi "4;1" #\H) (:text "Everything from row 16, column 40 on was erased, then A was written.")
                           (:csi "5;1" #\H) (:text "Rows 9 to 15 were not erased and still show their x's.")
                           (:csi "8;1" #\H) (:text "B should follow this arrow ----------->")
                           (:csi "16;1" #\H) (:text "A should follow this arrow ----------->")
                           (:csi "20;1" #\H))
                    (:expect-grid (:cell 8 40 "B") (:cell 16 40 "A") (:cell 12 40 "x") (:cell 16 41 " "))
                    (:snapshot)))))

(behaviour :id dec-vt100/erase/ed-two-leaves-cursor-in-place :origin :dec-vt100
  :title "ED 2 erases the whole display without moving the cursor"
  :description "ED 2 (erase all of the display) leaves the cursor on the same line and column; it does not home the cursor."
  :plain-title "Clearing the whole screen does not move the cursor"
  :explain "Clearing the whole screen on a DEC terminal does not send the cursor to the top-left corner; programs that want that send a separate \"go home\" command. Some other terminals (the IBM PC's ANSI.SYS, for one) do move it home, so a program that relies on either behaviour can draw in the wrong place."
  :you-should-see "The screen was full of x's and was cleared while the cursor was on row 12, column 40; then the letter A was written. A sits right after the arrow on row 12. When clearing moves the cursor home, A appears in the top-left corner (overwriting the title's first letter) and nothing follows the arrow."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:csi "2" #\J :name "ED"))
  :area :erase :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, ED (parameter 2: all lines are erased, changed to single-width, and the cursor does not move)")
            (:doc :dec-std-070 :where "Chapter 5, ERASE IN DISPLAY (ED)"))
  :status :verified
  :tests ((test :slug :mid-screen :kind :cursor
            :steps ((:send (:csi "12;40" #\H) (:csi "2" #\J)) (:expect-cursor 12 40)))
          (test :slug :last-line :kind :cursor
            :steps ((:send (:csi "999;7" #\H) (:csi "2" #\J)) (:expect-cursor (:rows) 7)))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:repeat 20 (:repeat 79 (:text "x")) (:c0 :cr :lf)))
                    (:send (:csi "12;40" #\H) (:csi "2" #\J))
                    (:expect-cursor 12 40)
                    (:send (:text "A")
                           (:csi "1;3" #\H) (:text "Clearing the whole screen does not move the cursor")
                           (:csi "3;1" #\H) (:text "The screen was full of x's. It was cleared while the cursor was on row 12,")
                           (:csi "4;1" #\H) (:text "column 40, and then A was written without moving the cursor.")
                           (:csi "12;1" #\H) (:text "A should follow this arrow ----------->")
                           (:csi "16;1" #\H))
                    (:expect-grid (:cell 12 40 "A") (:cell 1 1 " ") (:cell 20 1 " "))
                    (:snapshot)))))

(behaviour :id dec-vt100/erase/el-leaves-cursor-in-place :origin :dec-vt100
  :title "EL 0, 1 and 2 do not move the cursor"
  :description "Erasing to the end of the line (EL 0, the default), from the start of the line (EL 1) or the whole line (EL 2) leaves the cursor on the same line and column."
  :plain-title "Erasing part of a line leaves the cursor where it is"
  :explain "A program can erase the rest of a line, the start of it, or all of it, for example to clear an old status message before writing a new one. The cursor stays where it was, so the program can write straight away."
  :you-should-see "Rows 6, 8 and 10 were full of x's. On row 6 everything from column 40 on was erased, on row 8 everything up to column 40, and row 10 completely, each time with the cursor on column 40; then A, B and C were written. A follows the remaining x's on row 6; B and C sit right after their arrows on rows 8 and 10. When an erase moves the cursor, the letter appears at the start or end of its row instead."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:csi "Ps" #\K :name "EL"))
  :area :erase :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, EL")
            (:doc :dec-std-070 :where "Chapter 5, ERASE IN LINE (EL), State Affected (display only, not the active position)"))
  :notes "Cursor side of EL (CPR); what EL erases is ecma-48's."
  :status :verified
  :tests ((test :slug :el-zero :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:csi "" #\K)) (:expect-cursor 5 10)))
          (test :slug :el-one :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:csi "1" #\K)) (:expect-cursor 5 10)))
          (test :slug :el-two :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:csi "2" #\K)) (:expect-cursor 5 10)))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "6;1" #\H) (:repeat 79 (:text "x"))
                           (:csi "8;1" #\H) (:repeat 79 (:text "x"))
                           (:csi "10;1" #\H) (:repeat 79 (:text "x")))
                    (:send (:csi "6;40" #\H) (:csi "0" #\K))
                    (:expect-cursor 6 40)
                    (:send (:text "A") (:csi "8;40" #\H) (:csi "1" #\K))
                    (:expect-cursor 8 40)
                    (:send (:text "B") (:csi "10;40" #\H) (:csi "2" #\K))
                    (:expect-cursor 10 40)
                    (:send (:text "C")
                           (:csi "1;1" #\H) (:text "Erasing part of a line leaves the cursor where it is")
                           (:csi "3;1" #\H) (:text "Rows 6, 8 and 10 were full of x's. With the cursor on column 40, row 6")
                           (:csi "4;1" #\H) (:text "was erased to its end, row 8 from its start, and row 10 completely.")
                           (:csi "8;1" #\H) (:text "B should follow this arrow ----------->")
                           (:csi "10;1" #\H) (:text "C should follow this arrow ----------->")
                           (:csi "12;1" #\H) (:text "On row 6, A should be the first letter after the x's.")
                           (:csi "14;1" #\H))
                    (:expect-grid (:cell 6 40 "A") (:cell 6 41 " ") (:cell 8 40 "B") (:cell 8 41 "x") (:cell 10 40 "C") (:cell 10 41 " "))
                    (:snapshot)))))
