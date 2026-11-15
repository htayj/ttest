(behaviour :id dec-vt100/cursor/cup-clamps-to-screen :origin :unverified
  :title "CUP beyond the screen clamps to the last line/column"
  :description "A CUP whose line or column lies past the edge of the screen leaves the cursor on the last line or last column instead."
  :sequences ((:csi "Pl;Pc" #\H :name "CUP"))
  :area :cursor :observability (:cursor :grid) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :dec-std-070 :where "Chapter 5, 5.4.4, CURSOR POSITION (CUP), note 2"))
  :status :verified-provisional
  :notes "DEC STD 070 (CUP page dated 29-Jun-1990) states the clamp for Levels 1-4 with no known deviations, but neither the VT100 nor the VT102 User Guide states it for CUP with DECOM reset, so the origin stays unverified until a VT100-era source such as the VT100 Technical Manual is cited. Whether the screen scrolls is not observable through CPR; on backends with grid readback the overflow tests also check that a marker printed on line 1 stays there."
  :tests ((test :slug :row-overflow :kind :cursor
            :steps ((:send (:text "m") (:csi "999;1" #\H))
                    (:expect-cursor (:rows) 1)
                    (:expect-grid (:cell 1 1 "m") (:cursor (:rows) 1))))
          (test :slug :col-overflow :kind :cursor
            :steps ((:send (:csi "1;999" #\H)) (:expect-cursor 1 (:cols))))
          (test :slug :both-overflow :kind :cursor
            :steps ((:send (:text "m") (:csi "999;999" #\H))
                    (:expect-cursor (:rows) (:cols))
                    (:expect-grid (:cell 1 1 "m") (:cursor (:rows) (:cols)))))))

(behaviour :id dec-vt100/cursor/cup-zero-parameter-means-one :origin :ecma-48
  :title "CUP treats a zero parameter as 1"
  :description "A CUP line or column parameter of 0 is taken as 1, so CSI 0;0 H homes the cursor and CSI 0;4 H goes to column 4 of line 1."
  :sequences ((:csi "Pl;Pc" #\H :name "CUP"))
  :area :cursor :observability (:cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, CUP (a value of 0 or 1 moves to the first line or column)")
            (:doc :dec-std-070 :where "Chapter 5, 5.4.4, CURSOR POSITION (CUP)")
            (:doc :ecma-48-5 :where "F.4.2 ZDM, note 1 (zero as default in the first edition)"))
  :status :draft
  :notes "Origin is the ECMA-48 1st-edition rule, withdrawn by the 5th edition, which the ecma-48 standard here represents; DEC terminals kept it, so it is homed in dec-vt100. Split from ecma-48/cursor/cup-default-parameters after the M0 source audit."
  :tests ((test :slug :both-zero :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:csi "0;0" #\H))
                    (:expect-cursor 1 1)))
          (test :slug :line-zero :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:csi "0;4" #\H))
                    (:expect-cursor 1 4)))
          (test :slug :column-zero :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:csi "6;0" #\H))
                    (:expect-cursor 6 1)))))

(behaviour :id dec-vt100/cursor/cup-honours-origin-mode :origin :dec-vt100
  :title "With DECOM set, CUP addresses lines from the top margin and stays in the region"
  :description "While origin mode is set, the CUP line parameter counts from the top margin of the scrolling region, and a line past the bottom margin leaves the cursor on the bottom margin."
  :sequences ((:csi "Pl;Pc" #\H :name "CUP")
              (:csi "?6" #\h :name "DECOM")
              (:csi "Pt;Pb" #\r :name "DECSTBM"))
  :area :cursor :observability (:cursor :grid) :encoding-axis :any :detection :none
  :assumes (dec-vt100/reports/cpr-honours-origin-mode)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, CUP and DECOM")
            (:doc :vt102-ug :where "Chapter 5, 5.5.2.5 Origin and 5.5.2.6 Cursor Positioning")
            (:doc :dec-std-070 :where "Chapter 5, 5.4.4, CURSOR POSITION (CUP), notes 1 and 2"))
  :status :verified-provisional
  :notes "CPR under DECOM is itself relative to the top margin, so the CPR positions are region-relative; the grid cursor is absolute, so it checks the same position without going through CPR."
  :tests ((test :slug :relative-line :kind :cursor
            :steps ((:send (:csi "5;10" #\r) (:csi "?6" #\h) (:csi "3;4" #\H))
                    (:expect-cursor 3 4)
                    (:expect-grid (:cursor 7 4))
                    (:send (:csi "?6" #\l) (:csi "" #\r))))
          (test :slug :clamped-to-region :kind :cursor
            :steps ((:send (:csi "5;10" #\r) (:csi "?6" #\h) (:csi "99;1" #\H))
                    (:expect-cursor 6 1)
                    (:expect-grid (:cursor 10 1))
                    (:send (:csi "?6" #\l) (:csi "" #\r))))))
