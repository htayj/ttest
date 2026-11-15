(behaviour :id dec-vt52/cursor/cursor-moves-stop-at-edges :origin :dec-vt52
  :title "ESC A, B, C and D move the cursor one position and stop at the screen edge"
  :description "In VT52 mode, ESC A moves the cursor up one line, ESC B down, ESC C right and ESC D left, each by exactly one position; at the edge of the screen the cursor does not move and nothing scrolls."
  :plain-title "VT52 arrow commands move one step and stop at the edge"
  :explain "The VT52 moves the cursor one step at a time with four short commands, one per direction, the same codes its arrow keys send. At the edge of the screen the cursor simply stays put, so a program can push it against an edge without wrapping or scrolling."
  :you-should-see "A plus sign marks the middle of a small cross; the letters U, D, R and L cover the dots directly above, below, right and left of it, each written after one VT52 move from the plus sign. The letter E covers the dot in the top-right corner of the screen: it was moved up and right three times each from row 2, column 78, more than there was room for. When the moves do nothing, the letters pile up on the plus sign; when they do not stop at the edge, E is missing from its corner."
  :exemplar (:system :terminal-simulator-vt100 :stand-in t :caveat "Stand-in: the VT52 mode of genuine DEC VT100 firmware running in an emulator (terminal-simulator), not a VT52; MAME's vt52 driver replaces it when ROMs are available. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:esc "A") (:esc "B") (:esc "C") (:esc "D"))
  :area :cursor :observability (:cursor :grid) :encoding-axis :any :detection :none
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.5 Valid VT52 Mode Control Sequences, Cursor Up, Cursor Down, Cursor Right and Cursor Left")
            (:doc :dec-std-070 :where "Appendix A, VT52 Emulation, A.7 Control Functions, CURSOR UP, CURSOR DOWN, CURSOR RIGHT and CURSOR LEFT (notes: no movement past the edge, no scrolling)")
            (:doc :vt102-ug :where "Chapter 5, 5.5.3.3 Cursor Positioning"))
  :notes "Observed with the mode-switch-survival pattern: the test enters VT52 mode itself (ESC < then CSI ? 2 l, so it works with or without dec-vt100's DECANM context), moves, returns with ESC < and asks for a CPR. The DEC VT52 manual (dec-vt52-doc) was not fetched; the VT100 User Guide and DEC STD 070 Appendix A describe VT52 mode. Leaving VT52 mode with ESC < returns a DEC terminal to Level 1 operation (DEC STD 070, Appendix A, EXIT VT52 EMULATION MODE; xterm does the same), so the tests restore the probed level after their opening ESC <, before screen readback and in :restore. At Level 1 the restore emits no DECSCL: genuine VT100 firmware can otherwise leave a stray p in the picture. The earlier full-run versus standalone checksum difference was stale xterm character metadata, fixed by selecting the byte-checksum recipe before each read; it was not evidence of active charset leakage."
  :status :verified-provisional
  :tests ((test :slug :up :kind :cursor
            :steps ((:send (:esc "<") (:decscl :probed) (:csi "?2" #\l) (:esc "Y))") (:esc "A") (:esc "<"))
                    (:expect-cursor 9 10))
            :restore ((:send (:decscl :probed))))
          (test :slug :down :kind :cursor
            :steps ((:send (:esc "<") (:decscl :probed) (:csi "?2" #\l) (:esc "Y))") (:esc "B") (:esc "<"))
                    (:expect-cursor 11 10))
            :restore ((:send (:decscl :probed))))
          (test :slug :right :kind :cursor
            :steps ((:send (:esc "<") (:decscl :probed) (:csi "?2" #\l) (:esc "Y))") (:esc "C") (:esc "<"))
                    (:expect-cursor 10 11))
            :restore ((:send (:decscl :probed))))
          (test :slug :left :kind :cursor
            :steps ((:send (:esc "<") (:decscl :probed) (:csi "?2" #\l) (:esc "Y))") (:esc "D") (:esc "<"))
                    (:expect-cursor 10 9))
            :restore ((:send (:decscl :probed))))
          (test :slug :top-left-edge :kind :cursor
            :steps ((:send (:esc "<") (:decscl :probed) (:csi "?2" #\l) (:esc "H") (:esc "A") (:esc "A") (:esc "D") (:esc "D") (:esc "<"))
                    (:expect-cursor 1 1))
            :restore ((:send (:decscl :probed))))
          (test :slug :bottom-right-edge :kind :cursor
            :steps ((:send (:esc "<") (:decscl :probed) (:csi "?2" #\l) (:esc "Y7o") (:esc "B") (:esc "B") (:esc "C") (:esc "C") (:esc "<"))
                    (:expect-cursor 24 80)
                    (:send (:decscl :probed))
                    (:expect-grid (:cursor 24 80)))
            :restore ((:send (:decscl :probed))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:esc "<") (:decscl :probed) (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "VT52 arrow commands move one step and stop at the edge")
                           (:csi "1;80" #\H) (:text ".")
                           (:csi "3;1" #\H) (:text "U, D, R and L were each written after one VT52 move up, down, right or")
                           (:csi "4;1" #\H) (:text "left from the + sign. E was moved up 3 and right 3 from row 2, column 78:")
                           (:csi "5;1" #\H) (:text "it belongs on the dot in the top-right corner, where the moves must stop.")
                           (:csi "9;40" #\H) (:text ".") (:csi "11;40" #\H) (:text ".")
                           (:csi "10;39" #\H) (:text ".+.") (:csi "10;45" #\H) (:text "<- the + is the starting point"))
                    (:send (:esc "<") (:csi "?2" #\l)
                           (:esc "Y)G") (:esc "A") (:text "U")
                           (:esc "Y)G") (:esc "B") (:text "D")
                           (:esc "Y)G") (:esc "C") (:text "R")
                           (:esc "Y)G") (:esc "D") (:text "L")
                           (:esc "Y!m") (:esc "A") (:esc "A") (:esc "A") (:esc "C") (:esc "C") (:esc "C") (:esc "<"))
                    (:expect-cursor 1 80)
                    (:send (:text "E") (:csi "14;1" #\H))
                    (:send (:decscl :probed))
                    (:expect-grid (:cell 9 40 "U") (:cell 11 40 "D") (:cell 10 41 "R") (:cell 10 39 "L") (:cell 1 80 "E"))
                    (:snapshot))
            :restore ((:send (:decscl :probed))))))

(behaviour :id dec-vt52/cursor/esc-h-homes-cursor :origin :dec-vt52
  :title "ESC H moves the cursor to the home position"
  :description "In VT52 mode, ESC H moves the cursor to line 1, column 1."
  :plain-title "The VT52 home command"
  :explain "The VT52 has a one-step command that sends the cursor to the top-left corner of the screen. Programs written for it use it before redrawing the screen."
  :you-should-see "The letter H covers the dot in the top-left corner: it was written after the VT52 home command, sent with the cursor near the bottom of the screen. When the command is ignored, H appears near the bottom instead and the dot stays visible."
  :exemplar (:system :terminal-simulator-vt100 :stand-in t :caveat "Stand-in: the VT52 mode of genuine DEC VT100 firmware running in an emulator (terminal-simulator), not a VT52; MAME's vt52 driver replaces it when ROMs are available. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:esc "H"))
  :area :cursor :observability (:cursor :grid) :encoding-axis :any :detection :none
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.5 Valid VT52 Mode Control Sequences, Cursor to Home")
            (:doc :dec-std-070 :where "Appendix A, VT52 Emulation, A.7 Control Functions, CURSOR HOME"))
  :notes "Mode-switch-survival pattern; see dec-vt52/cursor/cursor-moves-stop-at-edges."
  :status :verified-provisional
  :tests ((test :slug :from-middle :kind :cursor
            :steps ((:send (:esc "<") (:decscl :probed) (:csi "12;40" #\H) (:esc "<") (:csi "?2" #\l) (:esc "H") (:esc "<"))
                    (:expect-cursor 1 1))
            :restore ((:send (:decscl :probed))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:esc "<") (:decscl :probed) (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text ".  The VT52 home command")
                           (:csi "2;1" #\H) (:text "^ H belongs on this dot in the top-left corner.")
                           (:csi "4;1" #\H) (:text "The cursor was put on row 20, column 60, the terminal switched to VT52")
                           (:csi "5;1" #\H) (:text "commands, sent the home command, switched back and wrote H.")
                           (:csi "20;60" #\H) (:text "<- start"))
                    (:send (:csi "20;58" #\H) (:esc "<") (:csi "?2" #\l) (:esc "H") (:esc "<"))
                    (:expect-cursor 1 1)
                    (:send (:text "H") (:csi "8;1" #\H))
                    (:send (:decscl :probed))
                    (:expect-grid (:cell 1 1 "H"))
                    (:snapshot))
            :restore ((:send (:decscl :probed))))))

(behaviour :id dec-vt52/cursor/esc-y-addresses-line-and-column :origin :dec-vt52
  :title "ESC Y line column moves the cursor to the addressed position, offset 31"
  :description "In VT52 mode, ESC Y followed by two characters moves the cursor to the line and column whose numbers are the characters' codes minus 31 (octal 37), so a space (code 32) means line or column 1."
  :plain-title "The VT52 jump to a row and column"
  :explain "The VT52 moves the cursor to a given row and column with ESC Y followed by two characters standing for the numbers: the character's code minus 31, so a space means 1, an exclamation mark 2, and so on. Every full-screen VT52 program relies on it."
  :you-should-see "The letters A, B and C cover the dots at row 5, column 20; row 12, column 40; and row 18, column 70. Each was written after a VT52 jump to that position. When the jump is ignored, the letters appear one after another wherever the cursor was, and stray punctuation characters may appear too."
  :exemplar (:system :terminal-simulator-vt100 :stand-in t :caveat "Stand-in: the VT52 mode of genuine DEC VT100 firmware running in an emulator (terminal-simulator), not a VT52; MAME's vt52 driver replaces it when ROMs are available. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:esc "YPlPc"))
  :area :cursor :observability (:cursor :grid) :encoding-axis :any :detection :none
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.5 Valid VT52 Mode Control Sequences, Direct Cursor Address (values are the number plus octal 37)")
            (:doc :dec-std-070 :where "Appendix A, VT52 Emulation, A.7 Control Functions, DIRECT CURSOR ADDRESS"))
  :notes "Mode-switch-survival pattern; see dec-vt52/cursor/cursor-moves-stop-at-edges."
  :status :verified-provisional
  :tests ((test :slug :middle :kind :cursor
            :steps ((:send (:esc "<") (:decscl :probed) (:csi "?2" #\l) (:esc "Y$3") (:esc "<"))
                    (:expect-cursor 5 20))
            :restore ((:send (:decscl :probed))))
          (test :slug :home-with-spaces :kind :cursor
            :steps ((:send (:esc "<") (:decscl :probed) (:csi "9;9" #\H) (:esc "<") (:csi "?2" #\l) (:esc "Y  ") (:esc "<"))
                    (:expect-cursor 1 1))
            :restore ((:send (:decscl :probed))))
          (test :slug :bottom-right :kind :cursor
            :steps ((:send (:esc "<") (:decscl :probed) (:csi "?2" #\l) (:esc "Y7o") (:esc "<"))
                    (:expect-cursor 24 80)
                    (:send (:decscl :probed))
                    (:expect-grid (:cursor 24 80)))
            :restore ((:send (:decscl :probed))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:esc "<") (:decscl :probed) (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "The VT52 jump to a row and column")
                           (:csi "3;1" #\H) (:text "Each letter was written after a VT52 jump straight to its dot.")
                           (:csi "5;20" #\H) (:text ".") (:csi "5;23" #\H) (:text "<- A: row 5, column 20")
                           (:csi "12;40" #\H) (:text ".") (:csi "12;43" #\H) (:text "<- B: row 12, column 40")
                           (:csi "18;70" #\H) (:text ".") (:csi "19;49" #\H) (:text "C: row 18, column 70 ^"))
                    (:send (:esc "<") (:csi "?2" #\l) (:esc "Y$3") (:text "A") (:esc "Y+G") (:text "B") (:esc "Y1e") (:esc "<"))
                    (:expect-cursor 18 70)
                    (:send (:text "C") (:csi "22;1" #\H))
                    (:send (:decscl :probed))
                    (:expect-grid (:cell 5 20 "A") (:cell 12 40 "B") (:cell 18 70 "C"))
                    (:snapshot))
            :restore ((:send (:decscl :probed))))))

(behaviour :id dec-vt52/cursor/esc-y-ignores-out-of-range-values :origin :dec-vt52
  :title "ESC Y ignores a line or column number outside the screen"
  :description "In VT52 mode, an ESC Y whose line value is past the last line leaves the cursor's line unchanged, and one whose column value is past the last column leaves its column unchanged; the other coordinate still takes effect."
  :plain-title "A VT52 jump past the edge keeps that coordinate"
  :explain "If a VT52 program asks for a row or column that does not exist, the terminal ignores just that number: a row past the bottom leaves the cursor on its current row but still changes its column, and the other way round. This differs from the ANSI cursor jump, which stops at the edge."
  :you-should-see "The letter A covers the dot on row 6, column 30: the cursor was on row 6 when a VT52 jump asked for row 25 (one past the bottom) and column 30, so only the column changed. The letter B covers the dot on row 9, column 31: a jump asked for row 9 and column 81 (one past the right edge), so only the row changed. When the terminal stops at the edge instead, A lands on the bottom row and B in the last column."
  :exemplar (:system :terminal-simulator-vt100 :stand-in t :caveat "Stand-in: the VT52 mode of genuine DEC VT100 firmware running in an emulator (terminal-simulator), not a VT52; MAME's vt52 driver replaces it when ROMs are available. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:esc "YPlPc"))
  :area :cursor :observability (:cursor :grid) :encoding-axis :any :detection :none
  :assumes (dec-vt52/cursor/esc-y-addresses-line-and-column)
  :sources ((:doc :dec-std-070 :where "Appendix A, VT52 Emulation, A.7 Control Functions, DIRECT CURSOR ADDRESS (note 1 and Algorithm, p. A-28: each coordinate outside its range is not changed)"))
  :notes "Only DEC STD 070's VT52 emulation appendix states this; the VT100 User Guide gives no out-of-range rule. The tests use values just past the edge (row 25, column 81). The VT100 firmware's VT52 mode follows it (terminal-simulator reference run)."
  :status :verified-provisional
  :tests ((test :slug :line-out-of-range :kind :cursor
            :steps ((:send (:esc "<") (:decscl :probed) (:csi "6;10" #\H) (:esc "<") (:csi "?2" #\l) (:esc "Y8=") (:esc "<"))
                    (:expect-cursor 6 30))
            :restore ((:send (:decscl :probed))))
          (test :slug :column-out-of-range :kind :cursor
            :steps ((:send (:esc "<") (:decscl :probed) (:csi "6;10" #\H) (:esc "<") (:csi "?2" #\l) (:esc "Y(p") (:esc "<"))
                    (:expect-cursor 9 10))
            :restore ((:send (:decscl :probed))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:esc "<") (:decscl :probed) (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "A VT52 jump past the edge keeps that coordinate")
                           (:csi "3;1" #\H) (:text "A: from row 6, a VT52 jump to row 25 (one past the bottom), column 30.")
                           (:csi "4;1" #\H) (:text "B: from A, a VT52 jump to row 9, column 81 (one past the edge).")
                           (:csi "6;30" #\H) (:text ".") (:csi "6;33" #\H) (:text "<- A belongs here: only the column changed")
                           (:csi "9;31" #\H) (:text ".") (:csi "9;34" #\H) (:text "<- B belongs here: only the row changed"))
                    (:send (:csi "6;1" #\H) (:esc "<") (:csi "?2" #\l) (:esc "Y8=") (:esc "<"))
                    (:expect-cursor 6 30)
                    (:send (:text "A") (:esc "<") (:csi "?2" #\l) (:esc "Y(p") (:esc "<"))
                    (:expect-cursor 9 31)
                    (:send (:text "B") (:csi "14;1" #\H))
                    (:send (:decscl :probed))
                    (:expect-grid (:cell 6 30 "A") (:cell 9 31 "B"))
                    (:snapshot))
            :restore ((:send (:decscl :probed))))))

(behaviour :id dec-vt52/cursor/esc-i-moves-cursor-up :origin :dec-vt52
  :title "ESC I below the top line moves the cursor up one line"
  :description "In VT52 mode, the reverse line feed ESC I moves the cursor up one line in the same column when it is not on the top line."
  :plain-title "The VT52 reverse line feed moves up a row"
  :explain "The VT52's reverse line feed moves the cursor up one row, keeping its column; it differs from the plain \"cursor up\" command only at the top of the screen, where it scrolls instead of stopping."
  :you-should-see "The letter A covers the dot on row 9, column 20: it was written after one VT52 reverse line feed from row 10. When the command is ignored, A sits on row 10 under the dot."
  :exemplar (:system :terminal-simulator-vt100 :stand-in t :caveat "Stand-in: the VT52 mode of genuine DEC VT100 firmware running in an emulator (terminal-simulator), not a VT52; MAME's vt52 driver replaces it when ROMs are available. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:esc "I"))
  :area :cursor :observability (:cursor :grid) :encoding-axis :any :detection :none
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.5 Valid VT52 Mode Control Sequences, Reverse Line Feed")
            (:doc :dec-std-070 :where "Appendix A, VT52 Emulation, A.7 Control Functions, REVERSE LINE FEED"))
  :notes "Cursor side (CPR); the scroll at the top line is dec-vt52/scroll/esc-i-at-top-scrolls-down."
  :status :verified-provisional
  :tests ((test :slug :one-line :kind :cursor
            :steps ((:send (:esc "<") (:decscl :probed) (:csi "?2" #\l) (:esc "Y))") (:esc "I") (:esc "<"))
                    (:expect-cursor 9 10))
            :restore ((:send (:decscl :probed))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:esc "<") (:decscl :probed) (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "The VT52 reverse line feed moves up a row")
                           (:csi "3;1" #\H) (:text "A was written after one VT52 reverse line feed from row 10, column 20.")
                           (:csi "9;20" #\H) (:text ".") (:csi "9;23" #\H) (:text "<- A belongs here")
                           (:csi "10;23" #\H) (:text "<- start"))
                    (:send (:esc "<") (:csi "?2" #\l) (:esc "Y)3") (:esc "I") (:esc "<"))
                    (:expect-cursor 9 20)
                    (:send (:text "A") (:csi "14;1" #\H))
                    (:send (:decscl :probed))
                    (:expect-grid (:cell 9 20 "A"))
                    (:snapshot))
            :restore ((:send (:decscl :probed))))))
