(behaviour :id :wcwidth-spec/width/indic :origin :wcwidth-spec :title
 "Indic conjuncts have a two-cell measurement cap" :description
 "The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the terminal's cursor row and column after printing. A missing glyph does not change this numerical check."
 :plain-title "Indic conjuncts have a two-cell measurement cap" :explain
 "The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the terminal's cursor row and column after printing. A missing glyph does not change this numerical check."
 :you-should-see
 "Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed row must be 10; observed column should equal 10 plus Expected advance. Blank or missing-glyph boxes are possible."
 :exemplar
 (:system :ghostty :stand-in t :caveat
  "Ghostty is a diagnostic illustration only. Numerical reference is the pinned wcwidth algorithm, not this terminal illustration. Compared against Unicode 18.0.0; terminal Unicode version unknown. Missing glyphs are not advance failures.")
 :sequences ((:csi "?2027" #\l :name "?2027")) :area :rendering :observability (:cursor :mode)
 :encoding-axis :utf-8 :detection :none :sources
 ((:doc :wcwidth-spec-doc :where
   "Virama Conjunct Formation; Width of 2: Mc through Mn; Scope: Tamil, Kannada and Sinhala"))
 :status :draft :notes
 "8 independently measured manifest candidates in this family. Every candidate has its own case; oracle-only candidates are never emitted. Mode 2027 is requested off, without asserting off-mode Core semantics. Compared against Unicode 18.0.0, not a terminal version claim. Missing CPR is unobservable, never zero. The pinned manifest fixes all expected values. Explicit CPR assertions substitute for the currently missing :expect-width runtime observer."
 :tests
 ((test :slug :u000915-00093c-00093e :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l)))
   :steps
   ((:send (:csi "?6" #\l) (:csi "" #\r) (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H))
    (:expect-cursor 10 10) (:send (:text "AB")) (:expect-cursor 10 12)
    (:send (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H)) (:expect-cursor 10 10)
    (:send (:text "क़ा")) (:expect-cursor 10 12))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000915-00093c-00094d-00200d-000937 :kind :cursor :geometry (24 80) :setup
   ((:send (:csi "?2027" #\l))) :steps
   ((:send (:csi "?6" #\l) (:csi "" #\r) (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H))
    (:expect-cursor 10 10) (:send (:text "AB")) (:expect-cursor 10 12)
    (:send (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H)) (:expect-cursor 10 10)
    (:send (:text "क़्‍ष")) (:expect-cursor 10 12))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000915-00093e :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:send (:csi "?6" #\l) (:csi "" #\r) (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H))
    (:expect-cursor 10 10) (:send (:text "AB")) (:expect-cursor 10 12)
    (:send (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H)) (:expect-cursor 10 10)
    (:send (:text "का")) (:expect-cursor 10 12))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000915-00094d-000937 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l)))
   :steps
   ((:send (:csi "?6" #\l) (:csi "" #\r) (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H))
    (:expect-cursor 10 10) (:send (:text "AB")) (:expect-cursor 10 12)
    (:send (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H)) (:expect-cursor 10 10)
    (:send (:text "क्ष")) (:expect-cursor 10 12))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000915-00094d-00200c-000937 :kind :cursor :geometry (24 80) :setup
   ((:send (:csi "?2027" #\l))) :steps
   ((:send (:csi "?6" #\l) (:csi "" #\r) (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H))
    (:expect-cursor 10 10) (:send (:text "AB")) (:expect-cursor 10 12)
    (:send (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H)) (:expect-cursor 10 10)
    (:send (:text "क्‌ष")) (:expect-cursor 10 12))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000b95-000bcd-000b95 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l)))
   :steps
   ((:send (:csi "?6" #\l) (:csi "" #\r) (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H))
    (:expect-cursor 10 10) (:send (:text "AB")) (:expect-cursor 10 12)
    (:send (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H)) (:expect-cursor 10 10)
    (:send (:text "க்க")) (:expect-cursor 10 12))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000c95-000ccd-000c95 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l)))
   :steps
   ((:send (:csi "?6" #\l) (:csi "" #\r) (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H))
    (:expect-cursor 10 10) (:send (:text "AB")) (:expect-cursor 10 12)
    (:send (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H)) (:expect-cursor 10 10)
    (:send (:text "ಕ್ಕ")) (:expect-cursor 10 12))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000d9a-000dca-000d9a :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l)))
   :steps
   ((:send (:csi "?6" #\l) (:csi "" #\r) (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H))
    (:expect-cursor 10 10) (:send (:text "AB")) (:expect-cursor 10 12)
    (:send (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H)) (:expect-cursor 10 10)
    (:send (:text "ක්ක")) (:expect-cursor 10 12))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :demo :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:send (:csi "2" #\J))
    (:send (:csi "1;1" #\H) (:text "Indic conjuncts have a two-cell measurement cap"))
    (:send (:csi "3;1" #\H) (:text "U+0915 U+094D U+0937"))
    (:send (:csi "5;1" #\H) (:text "Expected advance: 2 cells; expected cursor: row 10 col 12"))
    (:send (:csi "9;10" #\H) (:text "0123456789ABCDEF"))
    (:send (:csi "?6" #\l) (:csi "" #\r) (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H))
    (:expect-cursor 10 10) (:send (:text "AB")) (:expect-cursor 10 12)
    (:send (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H)) (:expect-cursor 10 10)
    (:send (:text "क्ष")) (:expect-cursor 10 12)
    (:show-observation :at (13 1) :label "Observed cursor (row column): ") (:snapshot))
   :restore ((:send (:csi "?2027" #\l))))))
