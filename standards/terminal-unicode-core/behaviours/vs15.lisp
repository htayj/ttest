(behaviour :id :terminal-unicode-core/width/vs15 :origin :contour :title
 "Text presentation does not narrow a wide watch" :description
 "With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. Expected advance is the number of occupied cells; Observed cursor reports the row and column after the complete sample. The codepoint line identifies invisible selectors and joiners."
 :plain-title "Text presentation does not narrow a wide watch" :explain
 "With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. Expected advance is the number of occupied cells; Observed cursor reports the row and column after the complete sample. The codepoint line identifies invisible selectors and joiners."
 :you-should-see
 "The sample begins under 0 on the ruler. Observed row should be 10 and column should be 10 plus Expected advance. Missing emoji artwork is not an advance failure."
 :exemplar
 (:system :ghostty :stand-in t :caveat
  "Ghostty diagnostic cross-check only, not a Contour original. Mode 2027 must report set before on-mode semantics are measured. Glyph availability is not measured.")
 :sequences ((:csi "?2027" #\h :name "?2027")) :area :rendering :observability (:cursor :mode)
 :encoding-axis :utf-8 :detection (:decrqm 2027) :sources
 ((:doc :terminal-unicode-core-doc :where "Semantics / Variation Selector 15")) :status :draft :notes
 "Core keeps this watch plus VS15 at width 2. wcwidth-spec/width/vs15 deliberately expects width 1 for the same eligible pair. Alternative conventions, never majority vote. Contour origin unavailable; cross-checks only."
 :tests
 ((test :slug :scored :kind :cursor :geometry (24 80) :setup
   ((:send (:csi "?2027" #\h)) (:expect-mode (:dec 2027) :set)) :steps
   ((:send (:csi "?6" #\l) (:csi "" #\r) (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H))
    (:expect-cursor 10 10) (:send (:text "AB")) (:expect-cursor 10 12)
    (:send (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H)) (:expect-cursor 10 10)
    (:send (:text "⌚︎")) (:expect-cursor 10 12))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :demo :kind :cursor :geometry (24 80) :setup
   ((:send (:csi "?2027" #\h)) (:expect-mode (:dec 2027) :set)) :steps
   ((:send (:csi "2" #\J))
    (:send (:csi "1;1" #\H) (:text "Text presentation does not narrow a wide watch"))
    (:send (:csi "3;1" #\H) (:text "U+231A U+FE0E"))
    (:send (:csi "5;1" #\H) (:text "Expected advance: 2 cells; expected cursor: row 10 col 12"))
    (:send (:csi "9;10" #\H) (:text "0123456789ABCDEF"))
    (:send (:csi "?6" #\l) (:csi "" #\r) (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H))
    (:expect-cursor 10 10) (:send (:text "AB")) (:expect-cursor 10 12)
    (:send (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H)) (:expect-cursor 10 10)
    (:send (:text "⌚︎")) (:expect-cursor 10 12)
    (:show-observation :at (13 1) :label "Observed cursor (row column): ") (:snapshot))
   :restore ((:send (:csi "?2027" #\l))))))
