(behaviour :id ecma-48/cursor/cup :origin :ecma-48
  :title "CUP moves the cursor to the addressed line and column"
  :description "CSI Pl ; Pc H places the active position on line Pl and column Pc, both counted from 1 at the top-left corner of the screen."
  :sequences ((:csi "Pl;Pc" #\H :name "CUP"))
  :area :cursor :observability (:cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :ecma-48-5 :where "8.3.21 CUP")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, CUP")
            (:doc :ctlseqs :where "CSI Ps ; Ps H"))
  :status :verified-provisional
  :tests ((test :slug :positions :kind :cursor
            :steps ((:send (:csi "3;7" #\H))
                    (:expect-cursor 3 7)
                    (:send (:csi "10;20" #\H))
                    (:expect-cursor 10 20)
                    (:send (:csi "1;1" #\H))
                    (:expect-cursor 1 1)))))

(behaviour :id ecma-48/cursor/cup-default-parameters :origin :ecma-48
  :title "CUP treats an omitted or empty parameter as 1"
  :description "When either CUP parameter is missing or empty, the terminal uses its default of 1, so CSI H homes the cursor and CSI 6 H goes to column 1 of line 6."
  :sequences ((:csi "Pl;Pc" #\H :name "CUP"))
  :area :cursor :observability (:cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :ecma-48-5 :where "5.4.2 e, g, h; 8.3.21 CUP")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, CUP")
            (:doc :dec-std-070 :where "Chapter 5, 5.4.4, CURSOR POSITION (CUP)"))
  :status :verified-provisional
  :notes "A parameter of 0 meaning 1 is the first-edition rule; it is dec-vt100/cursor/cup-zero-parameter-means-one."
  :tests ((test :slug :no-parameters :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:csi "" #\H))
                    (:expect-cursor 1 1)))
          (test :slug :empty-line :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:csi ";7" #\H))
                    (:expect-cursor 1 7)))
          (test :slug :empty-column :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:csi "6;" #\H))
                    (:expect-cursor 6 1)))
          (test :slug :trailing-column-omitted :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:csi "6" #\H))
                    (:expect-cursor 6 1)))))
