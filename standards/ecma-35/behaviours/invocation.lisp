(behaviour :id ecma-35/invocation/ls2-invokes-g2-until-shift-in :origin :ecma-35
  :title "LS2 invokes G2 into GL until another locking shift"
  :description "A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters."
  :plain-title "Using character slot G2 until switching back"
  :explain "A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters."
  :you-should-see "Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial."
  :exemplar (:system :xterm :stand-in t
             :caveat "Reference gap: the base VT100 firmware route is not established for G2 invocation. This is a diagnostic xterm stand-in, not an originating ECMA implementation or firmware proof. The DEC special graphics set is only the glyph vehicle; the shift semantics are ECMA-35's.")
  :sequences ((:esc "*0" :name "SCS") (:esc "n" :name "LS2"))
  :area :charset :observability (:grid :glyph) :encoding-axis :any :detection :none
  :sources ((:doc :ecma-35-6 :where "9.3.1 SHIFT-IN, SHIFT-OUT, LOCKING-SHIFT TWO, and LOCKING-SHIFT THREE, p. 23")
            (:doc :ecma-35-6 :where "14.3.2 Specifications, p. 35; designation into G2/G3")
            (:doc :ctlseqs :where "Functions using ESC, ESC * C, Designate G2 Character Set; ESC n, LS2"))
  :status :draft
  :notes "Glyph-level assertion only: a cursor advance or character-code checksum cannot establish the selected glyph. The demo deliberately uses ASCII byte q rather than transmitting Unicode line characters. A missing original reference and unavailable glyph observer do not become passing conformance. Restore reselects G0 and ASCII in all four slots. For the scored and demo tests, the glyph route compares the drawn cells, pixel for pixel, with the terminal's own rendering of the expected reading and any declared wrong readings in the same capture; it reads appearance, not stored contents. The demo's picture is the capture the glyph route takes of the authored screen before it adds any comparison rows."
  :tests ((test :slug :scored :kind :screen
            :steps ((:send (:c0 :si) (:esc "(B") (:esc "*0") (:csi "6;1" #\H) (:esc "n" :name "LS2") (:text "q") (:text "q") (:c0 :si) (:text "q") (:c0 :si))
                    (:via (:grid (:expect-grid (:row 6 "──q")))
                          (:glyph (:expect-glyph (:row 6 "──q" :versus ("qqq" "───") :about :visible :written-once t)))))
            :restore ((:send (:c0 :si) (:esc "(B") (:esc ")B") (:esc "*B") (:esc "+B"))))
          (test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "Using character slot G2 until switching back")
                           (:csi "3;1" #\H) (:text "G0 holds ordinary letters; G2 holds line drawing. Three q bytes follow.")
                           (:csi "6;1" #\H) (:c0 :si) (:esc "(B") (:esc "*0") (:esc "n" :name "LS2") (:text "q") (:text "q") (:c0 :si) (:text "q") (:c0 :si)
                           (:csi "8;1" #\H) (:text "EXPECTED: two line segments, then one ordinary q letter")
                           (:csi "10;1" #\H) (:text "The trial is on row 6; this explanation is ordinary ASCII text."))
                    (:via (:grid (:expect-grid (:row 6 "──q")))
                          (:glyph (:expect-glyph (:row 6 "──q" :versus ("qqq" "───") :about :visible :written-once t)))))
            :restore ((:send (:c0 :si) (:esc "(B") (:esc ")B") (:esc "*B") (:esc "+B"))))))

(behaviour :id ecma-35/invocation/ss2-invokes-g2-for-one-character :origin :ecma-35
  :title "SS2 invokes G2 for one graphic character without changing the locking shift"
  :description "A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically."
  :plain-title "Using character slot G2 for just one character"
  :explain "A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically."
  :you-should-see "Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial."
  :exemplar (:system :xterm :stand-in t
             :caveat "Reference gap: the base VT100 firmware route is not established for G2 invocation. This is a diagnostic xterm stand-in, not an originating ECMA implementation or firmware proof. The DEC special graphics set is only the glyph vehicle; the shift semantics are ECMA-35's.")
  :sequences ((:esc "*0" :name "SCS") (:esc "N" :name "SS2"))
  :area :charset :observability (:grid :glyph) :encoding-axis :any :detection :none
  :sources ((:doc :ecma-35-6 :where "9.4 Invocation of single graphic characters by means of shift functions, pp. 23-24; single-shift area is GL in this 7-bit example")
            (:doc :ecma-35-6 :where "14.3.2 Specifications, p. 35; designation into G2/G3")
            (:doc :ctlseqs :where "Functions using ESC, ESC * C, Designate G2 Character Set; ESC N, SS2"))
  :status :draft
  :notes "Glyph-level assertion only: a cursor advance or character-code checksum cannot establish the selected glyph. The demo deliberately uses ASCII byte q rather than transmitting Unicode line characters. A missing original reference and unavailable glyph observer do not become passing conformance. Restore reselects G0 and ASCII in all four slots. For the scored and demo tests, the glyph route compares the drawn cells, pixel for pixel, with the terminal's own rendering of the expected reading and any declared wrong readings in the same capture; it reads appearance, not stored contents. The demo's picture is the capture the glyph route takes of the authored screen before it adds any comparison rows."
  :tests ((test :slug :scored :kind :screen
            :steps ((:send (:c0 :si) (:esc "(B") (:esc "*0") (:csi "6;1" #\H) (:esc "N" :name "SS2") (:text "q") (:text "q") (:text "q") (:c0 :si))
                    (:via (:grid (:expect-grid (:row 6 "─qq")))
                          (:glyph (:expect-glyph (:row 6 "─qq" :versus ("qqq" "───" "──q") :about :visible :written-once t)))))
            :restore ((:send (:c0 :si) (:esc "(B") (:esc ")B") (:esc "*B") (:esc "+B"))))
          (test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "Using character slot G2 for just one character")
                           (:csi "3;1" #\H) (:text "G0 holds ordinary letters; G2 holds line drawing. Three q bytes follow.")
                           (:csi "6;1" #\H) (:c0 :si) (:esc "(B") (:esc "*0") (:esc "N" :name "SS2") (:text "q") (:text "q") (:text "q") (:c0 :si)
                           (:csi "8;1" #\H) (:text "EXPECTED: one line segment, then two ordinary q letters")
                           (:csi "10;1" #\H) (:text "The trial is on row 6; this explanation is ordinary ASCII text."))
                    (:via (:grid (:expect-grid (:row 6 "─qq")))
                          (:glyph (:expect-glyph (:row 6 "─qq" :versus ("qqq" "───" "──q") :about :visible :written-once t)))))
            :restore ((:send (:c0 :si) (:esc "(B") (:esc ")B") (:esc "*B") (:esc "+B"))))))

(behaviour :id ecma-35/invocation/ls3-invokes-g3-until-shift-in :origin :ecma-35
  :title "LS3 invokes G3 into GL until another locking shift"
  :description "A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters."
  :plain-title "Using character slot G3 until switching back"
  :explain "A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters."
  :you-should-see "Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial."
  :exemplar (:system :xterm :stand-in t
             :caveat "Reference gap: the base VT100 firmware route is not established for G3 invocation. This is a diagnostic xterm stand-in, not an originating ECMA implementation or firmware proof. The DEC special graphics set is only the glyph vehicle; the shift semantics are ECMA-35's.")
  :sequences ((:esc "+0" :name "SCS") (:esc "o" :name "LS3"))
  :area :charset :observability (:grid :glyph) :encoding-axis :any :detection :none
  :sources ((:doc :ecma-35-6 :where "9.3.1 SHIFT-IN, SHIFT-OUT, LOCKING-SHIFT TWO, and LOCKING-SHIFT THREE, p. 23")
            (:doc :ecma-35-6 :where "14.3.2 Specifications, p. 35; designation into G2/G3")
            (:doc :ctlseqs :where "Functions using ESC, ESC + C, Designate G3 Character Set; ESC o, LS3"))
  :status :draft
  :notes "Glyph-level assertion only: a cursor advance or character-code checksum cannot establish the selected glyph. The demo deliberately uses ASCII byte q rather than transmitting Unicode line characters. A missing original reference and unavailable glyph observer do not become passing conformance. Restore reselects G0 and ASCII in all four slots. For the scored and demo tests, the glyph route compares the drawn cells, pixel for pixel, with the terminal's own rendering of the expected reading and any declared wrong readings in the same capture; it reads appearance, not stored contents. The demo's picture is the capture the glyph route takes of the authored screen before it adds any comparison rows."
  :tests ((test :slug :scored :kind :screen
            :steps ((:send (:c0 :si) (:esc "(B") (:esc "+0") (:csi "6;1" #\H) (:esc "o" :name "LS3") (:text "q") (:text "q") (:c0 :si) (:text "q") (:c0 :si))
                    (:via (:grid (:expect-grid (:row 6 "──q")))
                          (:glyph (:expect-glyph (:row 6 "──q" :versus ("qqq" "───") :about :visible :written-once t)))))
            :restore ((:send (:c0 :si) (:esc "(B") (:esc ")B") (:esc "*B") (:esc "+B"))))
          (test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "Using character slot G3 until switching back")
                           (:csi "3;1" #\H) (:text "G0 holds ordinary letters; G3 holds line drawing. Three q bytes follow.")
                           (:csi "6;1" #\H) (:c0 :si) (:esc "(B") (:esc "+0") (:esc "o" :name "LS3") (:text "q") (:text "q") (:c0 :si) (:text "q") (:c0 :si)
                           (:csi "8;1" #\H) (:text "EXPECTED: two line segments, then one ordinary q letter")
                           (:csi "10;1" #\H) (:text "The trial is on row 6; this explanation is ordinary ASCII text."))
                    (:via (:grid (:expect-grid (:row 6 "──q")))
                          (:glyph (:expect-glyph (:row 6 "──q" :versus ("qqq" "───") :about :visible :written-once t)))))
            :restore ((:send (:c0 :si) (:esc "(B") (:esc ")B") (:esc "*B") (:esc "+B"))))))

(behaviour :id ecma-35/invocation/ss3-invokes-g3-for-one-character :origin :ecma-35
  :title "SS3 invokes G3 for one graphic character without changing the locking shift"
  :description "A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically."
  :plain-title "Using character slot G3 for just one character"
  :explain "A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically."
  :you-should-see "Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial."
  :exemplar (:system :xterm :stand-in t
             :caveat "Reference gap: the base VT100 firmware route is not established for G3 invocation. This is a diagnostic xterm stand-in, not an originating ECMA implementation or firmware proof. The DEC special graphics set is only the glyph vehicle; the shift semantics are ECMA-35's.")
  :sequences ((:esc "+0" :name "SCS") (:esc "O" :name "SS3"))
  :area :charset :observability (:grid :glyph) :encoding-axis :any :detection :none
  :sources ((:doc :ecma-35-6 :where "9.4 Invocation of single graphic characters by means of shift functions, pp. 23-24; single-shift area is GL in this 7-bit example")
            (:doc :ecma-35-6 :where "14.3.2 Specifications, p. 35; designation into G2/G3")
            (:doc :ctlseqs :where "Functions using ESC, ESC + C, Designate G3 Character Set; ESC O, SS3"))
  :status :draft
  :notes "Glyph-level assertion only: a cursor advance or character-code checksum cannot establish the selected glyph. The demo deliberately uses ASCII byte q rather than transmitting Unicode line characters. A missing original reference and unavailable glyph observer do not become passing conformance. Restore reselects G0 and ASCII in all four slots. For the scored and demo tests, the glyph route compares the drawn cells, pixel for pixel, with the terminal's own rendering of the expected reading and any declared wrong readings in the same capture; it reads appearance, not stored contents. The demo's picture is the capture the glyph route takes of the authored screen before it adds any comparison rows."
  :tests ((test :slug :scored :kind :screen
            :steps ((:send (:c0 :si) (:esc "(B") (:esc "+0") (:csi "6;1" #\H) (:esc "O" :name "SS3") (:text "q") (:text "q") (:text "q") (:c0 :si))
                    (:via (:grid (:expect-grid (:row 6 "─qq")))
                          (:glyph (:expect-glyph (:row 6 "─qq" :versus ("qqq" "───" "──q") :about :visible :written-once t)))))
            :restore ((:send (:c0 :si) (:esc "(B") (:esc ")B") (:esc "*B") (:esc "+B"))))
          (test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "Using character slot G3 for just one character")
                           (:csi "3;1" #\H) (:text "G0 holds ordinary letters; G3 holds line drawing. Three q bytes follow.")
                           (:csi "6;1" #\H) (:c0 :si) (:esc "(B") (:esc "+0") (:esc "O" :name "SS3") (:text "q") (:text "q") (:text "q") (:c0 :si)
                           (:csi "8;1" #\H) (:text "EXPECTED: one line segment, then two ordinary q letters")
                           (:csi "10;1" #\H) (:text "The trial is on row 6; this explanation is ordinary ASCII text."))
                    (:via (:grid (:expect-grid (:row 6 "─qq")))
                          (:glyph (:expect-glyph (:row 6 "─qq" :versus ("qqq" "───" "──q") :about :visible :written-once t)))))
            :restore ((:send (:c0 :si) (:esc "(B") (:esc ")B") (:esc "*B") (:esc "+B"))))))
