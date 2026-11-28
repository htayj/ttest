(behaviour :id dec-vt100/charset/special-graphics-draws-lines :origin :dec-vt100
  :title "The DEC special graphics set shows j k l m n q t u v w x as line-drawing pieces"
  :description "With the special graphics set designated (ESC ( 0) and invoked, the lowercase letters j k l m n q t u v w x are shown as box-drawing pieces: corners ┘ ┐ ┌ └, crossing ┼, horizontal line ─, tees ├ ┤ ┴ ┬ and vertical line │."
  :plain-title "Drawing boxes with the line-drawing characters"
  :explain "DEC terminals have a line-drawing character set. After switching to it, some lowercase letters appear as pieces of lines and corners, which programs use to draw boxes, menus and tables. A terminal that gets the mapping wrong draws broken frames or plain letters."
  :you-should-see "A closed rectangular frame with a vertical divider down its middle and a crossing where a horizontal divider meets it, drawn with continuous lines and corners. Below it, the eleven letters j k l m n q t u v w x are each followed by the piece they stand for. When the set is not supported, the frame shows as plain letters such as lqqqk and x."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:esc "(0" :name "SCS"))
  :area :charset :observability (:grid :glyph) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.1, Table 3-9 Special Graphics Characters")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, SCS (ESC ( 0: Special Graphics)")
            (:doc :dec-std-070 :where "Appendix A, VT52 Emulation, Table 2 Special Character and Line Drawing Set"))
  :notes "Glyph-level: only the grid route can read it. A checksum reports the character code (l), not the glyph (┌), so xterm through DECRQCRA is unobservable here; how SCS and the shifts designate and invoke sets is ecma-35's. For the scored tests, the glyph route compares the drawn cells, pixel for pixel, with the terminal's own rendering of the expected reading and any declared wrong readings in the same capture; it reads appearance, not stored contents."
  :status :verified-provisional
  :tests ((test :slug :line-pieces :kind :screen
            :steps ((:send (:csi "3;1" #\H) (:esc "(0") (:text "jklmnqtuvwx") (:esc "(B"))
                    (:via (:grid (:expect-grid (:row 3 "┘┐┌└┼─├┤┴┬│")))
                          (:glyph (:expect-glyph (:row 3 "┘┐┌└┼─├┤┴┬│" :versus ("jklmnqtuvwx") :about :visible :written-once t)))))
            :restore ((:send (:esc "(B"))))
          (test :slug :ascii-unaffected :kind :screen
            :steps ((:send (:csi "3;1" #\H) (:esc "(0") (:text "ABC") (:esc "(B"))
                    (:via (:grid (:expect-grid (:row 3 "ABC")))
                          (:glyph (:expect-glyph (:row 3 "ABC" :versus () :about :visible :written-once t)))))
            :restore ((:send (:esc "(B"))))
          (test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Drawing boxes with the line-drawing characters")
                           (:csi "3;1" #\H) (:text "The frame below was drawn with letters while the line-drawing set was on.")
                           (:esc "(0")
                           (:csi "5;10" #\H) (:text "l") (:repeat 19 (:text "q")) (:text "w") (:repeat 19 (:text "q")) (:text "k")
                           (:csi "6;10" #\H) (:text "x") (:csi "6;30" #\H) (:text "x") (:csi "6;50" #\H) (:text "x")
                           (:csi "7;10" #\H) (:text "t") (:repeat 19 (:text "q")) (:text "n") (:repeat 19 (:text "q")) (:text "u")
                           (:csi "8;10" #\H) (:text "x") (:csi "8;30" #\H) (:text "x") (:csi "8;50" #\H) (:text "x")
                           (:csi "9;10" #\H) (:text "m") (:repeat 19 (:text "q")) (:text "v") (:repeat 19 (:text "q")) (:text "j")
                           (:esc "(B")
                           (:csi "11;1" #\H) (:text "Each letter followed by the piece it stands for in the line-drawing set:")
                           (:csi "12;1" #\H)
                           (:text "j ") (:esc "(0") (:text "j") (:esc "(B") (:text "  k ") (:esc "(0") (:text "k") (:esc "(B")
                           (:text "  l ") (:esc "(0") (:text "l") (:esc "(B") (:text "  m ") (:esc "(0") (:text "m") (:esc "(B")
                           (:text "  n ") (:esc "(0") (:text "n") (:esc "(B") (:text "  q ") (:esc "(0") (:text "q") (:esc "(B")
                           (:text "  t ") (:esc "(0") (:text "t") (:esc "(B") (:text "  u ") (:esc "(0") (:text "u") (:esc "(B")
                           (:text "  v ") (:esc "(0") (:text "v") (:esc "(B") (:text "  w ") (:esc "(0") (:text "w") (:esc "(B")
                           (:text "  x ") (:esc "(0") (:text "x") (:esc "(B")
                           (:csi "14;1" #\H))
                    (:expect-cursor 14 1)
                    (:expect-grid (:cell 5 10 "┌") (:cell 5 30 "┬") (:cell 5 50 "┐") (:cell 7 30 "┼") (:cell 9 50 "┘")
                                  (:cell 7 10 "├") (:cell 7 50 "┤") (:cell 9 30 "┴") (:cell 6 10 "│") (:cell 5 11 "─"))
                    (:snapshot))
            :restore ((:send (:esc "(B"))))))

(behaviour :id dec-vt100/charset/scs-uk-set-shows-pound :origin :dec-vt100
  :title "The United Kingdom set shows # as the pound sign"
  :description "With the United Kingdom set designated (ESC ( A) and invoked, the character code for # is shown as £; every other character is the same as in ASCII."
  :plain-title "The British character set shows a pound sign for #"
  :explain "The VT100 has a British variant of its character set, which is ASCII with one change: the # key and code show the pound sign £. British users and programs written for them select it so that prices come out right."
  :you-should-see "Row 6 reads \"£1ABC\": the line was written with the British set selected, using # for the pound sign, and the letters ABC look the same as in ordinary text. When the set is not supported, it reads \"#1ABC\"."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:esc "(A" :name "SCS"))
  :area :charset :observability (:grid :glyph) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, SCS (ESC ( A: United Kingdom Set)")
            (:doc :vt102-ug :where "Chapter 5, 5.5.2.16 Character Sets and Selection"))
  :notes "Glyph-level: the grid route only (a checksum reads the code of #). The VT100 User Guide's Table 3-9 heading treats the US and UK sets as differing only in the # position. For the scored and demo tests, the glyph route compares the drawn cells, pixel for pixel, with the terminal's own rendering of the expected reading and any declared wrong readings in the same capture; it reads appearance, not stored contents. The demo's trial line has no spaces and uses only characters in the reviewed pinned-font atlas (# 1 A B C £), because a glyph row is compared as one unbroken run of cells against both this terminal's drawing and the pinned font; its picture is the capture the glyph route takes of the authored screen before it adds any comparison rows."
  :status :verified-provisional
  :tests ((test :slug :pound :kind :screen
            :steps ((:send (:csi "3;1" #\H) (:esc "(A") (:text "#1#") (:esc "(B"))
                    (:via (:grid (:expect-grid (:row 3 "£1£")))
                          (:glyph (:expect-glyph (:row 3 "£1£" :versus ("#1#") :about :visible :written-once t)))))
            :restore ((:send (:esc "(B"))))
          (test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "The British character set shows a pound sign for #")
                           (:csi "3;1" #\H) (:text "The next line was written with the British (United Kingdom) set selected,")
                           (:csi "4;1" #\H) (:text "using # for the pound sign. It should read: (pound sign)1ABC")
                           (:csi "6;1" #\H) (:esc "(A") (:text "#1ABC") (:esc "(B")
                           (:csi "9;1" #\H))
                    (:expect-cursor 9 1)
                    (:via (:grid (:expect-grid (:row 6 "£1ABC")))
                          (:glyph (:expect-glyph (:row 6 "£1ABC" :versus ("#1ABC") :about :visible :written-once t)))))
            :restore ((:send (:esc "(B"))))))
