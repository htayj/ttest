(behaviour :id dec-vt52/modes/esc-less-than-returns-to-ansi-mode :origin :dec-vt100
  :title "ESC < leaves VT52 mode"
  :description "In VT52 mode, ESC < (enter ANSI mode) makes the terminal interpret ANSI control sequences again, so a following CUF moves the cursor and DSR 6 is answered."
  :plain-title "Leaving VT52 mode"
  :explain "A terminal in VT52 mode returns to its normal command set when it receives a short \"enter ANSI mode\" command. Without it, a program that switched to VT52 commands could never get the normal commands back."
  :you-should-see "The letter A covers the dot on row 6, column 11. The terminal was switched to VT52 commands, the cursor placed on row 6, column 10 with a VT52 jump, the terminal switched back with the VT52 \"enter ANSI mode\" command, and the cursor moved right one column with the normal command before A was written. When the switch back fails, the normal command shows up as stray characters and A is elsewhere."
  :exemplar (:system :terminal-simulator-vt100 :stand-in t :caveat "Stand-in: the VT52 mode of genuine DEC VT100 firmware running in an emulator (terminal-simulator), not a VT52; MAME's vt52 driver replaces it when ROMs are available. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:esc "<"))
  :area :modes :observability (:cursor :grid) :encoding-axis :any :detection :none
  :assumes (dec-vt52/cursor/esc-y-addresses-line-and-column)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.5 Valid VT52 Mode Control Sequences, Enter ANSI Mode")
            (:doc :dec-std-070 :where "Appendix A, VT52 Emulation, A.7 Control Functions, EXIT VT52 EMULATION MODE"))
  :notes "A terminal that stays in VT52 mode answers no CPR, so a failure here shows as unobservable on CPR-only backends; the grid route sees it."
  :status :verified-provisional
  :tests ((test :slug :ansi-cuf-works :kind :cursor
            :steps ((:send (:esc "<") (:decscl :probed) (:csi "?2" #\l) (:esc "Y%)") (:esc "<") (:csi "" #\C))
                    (:expect-cursor 6 11)
                    (:send (:decscl :probed))
                    (:expect-grid (:cursor 6 11)))
            :restore ((:send (:decscl :probed))))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:esc "<") (:decscl :probed) (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Leaving VT52 mode")
                           (:csi "3;1" #\H) (:text "In VT52 mode the cursor was put on row 6, column 10; the terminal was then")
                           (:csi "4;1" #\H) (:text "switched back to normal commands and moved right one column before A.")
                           (:csi "6;11" #\H) (:text ".") (:csi "6;14" #\H) (:text "<- A belongs here"))
                    (:send (:esc "<") (:csi "?2" #\l) (:esc "Y%)") (:esc "<") (:csi "" #\C))
                    (:expect-cursor 6 11)
                    (:send (:text "A") (:csi "10;1" #\H))
                    (:send (:decscl :probed))
                    (:expect-grid (:cell 6 11 "A"))
                    (:snapshot))
            :restore ((:send (:decscl :probed))))))
