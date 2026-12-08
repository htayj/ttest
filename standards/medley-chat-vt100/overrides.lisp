(override :of dec-vt100/reset/decaln-fills-screen-with-e :in :medley-chat-vt100
  :description "ESC # 8 does not draw the alignment pattern. VTCHAT discards the # and acts on the 8 as ESC 8, restoring the cursor saved by ESC 7; no E pattern is drawn."
  :plain-title "The screen-alignment command restores the cursor instead"
  :explain "Medley's VT100 window does not know the screen-alignment command. It skips the # in the middle of the command and treats what is left as the command that returns the cursor to a saved position, so the screen is not filled and the cursor jumps back."
  :you-should-see "The screen is empty apart from this explanation. A star sits at row 5, column 10, where the cursor was saved before the command, not in the top-left corner, and no letter E appears anywhere."
  :exemplar (:gap "No reviewed capture is imported for this profile yet; the ME2 diagnostic captures are never evidence or an exemplar.")
  :sources ((:doc :medley-vtchat :where "VTCHAT escape dispatch: no case for #; 8 calls VTCHAT.RESTORE"))
  :notes "Kept on observation: ME2 diagnostic generations mef-f272a0cdb-diag-v2 and mef-f272a0cdb-diag-repeat (2026-12-08, admitted VTCHAT route) sent ESC 7 at row 5 column 10, moved to row 15 column 30, then ESC # 8 and a star; the pane captures were byte-identical to the same sequence with ESC 8 in place of ESC # 8, in both generations, and the cursor report matched. Whether ESC # 8 also leaves the margins and origin mode alone was not established, so dec-vt100/reset/decaln-resets-margins-and-origin-mode is not overridden. The inherited #homes and #fills keep their slugs and ask the same questions (where the cursor goes, whether E's are drawn); each sends only the observed sequence and asserts what the captures showed."
  :tests ((test :slug :homes :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "5;10" #\H) (:esc "7") (:csi "15;30" #\H) (:esc "#8") (:text "*"))
                    (:expect-grid (:cell 5 10 "*") (:cell 1 1 " ") (:cell 15 30 " "))))
          (test :slug :fills :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "5;10" #\H) (:esc "7") (:csi "15;30" #\H) (:esc "#8"))
                    (:expect-grid (:cell 1 1 " ") (:cell 1 80 " ") (:cell 24 1 " ") (:cell 24 80 " ") (:cell 12 40 " "))))
          (test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "5;10" #\H) (:esc "7") (:csi "15;30" #\H) (:esc "#8") (:text "*")
                           (:csi "9;10" #\H) (:text "The screen-alignment command restores the cursor instead")
                           (:csi "10;10" #\H) (:text "ESC 7 saved the cursor at row 5, column 10; then ESC # 8 and a star.")
                           (:csi "11;10" #\H) (:text "The star should be at row 5, column 10, with no E's anywhere.")
                           (:csi "22;1" #\H))
                    (:snapshot :settle :immediate)
                    (:expect-grid (:cell 5 10 "*") (:cell 1 1 " ") (:cell 24 80 " ") (:cell 15 30 " "))))))

(override :of ecma-48/sgr/sgr-five-selects-blink :in :medley-chat-vt100
  :description "SGR 5 selects an underline, drawn exactly like the one SGR 4 selects."
  :plain-title "Blinking text is underlined"
  :explain "Medley's VT100 window draws text written with the blinking style switched on with an underline, the same underline it draws for underlined text."
  :you-should-see "BLINKING between the brackets on row 6 is underlined. UNDERLINE on row 8 was written with the underline style, and its underline looks the same."
  :exemplar (:gap "No reviewed capture is imported for this profile yet; the ME2 diagnostic captures are never evidence or an exemplar.")
  :sources ((:doc :medley-vtchat :where "VTCHAT.ATTRIBUTES: 4 sets the blink flag, 5 the underline flag; the CHAT display draws both as an underline"))
  :notes "Kept on observation, narrowed: ME2 diagnostic generations mef-f272a0cdb-diag-v2 and mef-f272a0cdb-diag-repeat (2026-12-08, admitted VTCHAT route) wrote words under SGR 4 and SGR 5 beside plain copies. In both, each styled word differed from its plain copy only in the bottom pixel row of every cell, a solid line under all five cells. Each generation's eight captures were byte-identical, but they spanned only about 0.65 s and 0.62 s, less than one 2 s slow-blink period, so whether the underlined text also blinks was not established and is not claimed here. The source-read swap of SGR 4 and SGR 5 is not observable, because both draw the same underline; SGR 4 behaves as ecma-48/sgr/sgr-four-selects-underline requires, so it has no override. The inherited #sets-blink keeps its slug and asks which rendition SGR 5 selects; it sends only the observed sequence. Because the captures show a drawn underline and say nothing about a blink flag, #sets-blink and #demo check only that the SGR 5 cells include the underline attribute (:attrs-include), whatever else is set, and check the plain cells by their text alone. Only a grid backend that reports each cell's whole attribute set can check that; on any other route the step is unobservable, and on VTCHAT, which answers neither DECRQSS nor DECRQCRA and has no grid route, the steps are skipped."
  :tests ((test :slug :sets-blink :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "7;10" #\H) (:csi "5" #\m) (:text "BLINK") (:csi "0" #\m)
                           (:csi "15;10" #\H) (:text "BLINK"))
                    (:expect-grid (:cell 7 10 "B" :attrs-include (:underline)) (:cell 7 14 "K" :attrs-include (:underline)) (:cell 15 10 "B"))))
          (test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H)
                           (:csi "1;1" #\H) (:text "Blinking text is underlined")
                           (:csi "3;1" #\H) (:text "The word between the brackets below was written with the blinking style on.")
                           (:csi "6;10" #\H) (:text "normal text [") (:csi "5" #\m) (:text "BLINKING") (:csi "0" #\m) (:text "] normal text")
                           (:csi "8;10" #\H) (:text "underlined  [") (:csi "4" #\m) (:text "UNDERLINE") (:csi "0" #\m) (:text "]")
                           (:csi "10;1" #\H) (:text "BLINKING should be underlined like UNDERLINE.")
                           (:csi "22;1" #\H))
                    (:snapshot :settle :immediate)
                    (:expect-grid (:cell 6 23 "B" :attrs-include (:underline)) (:cell 6 22 "["))))))
