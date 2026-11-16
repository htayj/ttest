(behaviour :id dec-vt320/level/da1-keeps-level-three-after-decscl :origin :dec-vt320
  :title "DA1 still reports Level 3 after DECSCL selects VT100 mode"
  :requires-config (:identity-standard :resolved)
  :description "The first parameter of the primary DA reply (63) is the highest conformance level the terminal supports, not the level DECSCL selected; after CSI 61 \" p the VT320 still answers CSI ? 63 ; … c. The current level is read with DECRQSS \" p instead."
  :plain-title "Imitating a VT100 does not change what the terminal says it is"
  :explain "A VT320 can be told to behave like the older VT100, so that old programs work on it. When asked what kind of terminal it is, it should still give its own identity, Level 3, because the answer describes what the terminal can do, not the mode it happens to be in; a program that wants the current mode asks a different question."
  :you-should-see "The terminal was told to behave like a VT100 and then asked what kind of device it is. The line \"Terminal answered:\" must start ESC [ ? 6 3, like the correct answer above it; the numbers after 63 list optional features and may differ. An answer starting ESC [ ? 1 ; or ESC [ ? 6 1 means the terminal changed its identity with the mode; \"(no answer)\" means it did not reply."
  :exemplar (:system :xterm-320 :stand-in t
             :caveat "Stand-in: no VT320 emulator is available, so this is xterm configured to identify as a VT320 (decTerminalID 320), not DEC VT320 firmware.")
  :sequences ((:csi "61\"" #\p :name "DECSCL")
              (:csi "" #\c :name "DA"))
  :area :level :observability (:reply) :encoding-axis :any :detection :none :level 3
  :assumes (dec-vt220/level/decscl-performs-soft-reset)
  :sources ((:doc :dec-vt330-vt340-doc :where "Chapter 12, VT300 Reports, Primary DA, Terminal Response, p. 197 (Psc is the maximum operating level, regardless of the current one)")
            (:doc :dec-std-070 :where "Chapter 4 (EL-00070-04), DEVICE ATTRIBUTES (Primary) DA, pp. 17-18 (a Level 3 device operating at a lower level still responds 63)")
            (:doc :dec-vt320-doc :where "Appendix E, VT320 Programming Summary, 4 Emulating VT Series Terminals, Selecting an Operating Level (DECSCL)")
            (:doc :ctlseqs :where "CSI Ps c"))
  :status :verified-provisional
  :notes "Assumes the factory Terminal ID (VT320) in Set-Up: with an alias ID such as VT100 selected the VT320 answers that terminal's DA (VT320 user guide Appendix E, Table 1). The VT320 user guide's DA summary lists '61 = level 1 (VT100 mode)' as a Psc value, which reads as if DA follows DECSCL, and the Text Programming manual (p. 197) says the response 'depends on the terminal's current operating level (VT100 or VT300)' two lines before saying Psc is the maximum level regardless of the current one; that sentence is best read as being about the 7-bit form of the reply in VT100 mode. The Text Programming manual and STD 070 (p. 18) say explicitly that the code does not follow DECSCL, and are followed here; no VT320 observation exists. The dec-vt220 row of m2-design §1.1 plans 'DECSCL 61 → DA1 ?1;2c-class answer'; if that behaviour is authored it conflicts with this one for the VT320 (see the extraction report)."
  :tests ((test :slug :vt100-mode :kind :reply
            :steps ((:send (:csi "61\"" #\p) (:csi "" #\c))
                    (:expect-reply (:csi :private "?" :params (63 :*) :final #\c)))
            :restore ((:send (:decscl :probed))))
          (test :slug :back-to-level-three :kind :reply
            :steps ((:send (:csi "61\"" #\p) (:csi "63;1\"" #\p) (:csi "" #\c))
                    (:expect-reply (:csi :private "?" :params (63 :*) :final #\c)))
            :restore ((:send (:decscl :probed))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "61\"" #\p))
                    (:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Imitating a VT100 does not change what the terminal says it is")
                           (:csi "3;1" #\H)
                           (:text "The terminal was told to behave like a VT100, then asked what kind of")
                           (:csi "4;1" #\H) (:text "device it is. 63 means a Level 3 (VT300-series) terminal.")
                           (:csi "6;1" #\H) (:text "Correct answer:      ESC [ ? 6 3 ; ... c")
                           (:csi "9;1" #\H)
                           (:text "The terminal's answer should start with ESC [ ? 6 3; the numbers after it")
                           (:csi "10;1" #\H) (:text "list optional features and may differ.")
                           (:csi "" #\c))
                    (:expect-reply (:csi :private "?" :params (63 :*) :final #\c))
                    (:show-observation :at (7 1) :label "Terminal answered:   ")
                    (:send (:csi "12;1" #\H))
                    (:snapshot))
            :restore ((:send (:decscl :probed))))))

(behaviour :id dec-vt320/level/decscl-sixty-one-drops-vt300-reports :origin :dec-vt320
  :title "In VT100 mode (DECSCL 61) the VT300-mode reports are not answered"
  :description "The VT320 manuals mark DECRQM and DECRQPSR as VT300-mode-only, and DEC STD 070 limits Terminal State Interrogation to Levels 2 to 4; after CSI 61 \" p selects Level 1 (VT100 mode) the terminal treats CSI ? Pd $ p, CSI Pa $ p and CSI Ps $ w as sequences it does not know and sends nothing back."
  :plain-title "In VT100 mode the newer questions go unanswered"
  :explain "When a VT320 is told to behave like a VT100, it should act like one, including not answering questions a VT100 never knew, such as \"is this switch on?\" or \"give me the full cursor report\". Old programs written for the VT100 can then run on it unchanged, and the absence of an answer tells newer programs which mode is in force."
  :you-should-see "The terminal was told to behave like a VT100, then asked for the full cursor report and whether automatic wrapping is on. Both \"Terminal answered:\" lines must read \"(no answer)\", like the correct answers above them. A reply spelled out on either line means the terminal still answers a question that only exists outside VT100 mode. If the first answer is wrong or missing, the second \"Terminal answered:\" line reads \"(not checked: an earlier step failed)\"."
  :exemplar (:system :xterm-320 :stand-in t
             :caveat "Stand-in: no VT320 emulator is available, so this is xterm configured to identify as a VT320 (decTerminalID 320), not DEC VT320 firmware.")
  :sequences ((:csi "61\"" #\p :name "DECSCL")
              (:csi "Ps$" #\w :name "DECRQPSR")
              (:csi "?Pd$" #\p :name "DECRQM"))
  :area :level :observability (:reply) :encoding-axis :any :detection :none :level 3
  :assumes (dec-vt220/level/decscl-performs-soft-reset
            dec-vt320/reports/deccir-reports-cursor-position
            dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset
            dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset)
  :sources ((:doc :dec-vt320-doc :where "Appendix E, VT320 Programming Summary, 11 Reports, Presentation State Reports (VT300 Mode Only); Mode Settings (VT300 Mode Only)")
            (:doc :dec-vt330-vt340-doc :where "Chapter 12, VT300 Reports, Presentation State Reports (VT300 Mode Only), p. 210; Mode Settings (VT300 Mode Only), p. 218")
            (:doc :dec-std-070 :where "Chapter 5, 5.13.2 Terminal State Interrogation, p. 5-191 (all TSI controls operate at Levels 2, 3 and 4)")
            (:doc :dec-std-070 :where "Chapter 4 (EL-00070-04), SELECT CONFORMANCE LEVEL DECSCL, Note 1, p. 22 (Level 2 functions only work in Level 2 operation; DECSCL is the exception)"))
  :status :draft
  :notes "The behaviour assumes the cursor report and both mode reports pass first, so a terminal that never answers them is not credited with ignoring them. xterm gates DECRQPSR and ANSI-mode DECRQM on its operating level but answers DEC-mode DECRQM at every level."
  :tests ((test :slug :decrqpsr :kind :reply
            :steps ((:send (:csi "61\"" #\p) (:csi "1$" #\w))
                    (:expect-no-reply))
            :restore ((:send (:decscl :probed))))
          (test :slug :decrqm-dec :kind :reply
            :steps ((:send (:csi "61\"" #\p) (:csi "?7$" #\p))
                    (:expect-no-reply))
            :restore ((:send (:decscl :probed))))
          (test :slug :decrqm-ansi :kind :reply
            :steps ((:send (:csi "61\"" #\p) (:csi "4$" #\p))
                    (:expect-no-reply))
            :restore ((:send (:decscl :probed))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "61\"" #\p))
                    (:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "In VT100 mode the newer questions go unanswered")
                           (:csi "3;1" #\H)
                           (:text "The terminal was told to behave like a VT100, then asked for its full")
                           (:csi "4;1" #\H) (:text "cursor report, which a VT100 does not have.")
                           (:csi "6;1" #\H) (:text "Correct answer:      (no answer)")
                           (:csi "9;1" #\H)
                           (:text "Then it was asked whether automatic wrapping is on, which a VT100 cannot")
                           (:csi "10;1" #\H) (:text "answer either.")
                           (:csi "12;1" #\H) (:text "Correct answer:      (no answer)")
                           (:csi "15;1" #\H) (:text "Each \"Terminal answered\" line should match the line above it."))
                    (:send (:csi "1$" #\w))
                    (:expect-no-reply)
                    (:show-observation :at (7 1) :label "Terminal answered:   ")
                    (:send (:csi "?7$" #\p))
                    (:expect-no-reply)
                    (:show-observation :at (13 1) :label "Terminal answered:   ")
                    (:send (:csi "17;1" #\H))
                    (:snapshot))
            :restore ((:send (:decscl :probed))))))
