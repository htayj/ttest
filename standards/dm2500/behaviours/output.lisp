(behaviour :id dm2500/output/return-starts-next-line :origin :dm2500
  :status :draft
  :title "CR moves to the start of the next row, and an LF right after it is swallowed"
  :description "A carriage return moves the cursor to the first column and then down one row before the next character is shown. If the very next character is a line feed it is ignored, so CR LF moves down only one row."
  :plain-title "Return also starts a new line"
  :explain "On this terminal the Return character by itself starts a new line. Because programs usually send Return followed by Line Feed, the terminal ignores a Line Feed that comes right after a Return so that the text does not skip a line."
  :you-should-see "Row 3 shows one and row 4 shows two, with no blank row between them. Row 6 shows uno and row 7 shows dos: the Return alone was enough to start a new line, so dos did not overwrite uno."
  :exemplar (:gap "No Datamedia 2500 or its manual is available. Medley's DMCHAT emulator is the subject under test, never an exemplar.")
  :sequences ((:bytes 13) (:bytes 13 10))
  :area :output :observability (:grid) :encoding-axis :dm2500 :detection :none
  :sources ((:doc :medley-dmchat :where "DMCHAT.NEWLINE (explicit CR: column 0 now, line feed postponed to the next character, following LF eaten); DMCHAT.HANDLECHARACTER AUTOLF and EATLF"))
  :notes "Draft from DMCHAT alone: the terminfo entry does not describe it, and no Datamedia manual is available. DMCHAT's own comment attributes it to the DM2500's automatic CR-LF. The aap/vt05 dm2500 emulation is said to lack this quirk."
  :tests ((test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:bytes 30) (:bytes 12 96 98) (:text "one") (:bytes 13 10) (:text "two")
                           (:bytes 12 96 101) (:text "uno") (:bytes 13) (:text "dos")
                           (:bytes 12 96 110) (:text "Return also starts a new line")
                           (:bytes 12 96 111) (:text "Row 3: one, then CR LF, then two. Row 6: uno, then CR alone, then dos.")
                           (:bytes 12 96 112) (:text "two belongs on row 4 and dos on row 7, each in column 1.")
                           (:bytes 12 96 117))
                    (:expect-grid (:cell 3 1 "o") (:cell 4 1 "t") (:cell 5 1 " ") (:cell 6 1 "u") (:cell 7 1 "d"))
                    (:snapshot)))))
