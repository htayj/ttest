(behaviour :id dec-vt100/sgr/sgr-attributes-combine :origin :dec-vt100
  :title "SGR bold, underline, blink and reverse are independent and combine"
  :description "With the Advanced Video Option installed, SGR 1, 4, 5 and 7 each turn on one attribute without turning off the others, whether they arrive in one SGR or several; characters written afterwards carry every attribute turned on."
  :plain-title "Text styles add up"
  :explain "With the Advanced Video Option fitted, bold, underline, blinking and reverse video are separate switches. Turning one on does not turn another off, so a program can show a word both bold and underlined. The base VT100 without that add-on cannot display these combinations."
  :you-should-see "Row 6 shows ALL bold, underlined and reversed, flashing on and off. Row 8 shows BU bold and underlined, switched on one after the other, and staying steady. If styles replace each other rather than adding up, one or more of these effects is missing."
  :exemplar (:system :xterm-102 :stand-in t
             :caveat "The terminal-simulator VT100 has no Advanced Video Option and cannot blink text or combine these attributes. xterm identifying as a VT102 stands in to demonstrate them: a modern reimplementation, not DEC firmware.")
  :sequences ((:csi "Ps;…" #\m :name "SGR"))
  :area :sgr :observability (:grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, SGR (all following characters are rendered according to the parameters until the next SGR)")
            (:doc :vt100-ug :where "Chapter 4, Advanced Video Option (all attributes available at the same time)")
            (:doc :dec-std-070 :where "Chapter 5, SELECT GRAPHIC RENDITION (SGR)"))
  :notes "The scored tests need calibrated checksums or a grid backend that exposes cell attributes."
  :status :verified-provisional
  :tests ((test :slug :one-sgr :kind :screen
            :steps ((:send (:csi "3;1" #\H) (:csi "1;4;5;7" #\m) (:text "A") (:csi "0" #\m))
                    (:via (:checksum (:expect-grid (:cell 3 1 "A" :attrs (:bold :underline :blink :reverse))))
                          (:grid-attributes (:expect-grid (:cell 3 1 "A" :attrs (:bold :underline :blink :reverse)))))))
          (test :slug :separate-sgrs :kind :screen
            :steps ((:send (:csi "3;1" #\H) (:csi "1" #\m) (:csi "4" #\m) (:text "B") (:csi "0" #\m))
                    (:via (:checksum (:expect-grid (:cell 3 1 "B" :attrs (:bold :underline))))
                          (:grid-attributes (:expect-grid (:cell 3 1 "B" :attrs (:bold :underline)))))))
          (test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Text styles add up")
                           (:csi "3;1" #\H) (:text "Bold, underline, blink and reverse video are separate switches.")
                           (:csi "6;1" #\H) (:text "all four switched on at once     -> ")
                           (:csi "8;1" #\H) (:text "bold, then underline switched on -> "))
                    (:send (:csi "6;37" #\H) (:csi "1;4;5;7" #\m) (:text "ALL") (:csi "0" #\m)
                           (:csi "8;37" #\H) (:csi "1" #\m) (:csi "4" #\m) (:text "BU") (:csi "0" #\m))
                    (:expect-cursor 8 39)
                    (:expect-grid (:cell 6 37 "A" :attrs (:bold :underline :blink :reverse))
                                  (:cell 8 37 "B" :attrs (:bold :underline)))
                    (:send (:csi "12;1" #\H))
                    (:snapshot :animation (:frames 41 :interval-ms 100 :period-ms 2000 :region (218 67 18 13)))))))

(behaviour :id dec-vt100/sgr/sgr-persists-across-cursor-moves :origin :dec-vt100
  :title "The graphic rendition stays in force across cursor movement"
  :description "Attributes set by SGR apply to every character written until the next SGR, including characters written after CUP, CR or LF."
  :plain-title "A text style stays on when the cursor moves"
  :explain "Once a style such as reverse video is on, every character written gets it until the program switches it off, even after the cursor jumps elsewhere or starts a new line. Programs that draw a highlighted block line by line depend on not having to repeat the style each time."
  :you-should-see "The words one, two and three are all in reverse video: reverse video was switched on once before one, and the cursor then jumped to row 8 for two and started a new line for three. When the style is dropped on a cursor move, two or three comes out in ordinary letters."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:csi "7" #\m :name "SGR") (:csi "Pl;Pc" #\H :name "CUP"))
  :area :sgr :observability (:grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, SGR (all following characters are rendered according to the parameters until the next occurrence of SGR)")
            (:doc :dec-std-070 :where "Chapter 5, SELECT GRAPHIC RENDITION (SGR)"))
  :notes "The scored tests need calibrated checksums or a grid backend that exposes cell attributes."
  :status :verified-provisional
  :tests ((test :slug :after-cup :kind :screen
            :steps ((:send (:csi "3;1" #\H) (:csi "7" #\m) (:text "A") (:csi "5;10" #\H) (:text "B") (:csi "0" #\m))
                    (:via (:checksum (:expect-grid (:cell 3 1 "A" :attrs (:reverse)) (:cell 5 10 "B" :attrs (:reverse))))
                          (:grid-attributes (:expect-grid (:cell 3 1 "A" :attrs (:reverse)) (:cell 5 10 "B" :attrs (:reverse)))))))
          (test :slug :after-cr-lf :kind :screen
            :steps ((:send (:csi "3;5" #\H) (:csi "7" #\m) (:text "A") (:c0 :cr :lf) (:text "C") (:csi "0" #\m))
                    (:via (:checksum (:expect-grid (:cell 4 1 "C" :attrs (:reverse))))
                          (:grid-attributes (:expect-grid (:cell 4 1 "C" :attrs (:reverse)))))))
          (test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "A text style stays on when the cursor moves")
                           (:csi "3;1" #\H) (:text "Reverse video was switched on once, before \"one\". The cursor then jumped")
                           (:csi "4;1" #\H) (:text "to row 8 for \"two\" and started a new line for \"three\". All three words")
                           (:csi "5;1" #\H) (:text "should be in reverse video."))
                    (:send (:csi "7;20" #\H) (:csi "7" #\m) (:text "one") (:csi "8;20" #\H) (:text "two")
                           (:c0 :cr :lf) (:text "three") (:csi "0" #\m))
                    (:expect-cursor 9 6)
                    (:expect-grid (:cell 7 20 "o" :attrs (:reverse)) (:cell 8 20 "t" :attrs (:reverse)) (:cell 9 1 "t" :attrs (:reverse)))
                    (:send (:csi "12;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt100/sgr/erase-leaves-cells-unattributed :origin :dec-vt100
  :title "ED and EL erase to blank cells with no attributes"
  :description "Cells erased by ED or EL become blanks with the empty rendition, whatever SGR attributes are current when the erase is done."
  :plain-title "Erasing leaves plain blanks, whatever the style"
  :explain "When part of the screen is erased while a style such as reverse video is on, the erased area becomes ordinary empty space, not a bar of reversed blanks. Programs that erase a line while highlighting is on rely on not leaving coloured bars behind."
  :you-should-see "Rows 6 and 8 each show the word keep followed by empty space: the rest of each row was erased (with an erase-line and an erase-display command) while reverse video was on. When erasing uses the current style, the erased part shows as a long light bar."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:csi "Ps" #\K :name "EL") (:csi "Ps" #\J :name "ED") (:csi "7" #\m :name "SGR"))
  :area :sgr :observability (:grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :dec-std-070 :where "Chapter 5, ERASE IN DISPLAY (ED), Description (erased positions get the empty character, the empty rendition and the empty character attribute)")
            (:doc :dec-std-070 :where "Chapter 5, ERASE IN LINE (EL)"))
  :notes "The VT100 User Guide does not say what rendition erased cells get; DEC STD 070 does. Many emulators fill erased cells with the current background colour (xterm's backgroundColorErase); that changes colour, not the reverse attribute, so it does not conflict with this rule. The scored tests need calibrated checksums or a grid backend that exposes cell attributes."
  :status :verified-provisional
  :tests ((test :slug :el :kind :screen
            :steps ((:send (:csi "3;1" #\H) (:text "ABCDEF") (:csi "3;3" #\H) (:csi "7" #\m) (:csi "0" #\K) (:csi "0" #\m))
                    (:via (:checksum (:expect-grid (:cell 3 2 "B") (:cell 3 3 " " :attrs ()) (:cell 3 4 " " :attrs ())))
                          (:grid-attributes (:expect-grid (:cell 3 2 "B") (:cell 3 3 " " :attrs ()) (:cell 3 4 " " :attrs ()))))))
          (test :slug :ed :kind :screen
            :steps ((:send (:csi "3;1" #\H) (:text "ABCDEF") (:csi "3;3" #\H) (:csi "7" #\m) (:csi "0" #\J) (:csi "0" #\m))
                    (:via (:checksum (:expect-grid (:cell 3 2 "B") (:cell 3 3 " " :attrs ()) (:cell 4 1 " " :attrs ())))
                          (:grid-attributes (:expect-grid (:cell 3 2 "B") (:cell 3 3 " " :attrs ()) (:cell 4 1 " " :attrs ()))))))
          (test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "6;1" #\H) (:text "keep") (:repeat 70 (:text "x"))
                           (:csi "8;1" #\H) (:text "keep") (:repeat 70 (:text "x")))
                    (:send (:csi "6;5" #\H) (:csi "7" #\m) (:csi "0" #\K) (:csi "0" #\m)
                           (:csi "8;5" #\H) (:csi "7" #\m) (:csi "0" #\J) (:csi "0" #\m))
                    (:expect-cursor 8 5)
                    (:send (:csi "1;1" #\H) (:text "Erasing leaves plain blanks, whatever the style")
                           (:csi "3;1" #\H) (:text "Rows 6 and 8 were full of x's. After \"keep\", the rest of row 6 was erased")
                           (:csi "4;1" #\H) (:text "by erase-line and everything from row 8 on by erase-display, both with")
                           (:csi "5;1" #\H) (:text "reverse video on. The erased space must be plain, not a light bar."))
                    (:expect-grid (:cell 6 4 "p") (:cell 6 5 " ") (:cell 8 5 " ") (:cell 10 1 " "))
                    (:send (:csi "1;60" #\H))
                    (:snapshot)))))
