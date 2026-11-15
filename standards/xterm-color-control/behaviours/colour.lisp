(behaviour :id xterm-color-control/colour/osc-four-reports-palette-colour :origin :xterm
  :title "OSC 4 ; c ; ? is answered OSC 4 ; c ; rgb:… with palette colour c"
  :description "When the colour specification in OSC 4 ; c ; spec is ?, the terminal does not change colour c but replies with the control that would set it to its current value, OSC 4 ; c ; rgb:RRRR/GGGG/BBBB, using the same string terminator as the query."
  :plain-title "Asking what colour a palette entry really is"
  :explain "The basic colours that programs ask for by number, such as \"red\", look different on every terminal, because each has its own palette and users change it. A program can ask what colour an entry really is, for example to pick text colours that stay readable, or to save the palette before changing it and put it back later."
  :you-should-see "The terminal was asked what colour entry 1 of its palette is (the colour programs get when they ask for red). The line \"Terminal answered:\" must start like the line \"Correct answer:\" above it, ESC ] 4 ; 1 ; r g b :, followed by three groups of hexadecimal digits for red, green and blue, and end with ESC \\. xterm's default red is c d c d / 0 0 0 0 / 0 0 0 0; other terminals have other reds. \"(no answer)\" means the terminal does not tell."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where the palette controls come from, so it is the reference itself; the picture is xterm's own window.")
  :sequences ((:osc "4;Pc;?" :name "OSC4"))
  :area :colour :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Operating System Commands, OSC Ps ; Pt ST, Ps = 4 ; c ; spec, Change Color Number c; \"If a ? is given rather than a name or RGB specification, xterm replies with a control sequence of the same form\""))
  :status :verified
  :notes "The colour value depends on the terminal's palette, so the tests check the reply's form (OSC 4 ; c ; rgb: …). xterm answers with four hexadecimal digits per channel."
  :tests ((test :slug :colour-one :kind :reply
            :steps ((:send (:osc "4;1;?"))
                    (:expect-reply (:osc :terminator :st :payload (:prefix "4;1;rgb:")))))
          (test :slug :bel-terminator :kind :reply
            :steps ((:send (:bytes 27 93 52 59 49 59 63 7))
                    (:expect-reply (:osc :terminator :bel :payload (:prefix "4;1;rgb:")))))
          (test :slug :colour-two-hundred :kind :reply
            :steps ((:send (:osc "4;200;?"))
                    (:expect-reply (:osc :terminator :st :payload (:prefix "4;200;rgb:")))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking what colour a palette entry really is")
                           (:csi "3;1" #\H)
                           (:text "The terminal was asked what colour entry 1 of its palette (\"red\") is.")
                           (:csi "5;1" #\H)
                           (:text "Correct answer:      ESC ] 4 ; 1 ; r g b : red / green / blue ESC \\")
                           (:csi "8;1" #\H)
                           (:text "Each colour is a group of hexadecimal digits; xterm's red is cdcd/0000/0000.")
                           (:csi "9;1" #\H) (:text "Other terminals have other reds. No answer is a failure."))
                    (:send (:osc "4;1;?"))
                    (:expect-reply (:osc :terminator :st :payload (:prefix "4;1;rgb:")))
                    (:show-observation :at (6 1) :label "Terminal answered:   ")
                    (:snapshot)))))

(behaviour :id xterm-color-control/colour/osc-four-sets-palette-colour :origin :xterm
  :title "OSC 4 ; c ; spec changes palette colour c, and a later query reports the new value"
  :description "OSC 4 ; c ; spec sets palette entry c to the colour spec (an XParseColor name or RGB specification such as #123456 or rgb:ab/cd/ef). Text already shown in that colour changes with it, and OSC 4 ; c ; ? then reports the new value. OSC 104 ; c resets the entry to its configured colour."
  :plain-title "Changing a colour of the terminal's palette"
  :explain "A program can redefine a colour of the terminal's palette, for example so that \"red\" becomes a softer shade that suits its theme. Everything shown in that colour changes at once, including text already on the screen. Colour-scheme tools and some editors do this, and put the palette back when they finish."
  :you-should-see "The sentence on row 6 was written in palette colour 1, normally red, and colour 1 was then changed to a medium blue. The sentence must now be blue, not red. Below, the terminal was asked for colour 1; the line \"Terminal answered:\" must read ESC ] 4 ; 1 ; r g b : 0 0 0 0 / 8 0 8 0 / f f f f ESC \\, like the line \"Correct answer:\" above it. Red text, or an answer with other digits, means the colour was not changed."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where the palette controls come from, so it is the reference itself; the picture is xterm's own window.")
  :sequences ((:osc "4;Pc;spec" :name "OSC4"))
  :area :colour :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Operating System Commands, OSC Ps ; Pt ST, Ps = 4 ; c ; spec, Change Color Number c to the color specified by spec")
            (:doc :ctlseqs :where "Operating System Commands, OSC Ps ; Pt ST, Ps = 1 0 4 ; c, Reset Color Number c"))
  :status :verified
  :notes "xterm reports each channel with four hexadecimal digits, the two-digit value repeated (#12 → 1212), as XParseColor scales it. Every test resets the entry with OSC 104 ; 1 in :restore."
  :tests ((test :slug :hash-form :kind :reply
            :steps ((:send (:osc "4;1;#123456") (:osc "4;1;?"))
                    (:expect-reply (:osc :terminator :st :payload "4;1;rgb:1212/3434/5656")))
            :restore ((:send (:osc "104;1"))))
          (test :slug :rgb-form :kind :reply
            :steps ((:send (:osc "4;1;rgb:ab/cd/ef") (:osc "4;1;?"))
                    (:expect-reply (:osc :terminator :st :payload "4;1;rgb:abab/cdcd/efef")))
            :restore ((:send (:osc "104;1"))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Changing a colour of the terminal's palette")
                           (:csi "3;1" #\H)
                           (:text "The sentence below was written in palette colour 1, normally red. Colour 1")
                           (:csi "4;1" #\H) (:text "was then changed to a medium blue, so the sentence must now be blue.")
                           (:csi "6;1" #\H) (:csi "31" #\m)
                           (:text "This sentence is written in palette colour 1.") (:csi "0" #\m)
                           (:csi "8;1" #\H) (:text "Asked for colour 1 afterwards:")
                           (:csi "9;1" #\H)
                           (:text "Correct answer:      ESC ] 4 ; 1 ; r g b : 0 0 0 0 / 8 0 8 0 / f f f f ESC \\")
                           (:csi "12;1" #\H) (:text "Red text, or other digits, means the colour was not changed."))
                    (:send (:osc "4;1;rgb:00/80/ff") (:osc "4;1;?"))
                    (:expect-reply (:osc :terminator :st :payload "4;1;rgb:0000/8080/ffff"))
                    (:show-observation :at (10 1) :label "Terminal answered:   ")
                    (:snapshot))
            :restore ((:send (:osc "104;1"))))))

(behaviour :id xterm-color-control/colour/osc-ten-eleven-set-default-colours :origin :xterm
  :title "OSC 10 and OSC 11 change the default text and background colours, and ? reports them"
  :description "OSC 10 ; spec sets the default (VT100) text foreground colour and OSC 11 ; spec the default background, which SGR 39 and 49 return to. OSC 10 ; ? and OSC 11 ; ? reply OSC 10 ; rgb:… and OSC 11 ; rgb:… with the current values. OSC 110 and OSC 111 reset them."
  :plain-title "Changing the terminal's own text and background colours"
  :explain "Apart from the numbered palette, a terminal has a default text colour and a default background, the colours of ordinary uncoloured text. A program can change them, which recolours the whole window at once, and can ask for them; editors ask for the background to decide whether a light or a dark colour theme will be readable."
  :you-should-see "The default text colour was changed to yellow and the default background to dark navy blue, so the whole window must show yellow text on navy. Below, the terminal was asked for both; the two \"Terminal answered:\" lines must read ESC ] 1 0 ; r g b : f f f f / f f f f / 0 0 0 0 ESC \\ and ESC ] 1 1 ; r g b : 0 0 0 0 / 0 0 0 0 / 8 0 8 0 ESC \\, each like the \"Correct answer:\" line above it. The terminal's usual colours, or other digits, mean the change was ignored."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where these dynamic colour controls come from, so it is the reference itself; the picture is xterm's own window.")
  :sequences ((:osc "10;Pt" :name "OSC10")
              (:osc "11;Pt" :name "OSC11"))
  :area :colour :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Operating System Commands, OSC Ps ; Pt ST, Ps = 1 0, Change VT100 text foreground color to Pt; Ps = 1 1, Change VT100 text background color to Pt; \"If a ? is given ... xterm replies with a control sequence of the same form\"")
            (:doc :xterm-man :where "RESOURCES, VT100 Widget Resources, allowColorOps"))
  :status :verified
  :notes "Setting before asking makes the expected value fixed; asking for the configured default only shows the form, and libghostty-vt answers it only once a default colour has been set. :restore resets both with OSC 110 and OSC 111."
  :tests ((test :slug :foreground :kind :reply
            :steps ((:send (:osc "10;#ff8800") (:osc "10;?"))
                    (:expect-reply (:osc :terminator :st :payload "10;rgb:ffff/8888/0000")))
            :restore ((:send (:osc "110"))))
          (test :slug :background :kind :reply
            :steps ((:send (:osc "11;#102030") (:osc "11;?"))
                    (:expect-reply (:osc :terminator :st :payload "11;rgb:1010/2020/3030")))
            :restore ((:send (:osc "111"))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Changing the terminal's own text and background colours")
                           (:csi "3;1" #\H)
                           (:text "The default text colour was changed to yellow and the background to dark")
                           (:csi "4;1" #\H) (:text "navy blue: the whole window should show yellow text on navy.")
                           (:csi "6;1" #\H) (:text "The text colour, asked for afterwards:")
                           (:csi "7;1" #\H)
                           (:text "Correct answer:      ESC ] 1 0 ; r g b : f f f f / f f f f / 0 0 0 0 ESC \\")
                           (:csi "10;1" #\H) (:text "The background colour, asked for afterwards:")
                           (:csi "11;1" #\H)
                           (:text "Correct answer:      ESC ] 1 1 ; r g b : 0 0 0 0 / 0 0 0 0 / 8 0 8 0 ESC \\")
                           (:csi "14;1" #\H)
                           (:text "The usual colours, or other digits, mean the change was ignored."))
                    (:send (:osc "10;#ffff00") (:osc "11;#000080") (:osc "10;?"))
                    (:expect-reply (:osc :terminator :st :payload "10;rgb:ffff/ffff/0000"))
                    (:show-observation :at (8 1) :label "Terminal answered:   ")
                    (:send (:osc "11;?"))
                    (:expect-reply (:osc :terminator :st :payload "11;rgb:0000/0000/8080"))
                    (:show-observation :at (12 1) :label "Terminal answered:   ")
                    (:snapshot))
            :restore ((:send (:osc "110") (:osc "111"))))))
