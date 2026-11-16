(behaviour :id :wcwidth-spec/width/wide :origin :wcwidth-spec :title
 "Wide printable samples take two cells" :description
 "The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check."
 :plain-title "Wide printable samples take two cells" :explain
 "The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check."
 :you-should-see
 "Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible."
 :exemplar
 (:system :ghostty :stand-in t :caveat
  "Ghostty is a diagnostic illustration only. Numerical reference is the pinned wcwidth algorithm, not this terminal illustration. Compared against Unicode 18.0.0; terminal Unicode version unknown. Missing glyphs are not advance failures.")
 :sequences ((:csi "?2027" #\l :name "?2027")) :area :rendering :observability (:cursor :mode)
 :encoding-axis :utf-8 :detection :none :sources
 ((:doc :wcwidth-spec-doc :where "Width of 2: East Asian W/F and FULLWIDTH modifier symbols")) :status
 :draft :notes
 "44 independently measured manifest candidates in this family. Every candidate has its own case; oracle-only candidates are never emitted. Mode 2027 is requested off, without asserting off-mode Core semantics. Compared against Unicode 18.0.0, not a terminal version claim. Missing CPR is unobservable, never zero. The pinned manifest fixes all expected values. Explicit CPR assertions substitute for the currently missing :expect-width runtime observer."
 :tests
 ((test :slug :u00274e :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00274e))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u003015 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u003015))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u0031ef :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u0031ef))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00a016 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00a016))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00ff05 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00ff05))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00ff0d :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00ff0d))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00ff1f :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00ff1f))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00ff21 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00ff21))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00ff3d :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00ff3d))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00ff41 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00ff41))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00ff5a :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00ff5a))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00ff5c :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00ff5c))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00ff5d :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00ff5d))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00ffe2 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00ffe2))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00ffe3 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00ffe3))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00ffe6 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00ffe6))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u018d80 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u018d80))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01aff0 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01aff0))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01aff5 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01aff5))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01d300 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01d300))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01f248 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01f248))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01f3c4 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01f3c4))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01f3c7 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01f3c7))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01f48f :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01f48f))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01f54b :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01f54b))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01f595 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01f595))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01f645 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01f645))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01f6a3 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01f6a3))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01f6b4 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01f6b4))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01f6d8 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01f6d8))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01f6d9 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01f6d9))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01f919 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01f919))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01f939 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01f939))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01f945 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01f945))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01f9b9 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01f9b9))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01fa8b :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01fa8b))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01fa8c :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01fa8c))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01fa8d :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01fa8d))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01facc :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01facc))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01fadd :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01fadd))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01fae8 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01fae8))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01faeb :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01faeb))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01faf9 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01faf9))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01fafa :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01fafa))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :demo :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:send (:csi "2" #\J)) (:send (:csi "1;1" #\H) (:text "Wide printable samples take two cells"))
    (:send (:csi "3;1" #\H) (:text "U+FF21"))
    (:send (:csi "5;1" #\H) (:text "Expected advance: 2 cells; expected cursor: row 10 col 12"))
    (:send (:csi "9;10" #\H) (:text "0123456789ABCDEF"))
    (:expect-width :sample :u00ff21)
    (:snapshot))
   :restore ((:send (:csi "?2027" #\l))))))
