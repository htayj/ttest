(behaviour :id dm2500/edit/delete-character :origin :dm2500
  :status :draft
  :title "In insert/delete mode, BS deletes the character under the cursor"
  :description "^P (octal 020) enters insert/delete mode. In that mode BS deletes the character under the cursor and the rest of the row moves one column left. ^X ^] leaves the mode. terminfo's dch1 is this four-character string."
  :plain-title "Deleting one character"
  :explain "To delete a character a program switches the terminal into its editing mode, sends Backspace, and switches back. The characters to the right close up the gap."
  :you-should-see "Row 6 reads ACDE: the B that was under the cursor is gone and the rest of the word moved left by one."
  :exemplar (:gap "No Datamedia 2500 or its manual is available. Medley's DMCHAT emulator is the subject under test, never an exemplar.")
  :sequences ((:bytes 16 8 24 29))
  :area :edit :observability (:grid) :encoding-axis :dm2500 :detection :none
  :sources ((:doc :ncurses-terminfo :where "dm2500: dch1=\\020\\010\\030\\035$<10*>, smdc=^P, rmdc=^X^]")
            (:doc :medley-dmchat :where "DMCHAT.HANDLECHARACTER ^P sets insert/delete mode; BS in that mode calls TERM.DELCHAR; ^X clears the modes"))
  :notes "Draft: no Datamedia manual is available. terminfo asks for 10 ms padding per affected line; the padding is not sent here."
  :tests ((test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:bytes 30) (:bytes 12 96 101) (:text "ABCDE") (:bytes 12 97 101) (:bytes 16 8 24 29)
                           (:bytes 12 96 110) (:text "Deleting one character")
                           (:bytes 12 96 111) (:text "ABCDE was written on row 6; the character at column 2 was deleted.")
                           (:bytes 12 96 112) (:text "Row 6 should read ACDE.")
                           (:bytes 12 96 117))
                    (:expect-grid (:cell 6 1 "A") (:cell 6 2 "C") (:cell 6 4 "E") (:cell 6 5 " "))
                    (:snapshot)))))

(behaviour :id dm2500/edit/insert-line :origin :dm2500
  :status :draft
  :title "In insert/delete mode, LF inserts a blank row at the cursor"
  :description "In insert/delete mode a line feed inserts a blank row at the cursor's row and moves that row and the rows below it down by one. terminfo's il1 enters the mode with ^P, sends LF and leaves with ^X ^]."
  :plain-title "Inserting a blank line"
  :explain "To open a gap for a new line a program switches the terminal into its editing mode, sends a line feed, and switches back. Lines from the cursor down slide one row lower."
  :you-should-see "Row 5 still shows first. Row 6 is now empty and second has moved down to row 7."
  :exemplar (:gap "No Datamedia 2500 or its manual is available. Medley's DMCHAT emulator is the subject under test, never an exemplar.")
  :sequences ((:bytes 16 10 24 29 24 29))
  :area :edit :observability (:grid) :encoding-axis :dm2500 :detection :none
  :sources ((:doc :ncurses-terminfo :where "dm2500: il1=\\020\\n\\030\\035\\030\\035$<15>")
            (:doc :medley-dmchat :where "DMCHAT.HANDLECHARACTER LF in insert/delete mode calls TERM.ADDLINE"))
  :notes "Draft: no Datamedia manual is available. The terminfo padding is not sent."
  :tests ((test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:bytes 30) (:bytes 12 96 100) (:text "first") (:bytes 12 96 101) (:text "second")
                           (:bytes 12 96 101) (:bytes 16 10 24 29 24 29)
                           (:bytes 12 96 110) (:text "Inserting a blank line")
                           (:bytes 12 96 111) (:text "first is on row 5 and second was on row 6; a line was inserted at row 6.")
                           (:bytes 12 96 112) (:text "Row 6 should be empty and second should be on row 7.")
                           (:bytes 12 96 117))
                    (:expect-grid (:cell 5 1 "f") (:cell 6 1 " ") (:cell 7 1 "s"))
                    (:snapshot)))))
