(behaviour :id :terminal-unicode-core/width/vs16 :origin :contour :title
 "Emoji presentation expands a heart to two cells" :description
 "With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. Expected advance is the number of occupied cells; Observed advance reports how many cells the complete sample moved the cursor. The codepoint line identifies invisible selectors and joiners."
 :plain-title "Emoji presentation expands a heart to two cells" :explain
 "With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. Expected advance is the number of occupied cells; Observed advance reports how many cells the complete sample moved the cursor. The codepoint line identifies invisible selectors and joiners."
 :you-should-see
 "The sample begins under 0 on the ruler. Observed advance should equal Expected advance. Missing emoji artwork is not an advance failure."
 :exemplar
 (:system :ghostty :stand-in t :caveat
  "Ghostty diagnostic cross-check only, not a Contour original. Mode 2027 must report set before on-mode semantics are measured. Glyph availability is not measured.")
 :sequences ((:csi "?2027" #\h :name "?2027")) :area :rendering :observability (:cursor :mode)
 :encoding-axis :utf-8 :detection (:decrqm 2027) :sources
 ((:doc :terminal-unicode-core-doc :where "Semantics / Variation Selector 16")) :status :draft :notes
 "Only mode-2027-on semantics are scored. No off-mode comparison is claimed. Contour origin unavailable; diagnostic cross-checks only."
 :tests
 ((test :slug :scored :kind :cursor :geometry (24 80) :setup
   ((:send (:csi "?2027" #\h)) (:expect-mode (:dec 2027) :set)) :steps
   ((:expect-width :sample :u002764-00fe0f))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :demo :kind :cursor :geometry (24 80) :setup
   ((:send (:csi "?2027" #\h)) (:expect-mode (:dec 2027) :set)) :steps
   ((:send (:csi "2" #\J))
    (:send (:csi "1;1" #\H) (:text "Emoji presentation expands a heart to two cells"))
    (:send (:csi "3;1" #\H) (:text "U+2764 U+FE0F"))
    (:send (:csi "5;1" #\H) (:text "Expected advance: 2 cells; expected cursor: row 10 col 12"))
    (:send (:csi "9;10" #\H) (:text "0123456789ABCDEF"))
    (:expect-width :sample :u002764-00fe0f)
    (:snapshot))
   :restore ((:send (:csi "?2027" #\l))))))
