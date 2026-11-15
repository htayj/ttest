(behaviour :id dec-vt420/level/decscl-sixty-four-selects-level-four :origin :dec-vt420
  :title "DECSCL 64 selects VT400 mode (conformance level 4), as DECRQSS reports"
  :description "CSI 64 ; 1 \" p puts the terminal in VT400 mode, level 4, with 7-bit controls; DECRQSS for DECSCL (DCS $ q \" p ST) then reports 64 ; 1 \" p."
  :plain-title "Choosing to work as a VT420"
  :explain "A VT420 can imitate older DEC terminals. A program chooses the level it wants; asking for level 4 turns on everything a VT420 can do. The terminal can then be asked which level it is working at, and must name level 4."
  :you-should-see "The terminal was told to work at level 4, as a VT420, sending 7-bit replies, and was then asked which level it is working at. The line \"Terminal answered:\" must match the line \"Correct answer:\" above it, apart from a flag the terminal may add at the end: the important part is 64;1, meaning level 4 (the VT420 level) with 7-bit replies. A different first number means another level; \"answered nothing\" or \"(no answer)\" means the terminal does not report its level."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.")
  :sequences ((:csi "Pl;Pc\"" #\p :name "DECSCL"))
  :area :level :observability (:status) :encoding-axis :any :detection :none :level 4
  :assumes (dec-vt320/reports/decrqss-reports-conformance-level)
  :sources ((:doc :dec-vt420-doc :where "Chapter 4, Selecting an Operating Level (DECSCL), p. 87")
            (:doc :dec-vt510-doc :where "DECSCL—Select Conformance Level")
            (:doc :dec-vt510-doc :where "DECRQSS—Request Selection or Setting, DECSCL selector \"p"))
  :notes "Level 4 is a later parameter of DECSCL (registry level 2). The VT420 manual says a level change performs a hard reset, which the test does not rely on (the reset question is disputed between manuals and xterm; see m2-design §8.1 risk 2). The test restores the probed level afterwards."
  :status :verified-provisional
  :tests ((test :slug :level-four :kind :reply
            :steps ((:send (:csi "64;1\"" #\p))
                    (:expect-status "\"p" :params (64 1)))
            :restore ((:send (:decscl :probed))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "64;1\"" #\p) (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Choosing to work as a VT420")
                           (:csi "3;1" #\H)
                           (:text "The terminal was told to work at level 4, as a VT420, with 7-bit replies,")
                           (:csi "4;1" #\H)
                           (:text "and then asked which level it is working at.")
                           (:csi "7;1" #\H) (:text "Correct answer:      DECRQSS \"\\\"p\" answered \"64;1\\\"p\""))
                    (:expect-status "\"p" :params (64 1))
                    (:show-observation :at (8 1) :label "Terminal answered:   ")
                    (:send (:csi "22;1" #\H))
                    (:snapshot))
            :restore ((:send (:decscl :probed))))))
