(behaviour :id dec-vt100/wrap/decawm-pending-wrap :origin :dec-vt100
  :title "With DECAWM set, printing in the last column leaves the cursor there until the next character"
  :description "A graphic character written into the last column with autowrap on does not move the cursor past it; the cursor stays on the last column with a pending-wrap flag, and only the next graphic character moves to column 1 of the following line before being written."
  :plain-title "Writing in the last column waits before wrapping"
  :explain "With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. This lets a program fill a line right up to its last column, or write in the bottom-right corner of the screen, without the screen jumping to the next line or scrolling."
  :you-should-see "X sits in the last column of row 5, and Y covers the dot at the start of row 6: the wrap happened only when Y arrived. Right after X was written, the terminal was asked where the cursor is; the line \"Terminal answered:\" must match the line above it, \"Correct answer: row 5, column 80\", the column X is in. Z sits in the bottom-right corner with the cursor on it, and the title is still on the top row, because writing Z did not scroll the screen. A terminal that moves the cursor off the edge answers column 81 or row 6, column 1, even when the letters land in the right places; a terminal that wraps as soon as it writes in the last column also scrolls everything up one row when Z is written: the title disappears and Z ends up on the second-to-last row."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:csi "?7" #\h :name "DECAWM"))
  :area :wrap :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply dec-vt100/cursor/cup-clamps-to-screen)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, DECAWM")
            (:doc :vt102-ug :where "Chapter 5, 5.5.2.8 Auto Wrap")
            (:doc :dec-std-070 :where "Appendix D, D.6.1 Auto Wrap Mode (Last Column Flag)")
            (:doc :dec-std-070 :where "Chapter 5, 5.11, INSERT OR REPLACE GRAPHIC CHARACTER"))
  :status :verified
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

(behaviour :id dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion :origin :dec-vt100
  :title "Moving the cursor off the last column cancels the pending wrap"
  :description "After a character is written in the last column with DECAWM set, a CR, a CUB or a CUP to a column other than the last clears the pending wrap: the next character is written at the cursor's new position and nothing wraps to the next line."
  :plain-title "Moving the cursor away cancels a waiting wrap"
  :explain "After a character lands in the last column, the terminal waits to wrap until the next character arrives. If the program moves the cursor away from that column in between, for example back to the start of the line, the waiting wrap is cancelled and the next character goes where the cursor now is. Programs that redraw a full-width line rely on this to avoid an unwanted jump to the next line."
  :you-should-see "Row 5 starts with Y and ends with X: X was written in the last column, the cursor went back to the start of the line, and Y was written there. Row 8 ends with \"YX\": after X the cursor stepped one place left and Y was written there. The dots at the start of rows 6 and 9 stay uncovered. When the wrap is not cancelled, Y appears on row 6 or row 9 instead."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:csi "?7" #\h :name "DECAWM") (:csi "Pl;Pc" #\H :name "CUP") (:csi "Pn" #\D :name "CUB"))
  :area :wrap :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply dec-vt100/wrap/decawm-pending-wrap)
  :sources ((:doc :dec-std-070 :where "Appendix D, D.6.1 Auto Wrap Mode (Last Column Flag): reset by controls that move the cursor from the end of the line, including CR, CUB and CUP")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, DECAWM"))
  :notes "Only moves that leave the last column are tested. DEC STD 070 also lists a CUP or CUF that leaves the cursor in the last column, but the VT100 firmware (terminal-simulator) keeps the wrap pending in that case: after X in the last column, CUP to the same place, CUP to the last column of another row, or CUF, followed by Y, puts Y at column 1 of the next line."
  :status :verified
  :tests ((test :slug :cr :kind :cursor
            :steps ((:send (:csi "1;1" #\H) (:text " ") (:csi "?7" #\h) (:csi "5;999" #\H) (:text "X") (:c0 :cr) (:text "Y"))
                    (:expect-cursor 5 2)
                    (:expect-grid (:cell 5 1 "Y") (:cell 5 (:cols) "X") (:cell 6 1 " "))))
          (test :slug :cub :kind :cursor
            :steps ((:send (:csi "1;1" #\H) (:text " ") (:csi "?7" #\h) (:csi "5;999" #\H) (:text "X") (:csi "" #\D) (:text "Y"))
                    (:expect-cursor 5 (:cols))
                    (:expect-grid (:cell 5 (:cols -1) "Y") (:cell 5 (:cols) "X") (:cell 6 1 " "))))
          (test :slug :cup-elsewhere :kind :cursor
            :steps ((:send (:csi "1;1" #\H) (:text " ") (:csi "?7" #\h) (:csi "5;999" #\H) (:text "X") (:csi "3;10" #\H) (:text "Y"))
                    (:expect-cursor 3 11)
                    (:expect-grid (:cell 3 10 "Y") (:cell 6 1 " "))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:csi "?7" #\h))
                    (:send (:csi "1;1" #\H) (:text "Moving the cursor away cancels a waiting wrap")
                           (:csi "3;1" #\H) (:text "X was written in the last column of rows 5 and 8, the cursor was moved")
                           (:csi "4;1" #\H) (:text "away from that column, and then Y was written.")
                           (:csi "5;1" #\H) (:text ".") (:csi "5;4" #\H) (:text "<- Y belongs here: the cursor returned to the start of the row")
                           (:csi "6;1" #\H) (:text ".") (:csi "6;4" #\H) (:text "<- nothing may land here")
                           (:csi "8;1" #\H) (:text "the cursor stepped one place left: Y belongs just before X ->")
                           (:csi "9;1" #\H) (:text ".") (:csi "9;4" #\H) (:text "<- nothing may land here"))
                    (:send (:csi "5;80" #\H) (:text "X") (:c0 :cr) (:text "Y"))
                    (:expect-cursor 5 2)
                    (:send (:csi "8;80" #\H) (:text "X") (:csi "" #\D) (:text "Y"))
                    (:expect-cursor 8 80)
                    (:send (:csi "12;1" #\H))
                    (:expect-grid (:cell 5 1 "Y") (:cell 5 80 "X") (:cell 6 1 ".") (:cell 8 79 "Y") (:cell 8 80 "X") (:cell 9 1 "."))
                    (:snapshot)))))

(behaviour :id dec-vt100/wrap/pending-wrap-survives-sgr :origin :dec-vt100
  :title "SGR does not cancel the pending wrap"
  :description "After a character is written in the last column with DECAWM set, an SGR changes the rendition but leaves the last-column flag set: the next character still wraps to column 1 of the next line."
  :plain-title "Changing the text style keeps a waiting wrap"
  :explain "Changing the text style, for example switching reverse video off, does not move the cursor, so it must not cancel a wrap that is waiting in the last column. Programs that write coloured text right up to the edge of the screen depend on the next character still starting the next line."
  :you-should-see "Row 5 ends with X in the last column and row 6 starts with Y, covering the dot there: the style was switched between X and Y. When changing the style cancels the wrap, Y replaces X at the end of row 5 and the dot on row 6 stays visible."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:csi "?7" #\h :name "DECAWM") (:csi "Ps" #\m :name "SGR"))
  :area :wrap :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply dec-vt100/wrap/decawm-pending-wrap)
  :sources ((:doc :dec-std-070 :where "Appendix D, D.6.1 Auto Wrap Mode (Last Column Flag): controls that reset the flag")
            (:doc :dec-std-070 :where "Chapter 5, SELECT GRAPHIC RENDITION (SGR), Algorithm (updates current rendition only, not the Last Column Flag)")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, SGR (rendition only; the cursor does not move)"))
  :status :verified
  :tests ((test :slug :sgr-zero :kind :cursor
            :steps ((:send (:csi "1;1" #\H) (:text " ") (:csi "?7" #\h) (:csi "5;999" #\H) (:text "X") (:csi "0" #\m) (:text "Y"))
                    (:expect-cursor 6 2)
                    (:expect-grid (:cell 5 (:cols) "X") (:cell 6 1 "Y"))))
          (test :slug :sgr-on-and-off :kind :cursor
            :steps ((:send (:csi "1;1" #\H) (:text " ") (:csi "?7" #\h) (:csi "5;999" #\H) (:text "X") (:csi "7" #\m) (:csi "0" #\m) (:text "Y"))
                    (:expect-cursor 6 2)))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:csi "?7" #\h))
                    (:send (:csi "1;1" #\H) (:text "Changing the text style keeps a waiting wrap")
                           (:csi "3;1" #\H) (:text "X was written in the last column of row 5, the text style was changed,")
                           (:csi "4;1" #\H) (:text "then Y was written: it should wrap to the start of row 6.")
                           (:csi "5;1" #\H) (:text "X belongs at the far right of this row ->")
                           (:csi "6;1" #\H) (:text ".") (:csi "6;4" #\H) (:text "<- Y belongs here"))
                    (:send (:csi "5;80" #\H) (:text "X") (:csi "0" #\m) (:text "Y"))
                    (:expect-cursor 6 2)
                    (:send (:csi "10;1" #\H))
                    (:expect-grid (:cell 5 80 "X") (:cell 6 1 "Y"))
                    (:snapshot)))))

(behaviour :id dec-vt100/wrap/decawm-reset-overwrites-last-column :origin :dec-vt100
  :title "With DECAWM reset, characters at the right margin replace the last character"
  :description "When autowrap is off, a character received with the cursor in the last column is written there, replacing the previous one, and the cursor stays in the last column; nothing wraps to the next line."
  :plain-title "With wrapping off, the last column is overwritten"
  :explain "With automatic wrapping switched off, text that runs past the right edge does not continue on the next line: each further character replaces the one in the last column. Programs switch wrapping off to write a long line without disturbing the rows below it."
  :you-should-see "Row 5 ends with the letter Z in the last column: \"XYZ\" was written starting in that column with wrapping off, so Y replaced X and Z replaced Y. Row 6 starts with a dot that nothing covers. When the terminal wraps anyway, Y and Z appear at the start of row 6."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:csi "?7" #\l :name "DECAWM"))
  :area :wrap :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply dec-vt100/cursor/cup-clamps-to-screen)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, DECAWM (reset: characters received at the right margin replace the previous character)")
            (:doc :vt102-ug :where "Chapter 5, 5.5.2.8 Auto Wrap")
            (:doc :dec-std-070 :where "Appendix D, D.6.1 Auto Wrap Mode (wrap off: characters beyond the right boundary overwrite the last column)"))
  :status :verified
  :tests ((test :slug :overwrites :kind :cursor
            :steps ((:send (:csi "1;1" #\H) (:text " ") (:csi "?7" #\l) (:csi "5;999" #\H) (:text "XYZ"))
                    (:expect-cursor 5 (:cols))
                    (:expect-grid (:cell 5 (:cols) "Z") (:cell 6 1 " ")))
            :restore ((:send (:csi "?7" #\h))))
          (test :slug :long-line :kind :cursor
            :steps ((:send (:csi "?7" #\l) (:csi "5;1" #\H) (:repeat 100 (:text "a")))
                    (:expect-cursor 5 (:cols)))
            :restore ((:send (:csi "?7" #\h))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:csi "?7" #\l))
                    (:send (:csi "1;1" #\H) (:text "With wrapping off, the last column is overwritten")
                           (:csi "3;1" #\H) (:text "With wrapping off, XYZ was written starting in the last column of row 5.")
                           (:csi "4;1" #\H) (:text "Each letter replaces the one before, so only Z remains, at the far right.")
                           (:csi "5;1" #\H) (:text "Z belongs at the far right of this row ->")
                           (:csi "6;1" #\H) (:text ".") (:csi "6;4" #\H) (:text "<- nothing may land here"))
                    (:send (:csi "5;80" #\H) (:text "XYZ"))
                    (:expect-cursor 5 80)
                    (:send (:csi "?7" #\h) (:csi "10;1" #\H))
                    (:expect-grid (:cell 5 80 "Z") (:cell 6 1 "."))
                    (:snapshot))
            :restore ((:send (:csi "?7" #\h))))))
