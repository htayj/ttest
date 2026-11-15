(behaviour :id dec-vt420/geometry/decscpp-selects-132-columns :origin :dec-vt420
  :title "DECSCPP sets the page width to 132 columns, and to 80 for 0, 80 or no parameter"
  :description "CSI 132 $ | makes each page 132 columns wide, so the cursor can be addressed up to column 132; CSI $ |, CSI 0 $ | and CSI 80 $ | make it 80 columns wide."
  :plain-title "Setting the page width to 80 or 132 columns without clearing the screen"
  :explain "A program can ask for a wide screen of 132 columns, for tables and listings with long lines, and for the usual 80 columns again afterwards. Unlike the older switch for the same purpose, this request does not clear the screen."
  :you-should-see "The screen is wide: on row 8 the sentence \"the screen is 132 columns wide ->|\" ends with its bar in the last column, 132, at the far right. The line \"Terminal answered:\" must match the line \"Correct answer: row 8, column 132\" above it. If the screen stayed 80 columns wide, the sentence is crammed against the right edge of an ordinary-width screen and the terminal answers column 80."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware. xterm widens its window instead of switching to a narrower font, so the screenshot is wider than an 80-column one, and the X screen must be at least 792 pixels wide for the window to reach 132 columns.")
  :sequences ((:csi "Pn$" #\| :name "DECSCPP"))
  :area :geometry :observability (:cursor) :encoding-axis :any :detection :none :level 4
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :dec-vt420-doc :where "Chapter 6, Set Columns per Page (DECSCPP), p. 130, and Notes on DECSCPP, p. 131")
            (:doc :dec-std-070 :where "Chapter 5, DECSCPP, p. 5-73")
            (:doc :dec-vt510-doc :where "DECSCPP—Select 80 or 132 Columns per Page")
            (:doc :ctlseqs :where "CSI Ps $ |, Select columns per page (DECSCPP)"))
  :notes "Every test restores 80 columns, since the per-test reset checks the probed 24x80 geometry."
  :status :verified-provisional
  :tests ((test :slug :wide :kind :cursor
            :steps ((:send (:csi "132$" #\|) (:csi "1;999" #\H))
                    (:expect-cursor 1 132))
            :restore ((:send (:csi "80$" #\|))))
          (test :slug :default-is-80 :kind :cursor
            :steps ((:send (:csi "132$" #\|) (:csi "$" #\|) (:csi "1;999" #\H))
                    (:expect-cursor 1 80))
            :restore ((:send (:csi "80$" #\|))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:csi "132$" #\|) (:csi "2" #\J))
                    (:send (:csi "1;1" #\H) (:text "Setting the page width to 80 or 132 columns without clearing the screen")
                           (:csi "3;1" #\H)
                           (:text "The screen was switched to 132 columns, and the sentence on row 8 was")
                           (:csi "4;1" #\H)
                           (:text "written to end in column 132, the last one.")
                           (:csi "8;99" #\H) (:text "the screen is 132 columns wide ->|")
                           (:csi "11;1" #\H) (:text "Correct answer:      row 8, column 132"))
                    (:send (:csi "8;999" #\H))
                    (:expect-cursor 8 132)
                    (:show-observation :at (12 1) :label "Terminal answered:   ")
                    (:send (:csi "22;1" #\H))
                    (:snapshot))
            :restore ((:send (:csi "80$" #\|))))))

(behaviour :id dec-vt420/geometry/decslpp-sets-lines-per-page :origin :dec-vt420
  :title "DECSLPP sets the number of lines per page"
  :description "CSI 36 t selects 36-line pages, so the cursor can be addressed down to line 36. The VT420 supports page lengths of 24, 25, 36, 48, 72 and, for one session only, 144 lines; an arbitrary parameter is not a promise of that exact page length."
  :plain-title "Making the page taller"
  :explain "A program can ask for pages with more lines than the usual 24, for example 36, so that more text fits on one page. On a VT420 the page lives in the terminal's memory and the screen shows the part around the cursor; terminals in a window simply grow taller."
  :you-should-see "The page is 36 lines long: the line \"this is line 36, the last line of the page\" sits on the bottom row, with the cursor on it, and the report under \"Correct answer:\" says row 36. If the page stayed 24 lines long, that line ends up on row 24 and the report says row 24."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware. xterm makes its window taller instead of keeping a longer page in memory, so the screenshot is taller than a 24-line one.")
  :sequences ((:csi "Pn" #\t :name "DECSLPP"))
  :area :geometry :observability (:cursor) :encoding-axis :any :detection :none :level 4
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :dec-vt420-doc :where "Chapter 6, Set Lines per Page (DECSLPP), p. 132")
            (:doc :dec-std-070 :where "Chapter 5, DECSLPP, p. 5-75")
            (:doc :dec-vt510-doc :where "DECSLPP—Set Lines Per Page")
            (:doc :ctlseqs :where "CSI Ps ; Ps ; Ps t, Ps >= 24, Resize to Ps lines (DECSLPP)"))
  :notes "CSI Ps t with Ps below 24 is xterm's window manipulation (XTWINOPS); 24 and above is DECSLPP. Every test restores 24 lines, since the per-test reset checks the probed 24x80 geometry."
  :status :verified-provisional
  :tests ((test :slug :thirty-six :kind :cursor
            :steps ((:send (:csi "36" #\t) (:csi "999;1" #\H))
                    (:expect-cursor 36 1))
            :restore ((:send (:csi "24" #\t))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:csi "36" #\t) (:csi "2" #\J))
                    (:send (:csi "1;1" #\H) (:text "Making the page taller")
                           (:csi "3;1" #\H)
                           (:text "The page was set to 36 lines, and the line below was written on line 999,")
                           (:csi "4;1" #\H)
                           (:text "which must stop at the last line of the page, 36.")
                           (:csi "6;1" #\H) (:text "Correct answer:      row 36, column 43"))
                    (:send (:csi "999;1" #\H) (:text "this is line 36, the last line of the page"))
                    (:expect-cursor 36 43)
                    (:show-observation :at (7 1) :label "Terminal answered:   ")
                    (:send (:csi "36;43" #\H))
                    (:snapshot))
            :restore ((:send (:csi "24" #\t))))))

(behaviour :id dec-vt420/geometry/decsnls-sets-lines-per-screen :origin :dec-vt420
  :title "DECSNLS sets the number of lines the screen displays"
  :description "CSI Pn * | selects a screen font and its maximum displayed line count. The VT420 offers 24, 39 or 49 data lines plus a status line, rounds an unsupported request up to the next supported size, and caps it at the largest size. The displayed extent is also limited by the page length: with a 36-line page and CSI 36 * |, DECRQDE reports 36 displayed page lines."
  :plain-title "Showing more lines on the screen"
  :explain "A VT420 can fit more lines on the screen by switching to a smaller font. It chooses among sizes that fit 24, 39 or 49 lines of text, but shows no more text than the page holds. Here a program asks to see all 36 lines of a 36-line page, then checks how many are actually on view."
  :you-should-see "The screen shows 36 lines. The terminal was asked how much of the page it displays, and the line \"Terminal answered:\" must match the line \"Correct answer:\" above it, ESC [ 3 6 ; 8 0 ; 1 ; 1 ; 1 \" w: 36 lines and 80 columns, starting at line 1, column 1 of page 1. An answer starting with 24 means the screen still shows 24 lines."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware. xterm makes its window taller instead of switching to a smaller font.")
  :sequences ((:csi "Pn*" #\| :name "DECSNLS") (:csi "Pn" #\t :name "DECSLPP") (:csi "\"" #\v :name "DECRQDE"))
  :area :geometry :observability (:reply) :encoding-axis :any :detection :none :level 4
  :assumes (dec-vt420/reports/decrqde-reports-displayed-extent)
  :sources ((:doc :dec-vt420-doc :where "Chapter 11, Select Number of Lines/Screen (DECSNLS), p. 218")
            (:doc :dec-vt420-doc :where "Chapter 12, Report Displayed Extent (DECRPDE), p. 272")
            (:doc :dec-std-070 :where "Chapter 5, DECSNLS, p. 5-89")
            (:doc :dec-vt510-doc :where "DECSNLS—Set Lines Per Screen")
            (:doc :ctlseqs :where "CSI Ps * |, Select number of lines per screen (DECSNLS)"))
  :notes "The page is first made 36 lines long with DECSLPP, because the VT420 shows no more lines of a page than the page has (Notes on DECSNLS). Every test restores 24 lines."
  :status :verified-provisional
  :tests ((test :slug :twenty-four-then-thirty-six :kind :reply
            :steps ((:send (:csi "36" #\t) (:csi "24*" #\|) (:csi "\"" #\v))
                    (:expect-reply (:csi :params (24 :int :int :int :int) :intermediate "\"" :final #\w))
                    (:send (:csi "36*" #\|) (:csi "\"" #\v))
                    (:expect-reply (:csi :params (36 :int :int :int :int) :intermediate "\"" :final #\w)))
            :restore ((:send (:csi "24*" #\|) (:csi "24" #\t))))
          (test :slug :demo :kind :reply :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:csi "36" #\t) (:csi "36*" #\|) (:csi "2" #\J))
                    (:send (:csi "1;1" #\H) (:text "Showing more lines on the screen")
                           (:csi "3;1" #\H)
                           (:text "The page was made 36 lines long and the screen set to show 36 lines; then")
                           (:csi "4;1" #\H)
                           (:text "the terminal was asked how much of the page it displays.")
                           (:csi "6;1" #\H) (:text "Correct answer:      ESC [ 3 6 ; 8 0 ; 1 ; 1 ; 1 \" w")
                           (:csi "36;1" #\H) (:text "this is line 36") (:csi "" #\H)
                           (:csi "\"" #\v))
                    (:expect-reply (:csi :params (36 80 1 1 1) :intermediate "\"" :final #\w))
                    (:show-observation :at (7 1) :label "Terminal answered:   ")
                    (:send (:csi "36;16" #\H))
                    (:snapshot))
            :restore ((:send (:csi "24*" #\|) (:csi "24" #\t))))))
