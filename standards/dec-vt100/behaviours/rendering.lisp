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
  :area :rendering :observability (:pixels) :encoding-axis :any :detection :none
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
            :restore ((:send (:csi "8;1" #\H) (:esc "#5") (:csi "?25" #\h))))))

(behaviour :id dec-vt100/rendering/decdhl-draws-two-halves :origin :dec-vt100 :level 1
  :title "Two rows make one tall line"
  :description "A top half and bottom half of the same letters are written on adjacent rows. Together they form letters twice the normal height and width."
  :plain-title "Two rows make one tall line"
  :explain "A top half and bottom half of the same letters are written on adjacent rows. Together they form letters twice the normal height and width."
  :you-should-see "Normal ABCDEFGH sits on row 6. Rows 8 and 9 join into one tall, wide ABCDEFGH without a mismatched or repeated half."
  :exemplar (:system :xterm-102 :stand-in t
             :caveat "Xterm stand-in on an owned display, not DEC firmware. Diagnostic evidence does not establish hardware conformance.")
  :sequences ((:esc "#3" :name "DECDHL") (:esc "#4" :name "DECDHL"))
  :area :rendering :observability (:pixels) :encoding-axis :any :detection :none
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
            :restore ((:send (:csi "8;1" #\H) (:esc "#5") (:csi "9;1" #\H) (:esc "#5") (:csi "?25" #\h))))))
