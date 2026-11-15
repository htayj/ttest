(behaviour :id dec-vt420/scroll/decfi-scrolls-left-at-right-margin :origin :dec-vt420
  :title "DECFI moves the cursor right one column, or at the right margin shifts the margin area left"
  :description "ESC 9 moves the cursor forward one column. With the cursor at the right margin, the cursor stays and the contents between the four margins shift left one column: the column at the left margin is lost and a blank column appears at the right margin."
  :plain-title "Stepping right, or scrolling sideways at the right margin"
  :explain "This request moves the cursor one column to the right; when the cursor is already at the right margin, the text inside the margins slides one column to the left instead, so a program can scroll a wide document sideways through a window."
  :you-should-see "Three rows of a frame, with arrows outside the bars on both sides. Inside the frame the text slid three columns to the left: it starts with 3 instead of 0, and three blank columns stand before the right bar. The arrows and bars did not move. If the text inside is still 0123456789ABCDEFGHIJK, the sideways scroll did not happen; if the arrows moved, it ignored the margins."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.")
  :sequences ((:esc "9" :name "DECFI") (:csi "Pl;Pr" #\s :name "DECSLRM"))
  :area :scroll :observability (:cursor :grid :checksum) :encoding-axis :any :detection :none :level 4
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :dec-vt420-doc :where "Chapter 10, Forward Index (DECFI), p. 177 to 178")
            (:doc :dec-std-070 :where "Chapter 5, 5.4.3, FORWARD INDEX DECFI, p. 5-37 to 5-38")
            (:doc :dec-vt510-doc :where "DECFI—Forward Index"))
  :notes "The VT420 and VT510 descriptions also say this function is not affected by margins, despite specifying scrolling at a side margin. The tests follow the explicit margin-scrolling rule and STD 070's algorithm; outside a side margin it moves the cursor without scrolling, and at the page edge it is ignored."
  :status :verified-provisional
  :tests ((test :slug :moves-right :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:esc "9"))
                    (:expect-cursor 5 11)))
          (test :slug :scrolls-at-right-margin :kind :grid
            :steps ((:send (:csi "5;1" #\H) (:text "ABCDEFGHIJKLMNOPQRSTUVWXYZ") (:csi "6;1" #\H)
                           (:text "ABCDEFGHIJKLMNOPQRSTUVWXYZ"))
                    (:send (:csi "?69" #\h) (:csi "10;20" #\s) (:csi "5;20" #\H) (:esc "9"))
                    (:expect-grid (:row 5 "ABCDEFGHIKLMNOPQRST UVWXYZ") (:row 6 "ABCDEFGHIKLMNOPQRST UVWXYZ")
                                  (:cursor 5 20)))
            :restore ((:send (:csi "?69" #\l))))
          (test :slug :demo :kind :grid :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:csi "?69" #\l))
                    (:send (:csi "1;1" #\H) (:text "Stepping right, or scrolling sideways at the right margin")
                           (:csi "3;1" #\H)
                           (:text "The margins were set just inside the frame and the cursor put on its right")
                           (:csi "4;1" #\H)
                           (:text "margin; then it was asked three times to step right.")
                           (:csi "6;29" #\H) (:text "+") (:repeat 21 (:text "-")) (:text "+")
                           (:csi "7;11" #\H) (:repeat 18 (:text "<")) (:text "|0123456789ABCDEFGHIJK|")
                           (:repeat 18 (:text ">"))
                           (:csi "8;11" #\H) (:repeat 18 (:text "<")) (:text "|0123456789ABCDEFGHIJK|")
                           (:repeat 18 (:text ">"))
                           (:csi "9;11" #\H) (:repeat 18 (:text "<")) (:text "|0123456789ABCDEFGHIJK|")
                           (:repeat 18 (:text ">"))
                           (:csi "10;29" #\H) (:text "+") (:repeat 21 (:text "-")) (:text "+")
                           (:csi "12;1" #\H)
                           (:text "Inside the frame the text should start at 3, with a blank gap before the")
                           (:csi "13;1" #\H)
                           (:text "right bar. The arrows and bars outside must not move."))
                    (:send (:csi "?69" #\h) (:csi "7;9" #\r) (:csi "30;50" #\s) (:csi "8;50" #\H)
                           (:esc "9") (:esc "9") (:esc "9"))
                    (:expect-cursor 8 50)
                    (:send (:csi "" #\r) (:csi "?69" #\l))
                    (:expect-grid (:row 7 "          <<<<<<<<<<<<<<<<<<|3456789ABCDEFGHIJK   |>>>>>>>>>>>>>>>>>>")
                                  (:row 9 "          <<<<<<<<<<<<<<<<<<|3456789ABCDEFGHIJK   |>>>>>>>>>>>>>>>>>>"))
                    (:send (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt420/scroll/decbi-scrolls-right-at-left-margin :origin :dec-vt420
  :title "DECBI steps the cursor back one column; at the left margin it scrolls the contents within the margins right instead"
  :description "ESC 6 moves the cursor back one column. With the cursor at the left margin, the cursor stays and the contents between the four margins shift right one column: the column at the right margin is lost and a blank column appears at the left margin."
  :plain-title "Stepping left, or scrolling sideways at the left margin"
  :explain "This request moves the cursor one column to the left; when the cursor is already at the left margin, the text inside the margins slides one column to the right instead, so a program can scroll a wide document sideways back through a window."
  :you-should-see "Three rows of a frame, with arrows outside the bars on both sides. Inside the frame the text slid three columns to the right: three blank columns stand after the left bar, then 0123456789ABCDEFGH; the last three characters, I, J and K, were pushed out at the right bar. The arrows and bars did not move. If the text inside still starts with 0 right after the left bar, the sideways scroll did not happen."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.")
  :sequences ((:esc "6" :name "DECBI") (:csi "Pl;Pr" #\s :name "DECSLRM"))
  :area :scroll :observability (:cursor :grid :checksum) :encoding-axis :any :detection :none :level 4
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :dec-vt420-doc :where "Chapter 10, Back Index (DECBI), p. 177")
            (:doc :dec-std-070 :where "Chapter 5, 5.4.3, BACK INDEX DECBI, p. 5-39")
            (:doc :dec-vt510-doc :where "DECBI—Back Index"))
  :notes "The VT420 and VT510 descriptions also say this function is not affected by margins, despite specifying scrolling at a side margin. The tests follow the explicit margin-scrolling rule and STD 070's algorithm; outside a side margin it moves the cursor without scrolling, and at the page edge it is ignored."
  :status :verified-provisional
  :tests ((test :slug :moves-left :kind :cursor
            :steps ((:send (:csi "5;10" #\H) (:esc "6"))
                    (:expect-cursor 5 9)))
          (test :slug :scrolls-at-left-margin :kind :grid
            :steps ((:send (:csi "5;1" #\H) (:text "ABCDEFGHIJKLMNOPQRSTUVWXYZ") (:csi "6;1" #\H)
                           (:text "ABCDEFGHIJKLMNOPQRSTUVWXYZ"))
                    (:send (:csi "?69" #\h) (:csi "10;20" #\s) (:csi "5;10" #\H) (:esc "6"))
                    (:expect-grid (:row 5 "ABCDEFGHI JKLMNOPQRSUVWXYZ") (:row 6 "ABCDEFGHI JKLMNOPQRSUVWXYZ")
                                  (:cursor 5 10)))
            :restore ((:send (:csi "?69" #\l))))
          (test :slug :demo :kind :grid :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:csi "?69" #\l))
                    (:send (:csi "1;1" #\H) (:text "Stepping left, or scrolling sideways at the left margin")
                           (:csi "3;1" #\H)
                           (:text "The margins were set just inside the frame and the cursor put on its left")
                           (:csi "4;1" #\H)
                           (:text "margin; then it was asked three times to step left.")
                           (:csi "6;29" #\H) (:text "+") (:repeat 21 (:text "-")) (:text "+")
                           (:csi "7;11" #\H) (:repeat 18 (:text "<")) (:text "|0123456789ABCDEFGHIJK|")
                           (:repeat 18 (:text ">"))
                           (:csi "8;11" #\H) (:repeat 18 (:text "<")) (:text "|0123456789ABCDEFGHIJK|")
                           (:repeat 18 (:text ">"))
                           (:csi "9;11" #\H) (:repeat 18 (:text "<")) (:text "|0123456789ABCDEFGHIJK|")
                           (:repeat 18 (:text ">"))
                           (:csi "10;29" #\H) (:text "+") (:repeat 21 (:text "-")) (:text "+")
                           (:csi "12;1" #\H)
                           (:text "Inside the frame there should be a blank gap after the left bar, then the")
                           (:csi "13;1" #\H)
                           (:text "text from 0 to H. The arrows and bars outside must not move."))
                    (:send (:csi "?69" #\h) (:csi "7;9" #\r) (:csi "30;50" #\s) (:csi "8;30" #\H)
                           (:esc "6") (:esc "6") (:esc "6"))
                    (:expect-cursor 8 30)
                    (:send (:csi "" #\r) (:csi "?69" #\l))
                    (:expect-grid (:row 7 "          <<<<<<<<<<<<<<<<<<|   0123456789ABCDEFGH|>>>>>>>>>>>>>>>>>>")
                                  (:row 9 "          <<<<<<<<<<<<<<<<<<|   0123456789ABCDEFGH|>>>>>>>>>>>>>>>>>>"))
                    (:send (:csi "22;1" #\H))
                    (:snapshot)))))
