(behaviour :id dec-vt100/reset/ris-resets-margins-and-origin-mode :origin :dec-vt100
  :title "RIS removes the scrolling region and resets origin mode"
  :description "After RIS the top and bottom margins are the first and last line and origin mode is reset, so a CUP to line 999 reaches the last line of the screen; RIS also clears the screen and homes the cursor."
  :plain-title "A full reset removes the scrolling region"
  :explain "The full-reset command puts the terminal back as it was at power-on: the screen is cleared, the cursor goes home, any scrolling region is removed and origin mode is switched off. Settings the user chose in the terminal's setup screen (such as automatic wrapping and tab stops) come back from that setup, so they are not checked here."
  :you-should-see "The screen was reset with a scrolling region (rows 5 to 10) and origin mode on; afterwards this explanation was drawn and the letter A written after a jump to row 99. A covers the dot at the start of the bottom row. When the region or origin mode survives the reset, A lands on row 10 or is mixed into the explanation, and the dot stays visible."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:esc "c" :name "RIS") (:csi "Pt;Pb" #\r :name "DECSTBM") (:csi "?6" #\h :name "DECOM"))
  :area :reset :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply dec-vt100/cursor/cup-clamps-to-screen)
  :sources ((:doc :vt102-ug :where "Chapter 5, 5.5.2.4 Scrolling Region and 5.5.2.5 Origin, notes (on power-up or Reset the scrolling region is the full screen and origin mode resets)")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, RIS (reset to the state after power-on)")
            (:doc :dec-std-070 :where "Appendix D, D.2 Reset to Initial State (RIS), note 2 and Algorithm"))
  :notes "DEC STD 070 note 2: state the user stores in setup (auto wrap, tab stops, column mode, new-line mode …) comes back from setup after RIS, so software cannot rely on its values; only the margins, origin mode, the screen and the cursor are checked. The VT100 runs its power-up self-test on RIS; characters sent meanwhile may be lost (VT100 User Guide, Chapter 3, 3.2), so a missing CPR right after RIS is a harness timing problem, not a terminal fault. The runner now resynchronizes after each RIS before sending subsequent forms; no padding NULs are used. An M2c firmware retry answers again but reports (1,2), not (1,1), immediately after RIS in the home and demo checks. This remaining reset/resynchronization discrepancy is not hidden by moving the cursor before checking it."
  :status :verified-provisional
  :tests ((test :slug :margins-and-origin :kind :cursor
            :steps ((:send (:csi "5;10" #\r) (:csi "?6" #\h) (:esc "c") (:csi "99;1" #\H))
                    (:expect-cursor (:rows) 1)
                    (:expect-grid (:cursor (:rows) 1))))
          (test :slug :homes-and-clears :kind :cursor
            :steps ((:send (:csi "10;10" #\H) (:text "m") (:esc "c"))
                    (:expect-cursor 1 1)
                    (:expect-grid (:cell 10 10 " ") (:cursor 1 1))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "this text must disappear") (:csi "5;10" #\r) (:csi "?6" #\h) (:esc "c"))
                    (:expect-cursor 1 1)
                    (:send (:csi "1;1" #\H) (:text "A full reset removes the scrolling region")
                           (:csi "3;1" #\H) (:text "Before a full reset, rows 5 to 10 were a scrolling region and origin mode")
                           (:csi "4;1" #\H) (:text "was on. After the reset, A was written after a jump to row 99: with the")
                           (:csi "5;1" #\H) (:text "region and origin mode gone, it belongs on the dot on the bottom row.")
                           (:csi "24;1" #\H) (:text ".") (:csi "24;4" #\H) (:text "<- A belongs here"))
                    (:send (:csi "99;1" #\H))
                    (:expect-cursor 24 1)
                    (:send (:text "A") (:csi "12;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt100/reset/decaln-fills-screen-with-e :origin :dec-vt100
  :title "DECALN fills the screen with E and homes the cursor"
  :description "ESC # 8 (screen alignment display) fills every position of the screen with an uppercase E and moves the cursor to line 1, column 1."
  :plain-title "The screen-alignment test pattern"
  :explain "DEC service engineers used a test pattern that fills the whole screen with the letter E to adjust the picture. Terminal test suites use the same command to fill the screen quickly, so emulators are expected to support it."
  :you-should-see "The whole screen is filled with the letter E, except for a box in the middle holding this explanation. A star sits in the top-left corner: it was written right after the pattern was drawn, so the cursor was at home. When the pattern is not supported, the screen is empty around the box; when the cursor stays where it was, the star is elsewhere."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:esc "#8" :name "DECALN"))
  :area :reset :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, DECALN (fills the entire screen area with uppercase Es)")
            (:doc :dec-std-070 :where "Appendix D, D.8 Screen Alignment (DECALN), Algorithm (active position set to line 1, column 1)"))
  :notes "DEC STD 070 also resets the margins, origin mode and the rendition; the margins and origin mode are dec-vt100/reset/decaln-resets-margins-and-origin-mode, the rendition is not checked."
  :status :verified-provisional
  :tests ((test :slug :homes :kind :cursor
            :steps ((:send (:csi "10;10" #\H) (:esc "#8"))
                    (:expect-cursor 1 1)))
          (test :slug :fills :kind :screen :geometry (24 80)
            :steps ((:send (:esc "#8"))
                    (:expect-grid (:cell 1 1 "E") (:cell 1 80 "E") (:cell 24 1 "E") (:cell 24 80 "E") (:cell 12 40 "E"))))
          (test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "15;30" #\H) (:esc "#8"))
                    (:expect-cursor 1 1)
                    (:send (:text "*")
                           (:csi "9;10" #\H) (:text "+") (:repeat 58 (:text "-")) (:text "+")
                           (:csi "10;10" #\H) (:text "| The screen-alignment test pattern                          |")
                           (:csi "11;10" #\H) (:text "| The screen should be full of E's around this box, with a   |")
                           (:csi "12;10" #\H) (:text "| star in the top-left corner: it was written right after    |")
                           (:csi "13;10" #\H) (:text "| the pattern, so the cursor had gone home.                  |")
                           (:csi "14;10" #\H) (:text "+") (:repeat 58 (:text "-")) (:text "+"))
                    (:expect-grid (:cell 1 1 "*") (:cell 1 2 "E") (:cell 24 80 "E") (:cell 20 40 "E"))
                    (:send (:csi "16;40" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt100/reset/decaln-resets-margins-and-origin-mode :origin :dec-std-070
  :title "After DECALN the full screen is addressable: margins at the edges, absolute addressing"
  :description "Besides filling the screen with E, DECALN sets the margins to the full screen and resets origin mode, so afterwards CUP addresses the whole screen and CUU from inside the old region reaches line 1."
  :plain-title "The test pattern also removes the scrolling region"
  :explain "Drawing the screen-alignment pattern puts the terminal back into whole-screen addressing: any scrolling region is removed and origin mode is switched off. Test programs use the pattern as a quick way to start from a known screen, so the cursor rules afterwards must be the ordinary ones."
  :you-should-see "The screen is full of E's except a box in the middle holding this explanation. The bottom-left corner shows the letter A instead of an E: before the pattern, rows 5 to 10 were a scrolling region with origin mode on, and A was written after a jump to row 99 once the pattern had been drawn. When the region or origin mode survives, A replaces an E at the start of row 10 instead and the bottom-left corner shows E."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:esc "#8" :name "DECALN") (:csi "Pt;Pb" #\r :name "DECSTBM") (:csi "?6" #\h :name "DECOM"))
  :area :reset :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :dec-std-070 :where "Appendix D, D.8 Screen Alignment (DECALN), State Affected and Algorithm, pp. D-19 to D-20 (origin mode absolute, top margin 1, bottom margin the last line)"))
  :notes "Only DEC STD 070's documented-exceptions appendix states this; the VT100 User Guide describes DECALN as filling the screen only. The VT100 firmware does it (terminal-simulator reference run)."
  :status :verified
  :tests ((test :slug :origin-mode-reset :kind :cursor
            :steps ((:send (:csi "5;10" #\r) (:csi "?6" #\h) (:esc "#8") (:csi "99;1" #\H))
                    (:expect-cursor (:rows) 1)))
          (test :slug :margins-removed :kind :cursor
            :steps ((:send (:csi "5;10" #\r) (:esc "#8") (:csi "7;1" #\H) (:csi "99" #\A))
                    (:expect-cursor 1 1)))
          (test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "5;10" #\r) (:csi "?6" #\h) (:esc "#8") (:csi "99;1" #\H))
                    (:expect-cursor 24 1)
                    (:send (:text "A")
                           (:csi "9;10" #\H) (:text "+") (:repeat 58 (:text "-")) (:text "+")
                           (:csi "10;10" #\H) (:text "| The test pattern also removes the scrolling region         |")
                           (:csi "11;10" #\H) (:text "| Rows 5 to 10 were a scrolling region with origin mode on.  |")
                           (:csi "12;10" #\H) (:text "| After the pattern, A was written after a jump to row 99:   |")
                           (:csi "13;10" #\H) (:text "| it belongs in the bottom-left corner of the screen.        |")
                           (:csi "14;10" #\H) (:text "+") (:repeat 58 (:text "-")) (:text "+"))
                    (:expect-grid (:cell 24 1 "A") (:cell 10 1 "E") (:cell 1 1 "E"))
                    (:send (:csi "16;40" #\H))
                    (:snapshot)))))
