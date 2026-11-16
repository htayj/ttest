(behaviour :id :terminal-unicode-core/width/overwrite :origin :contour :title
 "Moving back replaces a cluster instead of extending it" :description
 "With the cluster switch on, an accented a is drawn and the cursor is moved back to its start. Printing B must replace that cluster rather than adding B to the old cluster. The scored check reads the stored cell, not just the cursor advance."
 :plain-title "Moving back replaces a cluster instead of extending it" :explain
 "With the cluster switch on, an accented a is drawn and the cursor is moved back to its start. Printing B must replace that cluster rather than adding B to the old cluster. The scored check reads the stored cell, not just the cursor advance."
 :you-should-see
 "A single B should appear at row 10 column 10, below ruler position 0, without the old accent. The cursor should end at row 10 column 11."
 :exemplar
 (:system :ghostty :stand-in t :caveat
  "Ghostty diagnostic cross-check only, not a Contour original. Mode 2027 must report set before on-mode semantics are measured. Glyph availability is not measured.")
 :sequences ((:csi "?2027" #\h :name "?2027")) :area :rendering :observability (:cursor :mode :grid)
 :encoding-axis :utf-8 :detection (:decrqm 2027) :sources
 ((:doc :terminal-unicode-core-doc :where
   "Semantics / Grapheme Cluster, overwrite after cursor movement"))
 :status :draft :notes
 "Full cell contents are essential: CPR and ASCII checksum readback cannot exclude a retained combining accent. The cell assertion therefore requires the grid route explicitly; GUI subjects without it remain unobservable. The demo reports cursor position separately. Only mode-on semantics are scored; no Core off-mode assertion. Contour unavailable."
 :tests
 ((test :slug :scored :kind :cursor :geometry (24 80) :setup
   ((:send (:csi "?2027" #\h)) (:expect-mode (:dec 2027) :set)) :steps
   ((:send (:csi "2" #\J) (:csi "10;10" #\H) (:text "á")) (:expect-cursor 10 11)
    (:send (:csi "10;10" #\H) (:text "B"))
    (:via (:grid (:expect-grid (:cell 10 10 "B") (:cursor 10 11)))))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :demo :kind :cursor :geometry (24 80) :setup
   ((:send (:csi "?2027" #\h)) (:expect-mode (:dec 2027) :set)) :steps
   ((:send (:csi "2" #\J) (:csi "10;10" #\H) (:text "á")) (:expect-cursor 10 11)
    (:send (:csi "10;10" #\H) (:text "B")) (:expect-cursor 10 11)
    (:show-observation :at (13 1) :label "Observed cursor (row column): ")
    (:via (:grid (:expect-grid (:cell 10 10 "B"))))
    (:send (:csi "1;1" #\H) (:text "Moving back replaces a cluster instead of extending it"))
    (:send (:csi "9;10" #\H) (:text "0123456789ABCDEF"))
    (:send (:csi "5;1" #\H) (:text "Expected: B replaces accented a; cursor row 10 col 11"))
    (:send (:csi "15;1" #\H) (:text "Cell contents need grid readback; this picture is only an illustration."))
    (:snapshot))
   :restore ((:send (:csi "?2027" #\l))))))
