(behaviour :id dec-vt52/scroll/esc-i-at-top-scrolls-down :origin :dec-vt52
  :title "ESC I on the top line scrolls the screen down"
  :description "In VT52 mode, ESC I with the cursor on line 1 moves every line down one, discards the bottom line and blanks line 1; the cursor stays on line 1."
  :plain-title "The VT52 reverse line feed scrolls back at the top"
  :explain "On the top row, the VT52's reverse line feed pushes the whole screen down one row and opens an empty row at the top, keeping the cursor there. Programs use it to scroll back through text."
  :you-should-see "The top row is empty except for an S written there after the scroll, and the line \"was on row 1\" now sits on row 2, \"was on row 2\" on row 3. When the command does not scroll, the title and those lines stay where they were and S overwrites the title's first letter."
  :exemplar (:system :terminal-simulator-vt100 :stand-in t :caveat "Stand-in: the VT52 mode of genuine DEC VT100 firmware running in an emulator (terminal-simulator), not a VT52; MAME's vt52 driver replaces it when ROMs are available. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:esc "I"))
  :area :scroll :observability (:cursor :grid) :encoding-axis :any :detection :none
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.5 Valid VT52 Mode Control Sequences, Reverse Line Feed (at the top margin a scroll down is performed)")
            (:doc :dec-std-070 :where "Appendix A, VT52 Emulation, A.7 Control Functions, REVERSE LINE FEED (Algorithm)"))
  :notes "Content side: needs grid readback or DECRQCRA; the CPR checks only that the cursor stayed on line 1."
  :status :verified-provisional
  :tests ((test :slug :scrolls :kind :screen
            :steps ((:send (:esc "<") (:decscl :probed) (:csi "1;1" #\H) (:text "top") (:csi "2;1" #\H) (:text "next")
                           (:esc "<") (:csi "?2" #\l) (:esc "H") (:esc "I") (:esc "<"))
                    (:expect-cursor 1 1)
                    (:send (:decscl :probed))
                    (:expect-grid (:row 1 "") (:row 2 "top") (:row 3 "next")))
            :restore ((:send (:decscl :probed))))
          (test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:esc "<") (:decscl :probed) (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "was on row 1: The VT52 reverse line feed scrolls back at the top")
                           (:csi "2;1" #\H) (:text "was on row 2: a VT52 reverse line feed was sent on the top row, so")
                           (:csi "3;1" #\H) (:text "was on row 3: every line should now be one row lower, and S was")
                           (:csi "4;1" #\H) (:text "was on row 4: written on the new empty top row."))
                    (:send (:esc "<") (:csi "?2" #\l) (:esc "H") (:esc "I") (:esc "<"))
                    (:expect-cursor 1 1)
                    (:send (:text "S") (:csi "10;1" #\H))
                    (:send (:decscl :probed))
                    (:expect-grid (:row 1 "S") (:cell 2 12 "1") (:cell 3 12 "2"))
                    (:snapshot))
            :restore ((:send (:decscl :probed))))))
