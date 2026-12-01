(behaviour :id dec-vt52/native/identify :origin :dec-vt52
  :title "Native Identify reports the VT52 model and copier option"
  :description "ESC Z requests the three-byte identifier of the native VT52. The final letter distinguishes the two copier configurations."
  :plain-title "Asking a VT52 to identify itself"
  :explain "A program can ask a terminal which model it is. A VT52 answers by sending a three-character code back over the cable; nobody types anything. The code ends in K for a plain VT52 and in L for one with the built-in copier, a small printer. Later terminals that imitate a VT52 answer with a different code, so the answer tells a real VT52 apart."
  :you-should-see "The screen shows two lines of text and nothing else: the question \"Which terminal is on the cable?\" and, under it, a note that the answer goes back over the cable. The terminal sends its answer to the program and does not draw it, so the picture looks the same whether the answer was right, wrong or missing. Only the recorded result says which code came back."
  :exemplar (:system :mame-vt52 :caveat "Target: VT52 firmware in MAME, not a physical terminal. No native capture yet.")
  :sequences ((:esc "Z")) :area :reports :observability (:reply) :encoding-axis :any :detection :none
  :when (= :vt52-personality "native") :status :draft
  :sources ((:doc :dec-vt52-doc :where "Printed p. 22, item 15, Identify"))
  :notes "The fixed reply is not an instance challenge. A VT100 in compatibility mode has a different identifier. The demo sends nothing after the request: the runner goes on sending later steps after a failed reply check when a snapshot follows, so a confirmation line would be drawn whatever came back. The observation cannot be shown on the screen either, because that step positions with an ANSI sequence."
  :tests ((test :slug :model :kind :reply
            :steps ((:send (:esc "Z"))
                    (:expect-reply (:or (:esc :intermediate "/" :final #\K) (:esc :intermediate "/" :final #\L)))))
          (test :slug :demo :kind :reply :geometry (24 80)
            :steps ((:send (:esc "H") (:esc "J") (:text "Which terminal is on the cable?") (:c0 :cr :lf)
                           (:text "The answer goes back over the cable; the terminal draws nothing more.")
                           (:esc "Z"))
                    (:expect-reply (:or (:esc :intermediate "/" :final #\K) (:esc :intermediate "/" :final #\L)))
                    (:snapshot)))))

(behaviour :id dec-vt52/native/address-and-erase-line :origin :dec-vt52
  :title "Native direct addressing and erase-to-end-of-line preserve neighboring cells"
  :description "On a VT52, ESC Y positions the cursor using row and column bytes starting at space. ESC K clears from that cell through the right edge, not the preceding cell or the next line."
  :plain-title "Clearing part of a line on a VT52"
  :explain "A program can jump to a spot in a line and clear just the rest of that line. A matching line underneath makes it easy to see where the clearing stopped."
  :you-should-see "The top row is a caption. Under it, rows 2 and 3 were each written as four X marks; then the program jumped to the second mark on row 2 and cleared from there to the end of that row. The picture must show a single X on row 2 and all four X marks on row 3. If the jump misses or nothing is cleared, row 2 does not show exactly one X."
  :exemplar (:system :mame-vt52 :caveat "Target: VT52 firmware in MAME, not a physical terminal. No native capture yet.")
  :sequences ((:esc "Y") (:esc "K")) :area :erase :observability (:grid) :encoding-axis :any :detection :none
  :when (= :vt52-personality "native") :status :draft
  :sources ((:doc :dec-vt52-doc :where "Printed pp. 20–21, items 11 and 12, direct addressing and erase to end of line"))
  :notes "Draw both control lines sequentially from home, independently of direct addressing. Require cell readback before and after the erase; a snapshot alone cannot score the operation. A firmware pixel reader must compare against the mark and space controls in the same frame."
  :tests ((test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:esc "H") (:esc "J") (:text "Clear from the second mark on the upper line") (:c0 :cr :lf)
                           (:text "XXXX ") (:c0 :cr :lf) (:text "XXXX ") (:c0 :cr :lf))
                    (:via (:grid (:expect-grid (:row 2 "XXXX") (:row 3 "XXXX"))))
                    (:send (:esc "Y!!") (:esc "K") (:esc "H"))
                    (:via (:grid (:expect-grid (:row 2 "X") (:row 3 "XXXX"))))
                    (:snapshot)))))
