(behaviour :id its-td-codes/cursor/tdmov :origin :its-td-codes
  :status :draft
  :title "%TDMOV moves a display cursor to the new coordinates"
  :description "On a random-access display, %TDMOV takes old row, old column, new row, and new column in that order, using zero-based coordinates. The new pair determines where subsequent text starts."
  :plain-title "Text starts at the new spot"
  :explain "This command gives the client both an old and a new position. On a screen that can jump directly to a position, the next text belongs at the new one."
  :you-should-see "The new marker appears at the requested destination. It does not appear at the starting spot or at the old position carried in the command."
  :exemplar (:gap "No ITS origin capture.")
  :sequences ((:bytes #o200 1 2 3 5))
  :area :cursor :observability (:grid) :encoding-axis :supdup :detection :none
  :sources ((:doc :rfc-734 :where "Output — Display Protocol (%TD Codes), p. 9, %TDMOV"))
  :notes "Use an admitted random-access client. Put the current cursor, old argument pair and target at three different locations; choose a fresh marker and a target with unequal row and column. Check the marker at the destination on owned pixels or verify the placement operation in client stdout with calibrated starting state. Printing-console relative motion is outside this case. A cursor reply is not evidence of placement."
  :tests ((test :slug :demo :kind :transport
            :steps ((:serve-send (:td :mv0 (:row :start) (:col :start)))
                    (:serve-send (:td :mov (:row :old) (:col :old) (:row :target) (:col :target)) (:marker :new))
                    (:expect-client-stdout (:screen (:text-at (:pos :target) (:marker :new))
                                                    (:not-text-at (:pos :start) (:marker :new))
                                                    (:not-text-at (:pos :old) (:marker :new))))))))

(behaviour :id its-td-codes/cursor/tdmv0 :origin :its-td-codes
  :status :draft
  :title "%TDMV0 moves the cursor using only the destination"
  :description "%TDMV0 takes two zero-based coordinate bytes, row first and then column. It does not take an old coordinate pair."
  :plain-title "Text jumps to a spot named by row and column"
  :explain "This shorter command names only the destination. The client places what comes next there, even when the cursor starts somewhere else."
  :you-should-see "The fresh marker appears at the requested spot, not where the cursor started or where the two coordinates would put it if swapped."
  :exemplar (:gap "No ITS origin capture.")
  :sequences ((:bytes #o217 3 5))
  :area :cursor :observability (:grid) :encoding-axis :supdup :detection :none
  :sources ((:doc :rfc-734 :where "Output — Display Protocol (%TD Codes), pp. 9–10, coordinate origin and %TDMV0"))
  :notes "Send the marker immediately after the two unequal coordinates. Check the marker at the destination on owned pixels or verify the placement operation in client stdout with calibrated starting state. A cursor reply is not evidence of placement."
  :tests ((test :slug :demo :kind :transport
            :steps ((:serve-send (:td :mv0 (:row :start) (:col :start)))
                    (:serve-send (:td :mv0 (:row :target) (:col :target)) (:marker :new))
                    (:expect-client-stdout (:screen (:text-at (:pos :target) (:marker :new))
                                                    (:not-text-at (:pos :start) (:marker :new))
                                                    (:not-text-at (:pos :target :swap t) (:marker :new))))))))

(behaviour :id its-td-codes/erase/tdeof :origin :its-td-codes
  :status :draft
  :title "%TDEOF erases through the bottom of the screen without moving the cursor"
  :description "For a display supporting erase-to-end-of-screen, %TDEOF erases the current cell, the rest of its row and all subsequent rows. Without that optional support, RFC 734 specifies the %TDEOL fallback."
  :plain-title "Clear the rest of the screen"
  :explain "On a screen that supports the full command, the client clears from the cursor to the bottom of the screen but keeps the earlier text. On a screen that doesn't, the standard allows it to clear just the rest of the current line."
  :you-should-see "In the full-screen erase, text above and to the left stays put. A fresh marker starts at the cursor's original spot, and the rest of that line and the lines below are empty. In the fallback, the lower lines stay put."
  :exemplar (:gap "No ITS origin capture.")
  :sequences ((:bytes #o202))
  :area :erase :observability (:grid) :encoding-axis :supdup :detection :none
  :sources ((:doc :rfc-734 :where "Initialization, %TOERS; Output — Display Protocol (%TD Codes), p. 9, %TDEOF and %TDEOL"))
  :notes "Use distinct text above, below, and on both sides of an interior cursor, with the text right of the cursor longer than the fresh marker and observed before the erase, then erase and immediately write a fresh marker. The cells past the fresh marker must be blank in both the full erase and the line fallback. Match the full erase or line fallback against independently established client capability. Use owned pixels, or decoded client stdout for the erase and placement operations only. Do not treat missing display evidence as a failure."
  :required nil
  :tests ((test :slug :demo :kind :transport
            :steps ((:serve-send (:td :mv0 (:row :at -1) (:col :at)) (:marker :above)
                                 (:td :mv0 (:row :at 1) (:col :at)) (:marker :below)
                                 (:td :mv0 (:row :at) (:col :at -5)) (:marker :left)
                                 (:td :mv0 (:row :at) (:col :at)) (:marker :right 8))
                    (:expect-client-stdout (:screen (:text-at (:pos :at) (:marker :right 8))))
                    (:serve-send (:td :mv0 (:row :at) (:col :at)) (:td :eof) (:marker :new))
                    (:expect-client-stdout
                     (:screen (:text-at (:pos :at :dr -1) (:marker :above))
                              (:text-at (:pos :at :dc -5) (:marker :left))
                              (:text-at (:pos :at) (:marker :new))
                              (:blank-row-tail (:pos :at :dc 4))
                              (:one-of ((:blank-rows-below (:pos :at)))
                                       ((:text-at (:pos :at :dr 1) (:marker :below))))))))))

(behaviour :id its-td-codes/erase/tdeol :origin :its-td-codes
  :status :draft
  :title "%TDEOL erases the current cell and the rest of its row"
  :description "%TDEOL leaves the cursor and other rows alone, clearing the current cell and all cells to its right."
  :plain-title "Clear from here to the end of the line"
  :explain "The client clears the tail of one line without moving the cursor. Text earlier on that line and on other lines stays put."
  :you-should-see "A fresh marker starts at the original cursor spot, with blank space to its right. Earlier text and the lines above and below remain visible."
  :exemplar (:gap "No ITS origin capture.")
  :sequences ((:bytes #o203))
  :area :erase :observability (:grid) :encoding-axis :supdup :detection :none
  :sources ((:doc :rfc-734 :where "Output — Display Protocol (%TD Codes), p. 9, %TDEOL"))
  :notes "Seed distinct text in the current and neighbouring rows, erase from an interior column, and write a fresh marker immediately. The text right of the cursor must be longer than the fresh marker and observed before the erase, so the cells past the marker prove the erase. Use owned pixels, or decoded client stdout for the erase and placement operations only."
  :tests ((test :slug :demo :kind :transport
            :steps ((:serve-send (:td :mv0 (:row :at -1) (:col :at)) (:marker :above)
                                 (:td :mv0 (:row :at 1) (:col :at)) (:marker :below)
                                 (:td :mv0 (:row :at) (:col :at -5)) (:marker :left)
                                 (:td :mv0 (:row :at) (:col :at)) (:marker :right 8))
                    (:expect-client-stdout (:screen (:text-at (:pos :at) (:marker :right 8))))
                    (:serve-send (:td :mv0 (:row :at) (:col :at)) (:td :eol) (:marker :new))
                    (:expect-client-stdout
                     (:screen (:text-at (:pos :at :dr -1) (:marker :above))
                              (:text-at (:pos :at :dr 1) (:marker :below))
                              (:text-at (:pos :at :dc -5) (:marker :left))
                              (:text-at (:pos :at) (:marker :new))
                              (:blank-row-tail (:pos :at :dc 4))))))))

(behaviour :id its-td-codes/erase/tddlf :origin :its-td-codes
  :status :draft
  :title "%TDDLF blanks one cell without shifting text or moving the cursor"
  :description "%TDDLF erases only the character cell under the cursor. Neither surrounding text nor the cursor moves."
  :plain-title "Erase just one character"
  :explain "The client replaces one character with a blank. It leaves the next character in place rather than sliding the rest of the line left."
  :you-should-see "The middle character becomes a blank. The neighbours on both sides stay exactly where they were. Text sent immediately after the erase starts in the blank cell."
  :exemplar (:gap "No ITS origin capture.")
  :sequences ((:bytes #o204))
  :area :erase :observability (:grid) :encoding-axis :supdup :detection :none
  :sources ((:doc :rfc-734 :where "Output — Display Protocol (%TD Codes), p. 10, %TDDLF"))
  :notes "Start with distinct characters in three adjacent cells. Observe the blank before writing a fresh one-character marker, then check that it fills that same cell. Use owned pixels, or decoded client stdout for the erase and placement operations only. A marker-only capture cannot establish that a blank was drawn."
  :tests ((test :slug :demo :kind :transport
            :steps ((:serve-send (:td :mv0 (:row :at) (:col :at -1)) (:marker :row 3))
                    (:serve-send (:td :mv0 (:row :at) (:col :at)) (:td :dlf))
                    (:expect-client-stdout
                     (:screen (:text-at (:pos :at :dc -1) (:marker-char :row 0))
                              (:blank (:pos :at))
                              (:text-at (:pos :at :dc 1) (:marker-char :row 2))))
                    (:serve-send (:marker :new 1))
                    (:expect-client-stdout
                     (:screen (:text-at (:pos :at :dc -1) (:marker-char :row 0))
                              (:text-at (:pos :at) (:marker :new 1))
                              (:text-at (:pos :at :dc 1) (:marker-char :row 2))))))))

(behaviour :id its-td-codes/erase/tdclr :origin :its-td-codes
  :status :draft
  :title "%TDCLR clears the display and homes the cursor"
  :description "%TDCLR clears the display and moves the cursor to zero-based row 0, column 0."
  :plain-title "Clear the screen and start at the top left"
  :explain "The client clears all the old text and puts the cursor at the top left, ready to draw a fresh page."
  :you-should-see "The old markers disappear, and one new marker starts at the top left. No old text is left around it."
  :exemplar (:gap "No ITS origin capture.")
  :sequences ((:bytes #o220))
  :area :erase :observability (:grid) :encoding-axis :supdup :detection :none
  :sources ((:doc :rfc-734 :where "Output — Display Protocol (%TD Codes), p. 10, %TDCLR"))
  :notes "Fill multiple rows, including cells above and below an interior cursor, then clear and write a fresh marker without a separate home command. Use owned pixels, or decoded client stdout for the clear and home operations only."
  :tests ((test :slug :demo :kind :transport
            :steps ((:serve-send (:td :mv0 (:row :at -1) (:col :at)) (:marker :above)
                                 (:td :mv0 (:row :at 1) (:col :at)) (:marker :below)
                                 (:td :mv0 (:row :at) (:col :at)) (:marker :middle))
                    (:serve-send (:td :clr) (:marker :new))
                    (:expect-client-stdout
                     (:screen (:text-at (:home) (:marker :new))
                              (:blank-row-tail (:home :dc 4))
                              (:blank-rows-below (:home))))))))
