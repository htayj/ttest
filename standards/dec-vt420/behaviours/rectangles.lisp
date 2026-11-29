(behaviour :id dec-vt420/rectangles/deccra-copies-rectangle :origin :dec-vt420
  :title "DECCRA copies a rectangular area to another position, leaving the source and the cursor unchanged"
  :description "CSI Pts ; Pls ; Pbs ; Prs ; Pps ; Ptd ; Pld ; Ppd $ v copies the characters of the source rectangle so that its top-left corner lands at line Ptd, column Pld; the source keeps its contents and the cursor does not move."
  :plain-title "Copying a block of text to another place"
  :explain "A program can ask the terminal to copy a rectangular block of the screen to another spot, without sending the text again. Full-screen programs use it to move or duplicate panels and boxes quickly, especially over slow connections."
  :you-should-see "Two identical small boxes, each a frame of + - and | around the letters ABCDE: the one on the left was drawn, the one on the right was copied from it onto a patch of dots. No dots may remain on the right. If the copy did not happen, the right side still shows three rows of dots; if it landed in the wrong place, the dots show around a misplaced box."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.")
  :sequences ((:csi "Pts;Pls;Pbs;Prs;Pps;Ptd;Pld;Ppd$" #\v :name "DECCRA"))
  :area :rectangles :observability (:grid :checksum) :encoding-axis :any :detection :none :level 4
  :sources ((:doc :dec-vt420-doc :where "Chapter 9, Copy Rectangular Area (DECCRA), p. 161, and Notes on DECCRA, p. 162")
            (:doc :dec-std-070 :where "Chapter 5, DECCRA, p. 5-169")
            (:doc :dec-vt510-doc :where "DECCRA—Copy Rectangular Area"))
  :notes "The VT420 p. 162 and VT510 Notes on DECCRA invert the top/bottom inequality in their first bullet. Their parameter definitions and STD 070 p. 5-169 require top <= bottom, allowing the multi-line copy tested here. No expectation is taken from the inverted bullet."
  :status :verified-provisional
  :tests ((test :slug :copy :kind :grid
            :steps ((:send (:csi "3;5" #\H) (:text "abcde") (:csi "4;5" #\H) (:text "fghij") (:csi "20;1" #\H))
                    (:send (:csi "3;5;4;9;1;10;30;1$" #\v))
                    (:expect-grid (:row 3 "    abcde") (:row 4 "    fghij")
                                  (:row 10 "                             abcde")
                                  (:row 11 "                             fghij")
                                  (:cursor 20 1))))
          (test :slug :demo :kind :grid :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Copying a block of text to another place")
                           (:csi "3;1" #\H)
                           (:text "The box on the left was drawn; then the terminal was asked to copy it, as")
                           (:csi "4;1" #\H)
                           (:text "a block, onto the dots on the right.")
                           (:csi "6;10" #\H) (:text "+-----+") (:csi "7;10" #\H) (:text "|ABCDE|")
                           (:csi "8;10" #\H) (:text "+-----+")
                           (:csi "6;50" #\H) (:text ".......") (:csi "7;50" #\H) (:text ".......")
                           (:csi "8;50" #\H) (:text ".......")
                           (:csi "11;1" #\H)
                           (:text "Both boxes should look the same, and no dots should be left on the right."))
                    (:send (:csi "20;1" #\H) (:csi "6;10;8;16;1;6;50;1$" #\v))
                    (:expect-grid (:row 6 "         +-----+                                 +-----+")
                                  (:row 7 "         |ABCDE|                                 |ABCDE|")
                                  (:row 8 "         +-----+                                 +-----+")
                                  (:cursor 20 1))
                    (:send (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt420/rectangles/decfra-fills-rectangle :origin :dec-vt420
  :title "DECFRA fills a rectangular area with one character without moving the cursor"
  :description "CSI Pch ; Pt ; Pl ; Pb ; Pr $ x replaces every character position of the rectangle with the character whose code is Pch in the current GL or GR table (32–126 or 160–255; other codes are ignored), using the current graphic rendition; positions outside the rectangle and the cursor position are unchanged."
  :plain-title "Filling a block of the screen with one character"
  :explain "A program can ask the terminal to fill a rectangular block of the screen with one repeated character, such as a shading pattern or the background of a window, by sending a single short request instead of every character."
  :you-should-see "A frame of + - and | characters is filled solid with # signs, from edge to edge and top to bottom. Before the fill, the inside of the frame held rows of dots; any dot still visible, or # signs outside the frame, means the fill missed its rectangle."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.")
  :sequences ((:csi "Pch;Pt;Pl;Pb;Pr$" #\x :name "DECFRA"))
  :area :rectangles :observability (:grid :checksum) :encoding-axis :any :detection :none :level 4
  :sources ((:doc :dec-vt420-doc :where "Chapter 9, Fill Rectangular Area (DECFRA), p. 162 to 163, and Notes on DECFRA, p. 163")
            (:doc :dec-std-070 :where "Chapter 5, DECFRA, p. 5-170")
            (:doc :dec-vt510-doc :where "DECFRA—Fill Rectangular Area"))
  :status :verified-provisional
  :tests ((test :slug :fill :kind :grid
            :steps ((:send (:csi "6;1" #\H) (:text "0123456789ABCDEFGHIJ") (:csi "20;1" #\H))
                    (:send (:csi "42;5;10;7;14$" #\x))
                    (:expect-grid (:row 5 "         *****") (:row 6 "012345678*****EFGHIJ")
                                  (:row 7 "         *****") (:row 8 "") (:cursor 20 1))))
          (test :slug :demo :kind :grid :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Filling a block of the screen with one character")
                           (:csi "3;1" #\H)
                           (:text "The inside of the frame held dots; then the terminal was asked to fill")
                           (:csi "4;1" #\H)
                           (:text "exactly that block with # signs.")
                           (:csi "6;29" #\H) (:text "+") (:repeat 21 (:text "-")) (:text "+")
                           (:csi "7;29" #\H) (:text "|") (:repeat 21 (:text ".")) (:text "|")
                           (:csi "8;29" #\H) (:text "|") (:repeat 21 (:text ".")) (:text "|")
                           (:csi "9;29" #\H) (:text "|") (:repeat 21 (:text ".")) (:text "|")
                           (:csi "10;29" #\H) (:text "+") (:repeat 21 (:text "-")) (:text "+")
                           (:csi "12;1" #\H)
                           (:text "The frame should be solid # inside, with no dots left and no # outside."))
                    (:send (:csi "20;1" #\H) (:csi "35;7;30;9;50$" #\x))
                    (:expect-grid (:row 7 "                            |#####################|")
                                  (:row 9 "                            |#####################|")
                                  (:cursor 20 1))
                    (:send (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt420/rectangles/decera-erases-rectangle :origin :dec-vt420
  :title "DECERA erases a rectangular area to blanks without moving the cursor"
  :description "CSI Pt ; Pl ; Pb ; Pr $ z replaces every character position of the rectangle with a space with no visual attributes; positions outside the rectangle and the cursor position are unchanged."
  :plain-title "Erasing a block of the screen"
  :explain "A program can blank out a rectangular block of the screen, such as the inside of a window, in one request, leaving everything around it as it was. Ordinary erase requests can only clear whole lines or parts of lines."
  :you-should-see "A hollow frame of # signs: a solid block of # signs, 41 columns wide and 5 rows high, was drawn and its middle then erased, so a border of # signs ten columns thick at the sides and one row deep at the top and bottom surrounds a blank middle. If the erase did not happen, the block is still solid; if it hit the wrong place, the blank part is off centre or the border is broken."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.")
  :sequences ((:csi "Pt;Pl;Pb;Pr$" #\z :name "DECERA"))
  :area :rectangles :observability (:grid :checksum) :encoding-axis :any :detection :none :level 4
  :sources ((:doc :dec-vt420-doc :where "Chapter 9, Erase Rectangular Area (DECERA), and Notes on DECERA, p. 164")
            (:doc :dec-std-070 :where "Chapter 5, DECERA, p. 5-171")
            (:doc :dec-vt510-doc :where "DECERA—Erase Rectangular Area"))
  :status :verified-provisional
  :tests ((test :slug :erase :kind :grid
            :steps ((:send (:csi "5;1" #\H) (:text "0123456789ABCDEFGHIJ") (:csi "6;1" #\H) (:text "0123456789ABCDEFGHIJ")
                           (:csi "7;1" #\H) (:text "0123456789ABCDEFGHIJ") (:csi "20;1" #\H))
                    (:send (:csi "5;10;6;14$" #\z))
                    (:expect-grid (:row 5 "012345678     EFGHIJ") (:row 6 "012345678     EFGHIJ")
                                  (:row 7 "0123456789ABCDEFGHIJ") (:cursor 20 1))))
          (test :slug :demo :kind :grid :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Erasing a block of the screen")
                           (:csi "3;1" #\H)
                           (:text "A solid block of # signs was drawn, then the terminal was asked to erase")
                           (:csi "4;1" #\H)
                           (:text "its middle, leaving a border of # all round.")
                           (:csi "6;20" #\H) (:repeat 41 (:text "#")) (:csi "7;20" #\H) (:repeat 41 (:text "#"))
                           (:csi "8;20" #\H) (:repeat 41 (:text "#")) (:csi "9;20" #\H) (:repeat 41 (:text "#"))
                           (:csi "10;20" #\H) (:repeat 41 (:text "#"))
                           (:csi "12;1" #\H)
                           (:text "The block should now be a hollow frame with a blank middle."))
                    (:send (:csi "20;1" #\H) (:csi "7;30;9;50$" #\z))
                    (:expect-grid (:row 6 "                   #########################################")
                                  (:row 8 "                   ##########                     ##########")
                                  (:cursor 20 1))
                    (:send (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt420/rectangles/decsera-skips-protected-cells :origin :dec-vt420
  :title "DECSERA erases only the unprotected characters in a rectangular area"
  :description "CSI Pt ; Pl ; Pb ; Pr $ { replaces with spaces the characters of the rectangle that DECSCA did not mark protected; protected characters keep their values and their protection, and the cursor does not move."
  :plain-title "Erasing a block but keeping protected text"
  :explain "Text can be marked as protected when it is written. A selective block erase then clears a rectangle of the screen but leaves protected text in place, which is how forms keep their labels while the answers typed into them are cleared."
  :you-should-see "Row 8 shows only the words THESE WORDS WERE PROTECTED; the rows of x's on rows 8 and 10 have been erased. The words were written as protected text between unprotected x's, and the whole area was then selectively erased. If the protected words are gone too, protection was ignored; if x's remain, the erase did not happen."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.")
  :sequences ((:csi "Pt;Pl;Pb;Pr$" #\{ :name "DECSERA") (:csi "Ps\"" #\q :name "DECSCA"))
  :area :rectangles :observability (:grid :checksum) :encoding-axis :any :detection :none :level 4
  :assumes (dec-vt220/erase/decsed-skips-protected-cells)
  :sources ((:doc :dec-vt420-doc :where "Chapter 9, Selective Erase Rectangular Area (DECSERA), p. 165, and Notes on DECSERA, p. 166")
            (:doc :dec-std-070 :where "Chapter 5, DECSERA, p. 5-172")
            (:doc :dec-vt510-doc :where "DECSERA—Selective Erase Rectangular Area"))
  :notes "On the checksum route the protected cells are expected with the protection attribute (DECRQCRA adds 4 for a protected cell); the grid route reads characters only."
  :status :verified-provisional
  :tests ((test :slug :selective :kind :grid
            :steps ((:send (:csi "0\"" #\q) (:csi "5;10" #\H) (:text "AAAAA") (:csi "1\"" #\q) (:text "PPPPP")
                           (:csi "0\"" #\q) (:text "AAAAA") (:csi "20;1" #\H))
                    (:send (:csi "5;10;5;24$" #\{))
                    (:expect-grid (:cell 5 10 " ") (:cell 5 11 " ") (:cell 5 12 " ") (:cell 5 13 " ") (:cell 5 14 " ")
                                  (:cell 5 15 "P" :attrs (:protected)) (:cell 5 16 "P" :attrs (:protected))
                                  (:cell 5 17 "P" :attrs (:protected)) (:cell 5 18 "P" :attrs (:protected))
                                  (:cell 5 19 "P" :attrs (:protected))
                                  (:cell 5 20 " ") (:cell 5 21 " ") (:cell 5 22 " ") (:cell 5 23 " ") (:cell 5 24 " ")
                                  (:cursor 20 1)))
            :restore ((:send (:csi "0\"" #\q))))
          (test :slug :demo :kind :grid :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:csi "0\"" #\q))
                    (:send (:csi "1;1" #\H) (:text "Erasing a block but keeping protected text")
                           (:csi "3;1" #\H)
                           (:text "Row 8 had protected words between unprotected x's, and row 10 a line of")
                           (:csi "4;1" #\H)
                           (:text "x's. Then rows 8 to 10 were selectively erased, all the way across.")
                           (:csi "8;10" #\H) (:text "xxxxxxxxxx ") (:csi "1\"" #\q)
                           (:text "THESE WORDS WERE PROTECTED") (:csi "0\"" #\q) (:text " xxxxxxxxxx")
                           (:csi "10;10" #\H) (:text "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx")
                           (:csi "13;1" #\H)
                           (:text "Only the protected words should be left; every x should be gone."))
                    (:send (:csi "20;1" #\H) (:csi "8;1;10;80$" #\{))
                    (:expect-grid (:cell 8 10 " ") (:cell 8 20 " ")
                                  (:cell 8 21 "T" :attrs (:protected)) (:cell 8 46 "D" :attrs (:protected))
                                  (:cell 8 48 " ") (:cell 10 10 " ") (:cell 10 57 " ") (:cursor 20 1))
                    (:send (:csi "22;1" #\H))
                    (:snapshot))
            :restore ((:send (:csi "0\"" #\q))))))

(behaviour :id dec-vt420/rectangles/deccara-changes-attributes :origin :dec-vt420
  :title "DECCARA sets or clears visual attributes in a rectangular area without changing the characters"
  :description "CSI Pt ; Pl ; Pb ; Pr ; Ps… $ r applies the SGR-style attribute changes Ps (0 all off, 1 bold, 4 underline, 5 blink, 7 reverse, 22/24/25/27 off) cumulatively to the character positions of the area; characters, positions outside the area and the current rendition are unchanged."
  :plain-title "Highlighting a block of text that is already on the screen"
  :explain "A program can make text that is already on the screen bold, underlined, blinking or reversed, or turn those effects off, over a rectangular block, without sending the text again. Menus and forms use it to highlight the current choice."
  :you-should-see "Row 8 has THESE ARE REVERSED in reversed colours, with the words around it plain; the sentence was written plain and only the middle words were then highlighted. Row 14 was written blinking, then blinking was cleared only from STEADY: BLINKING flashes on and off while STEADY stays visible. Neither change rewrote the words."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.")
  :sequences ((:csi "Pt;Pl;Pb;Pr;Ps$" #\r :name "DECCARA"))
  :area :rectangles :observability (:grid :checksum) :encoding-axis :any :detection :none :level 4
  :sources ((:doc :dec-vt420-doc :where "Chapter 9, Change Attributes in Rectangular Area (DECCARA), p. 167 to 168, and Notes on DECCARA, p. 169")
            (:doc :dec-std-070 :where "Chapter 5, DECCARA, p. 5-173")
            (:doc :dec-vt510-doc :where "DECCARA—Change Attributes in Rectangular Area"))
  :notes "The scored tests require calibrated checksums or a grid that reports cell attributes. xterm 412 stores blink set by DECCARA on a plain row but the captured text stays steady (zero changed target pixels over four seconds). The demo therefore demonstrates clearing blink from existing blinking text, not successful animation of blink newly set on a plain row; the set-clear-blink case checks attribute state independently."
  :status :verified-provisional
  :tests ((test :slug :set-clear-blink :kind :grid
            :steps ((:send (:csi "5;10" #\H) (:text "AB") (:csi "5;10;5;11;5$" #\r) (:csi "5;11;5;11;25$" #\r))
                    (:via (:checksum (:expect-grid (:cell 5 10 "A" :attrs (:blink)) (:cell 5 11 "B")))
                          (:grid-attributes (:expect-grid (:cell 5 10 "A" :attrs (:blink)) (:cell 5 11 "B" :attrs ()))))))
          (test :slug :bold :kind :grid
            :steps ((:send (:csi "0" #\m) (:csi "5;10" #\H) (:text "ABCDE") (:csi "20;1" #\H))
                    (:send (:csi "5;10;5;12;1$" #\r))
                    (:via (:checksum (:expect-grid (:cell 5 10 "A" :attrs (:bold)) (:cell 5 11 "B" :attrs (:bold))
                                                   (:cell 5 12 "C" :attrs (:bold)) (:cell 5 13 "D") (:cell 5 14 "E")
                                                   (:cursor 20 1)))
                          (:grid-attributes (:expect-grid (:cell 5 10 "A" :attrs (:bold)) (:cell 5 11 "B" :attrs (:bold))
                                                   (:cell 5 12 "C" :attrs (:bold)) (:cell 5 13 "D" :attrs ()) (:cell 5 14 "E" :attrs ())
                                                   (:cursor 20 1))))))
          (test :slug :clear-then-reverse :kind :grid
            :steps ((:send (:csi "1;4" #\m) (:csi "5;10" #\H) (:text "ABCDE") (:csi "0" #\m) (:csi "20;1" #\H))
                    (:send (:csi "5;10;5;14;0;7$" #\r))
                    (:via (:checksum (:expect-grid (:cell 5 10 "A" :attrs (:reverse)) (:cell 5 12 "C" :attrs (:reverse))
                                                   (:cell 5 14 "E" :attrs (:reverse))))
                          (:grid-attributes (:expect-grid (:cell 5 10 "A" :attrs (:reverse)) (:cell 5 12 "C" :attrs (:reverse))
                                                   (:cell 5 14 "E" :attrs (:reverse)))))))
          (test :slug :demo :kind :grid :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:csi "0" #\m))
                    (:send (:csi "1;1" #\H) (:text "Highlighting a block of text that is already on the screen")
                           (:csi "3;1" #\H)
                           (:text "The sentence on row 8 was written plain. Then the terminal was asked to")
                           (:csi "4;1" #\H)
                           (:text "reverse the colours of the block holding the three middle words.")
                           (:csi "8;10" #\H) (:text "These words stay plain, THESE ARE REVERSED, these stay plain.")
                           (:csi "11;1" #\H)
                           (:text "Only THESE ARE REVERSED should be highlighted."))
                    (:send (:csi "20;1" #\H) (:csi "8;34;8;51;7$" #\r))
                    (:via (:checksum (:expect-grid (:cell 8 33 " ") (:cell 8 34 "T" :attrs (:reverse))
                                                   (:cell 8 51 "D" :attrs (:reverse)) (:cell 8 52 ",")))
                          (:grid-attributes (:expect-grid (:cell 8 33 " " :attrs ()) (:cell 8 34 "T" :attrs (:reverse))
                                                   (:cell 8 51 "D" :attrs (:reverse)) (:cell 8 52 "," :attrs ()))))
                    (:send (:csi "14;1" #\H) (:csi "5" #\m) (:text "BLINKING STEADY") (:csi "0" #\m)
                           (:csi "14;10;14;15;25$" #\r)
                           (:csi "17;1" #\H) (:text "Both words blinked; the block operation made only STEADY stop blinking.")
                           (:csi "22;1" #\H))
                    (:snapshot :animation (:frames 41 :interval-ms 100 :period-ms 2000 :region (2 171 48 13)))))))

(behaviour :id dec-vt420/rectangles/decrara-reverses-attributes :origin :dec-vt420
  :title "DECRARA toggles visual attributes in a rectangular area"
  :description "CSI Pt ; Pl ; Pb ; Pr ; Ps… $ t reverses each selected attribute (0 all, 1 bold, 4 underline, 5 blink, 7 reverse video) of every character position in the area: positions that had it lose it and positions that lacked it gain it; characters are unchanged."
  :plain-title "Flipping highlighting on and off over a block of text"
  :explain "A program can flip an effect such as bold or reverse video over a block of the screen: text that had the effect loses it and text that lacked it gains it. It is a quick way to show a selection, and to undo the same flip later."
  :you-should-see "Rows 8 and 10 contain the same sentence, but row 10 has the reverse effect flipped: the outer words are highlighted and REVERSED WORDS is plain. On row 15, STEADY stays visible and BLINKING flashes on and off: blinking was first selected only for STEADY, then flipped over both words, turning it off on the first and on on the second."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.")
  :sequences ((:csi "Pt;Pl;Pb;Pr;Ps$" #\t :name "DECRARA"))
  :area :rectangles :observability (:grid :checksum) :encoding-axis :any :detection :none :level 4
  :sources ((:doc :dec-vt420-doc :where "Chapter 9, Reverse Attributes in Rectangular Area (DECRARA), p. 169 to 170")
            (:doc :dec-std-070 :where "Chapter 5, DECRARA, p. 5-175")
            (:doc :dec-vt510-doc :where "DECRARA—Reverse Attributes in Rectangular Area"))
  :notes "The scored tests require calibrated checksums or a grid that reports cell attributes."
  :status :verified-provisional
  :tests ((test :slug :toggle-blink :kind :grid
            :steps ((:send (:csi "5;10" #\H) (:csi "5" #\m) (:text "A") (:csi "0" #\m) (:text "B") (:csi "5;10;5;11;5$" #\t))
                    (:via (:checksum (:expect-grid (:cell 5 10 "A") (:cell 5 11 "B" :attrs (:blink))))
                          (:grid-attributes (:expect-grid (:cell 5 10 "A" :attrs ()) (:cell 5 11 "B" :attrs (:blink)))))))
          (test :slug :toggle-bold :kind :grid
            :steps ((:send (:csi "5;10" #\H) (:csi "1" #\m) (:text "AB") (:csi "0" #\m) (:text "CD") (:csi "20;1" #\H))
                    (:send (:csi "5;10;5;13;1$" #\t))
                    (:via (:checksum (:expect-grid (:cell 5 10 "A") (:cell 5 11 "B")
                                                   (:cell 5 12 "C" :attrs (:bold)) (:cell 5 13 "D" :attrs (:bold))
                                                   (:cursor 20 1)))
                          (:grid-attributes (:expect-grid (:cell 5 10 "A" :attrs ()) (:cell 5 11 "B" :attrs ())
                                                   (:cell 5 12 "C" :attrs (:bold)) (:cell 5 13 "D" :attrs (:bold))
                                                   (:cursor 20 1))))))
          (test :slug :demo :kind :grid :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:csi "0" #\m))
                    (:send (:csi "1;1" #\H) (:text "Flipping highlighting on and off over a block of text")
                           (:csi "3;1" #\H)
                           (:text "Rows 8 and 10 were written the same way. Then the reverse effect was")
                           (:csi "4;1" #\H)
                           (:text "flipped over the whole sentence on row 10 only.")
                           (:csi "8;10" #\H) (:text "plain words, ") (:csi "7" #\m) (:text "REVERSED WORDS")
                           (:csi "0" #\m) (:text ", plain words")
                           (:csi "10;10" #\H) (:text "plain words, ") (:csi "7" #\m) (:text "REVERSED WORDS")
                           (:csi "0" #\m) (:text ", plain words")
                           (:csi "13;1" #\H)
                           (:text "Row 10 should be the opposite of row 8: highlighted where row 8 is plain."))
                    (:send (:csi "20;1" #\H) (:csi "10;10;10;49;7$" #\t))
                    (:via (:checksum (:expect-grid (:cell 10 10 "p" :attrs (:reverse)) (:cell 10 23 "R")
                                                   (:cell 10 36 "S") (:cell 10 49 "s" :attrs (:reverse))
                                                   (:cell 8 10 "p") (:cell 8 23 "R" :attrs (:reverse))))
                          (:grid-attributes (:expect-grid (:cell 10 10 "p" :attrs (:reverse)) (:cell 10 23 "R" :attrs ())
                                                   (:cell 10 36 "S" :attrs ()) (:cell 10 49 "s" :attrs (:reverse))
                                                   (:cell 8 10 "p" :attrs ()) (:cell 8 23 "R" :attrs (:reverse)))))
                    (:send (:csi "15;1" #\H) (:csi "5" #\m) (:text "STEADY") (:csi "0" #\m) (:text " BLINKING")
                           (:csi "15;1;15;15;5$" #\t) (:csi "22;1" #\H))
                    (:snapshot :animation (:frames 41 :interval-ms 100 :period-ms 2000 :region (44 184 48 13)))))))

(behaviour :id dec-vt420/rectangles/decsace-selects-rectangle-or-stream :origin :dec-vt420
  :title "DECSACE selects whether DECCARA and DECRARA act on the exact rectangle or on the character stream"
  :description "CSI 2 * x makes DECCARA and DECRARA affect every position in the rectangle with the given corners; CSI 0 * x or CSI 1 * x (the default) makes them affect the character stream from the first corner to the second, wrapping through the intervening lines but skipping unoccupied positions."
  :plain-title "Highlighting a rectangle or a run of text"
  :explain "When a program highlights a block of text that is already on the screen, it can choose between an exact rectangle, as for a table column, and a run of text from one position to another that wraps from line to line, as for a selected passage of prose."
  :you-should-see "Two blocks of three rows of letters, the left one higher up than the right one. In the left block a rectangle in the middle, the same width on all three rows, is in reverse video. In the right block the reverse video starts in the middle of the first row, covers the whole second row, and stops in the middle of the third row, like a selected passage. If both blocks show a rectangle, or both a passage, the choice was ignored."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.")
  :sequences ((:csi "Ps*" #\x :name "DECSACE") (:csi "Pt;Pl;Pb;Pr;Ps$" #\r :name "DECCARA"))
  :area :rectangles :observability (:grid :checksum) :encoding-axis :any :detection :none :level 4
  :sources ((:doc :dec-vt420-doc :where "Chapter 9, Select Attribute Change Extent (DECSACE), p. 166 to 167")
            (:doc :dec-std-070 :where "Chapter 5, DECSACE, p. 5-177 to 5-178")
            (:doc :dec-vt510-doc :where "DECSACE—Select Attribute Change Extent")
            (:doc :ctlseqs :where "CSI Ps * x, Select Attribute Change Extent (DECSACE)"))
  :notes "STD 070, DECSACE, p. 5-177 to 5-178, distinguishes unoccupied positions from drawn spaces: stream mode skips the former; rectangle mode converts them to affected blanks. The tests draw every cell they check. The scored tests require calibrated checksums or a grid that reports cell attributes."
  :status :verified-provisional
  :tests ((test :slug :rectangle :kind :grid
            :steps ((:send (:csi "5;1" #\H) (:text "ABCDEFGHIJ") (:csi "6;1" #\H) (:text "ABCDEFGHIJ"))
                    (:send (:csi "2*" #\x) (:csi "5;4;6;6;1$" #\r))
                    (:via (:checksum (:expect-grid (:cell 5 4 "D" :attrs (:bold)) (:cell 5 6 "F" :attrs (:bold))
                                                   (:cell 5 8 "H") (:cell 6 2 "B") (:cell 6 5 "E" :attrs (:bold))))
                          (:grid-attributes (:expect-grid (:cell 5 4 "D" :attrs (:bold)) (:cell 5 6 "F" :attrs (:bold))
                                                   (:cell 5 8 "H" :attrs ()) (:cell 6 2 "B" :attrs ()) (:cell 6 5 "E" :attrs (:bold))))))
            :restore ((:send (:csi "0*" #\x))))
          (test :slug :stream :kind :grid
            :steps ((:send (:csi "5;1" #\H) (:text "ABCDEFGHIJ") (:csi "6;1" #\H) (:text "ABCDEFGHIJ"))
                    (:send (:csi "0*" #\x) (:csi "5;4;6;6;1$" #\r))
                    (:via (:checksum (:expect-grid (:cell 5 3 "C") (:cell 5 4 "D" :attrs (:bold))
                                                   (:cell 5 8 "H" :attrs (:bold)) (:cell 6 2 "B" :attrs (:bold))
                                                   (:cell 6 6 "F" :attrs (:bold)) (:cell 6 7 "G")))
                          (:grid-attributes (:expect-grid (:cell 5 3 "C" :attrs ()) (:cell 5 4 "D" :attrs (:bold))
                                                   (:cell 5 8 "H" :attrs (:bold)) (:cell 6 2 "B" :attrs (:bold))
                                                   (:cell 6 6 "F" :attrs (:bold)) (:cell 6 7 "G" :attrs ()))))))
          (test :slug :demo :kind :grid :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H) (:csi "0" #\m))
                    (:send (:csi "1;1" #\H) (:text "Highlighting a rectangle or a run of text")
                           (:csi "3;1" #\H)
                           (:text "The same highlight request, from the 6th letter of the top row to the")
                           (:csi "4;1" #\H)
                           (:text "15th of the bottom row, went to each block: left as a rectangle, right")
                           (:csi "5;1" #\H)
                           (:text "as a run of text.")
                           (:csi "7;5" #\H) (:text "abcdefghijklmnopqrst") (:csi "11;45" #\H) (:text "abcdefghijklmnopqrst")
                           (:csi "8;5" #\H) (:text "abcdefghijklmnopqrst") (:csi "12;45" #\H) (:text "abcdefghijklmnopqrst")
                           (:csi "9;5" #\H) (:text "abcdefghijklmnopqrst") (:csi "13;45" #\H) (:text "abcdefghijklmnopqrst")
                           (:csi "15;1" #\H)
                           (:text "Left: a reversed rectangle. Right: reversed from mid top row to mid bottom."))
                    (:send (:csi "2*" #\x) (:csi "7;10;9;19;7$" #\r) (:csi "0*" #\x) (:csi "11;50;13;59;7$" #\r))
                    (:via (:checksum (:expect-grid (:cell 8 7 "c") (:cell 8 12 "h" :attrs (:reverse))
                                                   (:cell 11 46 "b") (:cell 12 46 "b" :attrs (:reverse))
                                                   (:cell 13 62 "r")))
                          (:grid-attributes (:expect-grid (:cell 8 7 "c" :attrs ()) (:cell 8 12 "h" :attrs (:reverse))
                                                   (:cell 11 46 "b" :attrs ()) (:cell 12 46 "b" :attrs (:reverse))
                                                   (:cell 13 62 "r" :attrs ()))))
                    (:send (:csi "22;1" #\H))
                    (:snapshot))
            :restore ((:send (:csi "0*" #\x))))))
