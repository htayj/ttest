(behaviour :id ecma-48/controls/bs-moves-back-one-position :origin :ecma-48 :level 1
  :title "With forward implicit movement, BS moves the active data position one character position backward."
  :description "With forward implicit movement, BS moves the active data position one character position backward."
  :plain-title "Moving back one character"
  :explain "In this left-to-right example, a backspace moves the cursor left without printing a character. A program can then replace the character it has just written."
  :you-should-see "A covers the dot at row 8, column 19. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 8, column 19. If the move fails, the dot remains and A lands elsewhere."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware in terminal-simulator, not physical hardware. The VT100 is an early implementer, not ECMA-48 itself. Its CRT effect curves and glows slightly.")
  :sequences ((:c0 :bs :name "BS"))
  :area :cursor :observability (:cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/cursor/cup ecma-48/reports/cpr-reply)
  :sources ((:doc :ecma-48-5 :where "8.3.5 BS - BACKSPACE, p. 34"))
  :status :verified
  :notes "Only an interior position with forward implicit movement is tested. ECMA-48 does not define DEC's stop at the left margin here; that rule remains in dec-vt100."
  :tests ((test :slug :interior :kind :cursor
            :steps ((:send (:csi "20" #\l) (:csi "8;20" #\H) (:c0 :bs))
                    (:expect-cursor 8 19)))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "Moving back one character")
                           (:csi "3;1" #\H) (:text "A should cover the dot below; the move starts at row 8, column 20.")
                           (:csi "5;1" #\H) (:text "Correct position: row 8, column 19")
                           (:csi "8;19" #\H) (:text ".")
                           (:csi "12;1" #\H) (:text "A dot left behind means the move went wrong."))
                    (:send (:csi "20" #\l) (:csi "8;20" #\H) (:c0 :bs))
                    (:expect-cursor 8 19)
                    (:send (:text "A"))
                    (:show-observation :at (6 1) :label "Terminal reported: ")
                    (:send (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id ecma-48/controls/cr-moves-to-line-home :origin :ecma-48 :level 1
  :title "With forward implicit movement and line home at column 1, CR moves the active position to column 1 on the same line."
  :description "With forward implicit movement and line home at column 1, CR moves the active position to column 1 on the same line."
  :plain-title "Returning to the start of a line"
  :explain "With the line starting at the left edge, a carriage return sends the cursor back there without moving down. It lets a program rewrite a progress message in place."
  :you-should-see "A covers the dot at row 8, column 1. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 8, column 1. If the move fails, the dot remains and A lands elsewhere."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware in terminal-simulator, not physical hardware. The VT100 is an early implementer, not ECMA-48 itself. Its CRT effect curves and glows slightly.")
  :sequences ((:c0 :cr :name "CR"))
  :area :cursor :observability (:cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/cursor/cup ecma-48/reports/cpr-reply)
  :sources ((:doc :ecma-48-5 :where "8.3.15 CR - CARRIAGE RETURN, p. 35"))
  :status :verified
  :notes "Tests use the ordinary forward-direction, line-home-at-column-1 environment; other SIMD, SLH and DCSM settings are not tested."
  :tests ((test :slug :interior :kind :cursor
            :steps ((:send (:csi "20" #\l) (:csi "8;20" #\H) (:c0 :cr))
                    (:expect-cursor 8 1)))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "Returning to the start of a line")
                           (:csi "3;1" #\H) (:text "A should cover the dot below; the move starts at row 8, column 20.")
                           (:csi "5;1" #\H) (:text "Correct position: row 8, column 1")
                           (:csi "8;1" #\H) (:text ".")
                           (:csi "12;1" #\H) (:text "A dot left behind means the move went wrong."))
                    (:send (:csi "20" #\l) (:csi "8;20" #\H) (:c0 :cr))
                    (:expect-cursor 8 1)
                    (:send (:text "A"))
                    (:show-observation :at (6 1) :label "Terminal reported: ")
                    (:send (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id ecma-48/controls/lf-moves-to-following-line :origin :ecma-48 :level 1
  :title "LF moves the active position to the corresponding character position on the following line."
  :description "LF moves the active position to the corresponding character position on the following line."
  :plain-title "Moving down without returning left"
  :explain "A line feed moves the cursor down a line while keeping its column. A program sends a separate carriage return when it also wants to go back to the left edge."
  :you-should-see "A covers the dot at row 9, column 20. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 9, column 20. If the move fails, the dot remains and A lands elsewhere."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware in terminal-simulator, not physical hardware. The VT100 is an early implementer, not ECMA-48 itself. Its CRT effect curves and glows slightly.")
  :sequences ((:c0 :lf :name "LF"))
  :area :cursor :observability (:cursor) :encoding-axis :any :detection :none
  :assumes (ecma-48/cursor/cup ecma-48/reports/cpr-reply)
  :sources ((:doc :ecma-48-5 :where "8.3.74 LF - LINE FEED, p. 49"))
  :status :verified
  :notes "Only an interior move is tested; scrolling at the bottom is not asserted. LNM is reset as test setup, not tested as an ECMA-48 rule: fifth-edition Annex F.5.2 removes LF/NL mode. Its DEC effects belong in dec-vt100."
  :tests ((test :slug :interior :kind :cursor
            :steps ((:send (:csi "20" #\l) (:csi "8;20" #\H) (:c0 :lf))
                    (:expect-cursor 9 20)))
          (test :slug :demo :kind :cursor
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "Moving down without returning left")
                           (:csi "3;1" #\H) (:text "A should cover the dot below; the move starts at row 8, column 20.")
                           (:csi "5;1" #\H) (:text "Correct position: row 9, column 20")
                           (:csi "9;20" #\H) (:text ".")
                           (:csi "12;1" #\H) (:text "A dot left behind means the move went wrong."))
                    (:send (:csi "20" #\l) (:csi "8;20" #\H) (:c0 :lf))
                    (:expect-cursor 9 20)
                    (:send (:text "A"))
                    (:show-observation :at (6 1) :label "Terminal reported: ")
                    (:send (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id ecma-48/controls/vt-preserves-character-position :origin :ecma-48 :level 1
  :title "VT keeps the character position across line tabulation"
  :description "ECMA-48 moves to the next line tabulation stop, at the corresponding character position. This behaviour checks only that character position, not the destination line or page."
  :plain-title "Keeping the column during a vertical tab"
  :explain "This old printer control asks for the next line tabulation stop. The character position across the line stays the same. Here only that sideways position is checked, not where the terminal moves vertically. DEC terminals instead move down just one row."
  :you-should-see "On this DEC reference, A is on row 9 in the column marked by the two vertical bars. The terminal reply below the drawing ends in 20 R, reporting column 20. Only the column is scored; no particular row is required. A wrong column puts A out of line with the bars; the reply then also reports a column other than 20."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware in terminal-simulator, not physical hardware. The VT100 is an early implementer, not ECMA-48 itself. Its CRT effect curves and glows slightly.")
  :sequences ((:c0 :vt :name "VT"))
  :area :cursor :observability (:reply) :encoding-axis :any :detection :none
  :assumes (ecma-48/cursor/cup ecma-48/reports/cpr-reply)
  :sources ((:doc :ecma-48-5 :where "8.3.161 VT - LINE TABULATION, p. 74"))
  :status :verified
  :notes "Deliberately a partial rule: the corresponding character position is tested through CPR with an unconstrained row. A no-op would pass this partial rule. No available reference implements the ECMA line-tabulation destination; DEC's one-line fallback is not claimed as ECMA behaviour. Full destination testing remains deferred. LNM is reset as setup only; Annex F.5.2 removes LF/NL from the fifth edition."
  :tests ((test :slug :column :kind :reply
            :steps ((:send (:csi "20" #\l) (:csi "8;20" #\H) (:c0 :vt) (:csi "6" #\n))
                    (:expect-reply (:csi :params (:int 20) :final #\R))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "Keeping the column during a vertical tab")
                           (:csi "3;1" #\H) (:text "Only the column is tested. DEC moves down one row; ECMA asks for")
                           (:csi "4;1" #\H) (:text "the next line tab stop. That destination is NOT tested here.")
                           (:csi "6;20" #\H) (:text "|")
                           (:csi "14;20" #\H) (:text "|")
                           (:csi "16;1" #\H) (:text "Correct reply: any row, column 20. A should line up with the bars."))
                    (:send (:csi "20" #\l) (:csi "8;20" #\H) (:c0 :vt) (:csi "6" #\n))
                    (:expect-reply (:csi :params (:int 20) :final #\R))
                    (:send (:text "A"))
                    (:show-observation :at (17 1) :label "Terminal reported: ")
                    (:send (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id ecma-48/controls/ff-preserves-character-position :origin :ecma-48 :level 1
  :title "FF keeps the character position across a page transition"
  :description "ECMA-48 moves to the page home line of the next form or page, at the corresponding character position. This behaviour checks only that character position, not the destination line or page."
  :plain-title "Keeping the column during a form feed"
  :explain "This old printer control asks for the page home line of the next form or page. The character position across the line stays the same. Here only that sideways position is checked, not where the terminal moves vertically. DEC terminals instead move down just one row."
  :you-should-see "On this DEC reference, A is on row 9 in the column marked by the two vertical bars. The terminal reply below the drawing ends in 20 R, reporting column 20. Only the column is scored; no particular row is required. A wrong column puts A out of line with the bars; the reply then also reports a column other than 20."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware in terminal-simulator, not physical hardware. The VT100 is an early implementer, not ECMA-48 itself. Its CRT effect curves and glows slightly.")
  :sequences ((:c0 :ff :name "FF"))
  :area :cursor :observability (:reply) :encoding-axis :any :detection :none
  :assumes (ecma-48/cursor/cup ecma-48/reports/cpr-reply)
  :sources ((:doc :ecma-48-5 :where "8.3.51 FF - FORM FEED, p. 44"))
  :status :verified
  :notes "Deliberately a partial rule: the corresponding character position is tested through CPR with an unconstrained row. A no-op would pass this partial rule. No available reference implements the ECMA next-form/page destination; DEC's one-line fallback is not claimed as ECMA behaviour. Full destination testing remains deferred. LNM is reset as setup only; Annex F.5.2 removes LF/NL from the fifth edition."
  :tests ((test :slug :column :kind :reply
            :steps ((:send (:csi "20" #\l) (:csi "8;20" #\H) (:c0 :ff) (:csi "6" #\n))
                    (:expect-reply (:csi :params (:int 20) :final #\R))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "Keeping the column during a form feed")
                           (:csi "3;1" #\H) (:text "Only the column is tested. DEC moves down one row; ECMA asks for")
                           (:csi "4;1" #\H) (:text "the next form or page. That destination is NOT tested here.")
                           (:csi "6;20" #\H) (:text "|")
                           (:csi "14;20" #\H) (:text "|")
                           (:csi "16;1" #\H) (:text "Correct reply: any row, column 20. A should line up with the bars."))
                    (:send (:csi "20" #\l) (:csi "8;20" #\H) (:c0 :ff) (:csi "6" #\n))
                    (:expect-reply (:csi :params (:int 20) :final #\R))
                    (:send (:text "A"))
                    (:show-observation :at (17 1) :label "Terminal reported: ")
                    (:send (:csi "22;1" #\H))
                    (:snapshot)))))
