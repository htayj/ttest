(behaviour :id :wcwidth-spec/width/narrow :origin :wcwidth-spec :title
 "Narrow printable samples take one cell" :description
 "The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check."
 :plain-title "Narrow printable samples take one cell" :explain
 "The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check."
 :you-should-see
 "Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible."
 :exemplar
 (:system :ghostty :stand-in t :caveat
  "Ghostty is a diagnostic illustration only. Numerical reference is the pinned wcwidth algorithm, not this terminal illustration. Compared against Unicode 18.0.0; terminal Unicode version unknown. Missing glyphs are not advance failures.")
 :sequences ((:csi "?2027" #\l :name "?2027")) :area :rendering :observability (:cursor :mode)
 :encoding-axis :utf-8 :detection :none :sources ((:doc :wcwidth-spec-doc :where "Width of 1")) :status
 :draft :notes
 "156 independently measured manifest candidates in this family. Every candidate has its own case; oracle-only candidates are never emitted. Mode 2027 is requested off, without asserting off-mode Core semantics. Compared against Unicode 18.0.0, not a terminal version claim. Missing CPR is unobservable, never zero. The pinned manifest fixes all expected values. Explicit CPR assertions substitute for the currently missing :expect-width runtime observer."
 :tests
 ((test :slug :u000020 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000020))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000021 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000021))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000022 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000022))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000023 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000023))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000024 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000024))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000025 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000025))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000026 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000026))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000027 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000027))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000028 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000028))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000029 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000029))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00002a :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00002a))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00002b :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00002b))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00002c :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00002c))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00002d :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00002d))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00002e :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00002e))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00002f :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00002f))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000030 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000030))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000031 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000031))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000032 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000032))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000033 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000033))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000034 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000034))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000035 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000035))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000036 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000036))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000037 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000037))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000038 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000038))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000039 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000039))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00003a :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00003a))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00003b :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00003b))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00003c :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00003c))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00003d :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00003d))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00003e :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00003e))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00003f :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00003f))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000040 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000040))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000041 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000041))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000042 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000042))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000043 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000043))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000044 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000044))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000045 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000045))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000046 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000046))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000047 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000047))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000048 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000048))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000049 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000049))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00004a :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00004a))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00004b :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00004b))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00004c :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00004c))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00004d :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00004d))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00004e :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00004e))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00004f :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00004f))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000050 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000050))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000051 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000051))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000052 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000052))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000053 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000053))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000054 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000054))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000055 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000055))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000056 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000056))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000057 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000057))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000058 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000058))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000059 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000059))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00005a :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00005a))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00005b :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00005b))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00005c :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00005c))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00005d :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00005d))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00005e :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00005e))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00005f :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00005f))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000060 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000060))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000061 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000061))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000062 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000062))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000063 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000063))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000064 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000064))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000065 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000065))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000066 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000066))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000067 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000067))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000068 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000068))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000069 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000069))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00006a :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00006a))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00006b :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00006b))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00006c :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00006c))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00006d :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00006d))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00006e :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00006e))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00006f :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00006f))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000070 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000070))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000071 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000071))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000072 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000072))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000073 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000073))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000074 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000074))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000075 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000075))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000076 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000076))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000077 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000077))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000078 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000078))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000079 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000079))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00007a :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00007a))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00007b :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00007b))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00007c :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00007c))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00007d :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00007d))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00007e :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00007e))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u0000a0 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u0000a0))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u0000aa :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u0000aa))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u0000b0 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u0000b0))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u0000b8 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u0000b8))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000142 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000142))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u0001cd :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u0001cd))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u0003b1 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u0003b1))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00058c :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00058c))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u0009dd :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u0009dd))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000a2a :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000a2a))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000a33 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000a33))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000a36 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000a36))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000db3 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000db3))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u000e45 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u000e45))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00108e :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00108e))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u001a4c :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u001a4c))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u001b33 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u001b33))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00201d :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00201d))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u002033 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u002033))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u0020c4 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u0020c4))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u002135 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u002135))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u002206 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u002206))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00249c :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00249c))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u002596 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u002596))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u0025c1 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u0025c1))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u0025cb :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u0025cb))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u002642 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u002642))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00270d :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00270d))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u0027e8 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u0027e8))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u0027ed :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u0027ed))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u002986 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u002986))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00a7dd :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00a7dd))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00ab6c :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00ab6c))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00abd0 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00abd0))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00ff64 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00ff64))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00ff66 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00ff66))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00ff6f :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00ff6f))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00ff71 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00ff71))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00ff9f :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00ff9f))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00ffd2 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00ffd2))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00ffd7 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00ffd7))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00ffda :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00ffda))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00ffe8 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00ffe8))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00ffed :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00ffed))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u00ffee :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u00ffee))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u010ec9 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u010ec9))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u011172 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u011172))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u011a83 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u011a83))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01247f :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01247f))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u012550 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u012550))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u016100 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u016100))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u016800 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u016800))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01cec0 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01cec0))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01d74e :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01d74e))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01e12c :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01e12c))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01f093 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01f093))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01f18d :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01f18d))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01f3cb :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01f3cb))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01f67f :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01f67f))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01f7f1 :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01f7f1))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :u01f7ff :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:expect-width :sample :u01f7ff))
   :restore ((:send (:csi "?2027" #\l))))
  (test :slug :demo :kind :cursor :geometry (24 80) :setup ((:send (:csi "?2027" #\l))) :steps
   ((:send (:csi "2" #\J)) (:send (:csi "1;1" #\H) (:text "Narrow printable samples take one cell"))
    (:send (:csi "3;1" #\H) (:text "U+0041"))
    (:send (:csi "5;1" #\H) (:text "Expected advance: 1 cells; expected cursor: row 10 col 11"))
    (:send (:csi "9;10" #\H) (:text "0123456789ABCDEF"))
    (:expect-width :sample :u000041)
    (:snapshot))
   :restore ((:send (:csi "?2027" #\l))))))
