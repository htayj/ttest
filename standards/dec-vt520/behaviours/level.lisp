(behaviour :id dec-vt520/level/decscl-sixty-five-selects-level-five :origin :dec-vt520
  :title "DECSCL 65 selects VT Level 5 mode, reported back by DECRQSS \"p"
  :description "CSI 65 ; 1 \" p puts the terminal in VT Level 5 mode with 7-bit controls; a following DECRQSS \" p reports the conformance level as 65 ; 1 \" p."
  :plain-title "Switching the terminal into its VT520 (level 5) mode"
  :explain "DEC terminals can be told to behave like an older, simpler model, which DEC calls a conformance level; the VT520 adds level 5, its own full feature set. A program that switches the level, or wants to know which one is in force, needs the terminal to accept level 5 and to say so when asked."
  :you-should-see "The terminal was switched to level 5 with 7-bit replies and then asked which level is in force. The line \"Terminal answered:\" must end like the \"Correct answer:\" line above it, with answered \"65;1\\\"p\": 65 means level 5 and 1 means 7-bit replies (the backslash only marks the quote mark that belongs to the answer, and a \"flag\" number after it does not matter). A terminal without level 5 answers a lower number such as 64, or nothing."
  :exemplar (:system :xterm-520 :stand-in t
             :caveat "Stand-in: no VT520 emulator is available, so this is xterm 412 configured to identify as a VT520 (decTerminalID 520), not DEC VT520 firmware.")
  :sequences ((:csi "65;1\"" #\p :name "DECSCL"))
  :area :level :observability (:status) :encoding-axis :any :detection :none :level 5
  :assumes (dec-vt320/reports/decrqss-reports-conformance-level)
  :sources ((:doc :dec-vt520-doc :where "Chapter 5, DECSCL—Select Conformance Level, p. 5-122")
            (:doc :dec-vt520-doc :where "Chapter 5, DECRQSS—Request Selection or Setting, p. 5-112 (Set Conformance Level, \"p)")
            (:doc :ctlseqs :where "CSI Pl ; Pc \" p, Set conformance level (DECSCL), VT220 and up"))
  :status :verified-provisional
  :notes "The VT520 RM lists n = 2, 3, 4 or 5 in CSI 6n ; Pc \" p, all meaning VT Level 5 mode; the test uses 65, the VT520's own level. The second parameter 1 keeps replies in 7-bit form, so the report needs no 8-bit C1 handling. The VT520 RM says changing the operating level performs a hard reset (RIS); ctlseqs says the hardware does a soft reset, so the demo draws its screen only after DECSCL. The DECRPSS validity digit is captured, not compared (it is disputed between the DEC manuals and xterm). esctest2 (decrqss.py test_DECRQSS_DECSCL) expects 65;1\"p after DECSCL 65;1 at level 5. ghostty-vt answers DECRQSS \"p with no data and leaves DA1 at 62 after DECSCL: it does not implement conformance levels, so the cross-check fails there."
  :tests ((test :slug :report :kind :status
            :steps ((:send (:csi "65;1\"" #\p))
                    (:expect-status "\"p" :params (65 1)))
            :restore ((:send (:decscl :probed))))
          (test :slug :demo :kind :status
            :steps ((:send (:csi "65;1\"" #\p))
                    (:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Switching the terminal into its VT520 (level 5) mode")
                           (:csi "3;1" #\H)
                           (:text "The terminal was switched to its level 5 (VT520) mode with 7-bit replies, then")
                           (:csi "4;1" #\H)
                           (:text "asked which level and reply form are in force. In the answer, 65 means level 5")
                           (:csi "5;1" #\H)
                           (:text "and 1 means 7-bit replies.")
                           (:csi "7;1" #\H) (:text "Correct answer:      DECRQSS \"\\\"p\" answered \"65;1\\\"p\""))
                    (:expect-status "\"p" :params (65 1))
                    (:show-observation :at (8 1) :label "Terminal answered:   ")
                    (:send (:csi "11;1" #\H))
                    (:snapshot))
            :restore ((:send (:decscl :probed))))))
