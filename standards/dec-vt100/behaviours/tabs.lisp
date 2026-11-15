(behaviour :id dec-vt100/tabs/ht-stops-at-last-column :origin :dec-vt100
  :title "HT with no further tab stop moves to the last column and never wraps"
  :description "When no tab stop lies to the right of the cursor, HT moves the cursor to the right margin (the last column); further HTs leave it there, and HT never moves the cursor to the next line, whatever DECAWM says."
  :plain-title "A tab past the last tab stop stops at the right edge"
  :explain "A tab moves the cursor to the next tab stop. When there are no more stops on the line, a DEC terminal moves the cursor to the last column and keeps it there, even with automatic wrapping on; it never continues onto the next line. Programs that line up columns with tabs depend on a tab never breaking a line."
  :you-should-see "On row 6, with tab stops only at columns 20 and 40, the digits 1, 2 and 3 cover the dots at columns 20, 40 and 80 (the far right): each was written after one tab. On row 8 the digit 4 covers the dot at the far right: it was written after three tabs from column 75. Row 9 stays empty. When a tab past the last stop wraps, 3 or 4 turns up at the start of the next row."
  :exemplar (:system :xterm-102 :stand-in t :caveat "Stand-in: xterm in VT102 mode, not genuine VT100 firmware. The terminal-simulator VT100 firmware capture passes its cursor checks but the digit 4 appears on row 9 instead of column 80 of row 8; xterm draws this demo correctly. The discrepancy persists after a two-second capture delay.")
  :sequences ((:c0 :ht) (:esc "H" :name "HTS") (:csi "3" #\g :name "TBC"))
  :area :tabs :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.1, Table 3-10 Control Characters, HT (to the right margin if no further tab stops)")
            (:doc :vt102-ug :where "Chapter 5, 5.5.2.8 Auto Wrap, note (the tab character never moves the cursor to the next line)"))
  :notes "Tests clear all stops (TBC 3) and set their own with HTS, then restore stops every 8 columns, the VT100 factory setting the per-test reset does not touch. Where HT goes between stops is ecma-48's. Firmware/simulator discrepancy (M2c G14): the digit 4 appears on row 9 instead of column 80 of row 8, although CPR passes. Captures at 200 ms and two seconds are identical; the xterm-102 stand-in supplies the exemplar instead."
  :status :verified
  :tests ((test :slug :no-stops :kind :cursor
            :steps ((:send (:csi "3" #\g) (:csi "3;1" #\H) (:c0 :ht))
                    (:expect-cursor 3 (:cols))
                    (:send (:c0 :ht))
                    (:expect-cursor 3 (:cols)))
            :restore ((:send (:csi "3" #\g) (:csi "1;9" #\H) (:esc "H") (:csi "1;17" #\H) (:esc "H") (:csi "1;25" #\H) (:esc "H")
                             (:csi "1;33" #\H) (:esc "H") (:csi "1;41" #\H) (:esc "H") (:csi "1;49" #\H) (:esc "H")
                             (:csi "1;57" #\H) (:esc "H") (:csi "1;65" #\H) (:esc "H") (:csi "1;73" #\H) (:esc "H"))))
          (test :slug :past-last-stop :kind :cursor
            :steps ((:send (:csi "3" #\g) (:csi "1;20" #\H) (:esc "H") (:csi "3;30" #\H) (:c0 :ht))
                    (:expect-cursor 3 (:cols)))
            :restore ((:send (:csi "3" #\g) (:csi "1;9" #\H) (:esc "H") (:csi "1;17" #\H) (:esc "H") (:csi "1;25" #\H) (:esc "H")
                             (:csi "1;33" #\H) (:esc "H") (:csi "1;41" #\H) (:esc "H") (:csi "1;49" #\H) (:esc "H")
                             (:csi "1;57" #\H) (:esc "H") (:csi "1;65" #\H) (:esc "H") (:csi "1;73" #\H) (:esc "H"))))
          (test :slug :never-wraps :kind :cursor
            :steps ((:send (:csi "?7" #\h) (:csi "3;75" #\H) (:c0 :ht :ht :ht))
                    (:expect-cursor 3 (:cols))
                    (:expect-grid (:cursor 3 (:cols)))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "A tab past the last tab stop stops at the right edge")
                           (:csi "3;1" #\H) (:text "Row 6 has tab stops only at columns 20 and 40. 1, 2 and 3 were written")
                           (:csi "4;1" #\H) (:text "after one tab each from the start of the row; 3 goes to the last column.")
                           (:csi "6;20" #\H) (:text ".") (:csi "6;40" #\H) (:text ".") (:csi "6;80" #\H) (:text ".")
                           (:csi "8;1" #\H) (:text "4 was written after three tabs from column 75; it belongs at the far right")
                           (:csi "8;80" #\H) (:text ".")
                           (:csi "11;1" #\H) (:text "A digit at the start of row 7 or row 9 means a tab wrapped to the next line."))
                    (:send (:csi "?7" #\h) (:csi "3" #\g) (:csi "1;20" #\H) (:esc "H") (:csi "1;40" #\H) (:esc "H")
                           (:csi "6;1" #\H) (:c0 :ht) (:text "1") (:c0 :ht) (:text "2") (:c0 :ht))
                    (:expect-cursor 6 80)
                    (:send (:text "3") (:csi "8;75" #\H) (:c0 :ht :ht :ht))
                    (:expect-cursor 8 80)
                    (:send (:text "4") (:csi "14;1" #\H))
                    (:expect-grid (:cell 6 20 "1") (:cell 6 40 "2") (:cell 6 80 "3") (:cell 8 80 "4") (:cell 9 1 " "))
                    (:snapshot))
            :restore ((:send (:csi "3" #\g) (:csi "1;9" #\H) (:esc "H") (:csi "1;17" #\H) (:esc "H") (:csi "1;25" #\H) (:esc "H")
                             (:csi "1;33" #\H) (:esc "H") (:csi "1;41" #\H) (:esc "H") (:csi "1;49" #\H) (:esc "H")
                             (:csi "1;57" #\H) (:esc "H") (:csi "1;65" #\H) (:esc "H") (:csi "1;73" #\H) (:esc "H"))))))
