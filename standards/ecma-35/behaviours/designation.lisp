(behaviour :id ecma-35/designation/scs-into-g0-takes-effect-at-once :origin :ecma-35
  :title "Designating a set as G0 while G0 is invoked takes effect immediately"
  :description "When G0 has the shift status (it is invoked into GL, as after SI or at start-up), designating a new 94-character set as G0 (ESC ( F) makes the following characters come from the new set at once; designating ASCII again (ESC ( B) brings ASCII back."
  :plain-title "Switching the main character set"
  :explain "A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. A program can put a different set into G0, such as the DEC line-drawing set, and the very next characters it sends are shown from that set; putting ASCII back returns to ordinary letters."
  :you-should-see "Row 6 shows a horizontal line of line-drawing segments followed by the word ascii in ordinary letters: the line was written as the letter q after the line-drawing set was put into G0, and ascii after ASCII was put back. When the switch is ignored, row 6 reads qqqqqqqqqqascii; when it is not undone, the word ascii is garbled into line pieces."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows. The VT100 is an implementer of ECMA-35 designation, not the standard itself, and the DEC special graphics set (a private set, final byte 0) is the test vehicle.")
  :sequences ((:esc "(0" :name "SCS") (:esc "(B" :name "SCS"))
  :area :charset :observability (:grid :glyph) :encoding-axis :any :detection :none
  :sources ((:doc :ecma-35-6 :where "14.3.2 Specifications (a set designated to a code element that has shift status is invoked immediately), p. 35")
            (:doc :ecma-35-6 :where "9.3.1 SHIFT-IN, SHIFT-OUT, LOCKING-SHIFT TWO, and LOCKING-SHIFT THREE (the invoked set is the one last designated), p. 23")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, SCS"))
  :notes "Glyph-level: only the grid route can read it (a checksum reports the character code q, not ─). The VT100 starts with G0 invoked, which the per-test reset leaves in place. For the scored tests, the glyph route compares the drawn cells, pixel for pixel, with the terminal's own rendering of the expected reading and any declared wrong readings in the same capture; it reads appearance, not stored contents."
  :status :verified-provisional
  :tests ((test :slug :designate-special-graphics :kind :screen
            :steps ((:send (:c0 :si) (:csi "3;1" #\H) (:esc "(0") (:text "qx") (:esc "(B"))
                    (:via (:grid (:expect-grid (:row 3 "─│")))
                          (:glyph (:expect-glyph (:row 3 "─│" :versus ("qx") :about :visible :written-once t)))))
            :restore ((:send (:esc "(B") (:esc ")B") (:c0 :si))))
          (test :slug :designate-ascii-again :kind :screen
            :steps ((:send (:c0 :si) (:csi "3;1" #\H) (:esc "(0") (:esc "(B") (:text "qx"))
                    (:via (:grid (:expect-grid (:row 3 "qx")))
                          (:glyph (:expect-glyph (:row 3 "qx" :versus ("─│") :about :visible :written-once t)))))
            :restore ((:send (:esc "(B") (:esc ")B") (:c0 :si))))
          (test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Switching the main character set")
                           (:csi "3;1" #\H) (:text "Row 6 was written as ten q's after the line-drawing set was put into G0,")
                           (:csi "4;1" #\H) (:text "then the word ascii after ASCII was put back into G0.")
                           (:csi "6;1" #\H) (:c0 :si) (:esc "(0") (:text "qqqqqqqqqq") (:esc "(B") (:text "ascii")
                           (:csi "9;1" #\H))
                    (:expect-cursor 9 1)
                    (:expect-grid (:cell 6 1 "─") (:cell 6 10 "─") (:cell 6 11 "a"))
                    (:snapshot))
            :restore ((:send (:esc "(B") (:esc ")B") (:c0 :si))))))

(behaviour :id ecma-35/designation/scs-into-g1-waits-for-shift-out :origin :ecma-35
  :title "Designating a set as G1 while G0 is invoked has no visible effect until SO"
  :description "When G0 has the shift status, designating a set as G1 (ESC ) F) does not change the characters shown; the G1 set is used only after a locking shift SO (LS1) invokes G1."
  :plain-title "Loading the second character set does not switch to it"
  :explain "The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time. Loading it changes nothing on its own; the terminal switches to it only when the program sends the \"shift out\" control. Programs load G1 once at start-up and then flip between the two sets cheaply."
  :you-should-see "Row 6 reads qqqqqqqqqq in ordinary letters: the line-drawing set was loaded into G1 just before, but no shift was sent. Row 8 shows a horizontal line: the same q's written after the shift-out control. When loading G1 switches sets immediately, row 6 is a line too; when shift-out is ignored, row 8 shows q's."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows. The VT100 is an implementer of ECMA-35 designation, not the standard itself, and the DEC special graphics set (a private set, final byte 0) is the test vehicle.")
  :sequences ((:esc ")0" :name "SCS") (:c0 :so) (:c0 :si))
  :area :charset :observability (:grid :glyph) :encoding-axis :any :detection :none
  :sources ((:doc :ecma-35-6 :where "14.3.2 Specifications (a set designated to a code element without shift status is invoked at the next corresponding locking shift), p. 35")
            (:doc :ecma-35-6 :where "9.3.3 Shift status, p. 23")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, SCS (G0 and G1 are invoked by SI and SO)"))
  :notes "SO and SI are LS1 and LS0; (:c0 …) forms cannot carry the registry names yet (M2a fixer deferral b), so the behaviour is admitted to dec-vt100 through SCS. For the scored tests, the glyph route compares the drawn cells, pixel for pixel, with the terminal's own rendering of the expected reading and any declared wrong readings in the same capture; it reads appearance, not stored contents."
  :status :verified-provisional
  :tests ((test :slug :no-effect-before-so :kind :screen
            :steps ((:send (:c0 :si) (:csi "3;1" #\H) (:esc ")0") (:text "qx"))
                    (:via (:grid (:expect-grid (:row 3 "qx")))
                          (:glyph (:expect-glyph (:row 3 "qx" :versus ("─│") :about :visible :written-once t)))))
            :restore ((:send (:esc "(B") (:esc ")B") (:c0 :si))))
          (test :slug :effect-after-so :kind :screen
            :steps ((:send (:c0 :si) (:csi "3;1" #\H) (:esc ")0") (:c0 :so) (:text "qx") (:c0 :si))
                    (:via (:grid (:expect-grid (:row 3 "─│")))
                          (:glyph (:expect-glyph (:row 3 "─│" :versus ("qx") :about :visible :written-once t)))))
            :restore ((:send (:esc "(B") (:esc ")B") (:c0 :si))))
          (test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Loading the second character set does not switch to it")
                           (:csi "3;1" #\H) (:text "The line-drawing set was loaded into G1. Row 6 was then written as q's")
                           (:csi "4;1" #\H) (:text "without a shift; row 8 after the shift-out control.")
                           (:csi "6;1" #\H) (:c0 :si) (:esc ")0") (:text "qqqqqqqqqq")
                           (:csi "6;14" #\H) (:text "<- q's: G1 was loaded but not switched to")
                           (:csi "8;1" #\H) (:c0 :so) (:text "qqqqqqqqqq") (:c0 :si)
                           (:csi "8;14" #\H) (:text "<- a line: after shift-out")
                           (:csi "11;1" #\H))
                    (:expect-cursor 11 1)
                    (:expect-grid (:cell 6 1 "q") (:cell 8 1 "─") (:cell 8 10 "─"))
                    (:snapshot))
            :restore ((:send (:esc "(B") (:esc ")B") (:c0 :si))))))

(behaviour :id ecma-35/designation/locking-shifts-invoke-g0-and-g1 :origin :ecma-35
  :title "SO invokes G1 and SI invokes G0 into GL"
  :description "SO (LS1) makes the following graphic characters come from the set designated as G1, and SI (LS0) makes them come from G0 again; each stays in effect until the other shift."
  :plain-title "Flipping between the two character sets"
  :explain "With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. The switch stays in effect for every following character, so a program can draw a whole frame and then return to text with two single-byte controls."
  :you-should-see "Row 6 alternates: a short line, the word text, another short line, the word text. Each line was written as q's after shift-out and each word after shift-in, with line drawing in G1 and ASCII in G0. When the shifts are ignored, the row reads qqqqtextqqqqtext; when shift-in does not switch back, the words are garbled into line pieces."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows. The VT100 is an implementer of ECMA-35 designation, not the standard itself, and the DEC special graphics set (a private set, final byte 0) is the test vehicle.")
  :sequences ((:esc ")0" :name "SCS") (:esc "(B" :name "SCS") (:c0 :so) (:c0 :si))
  :area :charset :observability (:grid :glyph) :encoding-axis :any :detection :none
  :sources ((:doc :ecma-35-6 :where "9.3.1 SHIFT-IN, SHIFT-OUT, LOCKING-SHIFT TWO, and LOCKING-SHIFT THREE (each locking shift invokes the set last designated as the element into GL), p. 23")
            (:doc :vt100-ug :where "Chapter 3, 3.3.1, Table 3-10 Control Characters, SO and SI"))
  :notes "SO and SI are LS1 and LS0; (:c0 …) forms cannot carry the registry names yet (M2a fixer deferral b). For the scored tests, the glyph route compares the drawn cells, pixel for pixel, with the terminal's own rendering of the expected reading and any declared wrong readings in the same capture; it reads appearance, not stored contents."
  :status :verified-provisional
  :tests ((test :slug :so-then-si :kind :screen
            :steps ((:send (:c0 :si) (:esc "(B") (:esc ")0") (:csi "3;1" #\H) (:c0 :so) (:text "q") (:c0 :si) (:text "q"))
                    (:via (:grid (:expect-grid (:row 3 "─q")))
                          (:glyph (:expect-glyph (:row 3 "─q" :versus ("qq" "──") :about :visible :written-once t)))))
            :restore ((:send (:esc "(B") (:esc ")B") (:c0 :si))))
          (test :slug :shift-lasts :kind :screen
            :steps ((:send (:c0 :si) (:esc "(B") (:esc ")0") (:csi "3;1" #\H) (:c0 :so) (:text "qqq") (:csi "4;1" #\H) (:text "x") (:c0 :si))
                    (:via (:grid (:expect-grid (:row 3 "───") (:row 4 "│")))
                          (:glyph (:expect-glyph (:block ((:row 3 "───") (:row 4 "│")) :versus ((("qqq") ("x"))) :about :visible :written-once t)))))
            :restore ((:send (:esc "(B") (:esc ")B") (:c0 :si))))
          (test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Flipping between the two character sets")
                           (:csi "3;1" #\H) (:text "G0 holds ordinary letters and G1 line drawing. Row 6 was written as q's after")
                           (:csi "4;1" #\H) (:text "each shift-out and as the word text after each shift-in.")
                           (:c0 :si) (:esc "(B") (:esc ")0")
                           (:csi "6;1" #\H) (:c0 :so) (:text "qqqq") (:c0 :si) (:text "text") (:c0 :so) (:text "qqqq") (:c0 :si) (:text "text")
                           (:csi "9;1" #\H))
                    (:expect-cursor 9 1)
                    (:expect-grid (:cell 6 1 "─") (:cell 6 5 "t") (:cell 6 9 "─") (:cell 6 13 "t"))
                    (:snapshot))
            :restore ((:send (:esc "(B") (:esc ")B") (:c0 :si))))))

(behaviour :id ecma-35/designation/designation-survives-locking-shifts :origin :ecma-35
  :title "A designated set stays designated across locking shifts"
  :description "Invoking G0 and G1 alternately with SI and SO does not change what is designated: after any number of shifts, SO again brings back the set last designated as G1, until a different set is designated."
  :plain-title "Switching sets does not forget what was loaded"
  :explain "Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else. Programs load the set once and rely on it staying loaded."
  :you-should-see "Rows 6, 7 and 8 each show a short horizontal line: each was written as q's after a shift-out, with shift-ins and shift-outs in between but the line-drawing set loaded into G1 only once, before row 6. Row 10 reads qqqq in ordinary letters: ASCII was loaded into G1 before it. When a shift forgets the loaded set, rows 7 and 8 show q's."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows. The VT100 is an implementer of ECMA-35 designation, not the standard itself, and the DEC special graphics set (a private set, final byte 0) is the test vehicle.")
  :sequences ((:esc ")0" :name "SCS") (:esc ")B" :name "SCS") (:c0 :so) (:c0 :si))
  :area :charset :observability (:grid :glyph) :encoding-axis :any :detection :none
  :sources ((:doc :ecma-35-6 :where "9.3.4 Interactions of locking-shift functions (a designated set may be invoked repeatedly until a different set is designated), p. 23")
            (:doc :ecma-35-6 :where "14.3.2 Specifications (a designation supersedes the set previously designated as that element), p. 35"))
  :status :verified-provisional
  :notes "For the scored tests, the glyph route compares the drawn cells, pixel for pixel, with the terminal's own rendering of the expected reading and any declared wrong readings in the same capture; it reads appearance, not stored contents."
  :tests ((test :slug :after-several-shifts :kind :screen
            :steps ((:send (:c0 :si) (:esc ")0") (:c0 :so :si :so :si :so :si) (:csi "3;1" #\H) (:c0 :so) (:text "q") (:c0 :si))
                    (:via (:grid (:expect-grid (:row 3 "─")))
                          (:glyph (:expect-glyph (:row 3 "─" :versus ("q") :about :visible :written-once t)))))
            :restore ((:send (:esc "(B") (:esc ")B") (:c0 :si))))
          (test :slug :until-redesignated :kind :screen
            :steps ((:send (:c0 :si) (:esc ")0") (:c0 :so :si) (:esc ")B") (:csi "3;1" #\H) (:c0 :so) (:text "q") (:c0 :si))
                    (:via (:grid (:expect-grid (:row 3 "q")))
                          (:glyph (:expect-glyph (:row 3 "q" :versus ("─") :about :visible :written-once t)))))
            :restore ((:send (:esc "(B") (:esc ")B") (:c0 :si))))
          (test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Switching sets does not forget what was loaded")
                           (:csi "3;1" #\H) (:text "Line drawing was loaded into G1 once. Rows 6 to 8 were written as q's after")
                           (:csi "4;1" #\H) (:text "a shift-out each, with shifts in between. Row 10 came after ASCII was loaded.")
                           (:c0 :si) (:esc ")0")
                           (:csi "6;1" #\H) (:c0 :so) (:text "qqqq") (:c0 :si) (:text "  row 6")
                           (:c0 :so :si :so :si)
                           (:csi "7;1" #\H) (:c0 :so) (:text "qqqq") (:c0 :si) (:text "  row 7")
                           (:csi "8;1" #\H) (:c0 :so) (:text "qqqq") (:c0 :si) (:text "  row 8")
                           (:esc ")B")
                           (:csi "10;1" #\H) (:c0 :so) (:text "qqqq") (:c0 :si) (:text "  row 10: ASCII loaded, so q's")
                           (:csi "12;1" #\H))
                    (:expect-cursor 12 1)
                    (:expect-grid (:cell 6 1 "─") (:cell 7 1 "─") (:cell 8 4 "─") (:cell 10 1 "q"))
                    (:snapshot))
            :restore ((:send (:esc "(B") (:esc ")B") (:c0 :si))))))
