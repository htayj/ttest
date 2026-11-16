(behaviour :id :wcwidth-spec/width/marks :origin :wcwidth-spec :title "Combining marks add no cells"
 :description
 "The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check."
 :plain-title "Combining marks add no cells" :explain
 "The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check."
 :you-should-see
 "Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible."
 :exemplar
 (:system :ghostty :stand-in t :caveat
  "Ghostty is a diagnostic illustration only. Numerical reference is the pinned wcwidth algorithm, not this terminal illustration. Compared against Unicode 18.0.0; terminal Unicode version unknown. Missing glyphs are not advance failures.")
 :sequences ((:csi "?2027" #\l :name "?2027")) :area :rendering :observability (:cursor :mode)
 :encoding-axis :utf-8 :detection :none :sources
 ((:doc :wcwidth-spec-doc :where "Width of 0: Mn and Me; base-plus-mark sequences")) :status :draft
 :notes
 "39 independently measured manifest candidates in this family. Every candidate has its own case; oracle-only candidates are never emitted. Mode 2027 is requested off, without asserting off-mode Core semantics. Compared against Unicode 18.0.0, not a terminal version claim. Missing CPR is unobservable, never zero. The pinned manifest fixes all expected values. Explicit CPR assertions substitute for the currently missing :expect-width runtime observer."
 :tests
 ((test :slug :latin-combining-acute :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l)))
   :steps
   ((:expect-width :sample :latin-combining-acute))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000061-000301-000308 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l)))
   :steps
   ((:expect-width :sample :u000061-000301-000308))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000301 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000301))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000488 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000488))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000489 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000489))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000670 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000670))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u0009cd :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u0009cd))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000acd :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000acd))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000b63 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000b63))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000bcd :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000bcd))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000c4d :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000c4d))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000d41 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000d41))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000d4d :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000d4d))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u001074 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u001074))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u001086 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u001086))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u001752 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u001752))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u001abe :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u001abe))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u001ade :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u001ade))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u001aec :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u001aec))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u001b73 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u001b73))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u001dff :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u001dff))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u0020dd :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u0020dd))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u0020e0 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u0020e0))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u0020e2 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u0020e2))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u0020e4 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u0020e4))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00a670 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00a670))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00a672 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00a672))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00a8c4 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00a8c4))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u010a06 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u010a06))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u011046 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u011046))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u0110b9 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u0110b9))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u011301 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u011301))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u011442 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u011442))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u0114c2 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u0114c2))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u011839 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u011839))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u011cb2 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u011cb2))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u011df0 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u011df0))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01da3b :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01da3b))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01e08f :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01e08f))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :demo :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:send (:csi "2" #\J)) (:send (:csi "1;1" #\H) (:text "Combining marks add no cells"))
    (:send (:csi "3;1" #\H) (:text "U+0061 U+0301 U+0308"))
    (:send (:csi "5;1" #\H) (:text "Expected advance: 1 cells; expected cursor: row 10 col 11"))
    (:send (:csi "9;10" #\H) (:text "0123456789ABCDEF"))
    (:expect-width :sample :u000061-000301-000308)
    (:snapshot))
   :restore ((:send (:csi "?2027" #\l))))))
