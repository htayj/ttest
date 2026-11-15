(behaviour :id dec-vt520/modes/decncsm-keeps-screen-on-column-change :origin :dec-vt510
  :title "With DECNCSM set, DECCOLM changes the page width without erasing the screen"
  :description "While DECNCSM (CSI ? 95 h) is set, switching between 80 and 132 columns with DECCOLM keeps the text already on the screen instead of erasing page memory."
  :plain-title "Keeping the screen when switching between 80 and 132 columns"
  :explain "DEC terminals can switch between 80 and 132 characters per line, and normally wipe the screen when they do. A program can ask the terminal to keep what is on the screen during the switch, so that widening or narrowing the display does not lose the text the user was looking at."
  :you-should-see "The whole top part of the screen, from the title down to the row of digit groups, was drawn before the terminal was switched to 132 columns and back to 80, and is still there. While the terminal was 132 columns wide the cursor was sent to the far right of row 1; the line \"Terminal answered:\" shows where it went and must match the \"Correct answer: row 1, column 132\" line above it, which proves the switch really happened. A terminal that wipes the screen on the switch shows only the answer line and the last sentence, drawn afterwards, on an otherwise empty screen."
  :exemplar (:system :xterm-520 :stand-in t
             :caveat "Stand-in: no VT520 emulator is available, so this is xterm 412 configured to identify as a VT520 (decTerminalID 520), not DEC VT520 firmware. xterm changes its window size to switch to 132 columns.")
  :sequences ((:csi "?95" #\h :name "DECNCSM")
              (:csi "?3" #\h :name "DECCOLM"))
  :area :modes :observability (:cursor :grid :checksum) :encoding-axis :any :detection (:decrqm 95)
  :level 4
  :assumes (ecma-48/reports/cpr-reply dec-vt100/cursor/cup-clamps-to-screen)
  :sources ((:doc :dec-vt510-doc :where "DECNCSM—Set/Reset No Clearing Screen On Column Change")
            (:doc :dec-vt520-doc :where "Chapter 5, DECNCSM—No Clearing Screen On Column Change Mode, p. 5-74")
            (:doc :dec-vt520-doc :where "Chapter 5, DECCOLM—Selecting 80 or 132 Columns per Page, Notes on DECCOLM, p. 5-34")
            (:doc :ctlseqs :where "CSI ? Pm h, Ps = 9 5, Do not clear screen when DECCOLM is set/reset (DECNCSM), VT510 and up"))
  :status :verified-provisional
  :notes "The content rule needs grid readback (ghostty-vt) or DECRQCRA (xterm at Level 4 and up); CPR only proves that the width changed (usable-width pattern: CUP 1;999 reports column 132, then 80). DECCOLM also homes the cursor and resets the margins, which is dec-vt100's rule and is not checked here. The tests also send CSI ? 40 h, xterm's private \"allow 80/132 column switching\" mode: xterm ignores DECCOLM without it (c132 resource false), while DEC terminals ignore an unrecognised private mode. The restore resets DECCOLM, DECNCSM and ?40 in that order. The content checks sit in :via groups for the grid and checksum routes only, so a terminal whose screen cannot be read is unobservable rather than passed on the width check alone; the DECRQM detection (?95 not recognised → unsupported) is the only use of DECRQM. esctest2 (decset.py test_DECSET_DECNCSM, decscl.py test_DECSCL_Level5_SupportsDECNCSM) and vttest (vt520.c tst_DECNCSM) expect the same: text survives the switch in both directions with DECNCSM set and is erased with it reset. ghostty-vt does not recognise ?95 (DECRQM answers 0), so it is unsupported there."
  :tests ((test :slug :keeps-text :kind :grid
            :steps ((:send (:csi "3;1" #\H) (:text "KEEP THIS LINE")
                           (:csi "?95" #\h) (:csi "?40" #\h) (:csi "?3" #\h) (:csi "1;999" #\H))
                    (:expect-cursor 1 132)
                    (:via (:grid (:expect-grid (:row 3 "KEEP THIS LINE")))
                          (:checksum (:expect-grid (:row 3 "KEEP THIS LINE"))))
                    (:send (:csi "?3" #\l) (:csi "1;999" #\H))
                    (:expect-cursor 1 80)
                    (:via (:grid (:expect-grid (:row 3 "KEEP THIS LINE")))
                          (:checksum (:expect-grid (:row 3 "KEEP THIS LINE")))))
            :restore ((:send (:csi "?3" #\l) (:csi "?95" #\l) (:csi "?40" #\l))))
          (test :slug :demo :kind :grid :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Keeping the screen when switching between 80 and 132 columns")
                           (:csi "3;1" #\H)
                           (:text "This screen was drawn first. Then the terminal was told not to clear the screen")
                           (:csi "4;1" #\H)
                           (:text "when its width changes, switched to 132 columns, and switched back to 80.")
                           (:csi "6;1" #\H)
                           (:text "Everything from the title down to the digits below must still be here.")
                           (:csi "8;1" #\H)
                           (:text "0123456789 0123456789 0123456789 0123456789 0123456789 0123456789 012345678")
                           (:csi "10;1" #\H)
                           (:text "While 132 columns wide, the cursor was sent to the far right of row 1.")
                           (:csi "11;1" #\H) (:text "Correct answer:      row 1, column 132"))
                    (:send (:csi "?95" #\h) (:csi "?40" #\h) (:csi "?3" #\h) (:csi "1;999" #\H))
                    (:expect-cursor 1 132)
                    (:send (:csi "?3" #\l))
                    (:show-observation :at (12 1) :label "Terminal answered:   ")
                    (:send (:csi "14;1" #\H)
                           (:text "If the lines above the answer are gone, the width change cleared the screen."))
                    (:via (:grid (:expect-grid
                                  (:row 1 "Keeping the screen when switching between 80 and 132 columns")
                                  (:row 8 "0123456789 0123456789 0123456789 0123456789 0123456789 0123456789 012345678")))
                          (:checksum (:expect-grid
                                      (:row 1 "Keeping the screen when switching between 80 and 132 columns")
                                      (:row 8 "0123456789 0123456789 0123456789 0123456789 0123456789 0123456789 012345678"))))
                    (:send (:csi "16;1" #\H))
                    (:snapshot))
            :restore ((:send (:csi "?3" #\l) (:csi "?95" #\l) (:csi "?40" #\l))))))
