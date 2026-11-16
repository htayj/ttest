(behaviour :id :wcwidth-spec/width/spacing-marks :origin :wcwidth-spec :title
 "Isolated spacing marks have zero measured advance" :description
 "The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the terminal's cursor row and column after printing. A missing glyph does not change this numerical check."
 :plain-title "Isolated spacing marks have zero measured advance" :explain
 "The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the terminal's cursor row and column after printing. A missing glyph does not change this numerical check."
 :you-should-see
 "Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed row must be 10; observed column should equal 10 plus Expected advance. Blank or missing-glyph boxes are possible."
 :exemplar
 (:system :ghostty :stand-in t :caveat
  "Ghostty is a diagnostic illustration only. Numerical reference is the pinned wcwidth algorithm, not this terminal illustration. Compared against Unicode 18.0.0; terminal Unicode version unknown. Missing glyphs are not advance failures.")
 :sequences ((:csi "?2027" #\l :name "?2027")) :area :rendering :observability (:cursor :mode)
 :encoding-axis :utf-8 :detection :none :sources
 ((:doc :wcwidth-spec-doc :where "Width of 0: single-character Mc; Width of 2: Mc in sequence")) :status
 :draft :notes
 "13 independently measured manifest candidates in this family. Every candidate has its own case; oracle-only candidates are never emitted. Mode 2027 is requested off, without asserting off-mode Core semantics. Compared against Unicode 18.0.0, not a terminal version claim. Missing CPR is unobservable, never zero. The pinned manifest fixes all expected values. Explicit CPR assertions substitute for the currently missing :expect-width runtime observer."
 :tests
 ((test :slug :u00093b :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:send (:csi "?6" #\l) (:csi "" #\r) (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H))
    (:expect-cursor 10 10) (:send (:text "AB")) (:expect-cursor 10 12)
    (:send (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H)) (:expect-cursor 10 10)
    (:send (:text "ऻ")) (:expect-cursor 10 10))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000c44 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:send (:csi "?6" #\l) (:csi "" #\r) (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H))
    (:expect-cursor 10 10) (:send (:text "AB")) (:expect-cursor 10 12)
    (:send (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H)) (:expect-cursor 10 10)
    (:send (:text "ౄ")) (:expect-cursor 10 10))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000d02 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:send (:csi "?6" #\l) (:csi "" #\r) (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H))
    (:expect-cursor 10 10) (:send (:text "AB")) (:expect-cursor 10 12)
    (:send (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H)) (:expect-cursor 10 10)
    (:send (:text "ം")) (:expect-cursor 10 10))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00102c :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:send (:csi "?6" #\l) (:csi "" #\r) (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H))
    (:expect-cursor 10 10) (:send (:text "AB")) (:expect-cursor 10 12)
    (:send (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H)) (:expect-cursor 10 10)
    (:send (:text "ာ")) (:expect-cursor 10 10))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u001ba7 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:send (:csi "?6" #\l) (:csi "" #\r) (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H))
    (:expect-cursor 10 10) (:send (:text "AB")) (:expect-cursor 10 12)
    (:send (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H)) (:expect-cursor 10 10)
    (:send (:text "ᮧ")) (:expect-cursor 10 10))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00a952 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:send (:csi "?6" #\l) (:csi "" #\r) (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H))
    (:expect-cursor 10 10) (:send (:text "AB")) (:expect-cursor 10 12)
    (:send (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H)) (:expect-cursor 10 10)
    (:send (:text "ꥒ")) (:expect-cursor 10 10))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00aaee :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:send (:csi "?6" #\l) (:csi "" #\r) (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H))
    (:expect-cursor 10 10) (:send (:text "AB")) (:expect-cursor 10 12)
    (:send (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H)) (:expect-cursor 10 10)
    (:send (:text "ꫮ")) (:expect-cursor 10 10))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00abe9 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:send (:csi "?6" #\l) (:csi "" #\r) (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H))
    (:expect-cursor 10 10) (:send (:text "AB")) (:expect-cursor 10 12)
    (:send (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H)) (:expect-cursor 10 10)
    (:send (:text "ꯩ")) (:expect-cursor 10 10))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u011002 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:send (:csi "?6" #\l) (:csi "" #\r) (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H))
    (:expect-cursor 10 10) (:send (:text "AB")) (:expect-cursor 10 12)
    (:send (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H)) (:expect-cursor 10 10)
    (:send (:text "𑀂")) (:expect-cursor 10 10))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u011082 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:send (:csi "?6" #\l) (:csi "" #\r) (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H))
    (:expect-cursor 10 10) (:send (:text "AB")) (:expect-cursor 10 12)
    (:send (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H)) (:expect-cursor 10 10)
    (:send (:text "𑂂")) (:expect-cursor 10 10))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u0110b7 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:send (:csi "?6" #\l) (:csi "" #\r) (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H))
    (:expect-cursor 10 10) (:send (:text "AB")) (:expect-cursor 10 12)
    (:send (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H)) (:expect-cursor 10 10)
    (:send (:text "𑂷")) (:expect-cursor 10 10))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u0116b6 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:send (:csi "?6" #\l) (:csi "" #\r) (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H))
    (:expect-cursor 10 10) (:send (:text "AB")) (:expect-cursor 10 12)
    (:send (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H)) (:expect-cursor 10 10)
    (:send (:text "𑚶")) (:expect-cursor 10 10))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u0119d1 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:send (:csi "?6" #\l) (:csi "" #\r) (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H))
    (:expect-cursor 10 10) (:send (:text "AB")) (:expect-cursor 10 12)
    (:send (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H)) (:expect-cursor 10 10)
    (:send (:text "𑧑")) (:expect-cursor 10 10))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :demo :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:send (:csi "2" #\J))
    (:send (:csi "1;1" #\H) (:text "Isolated spacing marks have zero measured advance"))
    (:send (:csi "3;1" #\H) (:text "U+093B"))
    (:send (:csi "5;1" #\H) (:text "Expected advance: 0 cells; expected cursor: row 10 col 10"))
    (:send (:csi "9;10" #\H) (:text "0123456789ABCDEF"))
    (:send (:csi "?6" #\l) (:csi "" #\r) (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H))
    (:expect-cursor 10 10) (:send (:text "AB")) (:expect-cursor 10 12)
    (:send (:csi "10;1" #\H) (:csi "2" #\K) (:csi "10;10" #\H)) (:expect-cursor 10 10)
    (:send (:text "ऻ")) (:expect-cursor 10 10)
    (:show-observation :at (13 1) :label "Observed cursor (row column): ") (:snapshot))
   :restore ((:send (:csi "?2027" #\l))))))
