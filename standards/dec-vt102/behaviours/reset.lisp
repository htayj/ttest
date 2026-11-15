(behaviour :id dec-vt102/reset/ris-resets-insert-mode :origin :dec-vt102 :level 1
  :title "RIS returns IRM to replace mode"
  :description "After RIS, insertion-replacement mode is reset: graphic characters written over existing text replace it instead of shifting it right."
  :plain-title "A full reset turns insert mode off"
  :explain "A full reset puts the terminal back to how it was when it was switched on. Insert mode cannot be chosen in the VT102's set-up screen, so after a reset it is always off and new characters type over old ones. A program that resets the terminal before it starts relies on this; if insert mode survived, everything it wrote over old text would push that text along instead."
  :you-should-see "Insert mode was switched on, the terminal was fully reset (which also clears the screen), and then this explanation was drawn. Row 8 first read \"XXXXX <- HELLO must replace these five X's\"; then HELLO was written at the start of row 8. Row 8 now reads \"HELLO <- HELLO must replace these five X's\" with no X left. If insert mode survived the reset, the X's are pushed right and row 8 reads \"HELLOXXXXX <- ...\"."
  :exemplar (:system :xterm-102
             :caveat "Stand-in: no VT102 emulator is available, so this is xterm configured to identify as a VT102 (decTerminalID 102), not DEC VT102 firmware."
             :stand-in t)
  :sequences ((:esc "c" :name "RIS") (:csi "4" #\h :name "IRM"))
  :area :reset :observability (:grid :mode) :encoding-axis :any :detection :none
  :assumes (ecma-48/cursor/cup)
  :sources ((:doc :vt102-ug :where "Chapter 5, 5.5.2.27 Reset, Reset to Initial State (RIS)")
            (:doc :vt102-ug :where "Chapter 5, 5.5.2.1 SET-UP Feature and Mode Selection, Table 5-4 SET-UP Features and Modes")
            (:doc :dec-std-070 :where "Appendix D, D.2 Reset to Initial State (RIS), p. D-5 Note 2 and algorithm p. D-8 (INSERT_REPLACEMENT_MODE := REPLACE)"))
  :status :verified-provisional
  :notes "The VT102 User Guide says RIS reinstates the SET-UP selections held in user memory; its Table 5-4 lists insertion-replacement mode as changeable from the computer only, never in SET-UP, so after RIS it is at its power-up value, replace. STD 070's RIS algorithm sets it to REPLACE; its Note 2 lists INSERT_REPLACEMENT_MODE among the state that *some* implementations let the user store, in which case software cannot rely on the value after RIS — the VT102 is not such an implementation, which is why the rule is homed here and not in ecma-48. A VT220 manual citation (4.18.2 Hard Terminal Reset) was dropped by the source audit: that section lists what RIS clears and does not mention insert mode. DECSTR's reset of IRM is dec-vt220's. The DECRQM group only runs where DECRQM exists (Level 3 and up); a Level 1 run observes the grid. There is no checksum group: xterm 412's DECRQCRA reports the characters cells held before an insert-mode shift, so a terminal still in insert mode would read as replaced."
  :tests ((test :slug :replace-after-reset :kind :grid
            :steps ((:send (:csi "4" #\h) (:esc "c")
                           (:csi "3;1" #\H) (:text "ABCDE") (:csi "3;1" #\H) (:text "xy"))
                    (:via (:grid (:expect-grid (:row 3 "xyCDE")))
                          (:decrqm (:expect-mode (:ansi 4) :reset))))
            :restore ((:send (:csi "4" #\l))))
          (test :slug :demo :kind :grid
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:csi "4" #\h) (:esc "c"))
                    (:send (:csi "1;1" #\H) (:text "A full reset turns insert mode off")
                           (:csi "3;1" #\H)
                           (:text "Insert mode was switched on and then the terminal was fully reset, which")
                           (:csi "4;1" #\H)
                           (:text "also cleared the screen. Then HELLO was written over the X's on row 8.")
                           (:csi "6;1" #\H)
                           (:text "Correct: row 8 starts with HELLO and a space, and no X is left on it.")
                           (:csi "8;1" #\H) (:text "XXXXX <- HELLO must replace these five X's"))
                    (:send (:csi "8;1" #\H) (:text "HELLO"))
                    (:expect-cursor 8 6)
                    (:expect-grid (:row 8 "HELLO <- HELLO must replace these five X's"))
                    (:send (:csi "10;1" #\H))
                    (:snapshot))
            :restore ((:send (:csi "4" #\l))))))
