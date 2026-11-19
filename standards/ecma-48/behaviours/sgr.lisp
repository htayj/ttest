(behaviour :id ecma-48/sgr/sgr-one-selects-bold :origin :ecma-48 :level 1
  :title "SGR 1 selects bold or increased intensity"
  :description "After CSI 1 m, characters written are rendered bold or with increased intensity until another SGR changes it; text written earlier keeps its rendition."
  :plain-title "Bold text"
  :explain "A program can switch on bold (or brighter) text for whatever it writes next, until it switches it off again. Programs use it for headings, warnings and the names of things you should notice."
  :you-should-see "The word BOLD between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal BOLD is drawn brighter or with thicker strokes, while the surrounding words look ordinary. When the terminal does not support this style, BOLD looks exactly like the words around it."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "The VT100 is the first main implementer of these renditions, but the emulated VT100 has no Advanced Video Option and can show only one kind of highlighting, so xterm set up to identify as a VT420 stands in: a modern reimplementation, not DEC firmware. Neither terminal is the standard itself.")
  :sequences ((:csi "Pm" #\m :name "SGR"))
  :area :sgr :observability (:status :checksum :grid :reports-only) :encoding-axis :any :detection :none
  :assumes (ecma-48/cursor/cup)
  :sources ((:doc :ecma-48-5 :where "8.3.117 SGR, p. 61")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, SGR – Select Graphic Rendition")
            (:doc :dec-vt510-doc :where "SGR—Select Graphic Rendition"))
  :status :verified-provisional
  :notes "ECMA-48 defines the renditions, not how they look, so the rendition is read back as state: through DECRQSS m where the terminal answers it, otherwise through the attribute bits of a DECRQCRA checksum. A Level 1 terminal has neither report, so there the picture is the only evidence; the grid of the library backend reports no attributes, so it is not used here."
  :tests ((test :slug :sets-bold :kind :status
            :steps ((:send (:csi "5;10" #\H) (:text "A") (:csi "1" #\m) (:text "B"))
                    (:via (:decrqss (:expect-status "m" :params (:sgr-set 1)))
                          (:checksum (:expect-grid (:cell 5 10 "A") (:cell 5 11 "B" :attrs (:bold)))))))
          (test :slug :demo :kind :status
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Bold text")
                           (:csi "3;1" #\H) (:text "The word between the brackets below was written with this style switched on;")
                           (:csi "4;1" #\H) (:text "the words around it were written without it.")
                           (:csi "6;10" #\H) (:text "normal text [") (:csi "1" #\m) (:text "BOLD"))
                    (:via (:decrqss (:expect-status "m" :params (:sgr-set 1)))
                          (:checksum (:expect-grid (:cell 6 23 "B" :attrs (:bold)))))
                    (:send (:csi "0" #\m) (:text "] normal text")
                           (:csi "9;1" #\H) (:text "The bracketed word should look brighter or thicker than the rest of the row.")
                           (:csi "10;1" #\H) (:text "If it looks just like the words around it, bold is not supported.")
                           (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id ecma-48/sgr/sgr-four-selects-underline :origin :ecma-48 :level 1
  :title "SGR 4 selects single underline"
  :description "After CSI 4 m, characters written are underlined until another SGR changes it; text written earlier keeps its rendition."
  :plain-title "Underlined text"
  :explain "A program can switch on underlining for whatever it writes next, until it switches it off again. Programs use it to mark links, file names and the current choice in a menu."
  :you-should-see "The word UNDERLINED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal UNDERLINED has a line under it, while the surrounding words look ordinary. When the terminal does not support this style, UNDERLINED looks exactly like the words around it."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "The VT100 is the first main implementer of these renditions, but the emulated VT100 has no Advanced Video Option and can show only one kind of highlighting, so xterm set up to identify as a VT420 stands in: a modern reimplementation, not DEC firmware. Neither terminal is the standard itself.")
  :sequences ((:csi "Pm" #\m :name "SGR"))
  :area :sgr :observability (:status :checksum :grid :reports-only) :encoding-axis :any :detection :none
  :assumes (ecma-48/cursor/cup)
  :sources ((:doc :ecma-48-5 :where "8.3.117 SGR, p. 61")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, SGR – Select Graphic Rendition")
            (:doc :dec-vt510-doc :where "SGR—Select Graphic Rendition"))
  :status :verified-provisional
  :notes "ECMA-48 defines the renditions, not how they look, so the rendition is read back as state: through DECRQSS m where the terminal answers it, otherwise through the attribute bits of a DECRQCRA checksum. A Level 1 terminal has neither report, so there the picture is the only evidence; the grid of the library backend reports no attributes, so it is not used here."
  :tests ((test :slug :sets-underline :kind :status
            :steps ((:send (:csi "5;10" #\H) (:text "A") (:csi "4" #\m) (:text "B"))
                    (:via (:decrqss (:expect-status "m" :params (:sgr-set 4)))
                          (:checksum (:expect-grid (:cell 5 10 "A") (:cell 5 11 "B" :attrs (:underline)))))))
          (test :slug :demo :kind :status
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Underlined text")
                           (:csi "3;1" #\H) (:text "The word between the brackets below was written with this style switched on;")
                           (:csi "4;1" #\H) (:text "the words around it were written without it.")
                           (:csi "6;10" #\H) (:text "normal text [") (:csi "4" #\m) (:text "UNDERLINED"))
                    (:via (:decrqss (:expect-status "m" :params (:sgr-set 4)))
                          (:checksum (:expect-grid (:cell 6 23 "U" :attrs (:underline)))))
                    (:send (:csi "0" #\m) (:text "] normal text")
                           (:csi "9;1" #\H) (:text "The bracketed word should have a line under it; the rest of the row should not.")
                           (:csi "10;1" #\H) (:text "If it has no line under it, underlining is not supported.")
                           (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id ecma-48/sgr/sgr-five-selects-blink :origin :ecma-48 :level 1
  :title "SGR 5 selects slow blinking"
  :description "After CSI 5 m, characters written blink slowly until another SGR changes it; text written earlier keeps its rendition."
  :plain-title "Blinking text"
  :explain "A program can make whatever it writes next blink, until it switches blinking off again. It is used sparingly for alarms and urgent messages."
  :you-should-see "The word BLINKING between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal BLINKING flashes on and off, while the surrounding words look ordinary. When the terminal does not support this style, BLINKING looks exactly like the words around it."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "The VT100 is the first main implementer of these renditions, but the emulated VT100 has no Advanced Video Option and can show only one kind of highlighting, so xterm set up to identify as a VT420 stands in: a modern reimplementation, not DEC firmware. Neither terminal is the standard itself.")
  :sequences ((:csi "Pm" #\m :name "SGR"))
  :area :sgr :observability (:status :checksum :grid :reports-only) :encoding-axis :any :detection :none
  :assumes (ecma-48/cursor/cup)
  :sources ((:doc :ecma-48-5 :where "8.3.117 SGR, p. 61")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, SGR – Select Graphic Rendition")
            (:doc :dec-vt510-doc :where "SGR—Select Graphic Rendition"))
  :status :verified-provisional
  :notes "ECMA-48 defines the renditions, not how they look, so the rendition is read back as state: through DECRQSS m where the terminal answers it, otherwise through the attribute bits of a DECRQCRA checksum. A Level 1 terminal has neither report, so there the picture is the only evidence; the grid of the library backend reports no attributes, so it is not used here."
  :tests ((test :slug :sets-blink :kind :status
            :steps ((:send (:csi "5;10" #\H) (:text "A") (:csi "5" #\m) (:text "B"))
                    (:via (:decrqss (:expect-status "m" :params (:sgr-set 5)))
                          (:checksum (:expect-grid (:cell 5 10 "A") (:cell 5 11 "B" :attrs (:blink)))))))
          (test :slug :demo :kind :status
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Blinking text")
                           (:csi "3;1" #\H) (:text "The word between the brackets below was written with this style switched on;")
                           (:csi "4;1" #\H) (:text "the words around it were written without it.")
                           (:csi "6;10" #\H) (:text "normal text [") (:csi "5" #\m) (:text "BLINKING"))
                    (:via (:decrqss (:expect-status "m" :params (:sgr-set 5)))
                          (:checksum (:expect-grid (:cell 6 23 "B" :attrs (:blink)))))
                    (:send (:csi "0" #\m) (:text "] normal text")
                           (:csi "9;1" #\H) (:text "The bracketed word should flash on and off; watch the animation.")
                           (:csi "10;1" #\H) (:text "If it stays steady and looks like the rest, blinking is not supported.")
                           (:csi "22;1" #\H))
                    (:snapshot :animation (:frames 41 :interval-ms 100 :period-ms 2000 :region-cells (6 23 6 30)))))))

(behaviour :id ecma-48/sgr/sgr-seven-selects-negative-image :origin :ecma-48 :level 1
  :title "SGR 7 selects negative (reverse) image"
  :description "After CSI 7 m, characters written are shown in negative image until another SGR changes it; text written earlier keeps its rendition."
  :plain-title "Reverse-video text"
  :explain "A program can swap the text and background colours for whatever it writes next, until it switches back. Menus, status bars and selected items are usually drawn this way so they stand out as a solid block."
  :you-should-see "The word REVERSED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal REVERSED is drawn in negative image, with the text and background colours swapped, while the surrounding words look ordinary. When the terminal does not support this style, REVERSED looks exactly like the words around it."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "The VT100 is the first main implementer of these renditions, but the emulated VT100 has no Advanced Video Option and can show only one kind of highlighting, so xterm set up to identify as a VT420 stands in: a modern reimplementation, not DEC firmware. Neither terminal is the standard itself.")
  :sequences ((:csi "Pm" #\m :name "SGR"))
  :area :sgr :observability (:status :checksum :grid :reports-only) :encoding-axis :any :detection :none
  :assumes (ecma-48/cursor/cup)
  :sources ((:doc :ecma-48-5 :where "8.3.117 SGR, p. 61")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, SGR – Select Graphic Rendition")
            (:doc :dec-vt510-doc :where "SGR—Select Graphic Rendition"))
  :status :verified-provisional
  :notes "ECMA-48 defines the renditions, not how they look, so the rendition is read back as state: through DECRQSS m where the terminal answers it, otherwise through the attribute bits of a DECRQCRA checksum. A Level 1 terminal has neither report, so there the picture is the only evidence; the grid of the library backend reports no attributes, so it is not used here."
  :tests ((test :slug :sets-negative-image :kind :status
            :steps ((:send (:csi "5;10" #\H) (:text "A") (:csi "7" #\m) (:text "B"))
                    (:via (:decrqss (:expect-status "m" :params (:sgr-set 7)))
                          (:checksum (:expect-grid (:cell 5 10 "A") (:cell 5 11 "B" :attrs (:reverse)))))))
          (test :slug :demo :kind :status
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Reverse-video text")
                           (:csi "3;1" #\H) (:text "The word between the brackets below was written with this style switched on;")
                           (:csi "4;1" #\H) (:text "the words around it were written without it.")
                           (:csi "6;10" #\H) (:text "normal text [") (:csi "7" #\m) (:text "REVERSED"))
                    (:via (:decrqss (:expect-status "m" :params (:sgr-set 7)))
                          (:checksum (:expect-grid (:cell 6 23 "R" :attrs (:reverse)))))
                    (:send (:csi "0" #\m) (:text "] normal text")
                           (:csi "9;1" #\H) (:text "The bracketed word should be a solid block with the colours swapped.")
                           (:csi "10;1" #\H) (:text "If it looks like the words around it, reverse video is not supported.")
                           (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id ecma-48/sgr/sgr-zero-cancels-all-renditions :origin :ecma-48 :level 1
  :title "SGR 0 cancels every rendition selected before it"
  :description "CSI 0 m, and CSI m (parameter default 0), cancels the effect of every preceding SGR, so text written after it has the default rendition."
  :plain-title "Switching all text styles off at once"
  :explain "A program can switch off bold, underline, blinking and reverse video all at once with a single code, going back to plain text. Nearly every program that uses styled text sends it after each styled word, so a terminal that misses it leaves everything after highlighted."
  :you-should-see "Bold, underline, blink and reverse video were all switched on for the words ALL STYLES ON in brackets on row 6, and switched off with one code before the closing bracket. The bracketed words are bold, underlined, blinking and reversed (a solid block with the colours swapped), while the closing bracket and the words plain text after the reset look ordinary. When the reset fails, the text after the brackets is still highlighted."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "The VT100 is the first main implementer of these renditions, but the emulated VT100 has no Advanced Video Option and can show only one kind of highlighting, so xterm set up to identify as a VT420 stands in: a modern reimplementation, not DEC firmware. Neither terminal is the standard itself.")
  :sequences ((:csi "0" #\m :name "SGR"))
  :area :sgr :observability (:status :checksum :grid :reports-only) :encoding-axis :any :detection :none
  :assumes (ecma-48/cursor/cup)
  :sources ((:doc :ecma-48-5 :where "8.3.117 SGR, p. 61")
            (:doc :ecma-48-5 :where "5.4.2 Parameter string format, e, p. 12")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, SGR – Select Graphic Rendition"))
  :status :verified-provisional
  :notes "ECMA-48 defines the renditions, not how they look, so the rendition is read back as state: through DECRQSS m where the terminal answers it, otherwise through the attribute bits of a DECRQCRA checksum. A Level 1 terminal has neither report, so there the picture is the only evidence; the grid of the library backend reports no attributes, so it is not used here."
  :tests ((test :slug :zero-parameter :kind :status
            :steps ((:send (:csi "1;4;5;7" #\m) (:csi "5;10" #\H) (:text "A") (:csi "0" #\m) (:text "B"))
                    (:via (:decrqss (:expect-status "m" :params (:sgr-set)))
                          (:checksum (:expect-grid (:cell 5 10 "A" :attrs (:bold :underline :blink :reverse)) (:cell 5 11 "B"))))))
          (test :slug :no-parameter :kind :status
            :steps ((:send (:csi "1;4;5;7" #\m) (:csi "5;10" #\H) (:text "A") (:csi "" #\m) (:text "B"))
                    (:via (:decrqss (:expect-status "m" :params (:sgr-set)))
                          (:checksum (:expect-grid (:cell 5 10 "A" :attrs (:bold :underline :blink :reverse)) (:cell 5 11 "B"))))))
          (test :slug :demo :kind :status
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Switching all text styles off at once")
                           (:csi "3;1" #\H) (:text "Bold, underline, blink and reverse video were all switched on for the words in")
                           (:csi "4;1" #\H) (:text "brackets, then all switched off with one code before the rest.")
                           (:csi "6;10" #\H) (:text "[") (:csi "1;4;5;7" #\m) (:text "ALL STYLES ON") (:csi "0" #\m)
                           (:text "] plain text after the reset"))
                    (:via (:decrqss (:expect-status "m" :params (:sgr-set)))
                          (:checksum (:expect-grid (:cell 6 11 "A" :attrs (:bold :underline :blink :reverse)) (:cell 6 24 "]"))))
                    (:send (:csi "9;1" #\H) (:text "The bracketed words should flash; everything after them stays plain and steady.")
                           (:csi "10;1" #\H) (:text "If the text after the bracket is still highlighted, the reset failed.")
                           (:csi "22;1" #\H))
                    (:snapshot :animation (:frames 41 :interval-ms 100 :period-ms 2000 :region (62 67 78 13)))))))

(behaviour :id ecma-48/sgr/sgr-cancel-codes-clear-one-rendition :origin :ecma-48 :level 2
  :level-justified "SGR is Level 1, but the VT100 ignores parameters 22, 24, 25 and 27; these cancelling codes arrive with the VT220 at Level 2 (VT100 UG 3.3.3; VT220 manual 4.9.1)."
  :title "SGR 22, 24, 25 and 27 each cancel one rendition and keep the others"
  :description "With cumulative graphic rendition, CSI 22 m cancels bold or faint (normal intensity), CSI 24 m cancels underline, CSI 25 m cancels blinking and CSI 27 m cancels negative image; each leaves the other renditions in effect."
  :plain-title "Switching one text style off"
  :explain "A program can switch off just one style, such as underline, while keeping the others, such as bold. Programs that nest styles, for example an underlined link inside bold text, rely on these codes to end one style without starting over."
  :you-should-see "Each of rows 5 to 7 switched bold, underline and reverse video on for ALL ON and then switched one of them off: the words NOT BOLD are underlined and reversed but not bold, NOT UNDERLINED is bold and reversed without a line, and NOT REVERSED is bold and underlined on the normal background. On row 8, BLINKING flashes on and off and STEADY does not. When a code is not understood, the words after ALL ON look exactly like ALL ON; when it switches everything off, they look plain."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "No emulator of the DEC VT220, the first DEC terminal to accept these cancelling codes, is available, so xterm set up to identify as a VT420 stands in for it: a modern reimplementation, not DEC firmware. Neither terminal is the standard itself.")
  :sequences ((:csi "Pm" #\m :name "SGR"))
  :area :sgr :observability (:status :checksum :grid :reports-only) :encoding-axis :any :detection :none
  :assumes (ecma-48/cursor/cup)
  :sources ((:doc :ecma-48-5 :where "8.3.117 SGR, parameters 22, 24, 25, 27, p. 61")
            (:doc :ecma-48-5 :where "7.2.8 GRCM, p. 23")
            (:doc :dec-vt220-doc :where "Chapter 4, 4.9.1 Select Graphic Rendition (SGR)")
            (:doc :dec-vt510-doc :where "SGR—Select Graphic Rendition"))
  :status :verified-provisional
  :notes "ECMA-48 defines the renditions, not how they look, so the rendition is read back as state: through DECRQSS m where the terminal answers it, otherwise through the attribute bits of a DECRQCRA checksum. A Level 1 terminal has neither report, so there the picture is the only evidence; the grid of the library backend reports no attributes, so it is not used here. The VT100 ignores these four codes (VT100 UG, 3.3.3 SGR: all other parameter values are ignored); they arrive with the VT220, hence :level 2 although SGR itself is Level 1."
  :tests ((test :slug :code-22 :kind :status
            :steps ((:send (:csi "1;4;5;7" #\m) (:csi "22" #\m) (:csi "5;10" #\H) (:text "X"))
                    (:via (:decrqss (:expect-status "m" :params (:sgr-set 4 5 7)))
                          (:checksum (:expect-grid (:cell 5 10 "X" :attrs (:underline :blink :reverse)))))))
          (test :slug :code-24 :kind :status
            :steps ((:send (:csi "1;4;5;7" #\m) (:csi "24" #\m) (:csi "5;10" #\H) (:text "X"))
                    (:via (:decrqss (:expect-status "m" :params (:sgr-set 1 5 7)))
                          (:checksum (:expect-grid (:cell 5 10 "X" :attrs (:bold :blink :reverse)))))))
          (test :slug :code-25 :kind :status
            :steps ((:send (:csi "1;4;5;7" #\m) (:csi "25" #\m) (:csi "5;10" #\H) (:text "X"))
                    (:via (:decrqss (:expect-status "m" :params (:sgr-set 1 4 7)))
                          (:checksum (:expect-grid (:cell 5 10 "X" :attrs (:bold :underline :reverse)))))))
          (test :slug :code-27 :kind :status
            :steps ((:send (:csi "1;4;5;7" #\m) (:csi "27" #\m) (:csi "5;10" #\H) (:text "X"))
                    (:via (:decrqss (:expect-status "m" :params (:sgr-set 1 4 5)))
                          (:checksum (:expect-grid (:cell 5 10 "X" :attrs (:bold :underline :blink)))))))
          (test :slug :demo :kind :status
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Switching one text style off")
                           (:csi "3;1" #\H) (:text "Each row switched styles on for ALL ON, then one style off for the rest.")
                           (:csi "5;1" #\H) (:text "Bold, underline, reverse; then not bold:")
                           (:csi "5;50" #\H) (:csi "1;4;7" #\m) (:text "ALL ON") (:csi "22" #\m) (:text " NOT BOLD"))
                    (:via (:decrqss (:expect-status "m" :params (:sgr-set 4 7)))
                          (:checksum (:expect-grid (:cell 5 50 "A" :attrs (:bold :underline :reverse)) (:cell 5 57 "N" :attrs (:underline :reverse)))))
                    (:send (:csi "0" #\m)
                           (:csi "6;1" #\H) (:text "Bold, underline, reverse; then not underlined:")
                           (:csi "6;50" #\H) (:csi "1;4;7" #\m) (:text "ALL ON") (:csi "24" #\m) (:text " NOT UNDERLINED")
                           (:csi "0" #\m)
                           (:csi "7;1" #\H) (:text "Bold, underline, reverse; then not reversed:")
                           (:csi "7;50" #\H) (:csi "1;4;7" #\m) (:text "ALL ON") (:csi "27" #\m) (:text " NOT REVERSED")
                           (:csi "0" #\m)
                           (:csi "8;1" #\H) (:text "Blinking; then steady:")
                           (:csi "8;50" #\H) (:csi "5" #\m) (:text "BLINKING") (:csi "25" #\m) (:text " STEADY")
                           (:csi "0" #\m)
                           (:csi "11;1" #\H) (:text "On each row the words after ALL ON (or BLINKING) should have lost exactly")
                           (:csi "12;1" #\H) (:text "the style they name and kept the others.")
                           (:csi "22;1" #\H))
                    (:snapshot :animation (:frames 41 :interval-ms 100 :period-ms 2000 :region (296 93 48 13)))))))
