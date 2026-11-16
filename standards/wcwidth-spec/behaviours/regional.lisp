(behaviour :id :wcwidth-spec/width/regional :origin :wcwidth-spec :title
 "Regional indicators pair into two-cell flags" :description
 "The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check."
 :plain-title "Regional indicators pair into two-cell flags" :explain
 "The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check."
 :you-should-see
 "Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible."
 :exemplar
 (:system :ghostty :stand-in t :caveat
  "Ghostty is a diagnostic illustration only. Numerical reference is the pinned wcwidth algorithm, not this terminal illustration. Compared against Unicode 18.0.0; terminal Unicode version unknown. Missing glyphs are not advance failures.")
 :sequences ((:csi "?2027" #\l :name "?2027")) :area :rendering :observability (:cursor :mode)
 :encoding-axis :utf-8 :detection :none :sources
 ((:doc :wcwidth-spec-doc :where
   "Width of 0: second Regional Indicator; Width of 2: Regional Indicator"))
 :status :draft :notes
 "5 independently measured manifest candidates in this family. Every candidate has its own case; oracle-only candidates are never emitted. Mode 2027 is requested off, without asserting off-mode Core semantics. Compared against Unicode 18.0.0, not a terminal version claim. Missing CPR is unobservable, never zero. The pinned manifest fixes all expected values. Explicit CPR assertions substitute for the currently missing :expect-width runtime observer."
 :tests
 ((test :slug :u01f1e6 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01f1e6))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01f1e6-01f1e7 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01f1e6-01f1e7))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01f1e6-01f1e7-01f1e8 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l)))
   :steps
   ((:expect-width :sample :u01f1e6-01f1e7-01f1e8))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01f1e6-01f1e7-01f1e8-01f1e9 :kind :cursor :geometry (24 80) :setup
   ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01f1e6-01f1e7-01f1e8-01f1e9))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01f1ff :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01f1ff))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :demo :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:send (:csi "2" #\J))
    (:send (:csi "1;1" #\H) (:text "Regional indicators pair into two-cell flags"))
    (:send (:csi "3;1" #\H) (:text "U+1F1E6 U+1F1E7"))
    (:send (:csi "5;1" #\H) (:text "Expected advance: 2 cells; expected cursor: row 10 col 12"))
    (:send (:csi "9;10" #\H) (:text "0123456789ABCDEF"))
    (:expect-width :sample :u01f1e6-01f1e7)
    (:snapshot))
   :restore ((:send (:csi "?2027" #\l))))))
