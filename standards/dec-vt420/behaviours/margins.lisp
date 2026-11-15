(behaviour :id dec-vt420/margins/declrmm-gates-left-right-margins :origin :dec-vt420
  :title "DECSLRM is recognised only while DECLRMM is set, and resetting DECLRMM restores full-width margins"
  :description "With left-right margin mode (DECLRMM, CSI ? 69 h/l) reset, CSI Pl ; Pr s does not set margins: the cursor is not homed and text keeps wrapping at the page edge. Setting DECLRMM makes DECSLRM effective; resetting it again puts the left and right margins back at the page borders."
  :plain-title "Side margins only work after they are switched on"
  :explain "A VT420 can keep text inside a band of columns between a left and a right margin, but only after a program has switched that feature on; until then a request for side margins is ignored, and switching the feature off puts the margins back at the screen edges. Other terminals use the same code to save the cursor position, so the switch keeps older programs from narrowing the screen by accident."
  :you-should-see "Two long sentences, on rows 6 and 12, each run in one unbroken line from column 10 to near the right edge. The first was written after side margins at columns 10 to 30 were requested while the feature was off; the second after margins were switched on, set and switched off again. If the margins took hold either time, that sentence breaks at column 30 and its end continues on the line below, starting at column 10."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.")
  :sequences ((:csi "?69" #\h :name "DECLRMM") (:csi "Pl;Pr" #\s :name "DECSLRM"))
  :area :margins :observability (:cursor :grid) :encoding-axis :any :detection :none :level 4
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :dec-vt420-doc :where "Chapter 6, Vertical Split Screen Mode (DECVSSM), Description, p. 136")
            (:doc :dec-vt420-doc :where "Chapter 6, Set Left and Right Margins (DECSLRM), Notes on DECSLRM, p. 133")
            (:doc :dec-std-070 :where "Chapter 5, 5.4.3, SET/RESET LEFT RIGHT MARGIN MODE DECLRMM, p. 5-29 and algorithm p. 5-30")
            (:doc :dec-vt510-doc :where "DECLRMM—Left Right Margin Mode, Description"))
  :notes "The VT420 manual calls the mode DECVSSM (vertical split screen mode); the VT510 manual and STD 070 call it DECLRMM. With DECLRMM reset, xterm and the VT510 treat CSI s as SCOSC (save cursor), which also leaves the cursor where it is."
  :status :verified-provisional
  :tests ((test :slug :ignored-while-off :kind :cursor
            :steps ((:send (:csi "?69" #\l) (:csi "5;5" #\H) (:csi "10;20" #\s))
                    (:expect-cursor 5 5)
                    (:send (:csi "?7" #\h) (:csi "5;19" #\H) (:text "abc"))
                    (:expect-cursor 5 22)
                    (:expect-grid (:cell 5 21 "c") (:cell 6 10 " "))))
          (test :slug :switching-off-clears :kind :cursor
            :steps ((:send (:csi "?69" #\h) (:csi "10;20" #\s) (:csi "?69" #\l))
                    (:send (:csi "?7" #\h) (:csi "5;19" #\H) (:text "abc"))
                    (:expect-cursor 5 22)
                    (:expect-grid (:cell 5 21 "c") (:cell 6 10 " ")))
            :restore ((:send (:csi "?69" #\l))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:csi "?7" #\h) (:csi "?69" #\l))
                    (:send (:csi "1;1" #\H) (:text "Side margins only work after they are switched on")
                           (:csi "3;1" #\H)
                           (:text "Side margins at columns 10 to 30 were asked for while the feature was off,")
                           (:csi "4;1" #\H)
                           (:text "so this sentence must run on in one line:")
                           (:csi "9;1" #\H)
                           (:text "Then side margins were switched on, set to columns 10 to 30, and switched")
                           (:csi "10;1" #\H)
                           (:text "off again, which puts them back at the screen edges:")
                           (:csi "15;1" #\H)
                           (:text "If side margins took hold, a sentence breaks at column 30 and its end")
                           (:csi "16;1" #\H)
                           (:text "carries on at column 10 of the line below it."))
                    (:send (:csi "10;30" #\s) (:csi "6;10" #\H)
                           (:text "This sentence runs on in one line, well past column 30, to here."))
                    (:expect-cursor 6 74)
                    (:send (:csi "?69" #\h) (:csi "10;30" #\s) (:csi "?69" #\l) (:csi "12;10" #\H)
                           (:text "Margins were switched off again, so this one runs past 30 too."))
                    (:expect-cursor 12 72)
                    (:send (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt420/margins/decslrm-sets-left-and-right-margins :origin :dec-vt420
  :title "DECSLRM sets the left and right margins"
  :description "With DECLRMM set, CSI Pl ; Pr s makes column Pl the left margin and column Pr the right margin of the scrolling region; DECRQSS s reports them, and with DECOM set the cursor cannot move right of column Pr."
  :plain-title "Setting the left and right margins"
  :explain "Once side margins are switched on, a program can choose the first and last column of the area in which text wraps and scrolls. Split-screen programs use this to keep a side panel still while the text in the rest of the screen moves."
  :you-should-see "Row 8 shows a row of dots between two square brackets, at columns 9 and 21. With margins set to columns 10 and 20 and origin mode on, L was sent to the first column of the margin area and R to column 99; R must stop at the right margin. So L and R sit just inside the brackets, covering the first and the last dot. If the margins were not set, L lands at the left edge of the screen and R at the far right edge, and both dots stay visible."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.")
  :sequences ((:csi "Pl;Pr" #\s :name "DECSLRM") (:csi "?69" #\h :name "DECLRMM"))
  :area :margins :observability (:cursor :status) :encoding-axis :any :detection :none :level 4
  :assumes (ecma-48/reports/cpr-reply dec-vt100/reports/cpr-honours-origin-mode)
  :sources ((:doc :dec-vt420-doc :where "Chapter 6, Set Left and Right Margins (DECSLRM), p. 133")
            (:doc :dec-std-070 :where "Chapter 5, 5.4.3, SET LEFT AND RIGHT MARGINS DECSLRM, p. 5-27")
            (:doc :dec-std-070 :where "Chapter 5, 5.4.4, CURSOR POSITION CUP, Notes 1-2 and algorithm, p. 5-49 to 5-50")
            (:doc :dec-vt510-doc :where "DECSLRM—Set Left and Right Margins")
            (:doc :dec-vt510-doc :where "DECRQSS—Request Selection or Setting, DECSLRM selector s"))
  :status :verified-provisional
  :tests ((test :slug :margins :kind :cursor
            :steps ((:send (:csi "?69" #\h) (:csi "10;20" #\s))
                    (:via (:decrqss (:expect-status "s" :params (10 20)))
                          (:cpr (:send (:csi "?6" #\h) (:csi "1;999" #\H))
                                (:expect-cursor 1 11))))
            :restore ((:send (:csi "?6" #\l) (:csi "?69" #\l))))
          (test :slug :clamped-by-right-margin :kind :cursor
            :steps ((:send (:csi "?69" #\h) (:csi "10;20" #\s) (:csi "?6" #\h) (:csi "1;999" #\H))
                    (:expect-cursor 1 11))
            :restore ((:send (:csi "?6" #\l) (:csi "?69" #\l))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:csi "?69" #\l))
                    (:send (:csi "1;1" #\H) (:text "Setting the left and right margins")
                           (:csi "3;1" #\H)
                           (:text "The side margins were set to columns 10 and 20, and origin mode was turned")
                           (:csi "4;1" #\H)
                           (:text "on. L was sent to the first column inside the margins and R to column 99,")
                           (:csi "5;1" #\H)
                           (:text "which must stop at the right margin:")
                           (:csi "8;9" #\H) (:text "[...........]")
                           (:csi "10;1" #\H)
                           (:text "L and R should sit just inside the brackets, covering the end dots."))
                    (:send (:csi "?69" #\h) (:csi "10;20" #\s) (:csi "8;9" #\r) (:csi "?6" #\h)
                           (:csi "1;1" #\H) (:text "L") (:csi "1;999" #\H))
                    (:expect-cursor 1 11)
                    (:send (:text "R") (:csi "?6" #\l) (:csi "" #\r) (:csi "?69" #\l) (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt420/margins/decslrm-homes-cursor :origin :dec-vt420
  :title "DECSLRM returns the insertion point to the page origin"
  :description "Executing DECSLRM (with DECLRMM set and origin mode reset) moves the cursor to column 1 of line 1, whether the margins are given or defaulted."
  :plain-title "Setting side margins sends the cursor home"
  :explain "When a program sets the left and right margins, the cursor jumps to the top-left corner of the screen. Programs rely on this so that, after changing the margins, they know exactly where the next text will appear."
  :you-should-see "A star covers the dot in the top-left corner of the screen. The cursor had been placed on row 12, column 30, on the second dot, before the side margins were set, and the star was written straight afterwards. If setting the margins did not send the cursor home, the star covers the dot on row 12 instead and the top-left dot stays visible."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.")
  :sequences ((:csi "Pl;Pr" #\s :name "DECSLRM") (:csi "?69" #\h :name "DECLRMM"))
  :area :margins :observability (:cursor) :encoding-axis :any :detection :none :level 4
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :dec-vt420-doc :where "Chapter 6, Set Left and Right Margins (DECSLRM), Notes on DECSLRM, p. 133")
            (:doc :dec-std-070 :where "Chapter 5, 5.4.3, SET LEFT AND RIGHT MARGINS DECSLRM, Note 1, p. 5-27")
            (:doc :dec-vt510-doc :where "DECSLRM—Set Left and Right Margins, Notes on DECSLRM"))
  :notes "With origin mode set, STD 070 homes the cursor to the top and left margins, while the VT420 and VT510 manuals say column 1, line 1 of the page; the tests keep origin mode reset, where both agree."
  :status :verified-provisional
  :tests ((test :slug :with-margins :kind :cursor
            :steps ((:send (:csi "?69" #\h) (:csi "5;5" #\H) (:csi "10;20" #\s))
                    (:expect-cursor 1 1))
            :restore ((:send (:csi "?69" #\l))))
          (test :slug :defaulted :kind :cursor
            :steps ((:send (:csi "?69" #\h) (:csi "7;30" #\H) (:csi "" #\s))
                    (:expect-cursor 1 1))
            :restore ((:send (:csi "?69" #\l))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:csi "?69" #\l))
                    (:send (:csi "1;1" #\H) (:text ". <- a star should cover this dot")
                           (:csi "3;1" #\H) (:text "Setting side margins sends the cursor home")
                           (:csi "5;1" #\H)
                           (:text "The cursor was put on row 12, column 30, and then the side margins were")
                           (:csi "6;1" #\H)
                           (:text "set. That must send the cursor to the top-left corner of the screen, where")
                           (:csi "7;1" #\H)
                           (:text "a star was written straight afterwards.")
                           (:csi "12;30" #\H) (:text ". <- a star here means the cursor stayed"))
                    (:send (:csi "12;30" #\H) (:csi "?69" #\h) (:csi "10;70" #\s))
                    (:expect-cursor 1 1)
                    (:send (:text "*") (:csi "?69" #\l) (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt420/margins/decslrm-ignores-invalid-margins :origin :dec-vt420
  :title "DECSLRM is ignored when the left margin is not less than the right margin"
  :description "A DECSLRM whose left margin is equal to or greater than its right margin (a region narrower than two columns, or reversed) is not executed; the previous left and right margins stay in force."
  :plain-title "Impossible side margins are ignored"
  :explain "If a program asks for a left margin that is not to the left of the right margin, the terminal ignores the request and keeps the margins it had. Ignoring a mistaken request is safer than squeezing all the text into a strip that makes no sense."
  :you-should-see "The alphabet is written between two columns of bars at columns 9 and 21: abcdefghijk on row 8, lmnopqrstuv on row 9 and wxyz on row 10, all inside the bars. Margins at columns 10 and 20 were set first, then two impossible requests were sent, which must be ignored. If one of them was obeyed, the alphabet runs straight across the bars instead of wrapping inside them."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.")
  :sequences ((:csi "Pl;Pr" #\s :name "DECSLRM") (:csi "?69" #\h :name "DECLRMM"))
  :area :margins :observability (:cursor :status :grid) :encoding-axis :any :detection :none :level 4
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :dec-vt420-doc :where "Chapter 6, Set Left and Right Margins (DECSLRM), Notes on DECSLRM, p. 133")
            (:doc :dec-std-070 :where "Chapter 5, 5.4.3, SET LEFT AND RIGHT MARGINS DECSLRM, Note 2 and algorithm, p. 5-27 to 5-28")
            (:doc :dec-vt510-doc :where "DECSLRM—Set Left and Right Margins, Notes on DECSLRM"))
  :notes "The manuals state the constraint (left less than right, at least two columns); STD 070 states the consequence (not executed). STD 070 also ignores a right margin beyond the page width, which the VT420 manual leaves open; that case is not tested."
  :status :verified-provisional
  :tests ((test :slug :reversed :kind :cursor
            :steps ((:send (:csi "?69" #\h) (:csi "10;20" #\s) (:csi "30;25" #\s))
                    (:via (:decrqss (:expect-status "s" :params (10 20)))
                          (:cpr (:send (:csi "?7" #\h) (:csi "5;19" #\H) (:text "abc"))
                                (:expect-cursor 6 11))))
            :restore ((:send (:csi "?69" #\l))))
          (test :slug :single-column :kind :cursor
            :steps ((:send (:csi "?69" #\h) (:csi "10;20" #\s) (:csi "15;15" #\s))
                    (:via (:decrqss (:expect-status "s" :params (10 20)))
                          (:cpr (:send (:csi "?7" #\h) (:csi "5;19" #\H) (:text "abc"))
                                (:expect-cursor 6 11))))
            :restore ((:send (:csi "?69" #\l))))
          (test :slug :wrap-unchanged :kind :cursor
            :steps ((:send (:csi "?69" #\h) (:csi "10;20" #\s) (:csi "30;25" #\s) (:csi "15;15" #\s)
                           (:csi "?7" #\h) (:csi "5;19" #\H) (:text "abc"))
                    (:expect-cursor 6 11)
                    (:expect-grid (:cell 5 20 "b") (:cell 6 10 "c")))
            :restore ((:send (:csi "?69" #\l))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:csi "?7" #\h) (:csi "?69" #\l))
                    (:send (:csi "1;1" #\H) (:text "Impossible side margins are ignored")
                           (:csi "3;1" #\H)
                           (:text "Margins at columns 10 and 20 were set, then a left margin right of the")
                           (:csi "4;1" #\H)
                           (:text "right one, and a margin area one column wide, were asked for. Both must be")
                           (:csi "5;1" #\H)
                           (:text "ignored, so the alphabet below wraps between the bars:")
                           (:csi "8;9" #\H) (:text "|") (:csi "8;21" #\H) (:text "|")
                           (:csi "9;9" #\H) (:text "|") (:csi "9;21" #\H) (:text "|")
                           (:csi "10;9" #\H) (:text "|") (:csi "10;21" #\H) (:text "|")
                           (:csi "13;1" #\H)
                           (:text "If a bad request was obeyed, the letters run straight across the bars."))
                    (:send (:csi "?69" #\h) (:csi "10;20" #\s) (:csi "30;25" #\s) (:csi "15;15" #\s)
                           (:csi "8;10" #\H) (:text "abcdefghijklmnopqrstuvwxyz"))
                    (:expect-cursor 10 14)
                    (:send (:csi "?69" #\l) (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt420/margins/cup-honours-left-right-margins :origin :dec-vt420
  :title "With DECOM set, CUP addresses columns from the left margin and cannot pass the right margin"
  :description "When origin mode is set, CUP column 1 is the left margin and line 1 the top margin; a column beyond the margin area places the cursor at the right margin, and CPR reports the position relative to the top and left margins."
  :plain-title "With origin mode, rows and columns count from the margins"
  :explain "In origin mode a program gives positions relative to the top-left corner of its margin area instead of the whole screen, and the cursor cannot leave that area. With side margins, column 1 is the left margin, so a program can draw inside a panel without knowing where the panel sits on the screen."
  :you-should-see "A frame of + - and | characters stands in the middle of the screen with the letter A in its top-left inside corner and Z in its bottom-right inside corner. Origin mode was on with the margins just inside the frame; A was sent to row 1, column 1 and Z to row 99, column 99. If positions counted from the screen instead, A lands in the top-left corner of the screen over the title, and Z in the bottom-right corner of the screen."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.")
  :sequences ((:csi "Pl;Pc" #\H :name "CUP") (:csi "Pl;Pr" #\s :name "DECSLRM") (:csi "?6" #\h :name "DECOM"))
  :area :margins :observability (:cursor :grid) :encoding-axis :any :detection :none :level 4
  :assumes (ecma-48/reports/cpr-reply dec-vt100/reports/cpr-honours-origin-mode)
  :sources ((:doc :dec-vt420-doc :where "Chapter 6, Origin Mode (DECOM), Description, p. 135")
            (:doc :dec-std-070 :where "Chapter 5, 5.4.4, CURSOR POSITION CUP, Notes 1-2 and algorithm, p. 5-49 to 5-50")
            (:doc :dec-std-070 :where "Chapter 5, 5.4.3, SET/RESET ORIGIN MODE DECOM, p. 5-31")
            (:doc :dec-std-070 :where "Chapter 5, 5.4.4, CURSOR POSITION REPORT CPR, Note 1, p. 5-53"))
  :notes "The VT420 manual's DECOM text names only the top and bottom margins; STD 070 (CUP, CPR and DECOM) extends origin mode to the left margin. The scored grid test resets DECOM before reading the screen, so the checksum route reads absolute cells."
  :status :verified-provisional
  :tests ((test :slug :clamped-at-right-margin :kind :cursor
            :steps ((:send (:csi "?69" #\h) (:csi "10;20" #\s) (:csi "?6" #\h) (:csi "1;99" #\H))
                    (:expect-cursor 1 11))
            :restore ((:send (:csi "?6" #\l) (:csi "?69" #\l))))
          (test :slug :counts-from-margins :kind :grid
            :steps ((:send (:csi "?69" #\h) (:csi "10;20" #\s) (:csi "5;15" #\r) (:csi "?6" #\h)
                           (:csi "1;1" #\H) (:text "X") (:csi "3;4" #\H) (:text "Y")
                           (:csi "?6" #\l) (:csi "" #\r))
                    (:expect-grid (:cell 5 10 "X") (:cell 7 13 "Y") (:cell 1 1 " ") (:cell 3 4 " ")))
            :restore ((:send (:csi "?69" #\l))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:csi "?69" #\l))
                    (:send (:csi "1;1" #\H) (:text "With origin mode, rows and columns count from the margins")
                           (:csi "3;1" #\H)
                           (:text "Origin mode was on, with the margins just inside the frame. A was sent to")
                           (:csi "4;1" #\H)
                           (:text "row 1, column 1 and Z to row 99, column 99. Counted from the margins, A")
                           (:csi "5;1" #\H)
                           (:text "is in the frame's top-left inside corner and Z in its bottom-right one.")
                           (:csi "7;29" #\H) (:text "+") (:repeat 21 (:text "-")) (:text "+")
                           (:csi "8;29" #\H) (:text "|") (:csi "8;51" #\H) (:text "|")
                           (:csi "9;29" #\H) (:text "|") (:csi "9;51" #\H) (:text "|")
                           (:csi "10;29" #\H) (:text "|") (:csi "10;51" #\H) (:text "|")
                           (:csi "11;29" #\H) (:text "|") (:csi "11;51" #\H) (:text "|")
                           (:csi "12;29" #\H) (:text "+") (:repeat 21 (:text "-")) (:text "+"))
                    (:send (:csi "?69" #\h) (:csi "30;50" #\s) (:csi "8;11" #\r) (:csi "?6" #\h)
                           (:csi "1;1" #\H) (:text "A") (:csi "99;99" #\H))
                    (:expect-cursor 4 21)
                    (:send (:text "Z") (:csi "?6" #\l) (:csi "" #\r) (:csi "?69" #\l) (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt420/margins/decawm-wraps-at-right-margin :origin :dec-vt420
  :title "With autowrap, text that reaches the right margin continues at the left margin of the next line"
  :description "Inside the scrolling region, a graphic character written at the right margin leaves the cursor there with the last-column flag set; the next graphic character goes to the left margin of the following line, not to column 1."
  :plain-title "Text wraps at the right margin, back to the left margin"
  :explain "With side margins set and automatic wrapping on, text that reaches the right margin carries on at the left margin of the next line, not at the edge of the screen. This keeps text flowing inside a panel, like a column in a newspaper."
  :you-should-see "The sentence \"Text that reaches the right margin carries on at the left margin.\" is broken across four rows, up to 21 characters including spaces per row, all between the bars at columns 19 and 41. If the margins are not honoured, the sentence runs over the right bar to the screen edge and continues at the very start of the next row."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.")
  :sequences ((:csi "?7" #\h :name "DECAWM") (:csi "Pl;Pr" #\s :name "DECSLRM"))
  :area :margins :observability (:cursor :grid) :encoding-axis :any :detection :none :level 4
  :assumes (ecma-48/reports/cpr-reply dec-vt100/wrap/decawm-pending-wrap)
  :sources ((:doc :dec-vt420-doc :where "Chapter 6, Set Left and Right Margins (DECSLRM), p. 133")
            (:doc :dec-std-070 :where "Chapter 5, 5.11, INSERT OR REPLACE GRAPHIC CHARACTER, Description and algorithm, p. 5-139 to 5-141")
            (:doc :dec-std-070 :where "Chapter 5, 5.4.3, Margins And Scrolling, p. 5-23"))
  :notes "The VT420 manual's DECAWM text (Chapter 11, p. 191) speaks only of the right border of the page; the wrap at the right margin comes from STD 070's graphic-character algorithm."
  :status :verified-provisional
  :tests ((test :slug :wraps :kind :cursor
            :steps ((:send (:csi "?7" #\h) (:csi "?69" #\h) (:csi "10;20" #\s) (:csi "5;19" #\H) (:text "ab"))
                    (:expect-cursor 5 20)
                    (:send (:text "c"))
                    (:expect-cursor 6 11)
                    (:expect-grid (:cell 5 19 "a") (:cell 5 20 "b") (:cell 5 21 " ") (:cell 6 10 "c")
                                  (:cell 6 1 " ")))
            :restore ((:send (:csi "?69" #\l))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:csi "?7" #\h) (:csi "?69" #\l))
                    (:send (:csi "1;1" #\H) (:text "Text wraps at the right margin, back to the left margin")
                           (:csi "3;1" #\H)
                           (:text "Side margins were set at columns 20 and 40, just inside the bars, and one")
                           (:csi "4;1" #\H)
                           (:text "sentence was written from the left margin of row 6:")
                           (:csi "6;19" #\H) (:text "|") (:csi "6;41" #\H) (:text "|")
                           (:csi "7;19" #\H) (:text "|") (:csi "7;41" #\H) (:text "|")
                           (:csi "8;19" #\H) (:text "|") (:csi "8;41" #\H) (:text "|")
                           (:csi "9;19" #\H) (:text "|") (:csi "9;41" #\H) (:text "|")
                           (:csi "12;1" #\H)
                           (:text "Every letter should stay between the bars, wrapping onto the next row."))
                    (:send (:csi "?69" #\h) (:csi "20;40" #\s) (:csi "6;20" #\H)
                           (:text "Text that reaches the right margin carries on at the left margin."))
                    (:expect-cursor 9 22)
                    (:send (:csi "?69" #\l) (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt420/margins/cr-returns-to-left-margin :origin :dec-vt420
  :title "CR moves the cursor to the left margin, or to column 1 when the cursor is left of the margin"
  :description "With a left margin set, carriage return moves the cursor to the left margin when the cursor is at or right of it (inside the top and bottom margins), and to column 1 of the line when the cursor is left of the left margin."
  :plain-title "Carriage return goes back to the left margin"
  :explain "A carriage return sends the cursor back to the start of the line. With side margins set, the start of the line is the left margin when the cursor is inside the margins, and the edge of the screen when the cursor is to the left of them. Programs that write a panel line by line depend on this to start every line inside the panel."
  :you-should-see "On rows 6, 7 and 8 a star covers the dot in column 10, the left margin: each star was written after a carriage return from column 30. On row 10 a star covers the dot in column 1: that carriage return came from column 5, left of the margin. If carriage return ignores the margin, the stars on rows 6 to 8 land in column 1 and their dots stay visible; if it always goes to the margin, the star on row 10 lands in column 10."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.")
  :sequences ((:csi "Pl;Pr" #\s :name "DECSLRM") (:csi "?69" #\h :name "DECLRMM"))
  :area :margins :observability (:cursor) :encoding-axis :any :detection :none :level 4
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :dec-vt420-doc :where "Chapter 2, Table 2-2 C0 (7-Bit) Control Characters Recognized, Carriage return CR, p. 32")
            (:doc :dec-std-070 :where "Chapter 5, 5.4.4, CARRIAGE RETURN CR, Description, p. 5-58"))
  :notes "CR is a C0 control without a registry name in sequence forms yet, so :sequences lists only the margin functions."
  :status :verified-provisional
  :tests ((test :slug :inside-margins :kind :cursor
            :steps ((:send (:csi "?69" #\h) (:csi "10;20" #\s) (:csi "5;15" #\H) (:c0 :cr))
                    (:expect-cursor 5 10))
            :restore ((:send (:csi "?69" #\l))))
          (test :slug :left-of-margin :kind :cursor
            :steps ((:send (:csi "?69" #\h) (:csi "10;20" #\s) (:csi "5;5" #\H) (:c0 :cr))
                    (:expect-cursor 5 1))
            :restore ((:send (:csi "?69" #\l))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:csi "?69" #\l))
                    (:send (:csi "1;1" #\H) (:text "Carriage return goes back to the left margin")
                           (:csi "3;1" #\H)
                           (:text "The left margin is column 10. On rows 6 to 8 a carriage return was sent")
                           (:csi "4;1" #\H)
                           (:text "from column 30 and a star written: it must cover the dot in column 10.")
                           (:csi "6;10" #\H) (:text ".") (:csi "7;10" #\H) (:text ".")
                           (:csi "8;10" #\H) (:text ".")
                           (:csi "10;1" #\H) (:text ".") (:csi "10;12" #\H)
                           (:text "<- from column 5, left of the margin: the star covers column 1")
                           (:csi "12;1" #\H)
                           (:text "A dot left uncovered means the carriage return went to the wrong place."))
                    (:send (:csi "?69" #\h) (:csi "10;70" #\s)
                           (:csi "6;30" #\H) (:c0 :cr) (:text "*")
                           (:csi "7;30" #\H) (:c0 :cr) (:text "*")
                           (:csi "8;30" #\H) (:c0 :cr))
                    (:expect-cursor 8 10)
                    (:send (:text "*") (:csi "10;5" #\H) (:c0 :cr))
                    (:expect-cursor 10 1)
                    (:send (:text "*") (:csi "?69" #\l) (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt420/margins/ind-scrolls-only-margin-box :origin :dec-vt420
  :title "IND or LF at the bottom margin scrolls only the area inside all four margins"
  :description "With top, bottom, left and right margins set and the cursor at the bottom margin inside the left and right margins, IND (and LF) scrolls up only the cells between the four margins; text left and right of the margins does not move and a blank row appears at the bottom margin between the side margins."
  :plain-title "Scrolling stays inside the margin box"
  :explain "When the cursor moves down past the bottom margin, the terminal scrolls up only the text inside the box formed by the four margins; text to the left and right of the box stays where it is. This is what lets a program scroll one pane of a split screen while the panes beside it stand still."
  :you-should-see "Five rows of letters, a to e from top to bottom, run across the screen, with a frame around their middle part. Inside the frame the letters moved up one row, so the rows there read b, c, d, e and then a blank row at the bottom; outside the frame, on both sides, the rows still read a to e. If the whole lines scrolled, the side parts moved up too and the bottom row is blank all the way across."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.")
  :sequences ((:esc "D" :name "IND") (:csi "Pl;Pr" #\s :name "DECSLRM") (:csi "Pt;Pb" #\r :name "DECSTBM"))
  :area :margins :observability (:grid) :encoding-axis :any :detection :none :level 4
  :assumes (dec-vt100/scroll/ind-scrolls-only-the-region)
  :sources ((:doc :dec-vt420-doc :where "Chapter 6, Set Left and Right Margins (DECSLRM), p. 133")
            (:doc :dec-std-070 :where "Chapter 5, 5.4.3, Margins And Scrolling, p. 5-23 to 5-24")
            (:doc :dec-std-070 :where "Chapter 5, 5.4.3, INDEX IND, algorithm, p. 5-34")
            (:doc :dec-std-070 :where "Chapter 5, 5.14.2, Scroll Up, p. 5-210"))
  :status :verified-provisional
  :tests ((test :slug :index :kind :grid
            :steps ((:send (:csi "2;1" #\H) (:repeat 30 (:text "B")) (:csi "3;1" #\H) (:repeat 30 (:text "C"))
                           (:csi "4;1" #\H) (:repeat 30 (:text "D")) (:csi "5;1" #\H) (:repeat 30 (:text "E"))
                           (:csi "6;1" #\H) (:repeat 30 (:text "F")))
                    (:send (:csi "?69" #\h) (:csi "2;6" #\r) (:csi "10;20" #\s) (:csi "6;15" #\H) (:esc "D"))
                    (:expect-grid (:row 2 "BBBBBBBBBCCCCCCCCCCCBBBBBBBBBB")
                                  (:row 3 "CCCCCCCCCDDDDDDDDDDDCCCCCCCCCC")
                                  (:row 4 "DDDDDDDDDEEEEEEEEEEEDDDDDDDDDD")
                                  (:row 5 "EEEEEEEEEFFFFFFFFFFFEEEEEEEEEE")
                                  (:row 6 "FFFFFFFFF           FFFFFFFFFF")
                                  (:cursor 6 15)))
            :restore ((:send (:csi "" #\r) (:csi "?69" #\l))))
          (test :slug :line-feed :kind :grid
            :steps ((:send (:csi "20" #\l) (:csi "2;1" #\H) (:repeat 30 (:text "B")) (:csi "3;1" #\H)
                           (:repeat 30 (:text "C")))
                    (:send (:csi "?69" #\h) (:csi "2;3" #\r) (:csi "10;20" #\s) (:csi "3;15" #\H) (:c0 :lf))
                    (:expect-grid (:row 2 "BBBBBBBBBCCCCCCCCCCCBBBBBBBBBB")
                                  (:row 3 "CCCCCCCCC           CCCCCCCCCC")
                                  (:cursor 3 15)))
            :restore ((:send (:csi "" #\r) (:csi "?69" #\l))))
          (test :slug :demo :kind :grid :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:csi "?69" #\l))
                    (:send (:csi "1;1" #\H) (:text "Scrolling stays inside the margin box")
                           (:csi "3;1" #\H)
                           (:text "The four margins were set just inside the frame, and the cursor moved down")
                           (:csi "4;1" #\H)
                           (:text "past the bottom one: only the letters inside the frame may move up a row.")
                           (:csi "5;29" #\H) (:text "+") (:repeat 21 (:text "-")) (:text "+")
                           (:csi "6;10" #\H) (:repeat 19 (:text "a")) (:text "|") (:repeat 21 (:text "a"))
                           (:text "|") (:repeat 19 (:text "a"))
                           (:csi "7;10" #\H) (:repeat 19 (:text "b")) (:text "|") (:repeat 21 (:text "b"))
                           (:text "|") (:repeat 19 (:text "b"))
                           (:csi "8;10" #\H) (:repeat 19 (:text "c")) (:text "|") (:repeat 21 (:text "c"))
                           (:text "|") (:repeat 19 (:text "c"))
                           (:csi "9;10" #\H) (:repeat 19 (:text "d")) (:text "|") (:repeat 21 (:text "d"))
                           (:text "|") (:repeat 19 (:text "d"))
                           (:csi "10;10" #\H) (:repeat 19 (:text "e")) (:text "|") (:repeat 21 (:text "e"))
                           (:text "|") (:repeat 19 (:text "e"))
                           (:csi "11;29" #\H) (:text "+") (:repeat 21 (:text "-")) (:text "+")
                           (:csi "13;1" #\H)
                           (:text "Outside the frame the rows must still read a, b, c, d, e from the top;")
                           (:csi "14;1" #\H)
                           (:text "inside they read b, c, d, e and then a blank row."))
                    (:send (:csi "?69" #\h) (:csi "6;10" #\r) (:csi "30;50" #\s) (:csi "10;40" #\H) (:esc "D")
                           (:csi "" #\r) (:csi "?69" #\l))
                    (:expect-grid (:row 6 "         aaaaaaaaaaaaaaaaaaa|bbbbbbbbbbbbbbbbbbbbb|aaaaaaaaaaaaaaaaaaa")
                                  (:row 10 "         eeeeeeeeeeeeeeeeeee|                     |eeeeeeeeeeeeeeeeeee"))
                    (:send (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt420/margins/ich-dch-stay-inside-margins :origin :dec-vt420
  :title "ICH and DCH shift characters only up to the right margin and are ignored outside the side margins"
  :description "With left and right margins set, ICH shifts the characters from the cursor to the right margin rightwards (characters pushed past the right margin are lost) and DCH shifts them leftwards (blanks appear at the right margin); characters right of the right margin are unaffected, and with the cursor outside the side margins both are ignored."
  :plain-title "Inserting and deleting characters stays inside the side margins"
  :explain "When a program inserts or deletes characters in a line, the rest of the line shifts right or left, but only as far as the right margin: characters pushed past it are lost, gaps open at it, and text beyond it does not move. With the cursor outside the margins nothing happens. This lets an editor change one pane of a split screen without disturbing the pane next to it."
  :you-should-see "Rows 8 and 10 each hold a line of letters between two bars, with arrows outside the bars on both sides. On row 8 three blanks were inserted after \"abcde\": the letters after them moved right and the last three letters (2, 3, 4) were pushed out at the right bar. On row 10 three letters (f, g, h) were deleted: the rest moved left and a three-column gap opened just before the right bar. The bars and the arrows did not move. If the margins are ignored, the right bar and its arrows shift right on row 8 and left on row 10."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.")
  :sequences ((:csi "Pn" #\@ :name "ICH") (:csi "Pn" #\P :name "DCH") (:csi "Pl;Pr" #\s :name "DECSLRM"))
  :area :margins :observability (:grid) :encoding-axis :any :detection :none :level 4
  :assumes (ecma-48/edit/ich-inserts-blank-characters ecma-48/edit/dch-deletes-characters)
  :sources ((:doc :dec-vt420-doc :where "Chapter 6, Set Left and Right Margins (DECSLRM), p. 133")
            (:doc :dec-std-070 :where "Chapter 5, 5.11, INSERT CHARACTER ICH, Notes 1-2, p. 5-142")
            (:doc :dec-std-070 :where "Chapter 5, 5.11, DELETE CHARACTER DCH, Notes 2-3 and algorithm, p. 5-144 to 5-145")
            (:doc :dec-std-070 :where "Chapter 5, 5.4.3, Margins And Scrolling, table of controls affected by the margins, p. 5-24"))
  :status :verified-provisional
  :tests ((test :slug :insert :kind :grid
            :steps ((:send (:csi "5;1" #\H) (:text "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123"))
                    (:send (:csi "?69" #\h) (:csi "10;20" #\s) (:csi "5;12" #\H) (:csi "2" #\@))
                    (:expect-grid (:row 5 "ABCDEFGHIJK  LMNOPQRUVWXYZ0123")))
            :restore ((:send (:csi "?69" #\l))))
          (test :slug :delete :kind :grid
            :steps ((:send (:csi "5;1" #\H) (:text "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123"))
                    (:send (:csi "?69" #\h) (:csi "10;20" #\s) (:csi "5;12" #\H) (:csi "2" #\P))
                    (:expect-grid (:row 5 "ABCDEFGHIJKNOPQRST  UVWXYZ0123")))
            :restore ((:send (:csi "?69" #\l))))
          (test :slug :outside-ignored :kind :grid
            :steps ((:send (:csi "5;1" #\H) (:text "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123"))
                    (:send (:csi "?69" #\h) (:csi "10;20" #\s) (:csi "5;25" #\H) (:csi "2" #\@)
                           (:csi "5;5" #\H) (:csi "2" #\P))
                    (:expect-grid (:row 5 "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123")))
            :restore ((:send (:csi "?69" #\l))))
          (test :slug :demo :kind :grid :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:csi "?69" #\l))
                    (:send (:csi "1;1" #\H) (:text "Inserting and deleting characters stays inside the side margins")
                           (:csi "3;1" #\H)
                           (:text "Side margins were set just inside the bars. Row 8: three blanks inserted")
                           (:csi "4;1" #\H)
                           (:text "after abcde. Row 10: three letters deleted after abcde. The bars and the")
                           (:csi "5;1" #\H)
                           (:text "arrows outside them must not move.")
                           (:csi "8;1" #\H) (:repeat 18 (:text "<")) (:text "|abcdefghijklmnopqrstuvwxyz01234|")
                           (:repeat 18 (:text ">"))
                           (:csi "10;1" #\H) (:repeat 18 (:text "<")) (:text "|abcdefghijklmnopqrstuvwxyz01234|")
                           (:repeat 18 (:text ">"))
                           (:csi "13;1" #\H)
                           (:text "Row 8 loses 2, 3 and 4 at the right bar; row 10 gets a gap before it."))
                    (:send (:csi "?69" #\h) (:csi "20;50" #\s) (:csi "8;25" #\H) (:csi "3" #\@)
                           (:csi "10;25" #\H) (:csi "3" #\P) (:csi "?69" #\l))
                    (:expect-grid (:row 8 "<<<<<<<<<<<<<<<<<<|abcde   fghijklmnopqrstuvwxyz01|>>>>>>>>>>>>>>>>>>")
                                  (:row 10 "<<<<<<<<<<<<<<<<<<|abcdeijklmnopqrstuvwxyz01234   |>>>>>>>>>>>>>>>>>>"))
                    (:send (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt420/margins/il-dl-stay-inside-margins :origin :dec-vt420
  :title "IL and DL move only the part of each line between the left and right margins, and are ignored outside them"
  :description "With left and right margins set and the cursor inside them, IL scrolls down and DL scrolls up only the cells between the left and right margins, from the cursor line to the bottom margin; cells outside the side margins do not move. With the cursor outside the side margins, IL and DL are ignored."
  :plain-title "Inserting and deleting lines stays inside the side margins"
  :explain "When a program inserts or deletes a line, the lines below move down or up; with side margins set, only the part of each line between the margins moves and the text to the left and right stays put. This lets a program add or remove a line in one pane of a split screen without disturbing the pane next to it."
  :you-should-see "Five rows of letters, a to e from top to bottom, run across the screen, with a frame around their middle part. A line was inserted at the second row inside the frame: inside the frame the rows now read a, a blank row, b, c, d (e was pushed out at the bottom), while outside the frame they still read a to e. If whole lines moved, the side parts moved down as well."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.")
  :sequences ((:csi "Pn" #\L :name "IL") (:csi "Pn" #\M :name "DL") (:csi "Pl;Pr" #\s :name "DECSLRM"))
  :area :margins :observability (:grid) :encoding-axis :any :detection :none :level 4
  :assumes (dec-vt102/edit/il-stays-inside-scrolling-region dec-vt102/edit/dl-stays-inside-scrolling-region)
  :sources ((:doc :dec-vt420-doc :where "Chapter 6, Set Left and Right Margins (DECSLRM), p. 133")
            (:doc :dec-std-070 :where "Chapter 5, 5.11, INSERT LINE IL, Description and algorithm, p. 5-146 to 5-147")
            (:doc :dec-std-070 :where "Chapter 5, 5.11, DELETE LINE DL, Description and algorithm, p. 5-148 to 5-149")
            (:doc :dec-std-070 :where "Chapter 5, 5.14.2, Scroll Up and 5.14.3 Scroll Down, p. 5-210 to 5-211"))
  :notes "STD 070 also moves the cursor to the left margin after IL and DL; that cursor rule is not tested here."
  :status :verified-provisional
  :tests ((test :slug :insert :kind :grid
            :steps ((:send (:csi "2;1" #\H) (:repeat 30 (:text "B")) (:csi "3;1" #\H) (:repeat 30 (:text "C"))
                           (:csi "4;1" #\H) (:repeat 30 (:text "D")) (:csi "5;1" #\H) (:repeat 30 (:text "E"))
                           (:csi "6;1" #\H) (:repeat 30 (:text "F")))
                    (:send (:csi "?69" #\h) (:csi "10;20" #\s) (:csi "3;15" #\H) (:csi "" #\L))
                    (:expect-grid (:row 2 "BBBBBBBBBBBBBBBBBBBBBBBBBBBBBB")
                                  (:row 3 "CCCCCCCCC           CCCCCCCCCC")
                                  (:row 4 "DDDDDDDDDCCCCCCCCCCCDDDDDDDDDD")
                                  (:row 5 "EEEEEEEEEDDDDDDDDDDDEEEEEEEEEE")
                                  (:row 6 "FFFFFFFFFEEEEEEEEEEEFFFFFFFFFF")
                                  (:row 7 "         FFFFFFFFFFF")))
            :restore ((:send (:csi "?69" #\l))))
          (test :slug :delete :kind :grid
            :steps ((:send (:csi "2;1" #\H) (:repeat 30 (:text "B")) (:csi "3;1" #\H) (:repeat 30 (:text "C"))
                           (:csi "4;1" #\H) (:repeat 30 (:text "D")) (:csi "5;1" #\H) (:repeat 30 (:text "E"))
                           (:csi "6;1" #\H) (:repeat 30 (:text "F")))
                    (:send (:csi "?69" #\h) (:csi "10;20" #\s) (:csi "3;15" #\H) (:csi "" #\M))
                    (:expect-grid (:row 2 "BBBBBBBBBBBBBBBBBBBBBBBBBBBBBB")
                                  (:row 3 "CCCCCCCCCDDDDDDDDDDDCCCCCCCCCC")
                                  (:row 4 "DDDDDDDDDEEEEEEEEEEEDDDDDDDDDD")
                                  (:row 5 "EEEEEEEEEFFFFFFFFFFFEEEEEEEEEE")
                                  (:row 6 "FFFFFFFFF           FFFFFFFFFF")))
            :restore ((:send (:csi "?69" #\l))))
          (test :slug :outside-ignored :kind :grid
            :steps ((:send (:csi "2;1" #\H) (:repeat 30 (:text "B")) (:csi "3;1" #\H) (:repeat 30 (:text "C")))
                    (:send (:csi "?69" #\h) (:csi "10;20" #\s) (:csi "2;25" #\H) (:csi "" #\L)
                           (:csi "2;5" #\H) (:csi "" #\M))
                    (:expect-grid (:row 2 "BBBBBBBBBBBBBBBBBBBBBBBBBBBBBB")
                                  (:row 3 "CCCCCCCCCCCCCCCCCCCCCCCCCCCCCC")))
            :restore ((:send (:csi "?69" #\l))))
          (test :slug :demo :kind :grid :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:csi "?69" #\l))
                    (:send (:csi "1;1" #\H) (:text "Inserting and deleting lines stays inside the side margins")
                           (:csi "3;1" #\H)
                           (:text "The four margins were set just inside the frame, and one line was inserted")
                           (:csi "4;1" #\H)
                           (:text "at the second row inside it: only the letters inside the frame move down.")
                           (:csi "5;29" #\H) (:text "+") (:repeat 21 (:text "-")) (:text "+")
                           (:csi "6;10" #\H) (:repeat 19 (:text "a")) (:text "|") (:repeat 21 (:text "a"))
                           (:text "|") (:repeat 19 (:text "a"))
                           (:csi "7;10" #\H) (:repeat 19 (:text "b")) (:text "|") (:repeat 21 (:text "b"))
                           (:text "|") (:repeat 19 (:text "b"))
                           (:csi "8;10" #\H) (:repeat 19 (:text "c")) (:text "|") (:repeat 21 (:text "c"))
                           (:text "|") (:repeat 19 (:text "c"))
                           (:csi "9;10" #\H) (:repeat 19 (:text "d")) (:text "|") (:repeat 21 (:text "d"))
                           (:text "|") (:repeat 19 (:text "d"))
                           (:csi "10;10" #\H) (:repeat 19 (:text "e")) (:text "|") (:repeat 21 (:text "e"))
                           (:text "|") (:repeat 19 (:text "e"))
                           (:csi "11;29" #\H) (:text "+") (:repeat 21 (:text "-")) (:text "+")
                           (:csi "13;1" #\H)
                           (:text "Outside the frame the rows must still read a, b, c, d, e from the top;")
                           (:csi "14;1" #\H)
                           (:text "inside they read a, a blank row, b, c, d."))
                    (:send (:csi "?69" #\h) (:csi "6;10" #\r) (:csi "30;50" #\s) (:csi "7;40" #\H) (:csi "" #\L)
                           (:csi "" #\r) (:csi "?69" #\l))
                    (:expect-grid (:row 7 "         bbbbbbbbbbbbbbbbbbb|                     |bbbbbbbbbbbbbbbbbbb")
                                  (:row 10 "         eeeeeeeeeeeeeeeeeee|ddddddddddddddddddddd|eeeeeeeeeeeeeeeeeee"))
                    (:send (:csi "22;1" #\H))
                    (:snapshot)))))
