(behaviour :id dec-vt100/wrap/decawm-pending-wrap :origin :dec-vt100
  :title "With DECAWM set, printing in the last column leaves the cursor there until the next character"
  :description "A graphic character written into the last column with autowrap on does not move the cursor past it; the cursor stays on the last column with a pending-wrap flag, and only the next graphic character moves to column 1 of the following line before being written."
  :plain-title "Writing in the last column waits before wrapping"
  :explain "With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. This lets a program fill a line right up to its last column, or write in the bottom-right corner of the screen, without the screen jumping to the next line or scrolling."
  :you-should-see "X sits in the last column of row 5, and Y covers the dot at the start of row 6: the wrap happened only when Y arrived. Right after X was written, the terminal was asked where the cursor is; the line \"Terminal answered:\" must match the line above it, \"Correct answer: row 5, column 80\", the column X is in. Z sits in the bottom-right corner with the cursor on it, and the title is still on the top row, because writing Z did not scroll the screen. A terminal that moves the cursor off the edge answers column 81 or row 6, column 1, even when the letters land in the right places; a terminal that wraps as soon as it writes in the last column also scrolls everything up one row when Z is written: the title disappears and Z ends up on the second-to-last row."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:csi "?7" #\h :name "DECAWM"))
  :area :wrap :observability (:cursor :grid) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply dec-vt100/cursor/cup-clamps-to-screen)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, DECAWM")
            (:doc :vt102-ug :where "Chapter 5, 5.5.2.8 Auto Wrap")
            (:doc :dec-std-070 :where "Appendix D, D.6.1 Auto Wrap Mode (Last Column Flag)")
            (:doc :dec-std-070 :where "Chapter 5, 5.11, INSERT OR REPLACE GRAPHIC CHARACTER"))
  :status :verified-provisional
  :tests ((test :slug :advance :kind :cursor
            :steps ((:send (:csi "?7" #\h) (:csi "1;999" #\H))
                    (:expect-cursor 1 (:cols))
                    (:send (:text "x"))
                    (:expect-cursor 1 (:cols))
                    (:expect-grid (:cell 1 (:cols) "x") (:cursor 1 (:cols)))
                    (:send (:text "y"))
                    (:expect-cursor 2 2)
                    (:expect-grid (:cell 1 (:cols) "x") (:cell 2 1 "y") (:cursor 2 2))))
          (test :slug :mid-screen :kind :cursor
            :steps ((:send (:csi "?7" #\h) (:csi "5;999" #\H))
                    (:expect-cursor 5 (:cols))
                    (:send (:text "x"))
                    (:expect-cursor 5 (:cols))
                    (:expect-grid (:cell 5 (:cols) "x") (:cursor 5 (:cols)))
                    (:send (:text "y"))
                    (:expect-cursor 6 2)
                    (:expect-grid (:cell 5 (:cols) "x") (:cell 6 1 "y") (:cursor 6 2))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:csi "?7" #\h))
                    (:send (:csi "1;1" #\H) (:text "Writing in the last column waits before wrapping")
                           (:csi "3;1" #\H)
                           (:text "X is written in the last column of row 5, then Y straight after it.")
                           (:csi "5;1" #\H)
                           (:text "X should be in the last column of this row, at the far right ->")
                           (:csi "6;1" #\H) (:text ".")
                           (:csi "6;3" #\H) (:text "<- Y should cover this dot: it wraps only when it arrives")
                           (:csi "8;1" #\H)
                           (:text "Z is written in the bottom-right corner. The screen must not scroll, so the")
                           (:csi "9;1" #\H)
                           (:text "title stays on the top row and the cursor sits on Z, waiting.")
                           (:csi "11;1" #\H)
                           (:text "Right after X was written, the terminal was asked where the cursor is.")
                           (:csi "12;1" #\H) (:text "Correct answer:      row 5, column 80")
                           (:csi "999;1" #\H) (:text "Z should be in the bottom-right corner ->"))
                    (:send (:csi "5;999" #\H) (:text "X"))
                    (:expect-cursor 5 (:cols))
                    (:show-observation :at (13 1) :label "Terminal answered:   ")
                    (:send (:csi "5;999" #\H) (:text "XY") (:csi "999;999" #\H) (:text "Z"))
                    (:expect-cursor (:rows) (:cols))
                    (:expect-grid (:cell 1 1 "W") (:cell 5 (:cols) "X") (:cell 6 1 "Y")
                                  (:cell (:rows) (:cols) "Z") (:cursor (:rows) (:cols)))
                    (:snapshot)))))
