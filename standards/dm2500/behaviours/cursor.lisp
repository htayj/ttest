(behaviour :id dm2500/cursor/address-takes-column-then-row :origin :dm2500
  :status :draft
  :title "^L followed by column and row, each exclusive-ORed with 0140, addresses the cursor"
  :description "Absolute cursor addressing is ^L (octal 014) followed by two bytes: first the zero-based column, then the zero-based row, each exclusive-ORed with octal 0140 (decimal 96). Text written next starts at the addressed cell."
  :plain-title "Jumping to a row and column"
  :explain "A program moves the Datamedia 2500's cursor by sending one control character and then the column and the row, each disguised by flipping two bits so that it never looks like a control character. Getting the order or the disguise wrong puts text in the wrong place."
  :you-should-see "The letter A sits at row 5, column 10. Nothing is at row 10, column 5, where it would land if the row and column were swapped. The explanation is written below it."
  :exemplar (:gap "No Datamedia 2500 or its manual is available. Medley's DMCHAT emulator is the subject under test, never an exemplar.")
  :sequences ((:bytes 12 105 100))
  :area :cursor :observability (:grid) :encoding-axis :dm2500 :detection :none
  :sources ((:doc :ncurses-terminfo :where "dm2500: cup=\\014%p2%'`'%^%c%p1%'`'%^%c (column, then row, each XOR 0140)")
            (:doc :medley-dmchat :where "DMCHAT.HANDLECHARACTER ^L starts an address; DMCHAT.ADDRESS takes the x position, then the y position, each LOGXOR 96"))
  :notes "Draft: no Datamedia manual is available. terminfo and DMCHAT agree on the order and the bias. DMCHAT is the only runnable implementation, so a DMCHAT pass never promotes this behaviour. Row 5, column 10 is sent as 014 0151 0144."
  :tests ((test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:bytes 30) (:bytes 12 105 100) (:text "A")
                           (:bytes 12 96 110) (:text "Jumping to a row and column")
                           (:bytes 12 96 111) (:text "A was sent to row 5, column 10 with ^L, column, row.")
                           (:bytes 12 96 112) (:text "Nothing should be at row 10, column 5 (the swapped place).")
                           (:bytes 12 96 117))
                    (:expect-grid (:cell 5 10 "A") (:cell 10 5 " "))
                    (:snapshot)))))

(behaviour :id dm2500/cursor/home-moves-to-top-left :origin :dm2500
  :status :draft
  :title "^B moves the cursor to the top-left corner"
  :description "^B (octal 002) puts the cursor in the first column of the first row without erasing anything."
  :plain-title "Going home"
  :explain "One control character sends the cursor back to the top-left corner of the screen. Programs use it as a cheap way to start drawing from the top again."
  :you-should-see "The letter H sits in the top-left corner, written right after the jump home. The letters xy written earlier further down the screen are still there."
  :exemplar (:gap "No Datamedia 2500 or its manual is available. Medley's DMCHAT emulator is the subject under test, never an exemplar.")
  :sequences ((:bytes 2))
  :area :cursor :observability (:grid) :encoding-axis :dm2500 :detection :none
  :sources ((:doc :ncurses-terminfo :where "dm2500: home=^B")
            (:doc :medley-dmchat :where "DMCHAT.HANDLECHARACTER ^B: TERM.HOME and DMCHAT.CLEARMODES"))
  :notes "Draft: no Datamedia manual is available. DMCHAT also cancels its highlight and insert/delete modes on ^B; that part is not tested here."
  :tests ((test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:bytes 30) (:bytes 12 115 103) (:text "xy") (:bytes 2) (:text "H")
                           (:bytes 12 96 110) (:text "Going home")
                           (:bytes 12 96 111) (:text "xy was written at row 8, then ^B, then H.")
                           (:bytes 12 96 112) (:text "H belongs in the top-left corner; xy stays where it was.")
                           (:bytes 12 96 117))
                    (:expect-grid (:cell 1 1 "H") (:cell 8 20 "x") (:cell 8 21 "y"))
                    (:snapshot)))))

(behaviour :id dm2500/cursor/up-moves-one-row :origin :dm2500
  :status :draft
  :title "^Z moves the cursor up one row in the same column"
  :description "Outside insert/delete mode, ^Z (octal 032) moves the cursor up one row and keeps its column."
  :plain-title "One line up"
  :explain "A program moves the cursor up a line with a single control character. The column does not change, so the next character lands directly above where it would otherwise have gone."
  :you-should-see "The letter U sits at row 9, column 10, directly above row 10, column 10 where the cursor was before the move. Row 10 is empty."
  :exemplar (:gap "No Datamedia 2500 or its manual is available. Medley's DMCHAT emulator is the subject under test, never an exemplar.")
  :sequences ((:bytes 26))
  :area :cursor :observability (:grid) :encoding-axis :dm2500 :detection :none
  :sources ((:doc :ncurses-terminfo :where "dm2500: cuu1=^Z")
            (:doc :medley-dmchat :where "DMCHAT.HANDLECHARACTER ^Z: TERM.UP outside insert/delete mode"))
  :notes "Draft: no Datamedia manual is available. In DMCHAT's insert/delete mode the same character deletes a line instead."
  :tests ((test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:bytes 30) (:bytes 12 105 105) (:bytes 26) (:text "U")
                           (:bytes 12 96 110) (:text "One line up")
                           (:bytes 12 96 111) (:text "The cursor was at row 10, column 10, then ^Z, then U.")
                           (:bytes 12 96 112) (:text "U belongs at row 9, column 10.")
                           (:bytes 12 96 117))
                    (:expect-grid (:cell 9 10 "U") (:cell 10 10 " "))
                    (:snapshot)))))

(behaviour :id dm2500/cursor/forward-space-keeps-text :origin :dm2500
  :status :draft
  :title "^\\ moves the cursor right one column without erasing"
  :description "Outside insert/delete mode, ^\\ (octal 034) moves the cursor one column to the right; the character it passes over is left on the screen."
  :plain-title "Stepping right over a character"
  :explain "A program can step the cursor one place to the right without writing a space, so whatever is already there survives."
  :you-should-see "Row 4 reads aZ starting at column 4: the a written first is still there, and Z replaced the b because the cursor stepped over the a."
  :exemplar (:gap "No Datamedia 2500 or its manual is available. Medley's DMCHAT emulator is the subject under test, never an exemplar.")
  :sequences ((:bytes 28))
  :area :cursor :observability (:grid) :encoding-axis :dm2500 :detection :none
  :sources ((:doc :ncurses-terminfo :where "dm2500: cuf1=^\\")
            (:doc :medley-dmchat :where "DMCHAT.HANDLECHARACTER ^\\: DMCHAT.RIGHT outside insert/delete mode"))
  :notes "Draft: no Datamedia manual is available. At the last column DMCHAT starts a new line instead; that is not tested here."
  :tests ((test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:bytes 30) (:bytes 12 99 99) (:text "ab") (:bytes 12 99 99) (:bytes 28) (:text "Z")
                           (:bytes 12 96 110) (:text "Stepping right over a character")
                           (:bytes 12 96 111) (:text "ab was written at row 4, column 4; then back to column 4, ^\\, Z.")
                           (:bytes 12 96 112) (:text "Row 4 should read aZ.")
                           (:bytes 12 96 117))
                    (:expect-grid (:cell 4 4 "a") (:cell 4 5 "Z"))
                    (:snapshot)))))
