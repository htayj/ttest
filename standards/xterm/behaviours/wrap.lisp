(behaviour :id xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line :origin :xterm
  :title "With reverse-wraparound (45) and autowrap set, BS at column 1 moves to the last column of the line above"
  :description "When private mode 45 (reverse-wraparound) and DECAWM are set, a backspace with the cursor in the left column moves it to the right column of the previous line instead of stopping. xterm does so only when that previous line was continued onto the current one by autowrap."
  :plain-title "Backspacing from the start of a line into the line above"
  :explain "When a long command wraps onto a second line, deleting characters with backspace must be able to go back up into the first line. With this setting on, backspacing from the first column moves the cursor to the end of the line above, so line editors in shells can erase across the wrap."
  :you-should-see "Row 6 was filled with dots ending in a | in the last column, and an x after it wrapped to the start of row 7. Two backspaces were then sent and a # written. The # must have replaced the | at the end of row 6, with the cursor waiting there, and the x must still be at the start of row 7. If the # sits at the start of row 7 instead of the x, the backspace stopped at the edge."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where reverse-wraparound comes from, so it is the reference itself; the picture is xterm's own window.")
  :sequences ((:csi "?45" #\h :name "XTREVWRAP"))
  :area :wrap :observability (:cursor :grid) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Functions using CSI, CSI ? Pm h, DECSET, Ps = 4 5, Reverse-wraparound mode (XTREVWRAP)")
            (:doc :xterm-man :where "RESOURCES, VT100 Widget Resources, reverseWrap"))
  :status :verified
  :notes "ctlseqs and xterm.man give only the mode's name; that it needs DECAWM and applies across a line that wrapped is xterm's behaviour (cursor.c CursorBack, patch 412), so the tests set DECAWM and back up across a line that wrapped, which every reading of the mode covers. Since patch 383 the unconditional form, which backs up from column 1 whether or not the line above wrapped, is the separate mode 1045 (XTREVWRAP2, ctlseqs); esctest2 encodes the same split, so a terminal that reverse-wraps unconditionally under 45 still passes here. :restore resets mode 45."
  :tests ((test :slug :back-across-wrap :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "?7" #\h) (:csi "?45" #\h) (:csi "4;1" #\H) (:repeat 79 (:text "."))
                           (:text "|") (:text "x"))
                    (:expect-cursor 5 2)
                    (:send (:c0 :bs :bs))
                    (:expect-cursor 4 (:cols)))
            :restore ((:send (:csi "?45" #\l))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:csi "?7" #\h) (:csi "?45" #\h))
                    (:send (:csi "1;1" #\H) (:text "Backspacing from the start of a line into the line above")
                           (:csi "3;1" #\H)
                           (:text "Row 6 was filled with dots and a | in the last column; an x wrapped to row 7.")
                           (:csi "4;1" #\H)
                           (:text "Two backspaces then went back across the wrap and a # was written.")
                           (:csi "9;1" #\H)
                           (:text "The # must replace the | at the end of row 6, and the x stay below it.")
                           (:csi "10;1" #\H)
                           (:text "A # at the start of row 7 means backspace stopped at the left edge.")
                           (:csi "6;1" #\H) (:repeat 79 (:text ".")) (:text "|") (:text "x")
                           (:c0 :bs :bs))
                    (:expect-cursor 6 (:cols))
                    (:send (:text "#"))
                    (:expect-grid (:cell 6 (:cols) "#") (:cell 7 1 "x"))
                    (:snapshot))
            :restore ((:send (:csi "?45" #\l))))))
