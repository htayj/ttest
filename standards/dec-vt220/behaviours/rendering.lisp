(behaviour :id dec-vt220/rendering/dectcem-hides-cursor :origin :dec-vt220 :level 2
  :title "Hiding the text cursor"
  :description "The cursor is positioned between two square brackets and switched off. The letters remain; only the cursor should disappear."
  :plain-title "Hiding the text cursor"
  :explain "The cursor is positioned between two square brackets and switched off. The letters remain; only the cursor should disappear."
  :you-should-see "Row 8 reads Cursor target: [ ]. The blank inside the brackets has no visible cursor block or underline. A mode report alone cannot prove it vanished."
  :exemplar (:system :xterm-220 :stand-in t
             :caveat "Xterm stand-in on an owned display, not DEC firmware. Diagnostic evidence does not establish hardware conformance.")
  :sequences ((:csi "?25" #\l :name "DECTCEM"))
  :area :rendering :observability (:pixels) :encoding-axis :any :detection :none
  :sources ((:doc :dec-vt220-doc :where "Chapter 4, §4.6.7 Text Cursor Enable Mode (DECTCEM)"))
  :status :draft
  :notes "Pixel-only draft; no approved baseline. Missing pixel observer or baseline is not a conformance pass. Existing state tests and failures are untouched. Steady absence claim, not a blinking-cursor claim."
  :tests ((test :slug :scored :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:text "Hiding the text cursor"))
                    (:send (:csi "8;1" #\H) (:text "Cursor target: [ ]") (:csi "8;17" #\H) (:csi "?25" #\l))
                    (:expect-golden :name "appearance" :region (:cells 8 1 8 30) :method :rgba-exact)
                    (:snapshot :name "appearance"))
            :restore ((:send (:csi "?25" #\h))))
          (test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H))
                    (:send (:text "Hiding the text cursor"))
                    (:send (:csi "8;1" #\H) (:text "Cursor target: [ ]") (:csi "8;17" #\H) (:csi "?25" #\l))
                    (:expect-golden :name "appearance" :region (:cells 8 1 8 30) :method :rgba-exact)
                    (:snapshot :name "appearance"))
            :restore ((:send (:csi "?25" #\h))))))

(behaviour :id dec-vt220/rendering/decdld-loads-custom-glyph :origin :dec-vt220 :level 2
  :title "Drawing a small downloaded hollow box"
  :description "A single seven-by-ten dot pattern replaces the exclamation-mark position in a downloaded character set. The page compares ASCII exclamation marks with three copies of that custom glyph."
  :plain-title "Drawing a small downloaded hollow box"
  :explain "A program can supply its own tiny letter shapes. This demo supplies a hollow box and draws it three times, then switches back to ordinary letters. It tests one shape, not a complete downloadable font."
  :you-should-see "Row 6 says ASCII: !!! with ordinary exclamation marks. Row 8 says Custom: followed by three hollow rectangular boxes, not exclamation marks. The boxes have seven dot columns and ten dot rows before the emulator scales them to its font. Row 10 says Back to ASCII: !!! with ordinary punctuation again."
  :exemplar (:system :xterm-220 :stand-in t
             :caveat "Dedicated fresh xterm stand-in, not VT220 firmware. Font scaling is emulator-specific; pixels are diagnostic without an independently reviewed baseline.")
  :sequences ((:dcs "Pfn;Pcn;Pe;Pcms;Pw;Pt{Dscs Sxbp" :name "DECDLD")
              (:esc "( @" :name "SCS"))
  :area :rendering :observability (:pixels) :encoding-axis :any :detection :none
  :sources ((:doc :dec-vt220-doc :where "Chapter 4, §§4.16.1–4.16.2, Dynamically Redefinable Character Sets, Table 4-9; §4.4.2, soft character set designation")
            (:doc :xterm-man :where "DESCRIPTION, VT220 emulation limitation: soft fonts are not supported"))
  :status :draft
  :notes "One independently authored 7x10 hollow rectangle, not a copied manual example. Pfn=0, Pcn=1 selects position 2/1, Pe=0 clears the set, Pcms=4 selects 7x10, Pw=1 selects 80 columns, Pt=1 selects text. Dscs is space @. Each upper interior column has bit 0 set; each lower interior column has bit 3 set. The edge columns have all six upper and four lower bits set. VT220 manual prose lists Pt=0/1 while its table also lists unused 2; only 1 is used. Dedicated e2e process prevents font state from leaking. The pinned xterm manual explicitly excludes soft fonts from its VT220 emulation; the diagnostic xterm picture indeed retains exclamation marks instead of the loaded boxes. Xterm is therefore an unavailable positive reference for this glyph, not a passing exemplar. No glyph readback, full DRCS repertoire, or promotion is claimed."
  :tests ((test :slug :scored :kind :screen :geometry (24 80)
            :steps ((:send (:c0 :si) (:esc "(B") (:csi "2" #\J) (:csi "1;1" #\H)
                           (:text "Drawing a small downloaded hollow box")
                           (:dcs "0;1;0;4;1;1{ @~@@@@@~/NGGGGGN")
                           (:csi "6;1" #\H) (:text "ASCII: !!!")
                           (:csi "8;1" #\H) (:text "Custom: ") (:esc "( @") (:text "!!!") (:esc "(B")
                           (:csi "10;1" #\H) (:text "Back to ASCII: !!!") (:csi "?25" #\l))
                    (:expect-golden :name "custom-glyph" :region (:cells 6 1 10 30) :method :rgba-exact)
                    (:snapshot :name "custom-glyph"))
            :restore ((:send (:c0 :si) (:esc "(B") (:csi "?25" #\h))))
          (test :slug :demo :kind :screen :geometry (24 80)
            :steps ((:send (:c0 :si) (:esc "(B") (:csi "2" #\J) (:csi "1;1" #\H)
                           (:text "Drawing a small downloaded hollow box")
                           (:dcs "0;1;0;4;1;1{ @~@@@@@~/NGGGGGN")
                           (:csi "6;1" #\H) (:text "ASCII: !!!")
                           (:csi "8;1" #\H) (:text "Custom: ") (:esc "( @") (:text "!!!") (:esc "(B")
                           (:csi "10;1" #\H) (:text "Back to ASCII: !!!") (:csi "?25" #\l))
                    (:expect-golden :name "custom-glyph" :region (:cells 6 1 10 30) :method :rgba-exact)
                    (:snapshot :name "custom-glyph"))
            :restore ((:send (:c0 :si) (:esc "(B") (:csi "?25" #\h))))))
