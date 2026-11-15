(behaviour :id dec-vt100/wrap/decawm-pending-wrap :origin :dec-vt100
  :title "With DECAWM set, printing in the last column leaves the cursor there until the next character"
  :description "A graphic character written into the last column with autowrap on does not move the cursor past it; the cursor stays on the last column with a pending-wrap flag, and only the next graphic character moves to column 1 of the following line before being written."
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
                    (:expect-grid (:cell 5 (:cols) "x") (:cell 6 1 "y") (:cursor 6 2))))))
