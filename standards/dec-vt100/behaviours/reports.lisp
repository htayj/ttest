(behaviour :id dec-vt100/reports/cpr-honours-origin-mode :origin :dec-vt100
  :title "With DECOM set, CPR counts lines from the top margin"
  :description "While origin mode is set, the line reported by CPR is relative to the top margin of the scrolling region, so the region's first line reports as line 1. Two of the cases reach the region through the home position that setting DECOM moves the cursor to, so they also observe that homing; the margin-clamp case does not."
  :sequences ((:csi "6" #\n :name "DSR")
              (:csi "Pl;Pc" #\R :name "CPR")
              (:csi "?6" #\h :name "DECOM")
              (:csi "Pt;Pb" #\r :name "DECSTBM"))
  :area :reports :observability (:cursor :grid) :encoding-axis :any :detection :none
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, CPR and DECOM")
            (:doc :vt102-ug :where "Chapter 5, 5.5.2.26 Reports, CPR")
            (:doc :dec-std-070 :where "Chapter 5, 5.4.4, CURSOR POSITION REPORT (CPR), note 1"))
  :status :verified-provisional
  :notes "Positioning uses DECSTBM, DECOM homing and CUU/CUD/CUF, never CUP, so this does not depend on cup-honours-origin-mode. The margin-clamp case relies on CUU stopping at the top margin (VT100 UG 3.3.3 CUU) instead of on DECOM homing. Where the backend reads the grid, each case also checks the absolute cursor line, which separates a relative CPR from a cursor that did not move."
  :tests ((test :slug :home-of-region :kind :cursor
            :steps ((:send (:csi "12;40" #\H) (:csi "5;10" #\r) (:csi "?6" #\h))
                    (:expect-cursor 1 1)
                    (:expect-grid (:cursor 5 1))
                    (:send (:csi "?6" #\l) (:csi "" #\r))))
          (test :slug :after-relative-motion :kind :cursor
            :steps ((:send (:csi "5;10" #\r) (:csi "?6" #\h) (:csi "2" #\B) (:csi "3" #\C))
                    (:expect-cursor 3 4)
                    (:expect-grid (:cursor 7 4))
                    (:send (:csi "?6" #\l) (:csi "" #\r))))
          (test :slug :after-margin-clamp :kind :cursor
            :steps ((:send (:csi "5;10" #\r) (:csi "6" #\B) (:csi "?6" #\h) (:csi "99" #\A))
                    (:expect-cursor 1 1)
                    (:expect-grid (:cursor 5 1))
                    (:send (:csi "?6" #\l) (:csi "" #\r))))))

(behaviour :id dec-vt100/reports/da1-vt100-parameters :origin :dec-vt100
  :title "DA1 identifies a VT100, with or without AVO"
  :description "The primary DA reply is CSI ? 1 ; Ps c, where Ps is 0 for a terminal without options and 2 for one with the Advanced Video Option."
  :sequences ((:csi "" #\c :name "DA"))
  :area :reports :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, DA (option table)")
            (:doc :ctlseqs :where "CSI Ps c"))
  :status :verified-provisional
  :notes "The VT100 option table also lists STP and GPO codes (1, 3-7); dec-vt100 is the strict terminal with AVO optional, so only 0 and 2 are accepted."
  :tests ((test :slug :da1 :kind :reply
            :steps ((:send (:csi "" #\c))
                    (:expect-reply (:csi :private "?" :params (1 (:one-of 0 2)) :final #\c))))))
