(behaviour :id dec-vt100/cursor/glyph-diagnostics :origin :dec-vt100
  :title "Compare visible character-set selections"
  :description "Positive and negative controls for the glyph observer."
  :plain-title "Lines or letters after saving and restoring the cursor"
  :explain "Saving the cursor also saves the active character set."
  :you-should-see "A short horizontal line when line drawing was saved, and the letter q when ordinary letters were saved."
  :sequences ((:esc "7" :name "DECSC") (:esc "8" :name "DECRC") (:esc "(F" :name "SCS"))
  :area :cursor :observability (:grid :glyph) :encoding-axis :any :detection :none :level 1
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, DECSC and DECRC"))
  :exemplar (:system :xterm-102 :caveat "Diagnostic fixture, not catalogue evidence.")
  :status :draft
  :tests ((test :slug :authored-line :kind :screen
            :steps ((:send (:csi "3;1" #\H) (:esc "(0") (:esc "7") (:esc "(B") (:csi "10;10" #\H) (:esc "8") (:csi "3;1" #\H) (:text "q") (:esc "(B"))
                    (:via (:grid (:expect-grid (:cell 3 1 "─")))
                          (:glyph (:expect-glyph (:cell 3 1 "─" :versus ("q") :about :visible :written-once t))))))
          (test :slug :no-restore-line :kind :screen
            :steps ((:send (:csi "3;1" #\H) (:esc "(0") (:esc "7") (:esc "(B") (:csi "10;10" #\H) (:csi "3;1" #\H) (:text "q") (:esc "(B"))
                    (:via (:grid (:expect-grid (:cell 3 1 "─")))
                          (:glyph (:expect-glyph (:cell 3 1 "─" :versus ("q") :about :visible :written-once t))))))
          (test :slug :swapped-line :kind :screen
            :steps ((:send (:csi "3;1" #\H) (:esc "(B") (:esc "7") (:esc "(0") (:csi "10;10" #\H) (:esc "8") (:csi "3;1" #\H) (:text "q") (:esc "(B"))
                    (:via (:grid (:expect-grid (:cell 3 1 "─")))
                          (:glyph (:expect-glyph (:cell 3 1 "─" :versus ("q") :about :visible :written-once t))))))
          (test :slug :third-line :kind :screen
            :steps ((:send (:csi "3;1" #\H) (:esc "(0") (:esc "7") (:esc "(B") (:csi "10;10" #\H) (:esc "8") (:csi "3;1" #\H) (:text "━") (:esc "(B"))
                    (:via (:grid (:expect-grid (:cell 3 1 "─")))
                          (:glyph (:expect-glyph (:cell 3 1 "─" :versus ("q") :about :visible :written-once t))))))
          (test :slug :off-column-line :kind :screen
            :steps ((:send (:csi "3;1" #\H) (:esc "(0") (:esc "7") (:esc "(B") (:csi "10;10" #\H) (:esc "8") (:csi "3;2" #\H) (:text "q") (:esc "(B"))
                    (:via (:grid (:expect-grid (:cell 3 1 "─")))
                          (:glyph (:expect-glyph (:cell 3 1 "─" :versus ("q") :about :visible :written-once t))))))
          (test :slug :context-line :kind :screen
            :steps ((:send (:csi "3;1" #\H) (:esc "(0") (:esc "7") (:esc "(B") (:csi "10;10" #\H) (:esc "8") (:csi "3;1" #\H) (:text "q") (:esc "(B") (:text "X"))
                    (:via (:grid (:expect-grid (:cell 3 1 "─")))
                          (:glyph (:expect-glyph (:cell 3 1 "─" :versus ("q") :about :visible :written-once t))))))
          (test :slug :authored-ascii :kind :screen
            :steps ((:send (:csi "3;1" #\H) (:esc "(B") (:esc "7") (:esc "(0") (:csi "10;10" #\H) (:esc "8") (:csi "3;1" #\H) (:text "q") (:esc "(B"))
                    (:via (:grid (:expect-grid (:cell 3 1 "q")))
                          (:glyph (:expect-glyph (:cell 3 1 "q" :versus ("─") :about :visible :written-once t))))))
          (test :slug :no-restore-ascii :kind :screen
            :steps ((:send (:csi "3;1" #\H) (:esc "(B") (:esc "7") (:esc "(0") (:csi "10;10" #\H) (:csi "3;1" #\H) (:text "q") (:esc "(B"))
                    (:via (:grid (:expect-grid (:cell 3 1 "q")))
                          (:glyph (:expect-glyph (:cell 3 1 "q" :versus ("─") :about :visible :written-once t))))))
          (test :slug :swapped-ascii :kind :screen
            :steps ((:send (:csi "3;1" #\H) (:esc "(0") (:esc "7") (:esc "(B") (:csi "10;10" #\H) (:esc "8") (:csi "3;1" #\H) (:text "q") (:esc "(B"))
                    (:via (:grid (:expect-grid (:cell 3 1 "q")))
                          (:glyph (:expect-glyph (:cell 3 1 "q" :versus ("─") :about :visible :written-once t))))))
          (test :slug :third-ascii :kind :screen
            :steps ((:send (:csi "3;1" #\H) (:esc "(B") (:esc "7") (:esc "(0") (:csi "10;10" #\H) (:esc "8") (:csi "3;1" #\H) (:text "━") (:esc "(B"))
                    (:via (:grid (:expect-grid (:cell 3 1 "q")))
                          (:glyph (:expect-glyph (:cell 3 1 "q" :versus ("─") :about :visible :written-once t))))))
          (test :slug :off-column-ascii :kind :screen
            :steps ((:send (:csi "3;1" #\H) (:esc "(B") (:esc "7") (:esc "(0") (:csi "10;10" #\H) (:esc "8") (:csi "3;2" #\H) (:text "q") (:esc "(B"))
                    (:via (:grid (:expect-grid (:cell 3 1 "q")))
                          (:glyph (:expect-glyph (:cell 3 1 "q" :versus ("─") :about :visible :written-once t))))))
          (test :slug :context-ascii :kind :screen
            :steps ((:send (:csi "3;1" #\H) (:esc "(B") (:esc "7") (:esc "(0") (:csi "10;10" #\H) (:esc "8") (:csi "3;1" #\H) (:text "q") (:esc "(B") (:text "X"))
                    (:via (:grid (:expect-grid (:cell 3 1 "q")))
                          (:glyph (:expect-glyph (:cell 3 1 "q" :versus ("─") :about :visible :written-once t))))))
          (test :slug :row-clean :kind :screen
            :steps ((:send (:csi "6;1" #\H) (:esc "(0") (:text "jklmnqtuvwx") (:esc "(B"))
                    (:via (:grid (:expect-grid (:row 6 "┘┐┌└┼─├┤┴┬│")))
                          (:glyph (:expect-glyph (:row 6 "┘┐┌└┼─├┤┴┬│" :versus ("jklmnqtuvwx") :about :visible :written-once t))))))
          (test :slug :row-poison :kind :screen
            :steps ((:send (:csi "6;1" #\H) (:esc "(0") (:text "jklmnqtuvwx") (:esc "(B") (:csi "6;40" #\H) (:text "X"))
                    (:via (:grid (:expect-grid (:row 6 "┘┐┌└┼─├┤┴┬│")))
                          (:glyph (:expect-glyph (:row 6 "┘┐┌└┼─├┤┴┬│" :versus ("jklmnqtuvwx") :about :visible :written-once t))))))
          (test :slug :block-clean :kind :screen
            :steps ((:send (:c0 :si) (:esc "(B") (:esc ")0") (:csi "3;1" #\H) (:c0 :so) (:text "qqq") (:csi "4;1" #\H) (:text "x") (:c0 :si))
                    (:via (:grid (:expect-grid (:row 3 "───") (:row 4 "│")))
                          (:glyph (:expect-glyph (:block ((:row 3 "───") (:row 4 "│")) :versus ((("qqq") ("x"))) :about :visible :written-once t))))))
          (test :slug :block-mixed :kind :screen
            :steps ((:send (:c0 :si) (:esc "(B") (:esc ")0") (:csi "3;1" #\H) (:c0 :so) (:text "qqq") (:c0 :si) (:csi "4;1" #\H) (:text "x") (:c0 :si))
                    (:via (:grid (:expect-grid (:row 3 "───") (:row 4 "│")))
                          (:glyph (:expect-glyph (:block ((:row 3 "───") (:row 4 "│")) :versus ((("qqq") ("x"))) :about :visible :written-once t))))))
          (test :slug :block-poison :kind :screen
            :steps ((:send (:c0 :si) (:esc "(B") (:esc ")0") (:csi "3;1" #\H) (:c0 :so) (:text "qqq") (:csi "4;1" #\H) (:text "x") (:c0 :si) (:csi "4;40" #\H) (:text "X"))
                    (:via (:grid (:expect-grid (:row 3 "───") (:row 4 "│")))
                          (:glyph (:expect-glyph (:block ((:row 3 "───") (:row 4 "│")) :versus ((("qqq") ("x"))) :about :visible :written-once t))))))
          (test :slug :demo :kind :screen
            :steps ((:send (:text "─ q")) (:expect-cursor 1 4) (:snapshot :name "diagnostic")))))
