(behaviour :id ecma-48/tabs/hts-sets-tab-stop :origin :ecma-48 :level 1
  :title "HTS sets a tab stop at the cursor column, which HT then reaches"
  :description "ESC H sets a character tabulation stop at the active position; a following HT (09) moves the active position to the next stop. With the tabulation stop mode in its reset state (MULTIPLE), the stop applies to every line, so a stop set on line 1 is reached from line 5."
  :plain-title "Setting a tab stop"
  :explain "Tab stops are columns the terminal remembers, like the stops on a typewriter: the tab character moves the cursor forward to the next one. A program can set a stop at the column where the cursor is, so that later tabs line text up in columns of its choosing."
  :you-should-see "All tab stops were cleared and new ones were set at columns 12, 30 and 51, marked with v on row 6. On row 8, A, B and C were each written after one tab, starting from column 1, and cover the three dots under the marks. The line \"Terminal answered:\" matches the line above it, \"Correct answer: row 8, column 12\", where the first tab ended. When setting stops fails, the letters land at other columns (often 9, 17, 25 — the usual stops every 8 columns) and the dots stay visible."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows. The VT100 is the first widely used implementer of these ECMA-48 / ANSI X3.64 functions, not the standard itself.")
  :sequences ((:esc "H" :name "HTS"))
  :area :tabs :observability (:cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply ecma-48/cursor/cup)
  :sources ((:doc :ecma-48-5 :where "8.3.62 HTS, p. 46")
            (:doc :ecma-48-5 :where "8.3.60 HT, p. 45")
            (:doc :ecma-48-5 :where "7.2.17 TSM, p. 25")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, HTS – Horizontal Tabulation Set"))
  :status :verified
  :notes "Tests clear all stops first (TBC 3, which ecma-48/tabs/tbc-three-clears-all-stops checks on its own) and put stops back at every 8th column afterwards. HT itself is not named in :sequences because C0 forms cannot carry a name yet (see the M2 E1 report); the stops every 8 columns at power-up are DEC's (dec-vt100), not ECMA-48's."
  :tests ((test :slug :tab-reaches-stops :kind :cursor
            :setup ((:send (:csi "3" #\g) (:csi "1;15" #\H) (:esc "H") (:csi "1;33" #\H) (:esc "H")))
            :steps ((:send (:csi "5;1" #\H) (:c0 :ht))
                    (:expect-cursor 5 15)
                    (:send (:c0 :ht))
                    (:expect-cursor 5 33))
            :restore ((:send (:csi "3" #\g) (:csi "1;1" #\H) (:repeat 9 (:csi "8" #\C) (:esc "H")))))
          (test :slug :from-between-stops :kind :cursor
            :setup ((:send (:csi "3" #\g) (:csi "1;15" #\H) (:esc "H") (:csi "1;33" #\H) (:esc "H")))
            :steps ((:send (:csi "5;20" #\H) (:c0 :ht))
                    (:expect-cursor 5 33))
            :restore ((:send (:csi "3" #\g) (:csi "1;1" #\H) (:repeat 9 (:csi "8" #\C) (:esc "H")))))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "3" #\g) (:csi "6;12" #\H) (:esc "H") (:csi "6;30" #\H) (:esc "H")
                           (:csi "6;51" #\H) (:esc "H"))
                    (:send (:csi "1;1" #\H) (:text "Setting a tab stop")
                           (:csi "3;1" #\H)
                           (:text "All tab stops were cleared, then stops were set at the columns marked v.")
                           (:csi "4;1" #\H)
                           (:text "On row 8, A, B and C were each written after one tab, starting at column 1.")
                           (:csi "6;12" #\H) (:text "v") (:csi "6;30" #\H) (:text "v")
                           (:csi "6;51" #\H) (:text "v")
                           (:csi "8;12" #\H) (:text ".") (:csi "8;30" #\H) (:text ".")
                           (:csi "8;51" #\H) (:text ".")
                           (:csi "10;1" #\H) (:text "Each letter should cover the dot under its mark.")
                           (:csi "12;1" #\H)
                           (:text "Right after the first tab the terminal was asked where the cursor is.")
                           (:csi "13;1" #\H) (:text "Correct answer:      row 8, column 12"))
                    (:send (:csi "8;1" #\H) (:c0 :ht))
                    (:expect-cursor 8 12)
                    (:show-observation :at (14 1) :label "Terminal answered:   ")
                    (:send (:csi "8;1" #\H) (:c0 :ht) (:text "A") (:c0 :ht) (:text "B") (:c0 :ht) (:text "C")
                           (:csi "22;1" #\H))
                    (:snapshot))
            :restore ((:send (:csi "3" #\g) (:csi "1;1" #\H) (:repeat 9 (:csi "8" #\C) (:esc "H")))))))

(behaviour :id ecma-48/tabs/tbc-zero-clears-stop-at-cursor :origin :ecma-48 :level 1
  :title "TBC 0 clears only the tab stop at the cursor column"
  :description "CSI 0 g clears the character tabulation stop at the active position; the other stops stay, so HT skips the cleared column."
  :plain-title "Removing one tab stop"
  :explain "A program can remove the tab stop at the column where the cursor is, leaving all the other stops in place. Programs that change a table's layout use it to drop one column boundary without resetting the rest."
  :you-should-see "Tab stops were set at columns 12, 30 and 51, marked v on row 6, and the one at column 30 was then removed (the x mark). On row 8, A and B were each written after one tab from column 1: A covers the dot at column 12 and B covers the dot at column 51; nothing lands on the x. The line \"Terminal answered:\" matches the line above it, \"Correct answer: row 8, column 51\", where the second tab ended. When the stop is not removed, B lands under the x at column 30 and the dot at column 51 stays visible."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows. The VT100 is the first widely used implementer of these ECMA-48 / ANSI X3.64 functions, not the standard itself.")
  :sequences ((:csi "0" #\g :name "TBC"))
  :area :tabs :observability (:cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply ecma-48/cursor/cup ecma-48/tabs/hts-sets-tab-stop)
  :sources ((:doc :ecma-48-5 :where "8.3.154 TBC, parameter 0, p. 73")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, TBC – Tabulation Clear"))
  :status :verified
  :notes "Tests set their own stops and put stops back at every 8th column afterwards."
  :tests ((test :slug :zero-parameter :kind :cursor
            :setup ((:send (:csi "3" #\g) (:csi "1;15" #\H) (:esc "H") (:csi "1;33" #\H) (:esc "H")
                           (:csi "1;50" #\H) (:esc "H")))
            :steps ((:send (:csi "1;15" #\H) (:csi "0" #\g) (:csi "5;1" #\H) (:c0 :ht))
                    (:expect-cursor 5 33))
            :restore ((:send (:csi "3" #\g) (:csi "1;1" #\H) (:repeat 9 (:csi "8" #\C) (:esc "H")))))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "3" #\g) (:csi "6;12" #\H) (:esc "H") (:csi "6;30" #\H) (:esc "H")
                           (:csi "6;51" #\H) (:esc "H") (:csi "6;30" #\H) (:csi "0" #\g))
                    (:send (:csi "1;1" #\H) (:text "Removing one tab stop")
                           (:csi "3;1" #\H)
                           (:text "Tab stops were set at the columns marked v and x, then the x stop removed.")
                           (:csi "4;1" #\H)
                           (:text "On row 8, A and B were each written after one tab, starting at column 1.")
                           (:csi "6;12" #\H) (:text "v") (:csi "6;30" #\H) (:text "x")
                           (:csi "6;51" #\H) (:text "v")
                           (:csi "8;12" #\H) (:text ".") (:csi "8;51" #\H) (:text ".")
                           (:csi "10;1" #\H)
                           (:text "Each letter should cover a dot; nothing should land under the x.")
                           (:csi "12;1" #\H)
                           (:text "Right after the second tab the terminal was asked where the cursor is.")
                           (:csi "13;1" #\H) (:text "Correct answer:      row 8, column 51"))
                    (:send (:csi "8;1" #\H) (:c0 :ht) (:c0 :ht))
                    (:expect-cursor 8 51)
                    (:show-observation :at (14 1) :label "Terminal answered:   ")
                    (:send (:csi "8;1" #\H) (:c0 :ht) (:text "A") (:c0 :ht) (:text "B")
                           (:csi "22;1" #\H))
                    (:snapshot))
            :restore ((:send (:csi "3" #\g) (:csi "1;1" #\H) (:repeat 9 (:csi "8" #\C) (:esc "H")))))))


(behaviour :id ecma-48/tabs/tbc-no-parameter-means-zero :origin :ecma-48 :level 1
  :title "TBC with no parameter acts as TBC 0, clearing the stop at the cursor"
  :description "CSI g with the parameter omitted takes the default value 0 and so clears only the character tabulation stop at the active position."
  :plain-title "Removing one tab stop with the short form"
  :explain "When a program sends the code for removing tab stops without a number, the terminal must treat it as \"remove the stop at the cursor\" and leave all other stops alone. Terminal libraries usually send this short form, so getting the default wrong removes the wrong stops or none."
  :you-should-see "Tab stops were set at columns 12, 30 and 51, marked v on row 6, and the one at column 30 was then removed with the short form, which gives no number (the x mark). On row 8, A and B were each written after one tab from column 1: A covers the dot at column 12 and B covers the dot at column 51; nothing lands on the x. The line \"Terminal answered:\" matches the line above it, \"Correct answer: row 8, column 51\", where the second tab ended. When the stop is not removed, B lands under the x at column 30 and the dot at column 51 stays visible."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows. The VT100 is the first widely used implementer of these ECMA-48 / ANSI X3.64 functions, not the standard itself.")
  :sequences ((:csi "" #\g :name "TBC"))
  :area :tabs :observability (:cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply ecma-48/cursor/cup ecma-48/tabs/hts-sets-tab-stop)
  :sources ((:doc :ecma-48-5 :where "8.3.154 TBC, parameter default value, p. 73")
            (:doc :ecma-48-5 :where "5.4.2 Parameter string format, e, p. 12")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, TBC – Tabulation Clear"))
  :status :verified
  :notes "Split from ecma-48/tabs/tbc-zero-clears-stop-at-cursor because terminals differ on the default alone: the pinned libghostty-vt clears the stop for CSI 0 g but not for CSI g. Tests set their own stops and put stops back at every 8th column afterwards."
  :tests ((test :slug :no-parameter :kind :cursor
            :setup ((:send (:csi "3" #\g) (:csi "1;15" #\H) (:esc "H") (:csi "1;33" #\H) (:esc "H")
                           (:csi "1;50" #\H) (:esc "H")))
            :steps ((:send (:csi "1;33" #\H) (:csi "" #\g) (:csi "5;1" #\H) (:c0 :ht))
                    (:expect-cursor 5 15)
                    (:send (:c0 :ht))
                    (:expect-cursor 5 50))
            :restore ((:send (:csi "3" #\g) (:csi "1;1" #\H) (:repeat 9 (:csi "8" #\C) (:esc "H")))))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "3" #\g) (:csi "6;12" #\H) (:esc "H") (:csi "6;30" #\H) (:esc "H")
                           (:csi "6;51" #\H) (:esc "H") (:csi "6;30" #\H) (:csi "" #\g))
                    (:send (:csi "1;1" #\H) (:text "Removing one tab stop with the short form (no number)")
                           (:csi "3;1" #\H)
                           (:text "Stops were set at the columns marked v and x; the x stop was then removed.")
                           (:csi "4;1" #\H)
                           (:text "On row 8, A and B were each written after one tab, starting at column 1.")
                           (:csi "6;12" #\H) (:text "v") (:csi "6;30" #\H) (:text "x")
                           (:csi "6;51" #\H) (:text "v")
                           (:csi "8;12" #\H) (:text ".") (:csi "8;51" #\H) (:text ".")
                           (:csi "10;1" #\H)
                           (:text "Each letter should cover a dot; nothing should land under the x.")
                           (:csi "12;1" #\H)
                           (:text "Right after the second tab the terminal was asked where the cursor is.")
                           (:csi "13;1" #\H) (:text "Correct answer:      row 8, column 51"))
                    (:send (:csi "8;1" #\H) (:c0 :ht) (:c0 :ht))
                    (:expect-cursor 8 51)
                    (:show-observation :at (14 1) :label "Terminal answered:   ")
                    (:send (:csi "8;1" #\H) (:c0 :ht) (:text "A") (:c0 :ht) (:text "B")
                           (:csi "22;1" #\H))
                    (:snapshot))
            :restore ((:send (:csi "3" #\g) (:csi "1;1" #\H) (:repeat 9 (:csi "8" #\C) (:esc "H")))))))


(behaviour :id ecma-48/tabs/tbc-three-clears-all-stops :origin :ecma-48 :level 1
  :title "TBC 3 clears every tab stop"
  :description "CSI 3 g clears all character tabulation stops; a stop set afterwards is then the only one HT can reach."
  :plain-title "Removing all tab stops"
  :explain "A program can remove every tab stop at once, so it can then set exactly the stops it wants. Programs that print tables of their own layout clear the stops first so leftover stops from an earlier program do not get in the way."
  :you-should-see "Tab stops were set at the columns marked x on row 6, then all stops were removed and a single new stop was set at column 40, marked v. On row 8, A was written after one tab from column 1 and covers the dot under the v; no letter lands under an x. The line \"Terminal answered:\" matches the line above it, \"Correct answer: row 8, column 40\". When the old stops survive, A lands under the first x (or at column 9, a usual default stop) and the dot stays visible."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows. The VT100 is the first widely used implementer of these ECMA-48 / ANSI X3.64 functions, not the standard itself.")
  :sequences ((:csi "3" #\g :name "TBC"))
  :area :tabs :observability (:cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply ecma-48/cursor/cup ecma-48/tabs/hts-sets-tab-stop)
  :sources ((:doc :ecma-48-5 :where "8.3.154 TBC, parameter 3, p. 73")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, TBC – Tabulation Clear"))
  :status :verified
  :notes "Where HT goes with no stop left is not defined by ECMA-48 (DEC: the last column), so the clear is shown by setting one new stop after it and reaching only that one. Stops are put back at every 8th column afterwards."
  :tests ((test :slug :only-new-stop-remains :kind :cursor
            :setup ((:send (:csi "1;15" #\H) (:esc "H") (:csi "1;33" #\H) (:esc "H")))
            :steps ((:send (:csi "3" #\g) (:csi "1;50" #\H) (:esc "H") (:csi "5;1" #\H) (:c0 :ht))
                    (:expect-cursor 5 50))
            :restore ((:send (:csi "3" #\g) (:csi "1;1" #\H) (:repeat 9 (:csi "8" #\C) (:esc "H")))))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "6;12" #\H) (:esc "H") (:csi "6;30" #\H) (:esc "H")
                           (:csi "3" #\g) (:csi "6;40" #\H) (:esc "H"))
                    (:send (:csi "1;1" #\H) (:text "Removing all tab stops")
                           (:csi "3;1" #\H)
                           (:text "Stops were set at the columns marked x, then all stops were removed and")
                           (:csi "4;1" #\H)
                           (:text "one new stop was set at the column marked v. A was written after one tab.")
                           (:csi "6;12" #\H) (:text "x") (:csi "6;30" #\H) (:text "x")
                           (:csi "6;40" #\H) (:text "v")
                           (:csi "8;40" #\H) (:text ".")
                           (:csi "10;1" #\H)
                           (:text "A should cover the dot under the v; nothing should land under an x.")
                           (:csi "12;1" #\H)
                           (:text "Right after the tab the terminal was asked where the cursor is.")
                           (:csi "13;1" #\H) (:text "Correct answer:      row 8, column 40"))
                    (:send (:csi "8;1" #\H) (:c0 :ht))
                    (:expect-cursor 8 40)
                    (:show-observation :at (14 1) :label "Terminal answered:   ")
                    (:send (:csi "8;1" #\H) (:c0 :ht) (:text "A") (:csi "22;1" #\H))
                    (:snapshot))
            :restore ((:send (:csi "3" #\g) (:csi "1;1" #\H) (:repeat 9 (:csi "8" #\C) (:esc "H")))))))
