(behaviour :id dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset :origin :dec-vt320
  :title "DECRQM reports whether an ANSI mode is set or reset"
  :description "CSI Pa $ p asks about the ANSI mode numbered Pa; the terminal answers with DECRPM, CSI Pa ; Ps $ y, where Ps is 1 when the mode is set and 2 when it is reset. One mode is asked about per request."
  :plain-title "Asking whether a standard switch is on or off"
  :explain "Terminals have on/off switches called modes; insert mode, for example, makes new text push the rest of the line to the right instead of writing over it. A program can ask whether such a switch is on, so that it can change it for a while and afterwards put it back exactly as it found it."
  :you-should-see "Insert mode (switch number 4) was switched on and the terminal was asked about it: the line \"Terminal answered:\" must match the line above it, \"Correct answer: DECRQM says 4 is set (1)\". Then it was switched off and asked about again, and the second pair of lines must match too, ending in \"reset (2)\". A terminal that reports the wrong state shows the other word and number; \"(no answer)\" means it did not answer the question at all. If the first answer is wrong or missing, the second \"Terminal answered:\" line reads \"(not checked: an earlier step failed)\"."
  :exemplar (:system :xterm-320 :stand-in t
             :caveat "Stand-in: no VT320 emulator is available, so this is xterm configured to identify as a VT320 (decTerminalID 320), not DEC VT320 firmware.")
  :sequences ((:csi "Pa$" #\p :name "DECRQM")
              (:csi "Pa;Ps$" #\y :name "DECRPM")
              (:csi "4" #\h :name "IRM")
              (:csi "20" #\h :name "LNM"))
  :area :reports :observability (:mode) :encoding-axis :any :detection :none :level 3
  :sources ((:doc :dec-vt320-doc :where "Appendix E, VT320 Programming Summary, 11 Reports, Mode Settings (VT300 Mode Only); Table 2 ANSI Modes for DECRQM, DECRPM, SM, and RM")
            (:doc :dec-vt330-vt340-doc :where "Chapter 12, VT300 Reports, Request Mode (DECRQM), p. 218; Report Mode (DECRPM), p. 221")
            (:doc :dec-std-070 :where "Chapter 5, 5.13.2 Terminal State Interrogation, DECRQM, p. 5-193; DECRPM, p. 5-195")
            (:doc :ctlseqs :where "CSI Pa $ p"))
  :status :verified-provisional
  :notes "IRM and LNM are both in the VT320's table of ANSI modes it reports. KAM (2) is left out because setting it locks the keyboard. xterm answers ANSI-mode DECRQM only at level 3 and above."
  :tests ((test :slug :irm :kind :mode
            :steps ((:send (:csi "4" #\h))
                    (:expect-mode (:ansi 4) :set)
                    (:send (:csi "4" #\l))
                    (:expect-mode (:ansi 4) :reset))
            :restore ((:send (:csi "4" #\l))))
          (test :slug :lnm :kind :mode
            :steps ((:send (:csi "20" #\h))
                    (:expect-mode (:ansi 20) :set)
                    (:send (:csi "20" #\l))
                    (:expect-mode (:ansi 20) :reset))
            :restore ((:send (:csi "20" #\l))))
          (test :slug :demo :kind :mode
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking whether a standard switch is on or off")
                           (:csi "3;1" #\H)
                           (:text "Insert mode (switch number 4) was switched on, then the terminal was asked")
                           (:csi "4;1" #\H) (:text "about it. 1 means on.")
                           (:csi "6;1" #\H) (:text "Correct answer:      DECRQM says 4 is set (1)")
                           (:csi "9;1" #\H)
                           (:text "Insert mode was switched off again and the terminal was asked once more.")
                           (:csi "10;1" #\H) (:text "2 means off.")
                           (:csi "12;1" #\H) (:text "Correct answer:      DECRQM says 4 is reset (2)")
                           (:csi "15;1" #\H) (:text "Each \"Terminal answered\" line should match the line above it."))
                    (:send (:csi "4" #\h))
                    (:expect-mode (:ansi 4) :set)
                    (:send (:csi "4" #\l))
                    (:show-observation :at (7 1) :label "Terminal answered:   ")
                    (:expect-mode (:ansi 4) :reset)
                    (:show-observation :at (13 1) :label "Terminal answered:   ")
                    (:send (:csi "17;1" #\H))
                    (:snapshot))
            :restore ((:send (:csi "4" #\l))))))

(behaviour :id dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset :origin :dec-vt320
  :title "DECRQM reports whether a DEC private mode is set or reset"
  :description "CSI ? Pd $ p asks about the DEC private mode numbered Pd; the terminal answers with DECRPM, CSI ? Pd ; Ps $ y, where Ps is 1 when the mode is set and 2 when it is reset."
  :plain-title "Asking whether one of DEC's own switches is on or off"
  :explain "Besides the standard switches, DEC terminals have switches of their own, such as automatic wrapping at the end of a line and origin mode, which makes cursor positions count from the top of a scrolling area. A program can ask whether each is on, so that it can restore the terminal exactly as it found it when it finishes."
  :you-should-see "Automatic wrapping (DEC switch number 7) was switched off and the terminal was asked about it: the line \"Terminal answered:\" must match \"Correct answer: DECRQM says ?7 is reset (2)\" above it. Then wrapping was switched back on and the second pair of lines must match, ending in \"set (1)\". The wrong word or number means the terminal reports the switch wrongly; \"(no answer)\" means it did not answer. If the first answer is wrong or missing, the second \"Terminal answered:\" line reads \"(not checked: an earlier step failed)\"."
  :exemplar (:system :xterm-320 :stand-in t
             :caveat "Stand-in: no VT320 emulator is available, so this is xterm configured to identify as a VT320 (decTerminalID 320), not DEC VT320 firmware.")
  :sequences ((:csi "?Pd$" #\p :name "DECRQM")
              (:csi "?Pd;Ps$" #\y :name "DECRPM")
              (:csi "?6" #\h :name "DECOM")
              (:csi "?7" #\h :name "DECAWM"))
  :area :reports :observability (:mode) :encoding-axis :any :detection :none :level 3
  :sources ((:doc :dec-vt320-doc :where "Appendix E, VT320 Programming Summary, 11 Reports, Mode Settings (VT300 Mode Only); Table 3 DEC Private Modes for DECRQM, DECRPM, SM, and RM")
            (:doc :dec-vt330-vt340-doc :where "Chapter 12, VT300 Reports, Request Mode (DECRQM), p. 218; Report Mode (DECRPM), p. 221")
            (:doc :dec-std-070 :where "Chapter 5, 5.13.2 Terminal State Interrogation, DECRQM, p. 5-193; DECRPM, p. 5-195")
            (:doc :ctlseqs :where "CSI ? Ps $ p"))
  :status :verified-provisional
  :tests ((test :slug :decom :kind :mode
            :steps ((:send (:csi "?6" #\h))
                    (:expect-mode (:dec 6) :set)
                    (:send (:csi "?6" #\l))
                    (:expect-mode (:dec 6) :reset)))
          (test :slug :decawm :kind :mode
            :steps ((:send (:csi "?7" #\l))
                    (:expect-mode (:dec 7) :reset)
                    (:send (:csi "?7" #\h))
                    (:expect-mode (:dec 7) :set)))
          (test :slug :demo :kind :mode
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking whether one of DEC's own switches is on or off")
                           (:csi "3;1" #\H)
                           (:text "Automatic wrapping (DEC switch number 7) was switched off, then the")
                           (:csi "4;1" #\H) (:text "terminal was asked about it. 2 means off.")
                           (:csi "6;1" #\H) (:text "Correct answer:      DECRQM says ?7 is reset (2)")
                           (:csi "9;1" #\H)
                           (:text "Wrapping was switched back on and the terminal was asked once more.")
                           (:csi "10;1" #\H) (:text "1 means on.")
                           (:csi "12;1" #\H) (:text "Correct answer:      DECRQM says ?7 is set (1)")
                           (:csi "15;1" #\H) (:text "Each \"Terminal answered\" line should match the line above it."))
                    (:send (:csi "?7" #\l))
                    (:expect-mode (:dec 7) :reset)
                    (:show-observation :at (7 1) :label "Terminal answered:   ")
                    (:send (:csi "?7" #\h))
                    (:expect-mode (:dec 7) :set)
                    (:show-observation :at (13 1) :label "Terminal answered:   ")
                    (:send (:csi "17;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt320/reports/decrqm-unknown-mode-answers-zero :origin :dec-vt320
  :title "DECRQM about a mode the terminal does not know answers 0"
  :description "When DECRQM names an ANSI or DEC private mode the terminal does not recognise, it still answers with DECRPM, carrying Ps 0 (mode not recognised), rather than staying silent."
  :plain-title "Asking about a switch the terminal does not have"
  :explain "When a program asks about a switch the terminal has never heard of, the terminal should still answer, saying it does not know that switch. Programs use this to find out which switches exist, and a terminal that stays silent leaves them waiting for an answer that never comes."
  :you-should-see "The terminal was asked about standard switch number 99 and DEC switch number 9999, neither of which exists. Each \"Terminal answered:\" line must match the line above it, ending in \"not recognised (0)\". \"(no answer)\" means the terminal ignored the question; any other word means it claimed to know a switch that does not exist. If the first answer is wrong or missing, the second \"Terminal answered:\" line reads \"(not checked: an earlier step failed)\"."
  :exemplar (:system :xterm-320 :stand-in t
             :caveat "Stand-in: no VT320 emulator is available, so this is xterm configured to identify as a VT320 (decTerminalID 320), not DEC VT320 firmware.")
  :sequences ((:csi "Pa$" #\p :name "DECRQM")
              (:csi "Pa;0$" #\y :name "DECRPM"))
  :area :reports :observability (:mode) :encoding-axis :any :detection :none :level 3
  :sources ((:doc :dec-vt320-doc :where "Appendix E, VT320 Programming Summary, 11 Reports, Mode Settings (VT300 Mode Only), DECRPM Ps 0 = unknown mode")
            (:doc :dec-vt330-vt340-doc :where "Chapter 12, VT300 Reports, Report Mode (DECRPM), p. 221")
            (:doc :dec-std-070 :where "Chapter 5, 5.13.2 Terminal State Interrogation, DECRQM, p. 5-193; DECRPM, p. 5-195")
            (:doc :ctlseqs :where "CSI Pa $ p"))
  :status :verified-provisional
  :tests ((test :slug :ansi :kind :mode
            :steps ((:expect-mode (:ansi 99) :not-recognised)))
          (test :slug :dec :kind :mode
            :steps ((:expect-mode (:dec 9999) :not-recognised)))
          (test :slug :demo :kind :mode
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking about a switch the terminal does not have")
                           (:csi "3;1" #\H)
                           (:text "The terminal was asked about standard switch 99, which does not exist.")
                           (:csi "4;1" #\H) (:text "0 means \"I do not know this switch\".")
                           (:csi "6;1" #\H) (:text "Correct answer:      DECRQM says 99 is not recognised (0)")
                           (:csi "9;1" #\H)
                           (:text "Then it was asked about DEC switch 9999, which does not exist either.")
                           (:csi "11;1" #\H) (:text "Correct answer:      DECRQM says ?9999 is not recognised (0)")
                           (:csi "14;1" #\H) (:text "Each \"Terminal answered\" line should match the line above it."))
                    (:expect-mode (:ansi 99) :not-recognised)
                    (:show-observation :at (7 1) :label "Terminal answered:   ")
                    (:expect-mode (:dec 9999) :not-recognised)
                    (:show-observation :at (12 1) :label "Terminal answered:   ")
                    (:send (:csi "16;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt320/reports/decrqm-hem-answers-permanently-reset :origin :dec-vt320
  :title "DECRQM reports HEM as permanently reset"
  :description "The VT320 never implements HEM (ANSI mode 10); DECRQM about it answers Ps 4, permanently reset, and an SM for mode 10 does not change that answer."
  :plain-title "A switch the terminal cannot turn on says it is fixed off"
  :explain "Some standard switches describe features a terminal does not have. Asked about such a switch, the terminal should say it is off and cannot be turned on, rather than just \"off\", so a program knows there is no point trying. The VT320 answers this way for switch number 10, which would change the direction in which inserted characters push the rest of the line."
  :you-should-see "The terminal was asked about standard switch 10, then told to turn it on and asked again. Both \"Terminal answered:\" lines must match the lines above them, ending in \"permanently reset (4)\". \"reset (2)\" means the terminal does not say the switch is fixed; \"set (1)\" means it claims to have turned on a feature the VT320 does not have; \"(no answer)\" means it did not answer. If the first answer is wrong or missing, the second \"Terminal answered:\" line reads \"(not checked: an earlier step failed)\"."
  :exemplar (:system :xterm-320 :stand-in t
             :caveat "Stand-in: no VT320 emulator is available, so this is xterm configured to identify as a VT320 (decTerminalID 320), not DEC VT320 firmware.")
  :sequences ((:csi "10$" #\p :name "DECRQM")
              (:csi "10;4$" #\y :name "DECRPM")
              (:csi "10" #\h :name "HEM"))
  :area :reports :observability (:mode) :encoding-axis :any :detection :none :level 3
  :sources ((:doc :dec-vt320-doc :where "Appendix E, VT320 Programming Summary, 11 Reports, Table 2 ANSI Modes for DECRQM, DECRPM, SM, and RM, footnote to HEM")
            (:doc :dec-vt330-vt340-doc :where "Chapter 12, VT300 Reports, Table 12-2 ANSI Modes for DECRQM, DECRPM, SM and RM, p. 220")
            (:doc :dec-std-070 :where "Chapter 5, 5.13.2 Terminal State Interrogation, DECRQM implementation guideline, p. 5-194")
            (:doc :ctlseqs :where "CSI Pa $ p"))
  :status :verified-provisional
  :notes "The VT320 manual marks HEM permanently reset; STD 070 says the same of the VT420 (\"always Reset … can not be changed\"). The registry gives HEM no :present-on; see the extraction report."
  :tests ((test :slug :asked :kind :mode
            :steps ((:expect-mode (:ansi 10) :permanently-reset)))
          (test :slug :after-set :kind :mode
            :steps ((:send (:csi "10" #\h))
                    (:expect-mode (:ansi 10) :permanently-reset))
            :restore ((:send (:csi "10" #\l))))
          (test :slug :demo :kind :mode
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "A switch the terminal cannot turn on says it is fixed off")
                           (:csi "3;1" #\H)
                           (:text "The terminal was asked about standard switch 10. 4 means \"off, and it")
                           (:csi "4;1" #\H) (:text "cannot be turned on\".")
                           (:csi "6;1" #\H) (:text "Correct answer:      DECRQM says 10 is permanently reset (4)")
                           (:csi "9;1" #\H)
                           (:text "Then it was told to turn switch 10 on, and asked again.")
                           (:csi "11;1" #\H) (:text "Correct answer:      DECRQM says 10 is permanently reset (4)")
                           (:csi "14;1" #\H) (:text "Each \"Terminal answered\" line should match the line above it."))
                    (:expect-mode (:ansi 10) :permanently-reset)
                    (:show-observation :at (7 1) :label "Terminal answered:   ")
                    (:send (:csi "10" #\h))
                    (:expect-mode (:ansi 10) :permanently-reset)
                    (:show-observation :at (12 1) :label "Terminal answered:   ")
                    (:send (:csi "16;1" #\H))
                    (:snapshot))
            :restore ((:send (:csi "10" #\l))))))

(behaviour :id dec-vt320/reports/decrqss-reports-top-and-bottom-margins :origin :dec-vt320
  :title "DECRQSS r reports the top and bottom margins"
  :description "DCS $ q r ST asks for the DECSTBM setting; the terminal answers DECRPSS with the data Pt ; Pb r, the current top and bottom margins with no parameter omitted."
  :plain-title "Asking where the scrolling area is"
  :explain "A program can fence off part of the screen as a scrolling area, so that text scrolls inside it while the lines above and below stay put. It can also ask the terminal where that area currently is, which lets it borrow the screen, change the area, and put it back afterwards."
  :you-should-see "The scrolling area was set to rows 6 to 12, shown by the bracket on the right, and the terminal was asked where it is: the line \"Terminal answered:\" must start with \"DECRQSS \"r\" answered \"6;12r\"\", like the correct answer above it (a \"(flag …)\" number after it is not part of this check). Other numbers mean the terminal reports the wrong area; \"answered nothing\" or \"(no answer)\" means it did not report it."
  :exemplar (:system :xterm-320 :stand-in t
             :caveat "Stand-in: no VT320 emulator is available, so this is xterm configured to identify as a VT320 (decTerminalID 320), not DEC VT320 firmware.")
  :sequences ((:dcs "$qr" :name "DECRQSS")
              (:dcs "Ps$rPt;Pbr" :name "DECRPSS")
              (:csi "Pt;Pb" #\r :name "DECSTBM"))
  :area :reports :observability (:status) :encoding-axis :any :detection :none :level 3
  :assumes (dec-vt100/scroll/decstbm-homes-cursor)
  :sources ((:doc :dec-vt320-doc :where "Appendix E, VT320 Programming Summary, 11 Reports, Control Function Settings (VT300 Mode Only); Table 4 Control Functions for DECRQSS Requests, DECSTBM r")
            (:doc :dec-vt330-vt340-doc :where "Chapter 12, VT300 Reports, Report Selection or Setting (DECRPSS), DECSTBM example, p. 228")
            (:doc :dec-std-070 :where "Chapter 5, 5.13.2 Terminal State Interrogation, DECRPSS, p. 5-197")
            (:doc :ctlseqs :where "DCS $ q Pt ST"))
  :status :verified-provisional
  :tests ((test :slug :three-to-ten :kind :status
            :steps ((:send (:csi "3;10" #\r))
                    (:expect-status "r" :params (3 10))))
          (test :slug :five-to-twenty :kind :status
            :steps ((:send (:csi "5;20" #\r))
                    (:expect-status "r" :params (5 20))))
          (test :slug :demo :kind :status
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking where the scrolling area is")
                           (:csi "3;1" #\H)
                           (:text "The scrolling area was set to rows 6 to 12 (the bracket on the right),")
                           (:csi "4;1" #\H) (:text "then the terminal was asked where it is.")
                           (:csi "6;60" #\H) (:text "+- row 6, top")
                           (:csi "7;60" #\H) (:text "|") (:csi "8;60" #\H) (:text "|")
                           (:csi "9;60" #\H) (:text "|  scrolling") (:csi "10;60" #\H) (:text "|  area")
                           (:csi "11;60" #\H) (:text "|")
                           (:csi "12;60" #\H) (:text "+- row 12, bottom")
                           (:csi "14;1" #\H) (:text "Correct answer:      DECRQSS \"r\" answered \"6;12r\"")
                           (:csi "17;1" #\H)
                           (:text "The terminal's answer should start the same way as the correct answer."))
                    (:send (:csi "6;12" #\r))
                    (:expect-status "r" :params (6 12))
                    (:send (:csi "" #\r))
                    (:show-observation :at (15 1) :label "Terminal answered:   ")
                    (:send (:csi "19;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt320/reports/decrqss-reports-graphic-rendition :origin :dec-vt320
  :title "DECRQSS m reports the current graphic rendition"
  :description "DCS $ q m ST asks for the SGR setting; the terminal answers DECRPSS with an SGR parameter string that would recreate the current rendition, starting from 0 (normal), for example 0;1;4;7 m for bold, underlined, reverse text."
  :plain-title "Asking which text style is switched on"
  :explain "Text can be written bold, underlined, blinking or in reverse colours, and these styles stay on until switched off. A program can ask which styles are on at the moment, so that it can write something in its own style and then return to the one that was in use."
  :you-should-see "The word \"Sample\" is written bold, underlined and in reverse colours, and the terminal was asked which styles were on while it was written. The line \"Terminal answered:\" must name the same numbers as the correct answer above it, 0, 1, 4 and 7, in any order (a \"(flag …)\" number after it is not part of this check). Missing or extra numbers mean the terminal reports styles wrongly; \"answered nothing\" or \"(no answer)\" means it did not report them."
  :exemplar (:system :xterm-320 :stand-in t
             :caveat "Stand-in: no VT320 emulator is available, so this is xterm configured to identify as a VT320 (decTerminalID 320), not DEC VT320 firmware.")
  :sequences ((:dcs "$qm" :name "DECRQSS")
              (:dcs "Ps$rPm" :name "DECRPSS")
              (:csi "Pm" #\m :name "SGR"))
  :area :reports :observability (:status) :encoding-axis :any :detection :none :level 3
  :sources ((:doc :dec-vt320-doc :where "Appendix E, VT320 Programming Summary, 11 Reports, Control Function Settings (VT300 Mode Only); Table 4 Control Functions for DECRQSS Requests, SGR m")
            (:doc :dec-vt330-vt340-doc :where "Chapter 12, VT300 Reports, Report Selection or Setting (DECRPSS), SGR example, p. 228")
            (:doc :dec-std-070 :where "Chapter 5, 5.13.2 Terminal State Interrogation, DECRPSS, p. 5-197")
            (:doc :ctlseqs :where "DCS $ q Pt ST"))
  :status :verified-provisional
  :notes "The comparison is order-insensitive and ignores a leading 0; DEC's examples order the parameters ascending."
  :tests ((test :slug :bold-underline-reverse :kind :status
            :steps ((:send (:csi "1;4;7" #\m))
                    (:expect-status "m" :params (:sgr-set 1 4 7))))
          (test :slug :blink :kind :status
            :steps ((:send (:csi "1" #\m) (:csi "0;5" #\m))
                    (:expect-status "m" :params (:sgr-set 5))))
          (test :slug :normal :kind :status
            :steps ((:send (:csi "1;7" #\m) (:csi "0" #\m))
                    (:expect-status "m" :params (:sgr-set))))
          (test :slug :demo :kind :status
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking which text style is switched on")
                           (:csi "3;1" #\H)
                           (:text "Bold (1), underline (4) and reverse colours (7) were switched on, the")
                           (:csi "4;1" #\H)
                           (:text "word below was written, and the terminal was asked which styles were on.")
                           (:csi "6;1" #\H) (:text "Correct answer:      DECRQSS \"m\" answered \"0;1;4;7m\"")
                           (:csi "9;1" #\H)
                           (:text "The terminal's answer should list the same numbers, in any order.")
                           (:csi "11;1" #\H) (:text "Written in those styles: ")
                           (:csi "1;4;7" #\m) (:text "Sample"))
                    (:expect-status "m" :params (:sgr-set 1 4 7))
                    (:send (:csi "0" #\m))
                    (:show-observation :at (7 1) :label "Terminal answered:   ")
                    (:send (:csi "13;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt320/reports/decrqss-reports-conformance-level :origin :dec-vt320
  :title "DECRQSS \"p reports the current conformance level"
  :description "DCS $ q \" p ST asks for the DECSCL setting; at Level 3 with 7-bit controls selected the terminal answers DECRPSS with the data 63 ; 1 \" p."
  :plain-title "Asking which terminal generation the terminal is imitating"
  :explain "A VT320 can behave like an older VT100 or as a full VT300-series terminal, and a program can switch between them. Asking which one is in force tells the program which features it can use right now, because the answer to \"what kind of terminal are you\" names only the newest generation the terminal is capable of."
  :you-should-see "The terminal was switched to VT300 behaviour with 7-bit replies, then asked which level is in force. The line \"Terminal answered:\" must start with \"DECRQSS \"\\\"p\" answered \"63;1\\\"p\"\", like the correct answer above it: 63 is Level 3 and 1 means 7-bit replies (a \"(flag …)\" number after it is not part of this check). A different first number means the terminal reports another level; \"answered nothing\" or \"(no answer)\" means it did not report it."
  :exemplar (:system :xterm-320 :stand-in t
             :caveat "Stand-in: no VT320 emulator is available, so this is xterm configured to identify as a VT320 (decTerminalID 320), not DEC VT320 firmware.")
  :sequences ((:dcs "$q\"p" :name "DECRQSS")
              (:dcs "Ps$r63;1\"p" :name "DECRPSS")
              (:csi "63;1\"" #\p :name "DECSCL"))
  :area :reports :observability (:status) :encoding-axis :any :detection :none :level 3
  :assumes (dec-vt220/level/decscl-performs-soft-reset)
  :sources ((:doc :dec-vt320-doc :where "Appendix E, VT320 Programming Summary, 11 Reports, Table 4 Control Functions for DECRQSS Requests, DECSCL \" p")
            (:doc :dec-vt330-vt340-doc :where "Chapter 12, VT300 Reports, Primary DA, p. 197 (use DECRQSS to learn the current operating level)")
            (:doc :dec-vt320-doc :where "Appendix E, VT320 Programming Summary, 4 Emulating VT Series Terminals, Selecting an Operating Level (DECSCL)")
            (:doc :dec-std-070 :where "Chapter 5, 5.13.2 Terminal State Interrogation, DECRQSS, Set Conformance Level, p. 5-196")
            (:doc :ctlseqs :where "DCS $ q Pt ST"))
  :status :verified-provisional
  :tests ((test :slug :level-three-seven-bit :kind :status
            :steps ((:send (:csi "63;1\"" #\p))
                    (:expect-status "\"p" :params (63 1)))
            :restore ((:send (:decscl :probed))))
          (test :slug :demo :kind :status
            :steps ((:send (:csi "63;1\"" #\p))
                    (:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking which terminal generation the terminal is imitating")
                           (:csi "3;1" #\H)
                           (:text "The terminal was told to behave as a VT300-series terminal (Level 3) and to")
                           (:csi "4;1" #\H)
                           (:text "send 7-bit replies, then asked which level is in force.")
                           (:csi "6;1" #\H) (:text "Correct answer:      DECRQSS \"\\\"p\" answered \"63;1\\\"p\"")
                           (:csi "9;1" #\H)
                           (:text "63 means Level 3 and 1 means 7-bit replies. The terminal's answer should")
                           (:csi "10;1" #\H) (:text "start the same way as the correct answer."))
                    (:expect-status "\"p" :params (63 1))
                    (:show-observation :at (7 1) :label "Terminal answered:   ")
                    (:send (:csi "12;1" #\H))
                    (:snapshot))
            :restore ((:send (:decscl :probed))))))

(behaviour :id dec-vt320/reports/decrqss-reports-character-protection :origin :dec-vt320
  :title "DECRQSS \"q reports the selective-erase attribute"
  :description "DCS $ q \" q ST asks for the DECSCA setting; the terminal answers DECRPSS with 1 \" q while characters are being written as protected from selective erase, and 0 \" q (or 2 \" q) when they are not."
  :plain-title "Asking whether new text is protected from erasing"
  :explain "A program can mark the text it writes as protected, so that a special kind of erase leaves it alone; forms use this to keep their labels while the filled-in fields are cleared. The program can ask whether that protection is switched on for the text it writes next."
  :you-should-see "Protection was switched on and the terminal was asked about it: the line \"Terminal answered:\" must start with \"DECRQSS \"\\\"q\" answered \"1\\\"q\"\". Protection was then switched off and the second answer must start with \"0\\\"q\" (or \"2\\\"q\", which means the same). A \"(flag …)\" number after either is not part of this check. Swapped numbers mean the terminal reports protection wrongly; \"answered nothing\" or \"(no answer)\" means it did not report it. If the first answer is wrong or missing, the second \"Terminal answered:\" line reads \"(not checked: an earlier step failed)\"."
  :exemplar (:system :xterm-320 :stand-in t
             :caveat "Stand-in: no VT320 emulator is available, so this is xterm configured to identify as a VT320 (decTerminalID 320), not DEC VT320 firmware.")
  :sequences ((:dcs "$q\"q" :name "DECRQSS")
              (:dcs "Ps$rPs\"q" :name "DECRPSS")
              (:csi "Ps\"" #\q :name "DECSCA"))
  :area :reports :observability (:status) :encoding-axis :any :detection :none :level 3
  :sources ((:doc :dec-vt320-doc :where "Appendix E, VT320 Programming Summary, 11 Reports, Table 4 Control Functions for DECRQSS Requests, DECSCA \" q")
            (:doc :dec-vt330-vt340-doc :where "Chapter 12, VT300 Reports, Request Selection or Setting (DECRQSS), p. 226")
            (:doc :dec-std-070 :where "Chapter 5, 5.13.2 Terminal State Interrogation, DECRQSS, Set Character Attribute, p. 5-196; DECRPSS, p. 5-197")
            (:doc :ctlseqs :where "DCS $ q Pt ST"))
  :status :verified-provisional
  :notes "STD 070 says the reply carries no omitted parameter, so the off state is reported as 0 (or 2), never as a bare \" q."
  :tests ((test :slug :on :kind :status
            :steps ((:send (:csi "1\"" #\q))
                    (:expect-status "\"q" :params (1))))
          (test :slug :off :kind :status
            :steps ((:send (:csi "1\"" #\q) (:csi "0\"" #\q))
                    (:expect-status "\"q" :params ((:one-of 0 2)))))
          (test :slug :demo :kind :status
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking whether new text is protected from erasing")
                           (:csi "3;1" #\H)
                           (:text "Protection was switched on, then the terminal was asked about it.")
                           (:csi "5;1" #\H) (:text "Correct answer:      DECRQSS \"\\\"q\" answered \"1\\\"q\"")
                           (:csi "8;1" #\H)
                           (:text "Protection was switched off, then the terminal was asked again.")
                           (:csi "10;1" #\H) (:text "Correct answer:      DECRQSS \"\\\"q\" answered \"0\\\"q\"")
                           (:csi "13;1" #\H)
                           (:text "1 means protected, 0 (or 2) means not. Each answer should start the same")
                           (:csi "14;1" #\H) (:text "way as the correct answer above it."))
                    (:send (:csi "1\"" #\q))
                    (:expect-status "\"q" :params (1))
                    (:send (:csi "0\"" #\q))
                    (:show-observation :at (6 1) :label "Terminal answered:   ")
                    (:expect-status "\"q" :params ((:one-of 0 2)))
                    (:show-observation :at (11 1) :label "Terminal answered:   ")
                    (:send (:csi "16;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt320/reports/decrqss-unknown-request-has-no-data :origin :dec-vt320
  :title "DECRQSS for an unknown setting is answered with an empty DECRPSS"
  :description "When DECRQSS names a control function the terminal cannot report, the terminal still answers DCS Ps $ r ST, with no data string between r and ST."
  :plain-title "Asking about a setting the terminal cannot report"
  :explain "When a program asks for a setting the terminal does not know, the terminal should answer with an empty report instead of staying silent or inventing a value. Programs rely on that to tell \"not supported\" apart from a real value, and to avoid waiting for an answer that never comes."
  :you-should-see "The terminal was asked for a setting named \"z\", which no DEC terminal has. The line \"Terminal answered:\" must read \"DECRQSS \"z\" answered nothing\", like the correct answer above it; the \"(flag …)\" number after it is not part of this check. Any quoted text after \"answered\" means the terminal invented a value; \"(no answer)\" means it did not reply at all."
  :exemplar (:system :xterm-320 :stand-in t
             :caveat "Stand-in: no VT320 emulator is available, so this is xterm configured to identify as a VT320 (decTerminalID 320), not DEC VT320 firmware.")
  :sequences ((:dcs "$qz" :name "DECRQSS")
              (:dcs "Ps$r" :name "DECRPSS"))
  :area :reports :observability (:status) :encoding-axis :any :detection :none :level 3
  :sources ((:doc :dec-vt320-doc :where "Appendix E, VT320 Programming Summary, 11 Reports, Control Function Settings (VT300 Mode Only), DECRPSS")
            (:doc :dec-vt330-vt340-doc :where "Chapter 12, VT300 Reports, Report Selection or Setting (DECRPSS), unrecognised-function example, pp. 228-229")
            (:doc :dec-std-070 :where "Chapter 5, 5.13.2 Terminal State Interrogation, DECRPSS, p. 5-197")
            (:doc :ctlseqs :where "DCS $ q Pt ST"))
  :status :verified-provisional
  :notes "Which digit marks the empty reply is disputed and is the separate behaviour dec-vt320/reports/decrpss-valid-flag-is-zero; this one checks only that the data string is empty."
  :tests ((test :slug :unknown-final :kind :status
            :steps ((:expect-invalid-status "z")))
          (test :slug :demo :kind :status
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking about a setting the terminal cannot report")
                           (:csi "3;1" #\H)
                           (:text "The terminal was asked for a setting named \"z\", which does not exist.")
                           (:csi "4;1" #\H) (:text "It should answer, but with an empty report.")
                           (:csi "6;1" #\H) (:text "Correct answer:      DECRQSS \"z\" answered nothing")
                           (:csi "9;1" #\H)
                           (:text "The terminal's answer should start the same way as the correct answer."))
                    (:expect-invalid-status "z")
                    (:show-observation :at (7 1) :label "Terminal answered:   ")
                    (:send (:csi "11;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt320/reports/decrpss-valid-flag-is-zero :origin :dec-vt320
  :title "DECRPSS starts a valid report with 0 and an invalid one with 1"
  :description "Per the VT320 manuals, the Ps of DCS Ps $ r D…D ST is 0 when the DECRQSS request was valid and 1 when it was not. DEC STD 070, VT420 hardware and xterm use the opposite coding (1 valid, 0 invalid)."
  :plain-title "The first digit of a settings report says whether the question made sense"
  :explain "Every answer to a settings question starts with a digit saying whether the question was understood. The VT320's manuals say 0 means understood and 1 means not; later DEC documents, the VT420 and xterm use the opposite. A program that reads the digit has to know which convention the terminal follows."
  :you-should-see "The terminal was asked for the text style, a setting it knows, and then for a setting named \"z\", which it does not know. Following the VT320 manuals, the first answer must start ESC P 0 $ r and the second must be exactly ESC P 1 $ r ESC \\, matching the correct answers above them. A terminal that follows DEC's later documents and xterm shows 1 in the first answer; its second line then reads \"(not checked: an earlier step failed)\", because checking stops at the first wrong answer. \"(no answer)\" means the terminal did not reply."
  :exemplar (:system :xterm-320 :stand-in t
             :caveat "Stand-in: no VT320 emulator is available, so this is xterm configured to identify as a VT320 (decTerminalID 320), not DEC VT320 firmware. xterm uses the opposite digits, so its picture shows the disputed answer, not the one the VT320 manuals give.")
  :sequences ((:dcs "$qm" :name "DECRQSS")
              (:dcs "0$rD...D" :name "DECRPSS"))
  :area :reports :observability (:reply) :encoding-axis :any :detection :none :level 3
  :sources ((:doc :dec-vt320-doc :where "Appendix E, VT320 Programming Summary, 11 Reports, Control Function Settings (VT300 Mode Only), DECRPSS: Ps = 0 valid request, Ps = 1 invalid request")
            (:doc :dec-vt330-vt340-doc :where "Chapter 12, VT300 Reports, Report Selection or Setting (DECRPSS), pp. 227-228")
            (:doc :dec-vt510-doc :where "DECRPSS—Report Selection or Setting (examples answer DCS 0 $ r for valid and DCS 1 $ r for unrecognised requests)")
            (:doc :dec-std-070 :where "Chapter 5, 5.13.2 Terminal State Interrogation, DECRPSS, p. 5-197 (contradicts: 1 successful, 0 unknown)")
            (:doc :ctlseqs :where "DCS $ q Pt ST (contradicts: xterm sends 1 for valid, 0 for invalid)"))
  :status :disputed
  :notes "Disputed. The VT320 user guide, the VT3xx Text Programming manual and the VT510 manual all print 0 = valid, 1 = invalid. DEC STD 070 (p. 5-197) prints 1 = successful, 0 = unknown, and says the unknown reply is always DCS 0 $ r ST. vttest's source records that a real VT420 sent DCS 1 $ r for valid requests (contrary to the VT420 manual); xterm and libvterm follow the hardware. No VT320 observation is known. This behaviour states the VT320 manuals' rule and is :disputed: esctest2, vttest and libvterm all expect 1 for a valid request, and xterm-320 and ghostty-vt both answer that way. Verification notes: the VT3xx Text Programming manual (p. 228) and the VT510 manual print the same 0 = valid examples, so DEC's own manuals agree with each other against STD 070 and the VT420 hardware; the dispute cannot be settled without a VT320 or VT420 observation."
  :tests ((test :slug :valid :kind :reply
            :steps ((:send (:dcs "$qm"))
                    (:expect-reply (:dcs :terminator :st :params (0) :intermediate "$" :final #\r :payload (:str)))))
          (test :slug :invalid :kind :reply
            :steps ((:send (:dcs "$qz"))
                    (:expect-reply (:dcs :terminator :st :params (1) :intermediate "$" :final #\r :payload ""))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H)
                           (:text "The first digit of a settings report says whether the question made sense")
                           (:csi "3;1" #\H)
                           (:text "The terminal was asked for the text style, which it knows. Per the VT320")
                           (:csi "4;1" #\H) (:text "manuals the answer starts with 0 (\"understood\"):")
                           (:csi "6;1" #\H) (:text "Correct answer:      ESC P 0 $ r 0 m ESC \\")
                           (:csi "9;1" #\H)
                           (:text "Then it was asked for a setting named \"z\", which it does not know; per the")
                           (:csi "10;1" #\H) (:text "VT320 manuals the answer is 1 (\"not understood\") and nothing else:")
                           (:csi "12;1" #\H) (:text "Correct answer:      ESC P 1 $ r ESC \\")
                           (:csi "15;1" #\H)
                           (:text "DEC's later documents and xterm swap the two digits; this is disputed.")
                           (:dcs "$qm"))
                    (:expect-reply (:dcs :terminator :st :params (0) :intermediate "$" :final #\r :payload (:str)))
                    (:show-observation :at (7 1) :label "Terminal answered:   ")
                    (:send (:dcs "$qz"))
                    (:expect-reply (:dcs :terminator :st :params (1) :intermediate "$" :final #\r :payload ""))
                    (:show-observation :at (13 1) :label "Terminal answered:   ")
                    (:send (:csi "17;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt320/reports/deccir-reports-cursor-position :origin :dec-vt320
  :title "DECCIR reports the cursor's row, column and page"
  :description "CSI 1 $ w (DECRQPSR 1) makes the terminal answer with DECCIR, DCS 1 $ u Pr ; Pc ; Pp ; … ST, whose first three fields are the cursor's line, column and page (1 on a single-page terminal)."
  :plain-title "Asking for the saved-cursor details: the position"
  :explain "Besides the ordinary \"where is the cursor\" question, a VT320 can send a fuller report of everything that saving the cursor would remember: its position, the text style, the character sets in use and a few flags. A program uses it to save that state and restore it later. This behaviour checks the position part of the report."
  :you-should-see "The cursor was put in the gap of the brackets on row 8, column 31, and the terminal was asked for the fuller report. The line \"Terminal answered:\" must match \"Correct answer: DECCIR reports row 8, col 31, page 1\" above it. Other numbers mean the report gives the wrong place; \"(no answer)\" means the terminal does not send this report."
  :exemplar (:system :xterm-320 :stand-in t
             :caveat "Stand-in: no VT320 emulator is available, so this is xterm configured to identify as a VT320 (decTerminalID 320), not DEC VT320 firmware.")
  :sequences ((:csi "1$" #\w :name "DECRQPSR")
              (:dcs "1$uPr;Pc;Pp;Srend;Satt;Sflag;Pgl;Pgr;Scss;Sdesig" :name "DECCIR"))
  :area :reports :observability (:presentation) :encoding-axis :any :detection :none :level 3
  :sources ((:doc :dec-vt320-doc :where "Appendix E, VT320 Programming Summary, 11 Reports, Presentation State Reports (VT300 Mode Only)")
            (:doc :dec-vt330-vt340-doc :where "Chapter 12, VT300 Reports, Request Presentation State Report (DECRQPSR) and Cursor Information Report (DECCIR), pp. 211-212")
            (:doc :dec-std-070 :where "Chapter 5, 5.13.2 Terminal State Interrogation, DECCIR, p. 5-200")
            (:doc :ctlseqs :where "CSI Ps $ w"))
  :status :verified-provisional
  :notes "Observable only where DECRQPSR is answered: xterm at decTerminalID 320 and up. ghostty-vt does not answer DECRQPSR. Positions are checked with origin mode off; whether Pr/Pc are relative to the margins under DECOM is not settled by the manuals."
  :tests ((test :slug :mid-screen :kind :presentation
            :steps ((:send (:csi "5;10" #\H))
                    (:expect-cursor-report :row 5 :col 10 :page 1)))
          (test :slug :bottom-right :kind :presentation
            :steps ((:send (:csi "999;999" #\H))
                    (:expect-cursor-report :row (:rows) :col (:cols) :page 1)))
          (test :slug :demo :kind :presentation
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking for the saved-cursor details: the position")
                           (:csi "3;1" #\H)
                           (:text "The cursor was put in the gap of these brackets (row 8, column 31) and the")
                           (:csi "4;1" #\H) (:text "terminal was asked for its full cursor report.")
                           (:csi "8;30" #\H) (:text "[ ]")
                           (:csi "8;35" #\H) (:text "<- the cursor was here")
                           (:csi "11;1" #\H) (:text "Correct answer:      DECCIR reports row 8, col 31, page 1")
                           (:csi "14;1" #\H) (:text "The two lines above should match."))
                    (:send (:csi "8;31" #\H))
                    (:expect-cursor-report :row 8 :col 31 :page 1)
                    (:show-observation :at (12 1) :label "Terminal answered:   ")
                    (:send (:csi "16;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt320/reports/deccir-reports-origin-and-wrap-flags :origin :dec-vt320
  :title "DECCIR's Sflag reports origin mode and a pending wrap"
  :description "In DECCIR the Sflag byte has bit 1 (value 1) set while origin mode (DECOM) is set, and bit 4 (value 8) set while an autowrap is pending, that is after a character was written into the last column with autowrap on."
  :plain-title "Asking for the saved-cursor details: origin mode and the waiting wrap"
  :explain "The fuller cursor report also carries flags: whether cursor positions currently count from the top of the scrolling area (origin mode), and whether the cursor is waiting in the last column to wrap with the next character. A program that saves and restores the cursor through this report loses those details if the flags are wrong."
  :you-should-see "X was written in the last column of row 5 and the terminal was asked for the report at once: the first \"Terminal answered:\" line must match \"DECCIR reports pending-wrap T\" (T means yes). Then origin mode was switched on and the report requested again: the second line must match \"DECCIR reports origin T\". NIL instead of T means the flag is missing from the report; \"(no answer)\" means the terminal does not send this report. If the first answer is wrong or missing, the second \"Terminal answered:\" line reads \"(not checked: an earlier step failed)\"."
  :exemplar (:system :xterm-320 :stand-in t
             :caveat "Stand-in: no VT320 emulator is available, so this is xterm configured to identify as a VT320 (decTerminalID 320), not DEC VT320 firmware.")
  :sequences ((:csi "1$" #\w :name "DECRQPSR")
              (:dcs "1$uPr;Pc;Pp;Srend;Satt;Sflag;Pgl;Pgr;Scss;Sdesig" :name "DECCIR")
              (:csi "?6" #\h :name "DECOM")
              (:csi "?7" #\h :name "DECAWM"))
  :area :reports :observability (:presentation) :encoding-axis :any :detection :none :level 3
  :assumes (dec-vt100/wrap/decawm-pending-wrap dec-vt100/cursor/cup-honours-origin-mode)
  :sources ((:doc :dec-vt330-vt340-doc :where "Chapter 12, VT300 Reports, Cursor Information Report (DECCIR), Sflag table, pp. 213-214")
            (:doc :dec-vt320-doc :where "Appendix E, VT320 Programming Summary, 11 Reports, Presentation State Reports (VT300 Mode Only)")
            (:doc :dec-std-070 :where "Chapter 5, 5.13.2 Terminal State Interrogation, DECCIR, Sflag, p. 5-201")
            (:doc :ctlseqs :where "CSI Ps $ w"))
  :status :verified-provisional
  :notes "Observable only where DECRQPSR is answered (xterm at decTerminalID 320 and up; not ghostty-vt). Pending SS2 and SS3 are checked before and after a printable character consumes the shift."
  :tests ((test :slug :pending-ss2 :kind :presentation
            :steps ((:send (:esc "N"))
                    (:expect-cursor-report :ss2 t :ss3 nil)
                    (:send (:text "A"))
                    (:expect-cursor-report :ss2 nil :ss3 nil)))
          (test :slug :pending-ss3 :kind :presentation
            :steps ((:send (:esc "O"))
                    (:expect-cursor-report :ss2 nil :ss3 t)
                    (:send (:text "A"))
                    (:expect-cursor-report :ss2 nil :ss3 nil)))
          (test :slug :pending-wrap :kind :presentation
            :steps ((:send (:csi "?7" #\h) (:csi "3;999" #\H) (:text "x"))
                    (:expect-cursor-report :pending-wrap t)
                    (:send (:csi "3;1" #\H))
                    (:expect-cursor-report :pending-wrap nil)))
          (test :slug :origin :kind :presentation
            :steps ((:send (:csi "5;10" #\r) (:csi "?6" #\h))
                    (:expect-cursor-report :origin t)
                    (:send (:csi "?6" #\l))
                    (:expect-cursor-report :origin nil)))
          (test :slug :demo :kind :presentation
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:csi "?7" #\h))
                    (:send (:csi "1;1" #\H)
                           (:text "Asking for the saved-cursor details: origin mode and the waiting wrap")
                           (:csi "3;1" #\H)
                           (:text "X was written in the last column of row 5, so the cursor waits there to")
                           (:csi "4;1" #\H) (:text "wrap; then the terminal was asked for its full cursor report.")
                           (:csi "5;1" #\H) (:text "X should be in the last column of this row ->")
                           (:csi "7;1" #\H) (:text "Correct answer:      DECCIR reports pending-wrap T")
                           (:csi "10;1" #\H)
                           (:text "Then origin mode (positions counted from the scrolling area) was switched")
                           (:csi "11;1" #\H) (:text "on and the report requested again.")
                           (:csi "13;1" #\H) (:text "Correct answer:      DECCIR reports origin T")
                           (:csi "16;1" #\H)
                           (:text "T means yes, NIL means no. Each answer should match the line above it."))
                    (:send (:csi "5;999" #\H) (:text "X"))
                    (:expect-cursor-report :pending-wrap t)
                    (:show-observation :at (8 1) :label "Terminal answered:   ")
                    (:send (:csi "?6" #\h))
                    (:expect-cursor-report :origin t)
                    (:send (:csi "?6" #\l))
                    (:show-observation :at (14 1) :label "Terminal answered:   ")
                    (:send (:csi "18;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt320/reports/deccir-reports-graphic-rendition :origin :dec-vt320
  :title "DECCIR's Srend reports the current graphic rendition"
  :description "In DECCIR the Srend byte encodes the rendition used for writing: bit 1 bold, bit 2 underline, bit 3 blink, bit 4 reverse video, over the base value 0x40 (so bold and underline give C)."
  :plain-title "Asking for the saved-cursor details: the text style"
  :explain "The fuller cursor report also says which text styles are switched on for writing: bold, underline, blinking and reverse colours. A program that saves the cursor through this report and later restores it needs these styles reported correctly, or the text it writes afterwards changes appearance."
  :you-should-see "Bold and underline were switched on and the report requested: the first \"Terminal answered:\" line must match \"DECCIR reports attrs (:BOLD :UNDERLINE)\". Then blinking and reverse colours alone were switched on: the second line must match \"DECCIR reports attrs (:BLINK :REVERSE)\". A missing or extra name means the report gets the styles wrong; \"(no answer)\" means the terminal does not send this report. If the first answer is wrong or missing, the second \"Terminal answered:\" line reads \"(not checked: an earlier step failed)\"."
  :exemplar (:system :xterm-320 :stand-in t
             :caveat "Stand-in: no VT320 emulator is available, so this is xterm configured to identify as a VT320 (decTerminalID 320), not DEC VT320 firmware.")
  :sequences ((:csi "1$" #\w :name "DECRQPSR")
              (:dcs "1$uPr;Pc;Pp;Srend;Satt;Sflag;Pgl;Pgr;Scss;Sdesig" :name "DECCIR")
              (:csi "Pm" #\m :name "SGR"))
  :area :reports :observability (:presentation) :encoding-axis :any :detection :none :level 3
  :sources ((:doc :dec-vt330-vt340-doc :where "Chapter 12, VT300 Reports, Cursor Information Report (DECCIR), Srend table, p. 212")
            (:doc :dec-vt320-doc :where "Appendix E, VT320 Programming Summary, 11 Reports, Presentation State Reports (VT300 Mode Only)")
            (:doc :dec-std-070 :where "Chapter 5, 5.13.2 Terminal State Interrogation, DECCIR, Srend, p. 5-200")
            (:doc :ctlseqs :where "CSI Ps $ w"))
  :status :verified-provisional
  :notes "Observable only where DECRQPSR is answered (xterm at decTerminalID 320 and up; not ghostty-vt). The VT3xx manual also lists an invisible bit (bit 5) in Srend; STD 070 (p. 5-200) says bit 5 is always 0, so it is not checked. Satt bit 0 is checked separately by deccir-reports-character-protection."
  :tests ((test :slug :bold-underline :kind :presentation
            :steps ((:send (:csi "1;4" #\m))
                    (:expect-cursor-report :attrs (:bold :underline))))
          (test :slug :blink-reverse :kind :presentation
            :steps ((:send (:csi "5;7" #\m))
                    (:expect-cursor-report :attrs (:blink :reverse))))
          (test :slug :normal :kind :presentation
            :steps ((:send (:csi "1;4;5;7" #\m) (:csi "0" #\m))
                    (:expect-cursor-report :attrs ())))
          (test :slug :demo :kind :presentation
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking for the saved-cursor details: the text style")
                           (:csi "3;1" #\H)
                           (:text "Bold and underline were switched on, then the full cursor report requested.")
                           (:csi "5;1" #\H) (:text "Correct answer:      DECCIR reports attrs (:BOLD :UNDERLINE)")
                           (:csi "8;1" #\H)
                           (:text "Then only blinking and reverse colours were switched on, and asked again.")
                           (:csi "10;1" #\H) (:text "Correct answer:      DECCIR reports attrs (:BLINK :REVERSE)")
                           (:csi "13;1" #\H) (:text "Each answer should match the line above it."))
                    (:send (:csi "1;4" #\m))
                    (:expect-cursor-report :attrs (:bold :underline))
                    (:send (:csi "0" #\m))
                    (:show-observation :at (6 1) :label "Terminal answered:   ")
                    (:send (:csi "5;7" #\m))
                    (:expect-cursor-report :attrs (:blink :reverse))
                    (:send (:csi "0" #\m))
                    (:show-observation :at (11 1) :label "Terminal answered:   ")
                    (:send (:csi "15;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt320/reports/deccir-reports-character-sets :origin :dec-vt320
  :title "DECCIR reports the character sets designated and invoked"
  :description "In DECCIR, Pgl names the G-set invoked into GL (0-3) and Sdesig lists the designating final characters of G0 to G3 in order; after ESC ) 0 and SO, Pgl is 1, G0 is B (ASCII) and G1 is 0 (DEC Special Graphic)."
  :plain-title "Asking for the saved-cursor details: the character sets"
  :explain "A terminal keeps up to four character sets loaded, such as ordinary letters and the line-drawing set used for boxes, and switches between them. The fuller cursor report says which sets are loaded and which one is in use, so a program can put them back after borrowing the line-drawing set."
  :you-should-see "The line-drawing set was loaded as the second set and switched in, which turns the letters l, q and k into the top of a box on row 6. The report was requested then: the line \"Terminal answered:\" must match \"DECCIR reports gl 1, g0 \"B\", g1 \"0\"\" (set 1 in use; ordinary letters in set 0, line drawing in set 1). Other values mean the report gets the sets wrong; \"(no answer)\" means the terminal does not send this report."
  :exemplar (:system :xterm-320 :stand-in t
             :caveat "Stand-in: no VT320 emulator is available, so this is xterm configured to identify as a VT320 (decTerminalID 320), not DEC VT320 firmware.")
  :sequences ((:csi "1$" #\w :name "DECRQPSR")
              (:dcs "1$uPr;Pc;Pp;Srend;Satt;Sflag;Pgl;Pgr;Scss;Sdesig" :name "DECCIR")
              (:esc ")0" :name "SCS"))
  :area :reports :observability (:presentation) :encoding-axis :any :detection :none :level 3
  :sources ((:doc :dec-vt330-vt340-doc :where "Chapter 12, VT300 Reports, Cursor Information Report (DECCIR), Pgl, Pgr, Scss and Sdesig, pp. 213-215")
            (:doc :dec-vt320-doc :where "Appendix E, VT320 Programming Summary, 11 Reports, Presentation State Reports (VT300 Mode Only)")
            (:doc :dec-std-070 :where "Chapter 5, 5.13.2 Terminal State Interrogation, DECCIR, Pgl, Pgr, Sdesig, pp. 5-201 to 5-202")
            (:doc :ctlseqs :where "CSI Ps $ w"))
  :status :verified-provisional
  :notes "Observable only where DECRQPSR is answered (xterm at decTerminalID 320 and up; not ghostty-vt). Pgr, G2/G3 and the set sizes are not checked: their reset values differ between the VT320 (DEC Supplemental in G2/G3, G2 in GR) and xterm in UTF-8."
  :tests ((test :slug :g1-line-drawing :kind :presentation
            :steps ((:send (:esc ")0") (:c0 :so))
                    (:expect-cursor-report :gl 1 :g0 "B" :g1 "0")
                    (:send (:c0 :si))
                    (:expect-cursor-report :gl 0 :g0 "B" :g1 "0"))
            :restore ((:send (:c0 :si) (:esc ")B"))))
          (test :slug :demo :kind :presentation
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking for the saved-cursor details: the character sets")
                           (:csi "3;1" #\H)
                           (:text "The line-drawing set was loaded as set 1 and switched in, so the letters")
                           (:csi "4;1" #\H) (:text "below draw the top of a box; then the full report was requested.")
                           (:csi "6;1" #\H) (:esc ")0") (:c0 :so) (:text "lqqqqqqqqqqk") (:c0 :si)
                           (:csi "8;1" #\H) (:text "Correct answer:      DECCIR reports gl 1, g0 \"B\", g1 \"0\"")
                           (:csi "11;1" #\H)
                           (:text "gl 1: set 1 is in use. g0 \"B\": set 0 holds ordinary letters. g1 \"0\": set 1")
                           (:csi "12;1" #\H) (:text "holds line drawing. The two lines above should match."))
                    (:send (:c0 :so))
                    (:expect-cursor-report :gl 1 :g0 "B" :g1 "0")
                    (:send (:c0 :si))
                    (:show-observation :at (9 1) :label "Terminal answered:   ")
                    (:send (:csi "14;1" #\H))
                    (:snapshot))
            :restore ((:send (:c0 :si) (:esc ")B"))))))

(behaviour :id dec-vt320/reports/dectabsr-lists-tab-stops :origin :dec-vt320
  :title "DECTABSR lists the tab stops"
  :description "CSI 2 $ w (DECRQPSR 2) makes the terminal answer with DECTABSR, DCS 2 $ u C1 / C2 / … ST, listing the column of every tab stop currently set, separated by slashes. With no stops set the data string is empty (the manuals show only the default-stops example; the empty case follows from the format)."
  :plain-title "Asking where the tab stops are"
  :explain "The tab key moves the cursor to the next tab stop, and a program can set and clear those stops. It can also ask the terminal for the list of stops, so it can set its own for a table and put the original ones back afterwards."
  :you-should-see "All tab stops were cleared and new ones set at columns 5, 12 and 30, marked by dots on row 6. On row 7 the letters A, B and C were written after tabs and sit under the dots. The line \"Terminal answered:\" must match \"Correct answer: tab stops at 5, 12, 30\" above it. Other numbers mean the report lists the wrong stops; \"(no answer)\" means the terminal does not send this report."
  :exemplar (:system :xterm-320 :stand-in t
             :caveat "Stand-in: no VT320 emulator is available, so this is xterm configured to identify as a VT320 (decTerminalID 320), not DEC VT320 firmware.")
  :sequences ((:csi "2$" #\w :name "DECRQPSR")
              (:dcs "2$uC1/C2/..." :name "DECTABSR")
              (:esc "H" :name "HTS")
              (:csi "3" #\g :name "TBC"))
  :area :reports :observability (:presentation) :encoding-axis :any :detection :none :level 3
  :assumes (ecma-48/tabs/hts-sets-tab-stop ecma-48/tabs/tbc-three-clears-all-stops)
  :sources ((:doc :dec-vt330-vt340-doc :where "Chapter 12, VT300 Reports, Tab Stop Report (DECTABSR), pp. 216-217")
            (:doc :dec-vt320-doc :where "Appendix E, VT320 Programming Summary, 11 Reports, Presentation State Reports (VT300 Mode Only)")
            (:doc :dec-std-070 :where "Chapter 5, 5.13.2 Terminal State Interrogation, DECTABSR, p. 5-204")
            (:doc :ctlseqs :where "CSI Ps $ w"))
  :status :verified-provisional
  :notes "Observable only where DECRQPSR is answered (xterm at decTerminalID 320 and up; not ghostty-vt). The tests clear every stop first, because xterm's power-on stops include column 1 where DEC's start at 9; the restore uses RIS, the only control that puts each terminal's own power-on stops back."
  :tests ((test :slug :three-stops :kind :presentation
            :steps ((:send (:csi "3" #\g)
                           (:csi "1;5" #\H) (:esc "H") (:csi "1;12" #\H) (:esc "H")
                           (:csi "1;30" #\H) (:esc "H"))
                    (:expect-tab-stops (5 12 30)))
            :restore ((:send (:esc "c"))))
          (test :slug :none :kind :presentation
            :steps ((:send (:csi "3" #\g))
                    (:expect-tab-stops ()))
            :restore ((:send (:esc "c"))))
          (test :slug :demo :kind :presentation
            :steps ((:send (:csi "2" #\J) (:csi "" #\H)
                           (:csi "3" #\g)
                           (:csi "1;5" #\H) (:esc "H") (:csi "1;12" #\H) (:esc "H")
                           (:csi "1;30" #\H) (:esc "H"))
                    (:send (:csi "1;1" #\H) (:text "Asking where the tab stops are")
                           (:csi "3;1" #\H)
                           (:text "All tab stops were cleared and new ones set at columns 5, 12 and 30 (the")
                           (:csi "4;1" #\H) (:text "dots). A, B and C were written after tabs and should sit under the dots.")
                           (:csi "6;5" #\H) (:text ".") (:csi "6;12" #\H) (:text ".")
                           (:csi "6;30" #\H) (:text ".")
                           (:csi "7;1" #\H) (:c0 :ht) (:text "A") (:c0 :ht) (:text "B") (:c0 :ht) (:text "C")
                           (:csi "9;1" #\H) (:text "Then the terminal was asked for its list of tab stops.")
                           (:csi "10;1" #\H) (:text "Correct answer:      tab stops at 5, 12, 30")
                           (:csi "13;1" #\H) (:text "The two lines above should match."))
                    (:expect-tab-stops (5 12 30))
                    (:show-observation :at (11 1) :label "Terminal answered:   ")
                    (:send (:csi "15;1" #\H))
                    (:snapshot))
            :restore ((:send (:esc "c"))))))

(behaviour :id dec-vt320/reports/decrsps-restores-tab-stops :origin :dec-vt320
  :title "DECRSPS 2 sets the tab stops from a DECTABSR-format list"
  :description "DCS 2 $ t C1 / C2 / … ST replaces the tab stops with exactly the columns listed, in the format of DECTABSR, so a report the host saved earlier can be sent back to restore the stops."
  :plain-title "Putting back a saved list of tab stops"
  :explain "A program that has asked for the list of tab stops can later send the same list back, and the terminal sets exactly those stops again. This lets a program use its own tab stops for a while and then leave the terminal as it found it."
  :you-should-see "All tab stops were cleared, then a saved list naming columns 5, 12 and 30 was sent back. On row 7 the letters A, B and C were written after tabs and must sit under the three dots on row 6. The cursor was then asked where it is after a further tab from column 12: the line \"Terminal answered:\" must match \"Correct answer: row 8, column 30\". Letters past the dots, or \"row 8, column 80\", mean the list was not taken; the letters bunch up at the right edge when no stops were set at all."
  :exemplar (:system :xterm-320 :stand-in t
             :caveat "Stand-in: no VT320 emulator is available, so this is xterm configured to identify as a VT320 (decTerminalID 320), not DEC VT320 firmware.")
  :sequences ((:dcs "2$tC1/C2/..." :name "DECRSPS")
              (:csi "3" #\g :name "TBC"))
  :area :reports :observability (:cursor :presentation) :encoding-axis :any :detection :none :level 3
  :assumes (ecma-48/tabs/tbc-three-clears-all-stops)
  :sources ((:doc :dec-vt330-vt340-doc :where "Chapter 12, VT300 Reports, Restore Presentation State (DECRSPS), pp. 217-218")
            (:doc :dec-vt320-doc :where "Appendix E, VT320 Programming Summary, 11 Reports, Presentation State Reports (VT300 Mode Only), DECRSPS")
            (:doc :dec-std-070 :where "Chapter 5, 5.13.2 Terminal State Interrogation, DECRSPS, p. 5-205")
            (:doc :ctlseqs :where "DCS Ps $ t Pt ST"))
  :status :verified-provisional
  :notes "The VT3xx manual's example (p. 218) restores tab stops with semicolons and even prints the DECTABSR final (DCS 2 $ u) instead of DCS 2 $ t, but its own text says the data must be identical to the DECTABSR report, which uses slashes; STD 070 p. 5-205 agrees. Slashes and $ t are used here. The effect is checked by CPR (tab walk), so a terminal without DECRQPSR is still observed. The restore uses RIS for the same reason as dec-vt320/reports/dectabsr-lists-tab-stops."
  :tests ((test :slug :tab-walk :kind :cursor
            :steps ((:send (:csi "3" #\g) (:dcs "2$t5/12/30") (:csi "3;1" #\H) (:c0 :ht))
                    (:expect-cursor 3 5)
                    (:send (:c0 :ht))
                    (:expect-cursor 3 12)
                    (:send (:c0 :ht))
                    (:expect-cursor 3 30))
            :restore ((:send (:esc "c"))))
          (test :slug :reported :kind :presentation
            :steps ((:send (:csi "3" #\g) (:dcs "2$t5/12/30"))
                    (:expect-tab-stops (5 12 30)))
            :restore ((:send (:esc "c"))))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:csi "3" #\g) (:dcs "2$t5/12/30"))
                    (:send (:csi "1;1" #\H) (:text "Putting back a saved list of tab stops")
                           (:csi "3;1" #\H)
                           (:text "All tab stops were cleared, then a saved list of stops at columns 5, 12")
                           (:csi "4;1" #\H) (:text "and 30 was sent back. A, B and C, written after tabs, should sit under")
                           (:csi "5;1" #\H) (:text "the dots.")
                           (:csi "6;5" #\H) (:text ".") (:csi "6;12" #\H) (:text ".")
                           (:csi "6;30" #\H) (:text ".")
                           (:csi "7;1" #\H) (:c0 :ht) (:text "A") (:c0 :ht) (:text "B") (:c0 :ht) (:text "C")
                           (:csi "10;1" #\H)
                           (:text "On row 8 the cursor was put at column 12 and moved one tab; then the")
                           (:csi "11;1" #\H) (:text "terminal was asked where it is.")
                           (:csi "12;1" #\H) (:text "Correct answer:      row 8, column 30")
                           (:csi "15;1" #\H) (:text "The two lines above should match."))
                    (:send (:csi "8;12" #\H) (:c0 :ht))
                    (:expect-cursor 8 30)
                    (:show-observation :at (13 1) :label "Terminal answered:   ")
                    (:send (:csi "17;1" #\H))
                    (:snapshot))
            :restore ((:send (:esc "c"))))))

(behaviour :id dec-vt320/reports/decrqupss-reports-supplemental-set :origin :dec-vt320
  :title "DECRQUPSS is answered with DECAUPSS naming DEC Supplemental by default"
  :description "CSI & u asks for the user-preferred supplemental set; the terminal answers with DECAUPSS, DCS 0 ! u % 5 ST for DEC Supplemental Graphic (the factory setting) or DCS 1 ! u A ST for ISO Latin-1 Supplemental."
  :plain-title "Asking which set of accented letters the user prefers"
  :explain "A VT320 has two extra character sets for accented letters and symbols, DEC's own and the international Latin-1 set; the user picks one in the terminal's settings, and DEC's is the factory choice. A program can ask which one is picked, so that it sends accented letters in the codes the terminal will show correctly."
  :you-should-see "The terminal, with its factory settings, was asked which extra character set the user prefers. The line \"Terminal answered:\" must match the correct answer above it, ESC P 0 ! u % 5 ESC \\, which names DEC's own set. ESC P 1 ! u A ESC \\ names the equally valid Latin-1 preference; any other letters after the u name a set that is not a supplemental set at all; \"(no answer)\" means the terminal does not answer the question."
  :exemplar (:system :xterm-320 :stand-in t
             :caveat "Stand-in: no VT320 emulator is available, so this is xterm configured to identify as a VT320 (decTerminalID 320), not DEC VT320 firmware. In UTF-8 xterm reports ASCII here, so its picture shows a wrong answer.")
  :sequences ((:csi "&" #\u :name "DECRQUPSS")
              (:dcs "0!u%5" :name "DECAUPSS"))
  :area :reports :observability (:reply) :encoding-axis :any :detection :none :level 3
  :sources ((:doc :dec-vt320-doc :where "Appendix E, VT320 Programming Summary, 11 Reports, User-Preferred Supplemental Set (VT300 Mode)")
            (:doc :dec-vt320-doc :where "Chapter 4, General Set-Up, User-Preferred Character Set (UPSS DEC Supplemental is the default)")
            (:doc :dec-vt330-vt340-doc :where "Chapter 12, VT300 Reports, User-Preferred Supplemental Set (DECRQUPSS), pp. 231-232")
            (:doc :dec-std-070 :where "Chapter 5, DECRQUPSS, p. 5-125")
            (:doc :ctlseqs :where "CSI & u"))
  :status :draft
  :notes "The test accepts DEC Supplemental (flag 0, designation %5) or ISO Latin-1 Supplemental (flag 1, designation A), pairing each flag with its documented designation. xterm 412 in UTF-8 answers DCS 0 ! u B ST (ASCII), which is neither documented answer."
  :tests ((test :slug :factory-default :kind :reply
            :steps ((:send (:csi "&" #\u))
                    (:expect-reply (:or (:dcs :params (0) :intermediate "!" :final #\u :payload "%5" :terminator :st)
                                       (:dcs :params (1) :intermediate "!" :final #\u :payload "A" :terminator :st)))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking which set of accented letters the user prefers")
                           (:csi "3;1" #\H)
                           (:text "The terminal was asked which extra character set the user prefers. With")
                           (:csi "4;1" #\H) (:text "factory settings the answer names DEC's own set (% 5).")
                           (:csi "6;1" #\H) (:text "Correct answer:      ESC P 0 ! u % 5 ESC \\")
                           (:csi "9;1" #\H)
                           (:text "ESC P 1 ! u A ESC \\ would name the Latin-1 set instead; any other letters")
                           (:csi "10;1" #\H) (:text "after the u name no supplemental set at all.")
                           (:csi "&" #\u))
                    (:expect-reply (:or (:dcs :params (0) :intermediate "!" :final #\u :payload "%5" :terminator :st)
                                       (:dcs :params (1) :intermediate "!" :final #\u :payload "A" :terminator :st)))
                    (:show-observation :at (7 1) :label "Terminal answered:   ")
                    (:send (:csi "12;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt320/reports/deccir-reports-character-protection :origin :dec-vt320
  :title "DECCIR Satt reports the selective-erase attribute"
  :description "Satt bit 0 is set when the current character attribute is protected from selective erase."
  :plain-title "Asking whether saved-cursor text is protected from erasing"
  :explain "The full cursor report includes whether newly written text is protected from selective erasing. A program saving this report needs that flag to restore the protection correctly."
  :you-should-see "Protection is switched on and then off. The two answers should say protected T and protected NIL respectively. A second T means the report kept protection switched on after it was cleared."
  :exemplar (:system :xterm-320 :stand-in t
             :caveat "Stand-in: xterm configured as a VT320, not DEC firmware. xterm keeps the report's protection bit set after protection is cleared, so this picture shows a failing answer.")
  :sequences ((:csi "1$" #\w :name "DECRQPSR")
              (:dcs "1$uPr;Pc;Pp;Srend;Satt;Sflag;Pgl;Pgr;Scss;Sdesig" :name "DECCIR")
              (:csi "Ps\"" #\q :name "DECSCA"))
  :area :reports :observability (:presentation) :encoding-axis :any :detection :none :level 3
  :sources ((:doc :dec-vt330-vt340-doc :where "Chapter 12, Cursor Information Report (DECCIR), Satt, p. 213")
            (:doc :dec-std-070 :where "Chapter 5, 5.13.2 Terminal State Interrogation, DECCIR, Satt, p. 5-200"))
  :status :draft
  :notes "xterm reports its protection mode rather than the current attribute: clearing DECSCA leaves Satt bit 0 set. Kept separate from Srend rendition coverage because that independent check passes. No passing reference is available."
  :tests ((test :slug :on-and-off :kind :presentation
            :steps ((:send (:csi "1\"" #\q))
                    (:expect-cursor-report :protected t)
                    (:send (:csi "0\"" #\q))
                    (:expect-cursor-report :protected nil)))
          (test :slug :demo :kind :presentation
            :steps ((:send (:csi "2" #\J) (:csi "" #\H)
                           (:text "Asking whether saved-cursor text is protected from erasing")
                           (:csi "3;1" #\H) (:text "Protection switched on, then off; the report should follow it.")
                           (:csi "5;1" #\H) (:text "Correct answer:      DECCIR reports protected T")
                           (:csi "8;1" #\H) (:text "Correct answer:      DECCIR reports protected NIL")
                           (:csi "1\"" #\q))
                    (:expect-cursor-report :protected t)
                    (:send (:csi "0\"" #\q))
                    (:show-observation :at (6 1) :label "Terminal answered:   ")
                    (:expect-cursor-report :protected nil)
                    (:show-observation :at (9 1) :label "Terminal answered:   ")
                    (:snapshot)))))
