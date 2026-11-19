(behaviour :id :terminal-unicode-core/width/zwj :origin :contour :title
 "A joined emoji stays two cells wide" :description
 "With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. Expected advance is the number of occupied cells; Observed advance reports how many cells the complete sample moved the cursor. The codepoint line identifies invisible selectors and joiners."
 :plain-title "A joined emoji stays two cells wide" :explain
 "With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. Expected advance is the number of occupied cells; Observed advance reports how many cells the complete sample moved the cursor. The codepoint line identifies invisible selectors and joiners."
 :you-should-see
 "The sample begins under 0 on the ruler. Observed advance should equal Expected advance. Missing emoji artwork is not an advance failure."
 :exemplar
 (:system :ghostty :stand-in t :caveat
  "Ghostty diagnostic cross-check only, not a Contour original. Mode 2027 must report set before on-mode semantics are measured. Glyph availability is not measured.")
 :sequences ((:csi "?2027" #\h :name "?2027")) :area :rendering :observability (:cursor :mode)
 :encoding-axis :utf-8 :detection (:decrqm 2027) :sources
 ((:doc :terminal-unicode-core-doc :where
   "Semantics / Emoji, ZWJ single-image width and cursor movement"))
 :status :draft :notes
 "Only mode-2027-on semantics are scored. No off-mode comparison is claimed. Contour origin unavailable; diagnostic cross-checks only."
 :tests
 ((test :slug :scored :kind :cursor :geometry (24 80) :setup
   ((:send (:csi "?2027" #\h)) (:expect-mode (:dec 2027) :set)) :steps
   ((:expect-width :sample :u01f469-00200d-01f4bb))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :demo :kind :cursor :geometry (24 80) :setup
   ((:send (:csi "?2027" #\h)) (:expect-mode (:dec 2027) :set)) :steps
   ((:send (:csi "2" #\J)) (:send (:csi "1;1" #\H) (:text "A joined emoji stays two cells wide"))
    (:send (:csi "3;1" #\H) (:text "U+1F469 U+200D U+1F4BB"))
    (:send (:csi "5;1" #\H) (:text "Expected advance: 2 cells; expected cursor: row 10 col 12"))
    (:send (:csi "9;10" #\H) (:text "0123456789ABCDEF"))
    (:expect-width :sample :u01f469-00200d-01f4bb)
    (:snapshot))
   :restore ((:send (:csi "?2027" #\l))))))
