(behaviour :id dec-vt100/rendering/decscnm-reverses-screen :origin :dec-vt100 :level 1
  :title "Reversing the screen colours"
  :description "Screen reversal exchanges the foreground and background for the whole page. This demo draws NORMAL COLOURS and then reverses the screen."
  :plain-title "Reversing the screen colours"
  :explain "Screen reversal exchanges the foreground and background for the whole page. This demo draws NORMAL COLOURS and then reverses the screen."
  :you-should-see "The page has a light background and dark letters, including NORMAL COLOURS on row 6. The dark default background should have become light across the entire page."
  :exemplar (:system :xterm-102 :stand-in t
             :caveat "Xterm stand-in on an owned display, not DEC firmware. Diagnostic evidence does not establish hardware conformance.")
  :sequences ((:csi "?5" #\h :name "DECSCNM"))
  :area :rendering :observability (:pixels) :encoding-axis :any :detection :none
  :sources ((:doc :vt100-ug :where "Chapter 3, Control Sequences, DECSCNM; Tables 3-6, 3-7 and 3-8"))
  :status :draft
  :notes "Pixel-only draft; no approved baseline. Missing pixel observer or baseline is not a conformance pass. Existing state tests and failures are untouched. Xterm black/white palette is fixed by the admitted adapter; not physical phosphor proof."
  :tests ((test :slug :scored :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:text "Reversing the screen colours"))
                    (:send (:csi "6;1" #\H) (:text "NORMAL COLOURS") (:csi "?5" #\h) (:csi "?25" #\l))
                    (:expect-golden :name "appearance" :region (:cells 1 1 24 80) :method :rgba-exact)
                    (:snapshot :name "appearance"))
            :restore ((:send (:csi "?5" #\l) (:csi "?25" #\h))))
          (test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:text "Reversing the screen colours"))
                    (:send (:csi "6;1" #\H) (:text "NORMAL COLOURS") (:csi "?5" #\h) (:csi "?25" #\l))
                    (:expect-golden :name "appearance" :region (:cells 1 1 24 80) :method :rgba-exact)
                    (:snapshot :name "appearance"))
            :restore ((:send (:csi "?5" #\l) (:csi "?25" #\h))))))

(behaviour :id dec-vt100/rendering/decdwl-doubles-glyph-width :origin :dec-vt100 :level 1
  :title "A line of wider letters"
  :description "The same ABCDEFGH text is drawn on two rows. The lower row uses double-width letters; its height stays unchanged."
  :plain-title "A line of wider letters"
  :explain "The same ABCDEFGH text is drawn on two rows. The lower row uses double-width letters; its height stays unchanged."
  :you-should-see "ABCDEFGH on row 6 is normal width. ABCDEFGH on row 8 is twice as wide and the same height, beginning at the same left edge."
  :exemplar (:system :xterm-102 :stand-in t
             :caveat "Xterm stand-in on an owned display, not DEC firmware. Diagnostic evidence does not establish hardware conformance.")
  :sequences ((:esc "#6" :name "DECDWL"))
  :area :rendering :observability (:pixels :glyph-scaled) :encoding-axis :any :detection :none
  :sources ((:doc :vt100-ug :where "Chapter 3, Control Sequences, DECDWL; Tables 3-6, 3-7 and 3-8"))
  :status :draft
  :notes "Pixel-only draft; no approved baseline. Missing pixel observer or baseline is not a conformance pass. Existing state tests and failures are untouched. Separate from usable-width/CPR rules; known xterm DECDWL clamp failures remain."
  :tests ((test :slug :scored :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:text "A line of wider letters"))
                    (:send (:csi "6;1" #\H) (:text "ABCDEFGH") (:csi "8;1" #\H) (:esc "#6") (:text "ABCDEFGH") (:csi "?25" #\l))
                    (:expect-golden :name "appearance" :region (:cells 5 1 12 70) :method :rgba-exact)
                    (:snapshot :name "appearance"))
            :restore ((:send (:csi "8;1" #\H) (:esc "#5") (:csi "?25" #\h))))
          (test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:text "A line of wider letters"))
                    (:send (:csi "6;1" #\H) (:text "ABCDEFGH") (:csi "8;1" #\H) (:esc "#6") (:text "ABCDEFGH") (:csi "?25" #\l))
                    (:expect-golden :name "appearance" :region (:cells 5 1 12 70) :method :rgba-exact)
                    (:snapshot :name "appearance"))
            :restore ((:send (:csi "8;1" #\H) (:esc "#5") (:csi "?25" #\h))))
          (test :slug :glyph :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:text "A line of wider letters"))
                    (:send (:csi "6;1" #\H) (:text "ABCDEFGH") (:csi "8;1" #\H) (:esc "#6") (:text "ABCDEFGH"))
                    (:via (:glyph-scaled
                           (:expect-glyph (:block ((:row 6 "ABCDEFGH") (:row 7 "") (:row 8 "ABCDEFGH" :scale :double-width))
                                           :versus (:single :spaced) :about :visible :attribute-before-write t)))))
            :restore ((:send (:csi "8;1" #\H) (:esc "#5"))))))

(behaviour :id dec-vt100/rendering/decdhl-draws-two-halves :origin :dec-vt100 :level 1
  :title "Two rows make one tall line"
  :description "A top half and bottom half of the same letters are written on adjacent rows. Together they form letters twice the normal height and width."
  :plain-title "Two rows make one tall line"
  :explain "A top half and bottom half of the same letters are written on adjacent rows. Together they form letters twice the normal height and width."
  :you-should-see "Normal ABCDEFGH sits on row 6. Rows 8 and 9 join into one tall, wide ABCDEFGH without a mismatched or repeated half."
  :exemplar (:system :xterm-102 :stand-in t
             :caveat "Xterm stand-in on an owned display, not DEC firmware. Diagnostic evidence does not establish hardware conformance.")
  :sequences ((:esc "#3" :name "DECDHL") (:esc "#4" :name "DECDHL"))
  :area :rendering :observability (:pixels :glyph-scaled) :encoding-axis :any :detection :none
  :sources ((:doc :vt100-ug :where "Chapter 3, Control Sequences, DECDHL; Tables 3-6, 3-7 and 3-8"))
  :status :draft
  :notes "Pixel-only draft; no approved baseline. Missing pixel observer or baseline is not a conformance pass. Existing state tests and failures are untouched. Identical text in adjacent paired halves. Known DECDHL CPR failures are preserved."
  :tests ((test :slug :scored :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:text "Two rows make one tall line"))
                    (:send (:csi "6;1" #\H) (:text "ABCDEFGH") (:csi "8;1" #\H) (:esc "#3") (:text "ABCDEFGH") (:csi "9;1" #\H) (:esc "#4") (:text "ABCDEFGH") (:csi "?25" #\l))
                    (:expect-golden :name "appearance" :region (:cells 5 1 12 70) :method :rgba-exact)
                    (:snapshot :name "appearance"))
            :restore ((:send (:csi "8;1" #\H) (:esc "#5") (:csi "9;1" #\H) (:esc "#5") (:csi "?25" #\h))))
          (test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:text "Two rows make one tall line"))
                    (:send (:csi "6;1" #\H) (:text "ABCDEFGH") (:csi "8;1" #\H) (:esc "#3") (:text "ABCDEFGH") (:csi "9;1" #\H) (:esc "#4") (:text "ABCDEFGH") (:csi "?25" #\l))
                    (:expect-golden :name "appearance" :region (:cells 5 1 12 70) :method :rgba-exact)
                    (:snapshot :name "appearance"))
            :restore ((:send (:csi "8;1" #\H) (:esc "#5") (:csi "9;1" #\H) (:esc "#5") (:csi "?25" #\h))))
          (test :slug :glyph :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:text "Two rows make one tall line"))
                    (:send (:csi "6;1" #\H) (:text "ABCDEFGH") (:csi "8;1" #\H) (:esc "#3") (:text "ABCDEFGH")
                           (:csi "9;1" #\H) (:esc "#4") (:text "ABCDEFGH"))
                    (:via (:glyph-scaled
                           (:expect-glyph (:block ((:row 6 "ABCDEFGH") (:row 7 "") (:row 8 "ABCDEFGH" :scale :top)
                                                   (:row 9 "ABCDEFGH" :scale :bottom))
                                           :versus (:single :spaced) :about :visible :attribute-before-write t)))))
            :restore ((:send (:csi "8;1" #\H) (:esc "#5") (:csi "9;1" #\H) (:esc "#5"))))))

(behaviour :id dec-vt100/rendering/decswl-draws-single-width-again :origin :dec-vt100 :level 1
  :title "A wide line drawn at normal width again"
  :description "BIG is written on a double-width row 5. DECSWL then makes the row single width again and Z is written at column 30. The picture must show BIG and Z in normal-width letters."
  :plain-title "A wide line drawn at normal width again"
  :explain "Row 5 is first made double width and BIG is written on it. The row is then switched back to single width and a Z is written at column 30. The letters already on the row and the new Z should now be drawn at normal width."
  :you-should-see "BIG at normal width at the left edge of row 5, and a normal-width Z at column 30 of the same row. A Z twice as wide, about halfway across the screen, means the row stayed wide."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Xterm stand-in on an owned display, not DEC firmware. Diagnostic evidence does not establish hardware conformance.")
  :sequences ((:esc "#5" :name "DECSWL") (:esc "#6" :name "DECDWL"))
  :area :rendering :observability (:glyph-scaled) :encoding-axis :any :detection :none
  :sources ((:doc :vt100-ug :where "Chapter 3, Control Sequences, DECSWL and DECDWL"))
  :status :draft
  :notes "Pixel-only draft for the scaled glyph route. The picture of row 5 as double width is checked in the same instance before DECSWL; a Z written after DECSWL separates a redrawn row from one that stayed wide. Not a CPR claim; dec-vt100/lines CPR behaviours are separate."
  :tests ((test :slug :glyph :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "5;1" #\H) (:esc "#6") (:text "BIG"))
                    (:via (:glyph-scaled
                           (:witness-glyph (:row 5 "BIG" :scale :double-width))
                           (:send (:csi "5;1" #\H) (:esc "#5") (:csi "5;30" #\H) (:text "Z"))
                           (:expect-glyph (:row 5 :spans ((1 "BIG") (30 "Z")) :scale :single
                                           :versus (:stayed-wide) :about :visible))))))
          (test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:text "A wide line drawn at normal width again"))
                    (:send (:csi "5;1" #\H) (:esc "#6") (:text "BIG") (:csi "5;1" #\H) (:esc "#5")
                           (:csi "5;30" #\H) (:text "Z") (:csi "?25" #\l))
                    (:expect-golden :name "appearance" :region (:cells 4 1 6 80) :method :rgba-exact)
                    (:snapshot :name "appearance"))
            :restore ((:send (:csi "?25" #\h))))))

(behaviour :id dec-vt100/rendering/erase-draws-single-width-again :origin :dec-vt100 :level 1
  :title "An erased wide line drawn at normal width again"
  :description "WIDE is written on a double-width row 5. ED then erases the whole row, BIG is written at its start and Z at column 30. The picture must show BIG and Z in normal-width letters."
  :plain-title "An erased wide line drawn at normal width again"
  :explain "Row 5 is first made double width and WIDE is written on it. The screen, or the part from row 4 down, is then erased, which returns every completely erased line to single width. BIG and a Z at column 30 written afterwards should be drawn at normal width."
  :you-should-see "BIG at normal width at the left edge of row 5, and a normal-width Z at column 30 of the same row. Wide letters on row 5 mean the erase did not return the line to single width."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Xterm stand-in on an owned display, not DEC firmware. Diagnostic evidence does not establish hardware conformance.")
  :sequences ((:csi "Ps" #\J :name "ED") (:esc "#6" :name "DECDWL"))
  :area :rendering :observability (:glyph-scaled) :encoding-axis :any :detection :none
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, ED (any complete line erased by this sequence will return that line to single width mode)"))
  :status :draft
  :notes "Pixel-only draft for the scaled glyph route, separate from the verified CPR behaviour dec-vt100/lines/erase-restores-single-width. The double-width picture of WIDE is checked in the same instance before the erase. Erasure of the old letters is not claimed."
  :tests ((test :slug :ed-two :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "5;1" #\H) (:esc "#6") (:text "WIDE"))
                    (:via (:glyph-scaled
                           (:witness-glyph (:row 5 "WIDE" :scale :double-width))
                           (:send (:csi "2" #\J) (:csi "5;1" #\H) (:text "BIG") (:csi "5;30" #\H) (:text "Z"))
                           (:expect-glyph (:row 5 :spans ((1 "BIG") (30 "Z")) :scale :single
                                           :versus (:stayed-wide) :about :visible))))))
          (test :slug :ed-zero-from-above :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "5;1" #\H) (:esc "#6") (:text "WIDE"))
                    (:via (:glyph-scaled
                           (:witness-glyph (:row 5 "WIDE" :scale :double-width))
                           (:send (:csi "4;1" #\H) (:csi "0" #\J) (:csi "5;1" #\H) (:text "BIG") (:csi "5;30" #\H) (:text "Z"))
                           (:expect-glyph (:row 5 :spans ((1 "BIG") (30 "Z")) :scale :single
                                           :versus (:stayed-wide) :about :visible))))))
          (test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "5;1" #\H) (:esc "#6") (:text "WIDE") (:csi "2" #\J))
                    (:send (:csi "1;1" #\H) (:text "An erased wide line drawn at normal width again")
                           (:csi "5;1" #\H) (:text "BIG") (:csi "5;30" #\H) (:text "Z") (:csi "?25" #\l))
                    (:expect-golden :name "appearance" :region (:cells 4 1 6 80) :method :rgba-exact)
                    (:snapshot :name "appearance"))
            :restore ((:send (:csi "?25" #\h))))))
