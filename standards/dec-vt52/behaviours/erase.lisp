(behaviour :id dec-vt52/erase/esc-j-erases-to-end-of-screen :origin :dec-vt52
  :title "ESC J erases from the cursor to the end of the screen without moving the cursor"
  :description "In VT52 mode, ESC J erases every position from the cursor (inclusive) to the end of the screen; positions before the cursor are kept and the cursor does not move."
  :plain-title "The VT52 erase to the end of the screen"
  :explain "The VT52 clears the rest of the screen from the cursor onwards with one command, leaving everything before the cursor in place, and leaves the cursor where it was. Programs use it to clear the area below a menu before redrawing it."
  :you-should-see "Rows 1 to 8 still hold their text, row 9 holds x's up to column 39 followed by an A at column 40, and everything below row 9 is empty: the screen was full of x's and was erased from row 9, column 40 with the VT52 command, then A was written. When the command erases nothing, x's remain below row 9; when it moves the cursor, A is elsewhere."
  :exemplar (:system :terminal-simulator-vt100 :stand-in t :caveat "Stand-in: the VT52 mode of genuine DEC VT100 firmware running in an emulator (terminal-simulator), not a VT52; MAME's vt52 driver replaces it when ROMs are available. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:esc "J"))
  :area :erase :observability (:cursor :grid) :encoding-axis :any :detection :none
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.5 Valid VT52 Mode Control Sequences, Erase to End of Screen (the active position is not changed)")
            (:doc :dec-std-070 :where "Appendix A, VT52 Emulation, A.7 Control Functions, ERASE TO END OF SCREEN"))
  :status :draft
  :tests ((test :slug :cursor-stays :kind :cursor
            :steps ((:send (:esc "<") (:decscl :probed) (:csi "?2" #\l) (:esc "Y$)") (:esc "J") (:esc "<"))
                    (:expect-cursor 5 10))
            :restore ((:send (:decscl :probed))))
          (test :slug :erases :kind :screen
            :steps ((:send (:esc "<") (:decscl :probed) (:csi "4;1" #\H) (:text "keep") (:csi "5;1" #\H) (:text "abcdefghijkl") (:csi "6;1" #\H) (:text "gone")
                           (:esc "<") (:csi "?2" #\l) (:esc "Y$)") (:esc "J") (:esc "<"))
                    (:send (:decscl :probed))
                    (:expect-grid (:row 4 "keep") (:row 5 "abcdefghi") (:row 6 "")))
            :restore ((:send (:decscl :probed))))
          (test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:esc "<") (:decscl :probed) (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:repeat 20 (:repeat 79 (:text "x")) (:c0 :cr :lf))
                           (:csi "1;1" #\H) (:text "The VT52 erase to the end of the screen") (:csi "0" #\K)
                           (:csi "3;1" #\H) (:text "The screen was full of x's. It was erased from row 9, column 40 to the end") (:csi "0" #\K)
                           (:csi "4;1" #\H) (:text "with the VT52 command; then A was written without moving the cursor.") (:csi "0" #\K))
                    (:send (:esc "<") (:csi "?2" #\l) (:esc "Y(G") (:esc "J") (:esc "<"))
                    (:expect-cursor 9 40)
                    (:send (:text "A") (:csi "12;1" #\H))
                    (:send (:decscl :probed))
                    (:expect-grid (:cell 9 39 "x") (:cell 9 40 "A") (:cell 9 41 " ") (:cell 15 1 " ") (:cell 8 1 "x"))
                    (:snapshot))
            :restore ((:send (:decscl :probed))))))

(behaviour :id dec-vt52/erase/esc-k-erases-to-end-of-line :origin :dec-vt52
  :title "ESC K erases from the cursor to the end of the line without moving the cursor"
  :description "In VT52 mode, ESC K erases every position from the cursor (inclusive) to the end of the cursor's line; the rest of the screen is kept and the cursor does not move."
  :plain-title "The VT52 erase to the end of the line"
  :explain "The VT52 clears the rest of the current line with one command and leaves the cursor in place, ready to write a new ending. Programs use it to replace a message that may be longer than the new one."
  :you-should-see "Row 6 holds x's up to column 39 followed by A at column 40 and then nothing; rows 5 and 7 are still full of x's. Row 6 was erased from column 40 with the VT52 command and A was written straight after. When nothing is erased, x's follow the A; when other rows are erased too, rows 5 or 7 are empty."
  :exemplar (:system :terminal-simulator-vt100 :stand-in t :caveat "Stand-in: the VT52 mode of genuine DEC VT100 firmware running in an emulator (terminal-simulator), not a VT52; MAME's vt52 driver replaces it when ROMs are available. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:esc "K"))
  :area :erase :observability (:cursor :grid) :encoding-axis :any :detection :none
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.5 Valid VT52 Mode Control Sequences, Erase to End of Line (the active position is not changed)")
            (:doc :dec-std-070 :where "Appendix A, VT52 Emulation, A.7 Control Functions, ERASE TO END OF LINE"))
  :status :draft
  :tests ((test :slug :cursor-stays :kind :cursor
            :steps ((:send (:esc "<") (:decscl :probed) (:csi "?2" #\l) (:esc "Y$)") (:esc "K") (:esc "<"))
                    (:expect-cursor 5 10))
            :restore ((:send (:decscl :probed))))
          (test :slug :erases :kind :screen
            :steps ((:send (:esc "<") (:decscl :probed) (:csi "5;1" #\H) (:text "abcdefghijkl") (:csi "6;1" #\H) (:text "keep")
                           (:esc "<") (:csi "?2" #\l) (:esc "Y$)") (:esc "K") (:esc "<"))
                    (:send (:decscl :probed))
                    (:expect-grid (:row 5 "abcdefghi") (:row 6 "keep")))
            :restore ((:send (:decscl :probed))))
          (test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:esc "<") (:decscl :probed) (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "The VT52 erase to the end of the line")
                           (:csi "3;1" #\H) (:text "Rows 5 to 7 were full of x's. Row 6 was erased from column 40 to its end")
                           (:csi "4;1" #\H) (:text "with the VT52 command; then A was written without moving the cursor.")
                           (:csi "5;1" #\H) (:repeat 79 (:text "x"))
                           (:csi "6;1" #\H) (:repeat 79 (:text "x"))
                           (:csi "7;1" #\H) (:repeat 79 (:text "x")))
                    (:send (:esc "<") (:csi "?2" #\l) (:esc "Y%G") (:esc "K") (:esc "<"))
                    (:expect-cursor 6 40)
                    (:send (:text "A") (:csi "10;1" #\H))
                    (:send (:decscl :probed))
                    (:expect-grid (:cell 6 39 "x") (:cell 6 40 "A") (:cell 6 41 " ") (:cell 5 79 "x") (:cell 7 79 "x"))
                    (:snapshot))
            :restore ((:send (:decscl :probed))))))
