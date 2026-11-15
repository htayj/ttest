(behaviour :id xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour :origin :xterm
  :title "SGR 38 ; 5 ; n and 48 ; 5 ; n select colour n of the 256-colour palette for text and background"
  :description "SGR 38 ; 5 ; n sets the foreground and SGR 48 ; 5 ; n the background to entry n of the extended (88- or 256-colour) palette. The setting is part of the graphic rendition, so DECRQSS m reports it; xterm reports it in the colon form 38:5:n."
  :plain-title "Picking text and background colours from a 256-colour palette"
  :explain "The original colour codes offer only eight colours. Most terminals also have a palette of 256 colours that a program can pick from by number, for text and for the background behind it. Editors, prompts and listing programs use it for their colour themes."
  :you-should-see "Three blocks are coloured from the 256-colour palette: bright red (colour 196) on row 5, deep blue (21) on row 6 and green (46) on row 7, each after a label saying which colour to expect. A missing, grey or wrongly coloured block means the colour number was not understood. Below, the terminal was asked for its current text colour after choosing colour 196; the line \"Terminal answered:\" must match the line \"Correct answer:\" above it."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm introduced the 88- and 256-colour palettes, so it is the reference itself; the picture is xterm's own window.")
  :sequences ((:csi "38;5;Ps" #\m :name "SGR")
              (:csi "48;5;Ps" #\m :name "SGR"))
  :area :colour :observability (:status) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Functions using CSI, CSI Pm m, Character Attributes (SGR), \"If 88- or 256-color support is compiled\": colons (standard) or semicolons (legacy) separate the subparameters; Ps = 3 8 : 5 : Ps and Ps = 4 8 : 5 : Ps")
            (:doc :ctlseqs :where "Device-Control functions, DCS $ q Pt ST, Request Status String (DECRQSS), m -> SGR"))
  :status :verified
  :notes "The expected DECRQSS payload is xterm's: a leading 0 and the colour in colon form (0;38:5:196). ctlseqs only says the reply carries \"the corresponding CSI string\", so a terminal answering 0;38;5;196 is not wrong; the :sgr-set comparison cannot express colour groups yet (filed in the E8 report). Indexes below 16 are avoided because xterm reports them as the 30-37 / 90-97 codes."
  :tests ((test :slug :indexed-foreground :kind :status
            :steps ((:send (:csi "38;5;196" #\m))
                    (:expect-status "m" :params (0 (38 5 196)))))
          (test :slug :indexed-background :kind :status
            :steps ((:send (:csi "48;5;21" #\m))
                    (:expect-status "m" :params (0 (48 5 21)))))
          (test :slug :demo :kind :status
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Picking text and background colours from a 256-colour palette")
                           (:csi "3;1" #\H)
                           (:text "Each block below is painted with a palette colour picked by number.")
                           (:csi "5;1" #\H) (:text "Colour 196, bright red:")
                           (:csi "5;30" #\H) (:csi "48;5;196" #\m) (:text "                    ") (:csi "0" #\m)
                           (:csi "6;1" #\H) (:text "Colour 21, deep blue:")
                           (:csi "6;30" #\H) (:csi "48;5;21" #\m) (:text "                    ") (:csi "0" #\m)
                           (:csi "7;1" #\H) (:text "Colour 46, green:")
                           (:csi "7;30" #\H) (:csi "48;5;46" #\m) (:text "                    ") (:csi "0" #\m)
                           (:csi "9;1" #\H)
                           (:text "A missing, grey or wrongly coloured block means the number was ignored.")
                           (:csi "11;1" #\H)
                           (:text "Then text colour 196 was chosen and the terminal asked for its text style:")
                           (:csi "12;1" #\H)
                           (:text "Correct answer:      DECRQSS \"m\" answered \"0;38:5:196m\" (flag 1)")
                           (:csi "38;5;196" #\m))
                    (:expect-status "m" :params (0 (38 5 196)))
                    (:send (:csi "0" #\m))
                    (:show-observation :at (13 1) :label "Terminal answered:   ")
                    (:snapshot)))))

(behaviour :id xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour :origin :konsole
  :title "SGR 38 ; 2 ; r ; g ; b and 48 ; 2 ; r ; g ; b select a direct RGB colour (semicolon form)"
  :description "The semicolon variant of the ISO 8613-6 direct-colour control, SGR 38 ; 2 ; Pr ; Pg ; Pb (foreground) and 48 ; 2 ; Pr ; Pg ; Pb (background), sets the colour from red, green and blue values 0-255. DECRQSS m reports it; xterm, built with direct-colour support, reports it in colon form with an empty colour-space field (38:2::r:g:b)."
  :plain-title "Picking any colour by its red, green and blue amounts"
  :explain "Beyond a palette of fixed colours, a program can ask for any of about sixteen million colours by giving the amounts of red, green and blue, each from 0 to 255. Modern colour themes and image previews in the terminal rely on this. This spelling, with semicolons between the numbers, is the one most programs send."
  :you-should-see "Three blocks are painted with colours given as red, green and blue amounts: orange on row 5, teal on row 6 and purple on row 7, each after a label naming the colour. A missing or grey block, or one in a clearly different colour, means the amounts were not understood. Below, the terminal was asked for its current text colour after choosing orange; the line \"Terminal answered:\" must match the line \"Correct answer:\" above it (the colons in the answer are another spelling of the same colour)."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. The semicolon spelling comes from KDE Konsole; xterm, which adopted it, is the reference here, and the picture is xterm's own window.")
  :sequences ((:csi "38;2;Pr;Pg;Pb" #\m :name "SGR")
              (:csi "48;2;Pr;Pg;Pb" #\m :name "SGR"))
  :area :colour :observability (:status) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Functions using CSI, CSI Pm m, Character Attributes (SGR), \"This variation on ISO-8613-6 is supported for compatibility with KDE konsole\", Ps = 3 8 ; 2 ; Pr ; Pg ; Pb and Ps = 4 8 ; 2 ; Pr ; Pg ; Pb")
            (:doc :ctlseqs :where "Device-Control functions, DCS $ q Pt ST, Request Status String (DECRQSS), m -> SGR"))
  :status :verified
  :notes "Origin Konsole per ctlseqs; the Konsole documentation is not among the fetched references. The expected payload is xterm's colon spelling with an empty colour-space field (see the indexed-colour behaviour's note); libvterm answers the same colour as 38:2:r:g:b without that field and no leading 0, which keeps the colour but fails the exact match, so the strictness is a known limit of the test, not a rule. A terminal without direct colour that maps to the nearest palette entry reports a 38:5 colour instead and fails here, which is right: it did not keep the colour asked for."
  :tests ((test :slug :direct-foreground :kind :status
            :steps ((:send (:csi "38;2;10;20;30" #\m))
                    (:expect-status "m" :params (0 (38 2 nil 10 20 30)))))
          (test :slug :direct-background :kind :status
            :steps ((:send (:csi "48;2;200;100;50" #\m))
                    (:expect-status "m" :params (0 (48 2 nil 200 100 50)))))
          (test :slug :demo :kind :status
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Picking any colour by its red, green and blue amounts")
                           (:csi "3;1" #\H)
                           (:text "Each block below is painted with a colour given as red, green and blue.")
                           (:csi "5;1" #\H) (:text "Orange (255, 128, 0):")
                           (:csi "5;30" #\H) (:csi "48;2;255;128;0" #\m) (:text "                    ") (:csi "0" #\m)
                           (:csi "6;1" #\H) (:text "Teal (0, 128, 128):")
                           (:csi "6;30" #\H) (:csi "48;2;0;128;128" #\m) (:text "                    ") (:csi "0" #\m)
                           (:csi "7;1" #\H) (:text "Purple (128, 0, 255):")
                           (:csi "7;30" #\H) (:csi "48;2;128;0;255" #\m) (:text "                    ") (:csi "0" #\m)
                           (:csi "9;1" #\H)
                           (:text "A missing, grey or wrongly coloured block means the amounts were ignored.")
                           (:csi "11;1" #\H)
                           (:text "Then orange text was chosen and the terminal asked for its text style:")
                           (:csi "12;1" #\H)
                           (:text "Correct answer:      DECRQSS \"m\" answered \"0;38:2::255:128:0m\" (flag 1)")
                           (:csi "38;2;255;128;0" #\m))
                    (:expect-status "m" :params (0 (38 2 nil 255 128 0)))
                    (:send (:csi "0" #\m))
                    (:show-observation :at (13 1) :label "Terminal answered:   ")
                    (:snapshot)))))

(behaviour :id xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours :origin :itu-t416-sgr-color
  :title "The colon forms SGR 38:5:n and 38:2:Pi:r:g:b (and 48:…) select indexed and direct colours"
  :description "ISO 8613-6 (ITU-T T.416) spells the colour selections with colon sub-parameters: 38:5:n (indexed) and 38:2:Pi:Pr:Pg:Pb (direct, Pi the colour-space identifier, which xterm ignores and which may be empty), and the same with 48 for the background. A terminal accepting them stores the colour as for the semicolon forms; DECRQSS m reports it."
  :plain-title "Picking colours with the standard colon spelling"
  :explain "The international standard that defines the extended colour codes separates their numbers with colons rather than semicolons, so that a terminal can never mistake a colour amount for a separate style code. Newer programs send this spelling, and a terminal that does not understand it shows their text in the wrong colours or with stray styles."
  :you-should-see "Three blocks are painted with colours given in the colon spelling: orange from the palette (colour 208) on row 5, sky blue by red, green and blue amounts on row 6, and the same sky blue with the optional colour-space number on row 7. A missing, grey or wrongly coloured block means that spelling was not understood. Below, the terminal was asked for its current text colour after choosing palette colour 100 in the colon spelling; the line \"Terminal answered:\" must match the line \"Correct answer:\" above it."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. The colon spelling is defined by ITU-T T.416 / ISO 8613-6, which no terminal emulates as such; xterm implements it and is the reference here, and the picture is xterm's own window.")
  :sequences ((:csi "38:5:Ps" #\m :name "SGR")
              (:csi "38:2:Pi:Pr:Pg:Pb" #\m :name "SGR")
              (:csi "48:2:Pi:Pr:Pg:Pb" #\m :name "SGR"))
  :area :colour :observability (:status) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Functions using CSI, CSI Pm m, Character Attributes (SGR), \"These ISO-8613-6 controls ... are supported by xterm\", Ps = 3 8 : 2 : Pi : Pr : Pg : Pb, Ps = 3 8 : 5 : Ps, Ps = 4 8 : 2 : Pi : Pr : Pg : Pb, Ps = 4 8 : 5 : Ps")
            (:doc :ctlseqs :where "Device-Control functions, DCS $ q Pt ST, Request Status String (DECRQSS), m -> SGR"))
  :status :verified
  :notes "The origin document ITU-T T.416 (source :itu-t416) is not among the fetched references; the source audit should add its clause. xterm drops a 0 colour-space identifier when it reports the colour, so the direct-colour test accepts an empty or 0 field."
  :tests ((test :slug :indexed-colon :kind :status
            :steps ((:send (:csi "38:5:100" #\m))
                    (:expect-status "m" :params (0 (38 5 100)))))
          (test :slug :direct-empty-colour-space :kind :status
            :steps ((:send (:csi "38:2::10:20:30" #\m))
                    (:expect-status "m" :params (0 (38 2 nil 10 20 30)))))
          (test :slug :direct-colour-space-zero :kind :status
            :steps ((:send (:csi "48:2:0:200:100:50" #\m))
                    (:expect-status "m" :params (0 (48 2 (:one-of nil 0) 200 100 50)))))
          (test :slug :demo :kind :status
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Picking colours with the standard colon spelling")
                           (:csi "3;1" #\H)
                           (:text "Each block below is painted with a colour given in the colon spelling.")
                           (:csi "5;1" #\H) (:text "Palette colour 208, orange:")
                           (:csi "5;30" #\H) (:csi "48:5:208" #\m) (:text "                    ") (:csi "0" #\m)
                           (:csi "6;1" #\H) (:text "Sky blue (0, 160, 255):")
                           (:csi "6;30" #\H) (:csi "48:2::0:160:255" #\m) (:text "                    ") (:csi "0" #\m)
                           (:csi "7;1" #\H) (:text "Same, colour space 0 given:")
                           (:csi "7;30" #\H) (:csi "48:2:0:0:160:255" #\m) (:text "                    ") (:csi "0" #\m)
                           (:csi "9;1" #\H)
                           (:text "A missing, grey or wrongly coloured block means the spelling was ignored.")
                           (:csi "11;1" #\H)
                           (:text "Then text colour 100 was chosen in this spelling and the style asked for:")
                           (:csi "12;1" #\H)
                           (:text "Correct answer:      DECRQSS \"m\" answered \"0;38:5:100m\" (flag 1)")
                           (:csi "38:5:100" #\m))
                    (:expect-status "m" :params (0 (38 5 100)))
                    (:send (:csi "0" #\m))
                    (:show-observation :at (13 1) :label "Terminal answered:   ")
                    (:snapshot)))))
