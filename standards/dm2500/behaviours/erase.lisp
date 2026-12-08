(behaviour :id dm2500/erase/master-reset-clears-and-homes :origin :dm2500
  :status :draft
  :title "^^ (master reset) clears the screen and homes the cursor"
  :description "^^ (octal 036) erases the whole screen and puts the cursor in the top-left corner. terminfo's clear string begins with it."
  :plain-title "Clearing the screen"
  :explain "A program wipes the Datamedia 2500's screen with one control character, and the cursor goes back to the top-left corner ready for new text."
  :you-should-see "Only the letter N in the top-left corner and the explanation below remain. The word OLD written before the reset is gone."
  :exemplar (:gap "No Datamedia 2500 or its manual is available. Medley's DMCHAT emulator is the subject under test, never an exemplar.")
  :sequences ((:bytes 30))
  :area :erase :observability (:grid) :encoding-axis :dm2500 :detection :none
  :sources ((:doc :ncurses-terminfo :where "dm2500: clear=^^^^^? (two ^^ and a DEL)")
            (:doc :medley-dmchat :where "DMCHAT.HANDLECHARACTER ^^ and ^_: master reset, DMCHAT.CLEAR (clear window, clear modes, home)"))
  :notes "Draft: no Datamedia manual is available. terminfo sends ^^ twice followed by DEL; DMCHAT clears on each ^^ and ignores the DEL, and treats ^_ the same way. Only a single ^^ is tested."
  :tests ((test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:bytes 30) (:bytes 12 101 101) (:text "OLD") (:bytes 30) (:text "N")
                           (:bytes 12 96 110) (:text "Clearing the screen")
                           (:bytes 12 96 111) (:text "OLD was written at row 6, then ^^, then N.")
                           (:bytes 12 96 112) (:text "Only N should be left, in the top-left corner.")
                           (:bytes 12 96 117))
                    (:expect-grid (:cell 1 1 "N") (:cell 6 6 " ") (:cell 6 7 " "))
                    (:snapshot)))))

(behaviour :id dm2500/erase/erase-to-end-of-line :origin :dm2500
  :status :draft
  :title "^W erases from the cursor to the end of its row"
  :description "^W (octal 027) erases the character under the cursor and everything to its right on the same row. The cursor does not move and other rows are untouched."
  :plain-title "Erasing the rest of a line"
  :explain "A program clears the tail of one line with a single control character, keeping what comes before the cursor and every other line."
  :you-should-see "Row 7 shows only KEEP; the x's that followed it are gone. Row 8 still shows BELOW."
  :exemplar (:gap "No Datamedia 2500 or its manual is available. Medley's DMCHAT emulator is the subject under test, never an exemplar.")
  :sequences ((:bytes 23))
  :area :erase :observability (:grid) :encoding-axis :dm2500 :detection :none
  :sources ((:doc :ncurses-terminfo :where "dm2500: el=^W")
            (:doc :medley-dmchat :where "DMCHAT.HANDLECHARACTER ^W: TERM.ERASE.TO.EOL"))
  :notes "Draft: no Datamedia manual is available."
  :tests ((test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:bytes 30) (:bytes 12 96 102) (:text "KEEPxxxxxx") (:bytes 12 100 103) (:text "BELOW")
                           (:bytes 12 100 102) (:bytes 23)
                           (:bytes 12 96 110) (:text "Erasing the rest of a line")
                           (:bytes 12 96 111) (:text "KEEPxxxxxx was written on row 7; ^W was sent at column 5.")
                           (:bytes 12 96 112) (:text "Row 7 should read KEEP only; row 8 keeps BELOW.")
                           (:bytes 12 96 117))
                    (:expect-grid (:cell 7 4 "P") (:cell 7 5 " ") (:cell 7 10 " ") (:cell 8 5 "B"))
                    (:snapshot)))))
