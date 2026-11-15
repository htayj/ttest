(behaviour :id dec-vt520/colour/decac-assigns-normal-text-colours :origin :dec-vt520
  :title "DECAC assigns the normal-text colours, reported back by DECRQSS"
  :description "On the colour VT525, CSI 1 ; Pf ; Pb , | selects colour-map entries Pf and Pb as the foreground and background of normal text (text written with no colour attributes) in ANSI SGR colour mode; DECRQSS 1 , | reports 1 ; Pf ; Pb , |."
  :plain-title "Changing the colours of ordinary text (VT525)"
  :explain "The colour VT525 lets a program choose which two colours ordinary text uses, the letters and the background behind them, out of its sixteen colours. Text written afterwards without any colour of its own comes out in that pair, and a program can ask the terminal which pair is in force."
  :you-should-see "Normal text was set to colour 3 (yellow) on colour 4 (blue) and the terminal was then asked for that setting. The line \"Terminal answered:\" must end like the \"Correct answer:\" line above it, with answered \"1;3;4,|\" (a \"flag\" number after it does not matter), and the last line, written after the change, is yellow on blue. A terminal without the VT525 colour functions shows \"answered nothing\" and leaves the last line in its usual colours."
  :exemplar (:system :xterm-520 :stand-in t
             :caveat "Stand-in: no VT525 emulator is available, so this is xterm 412 configured as a VT520 (decTerminalID 520), not DEC firmware. xterm implements the VT525 colour functions only when configured as a VT525 (decTerminalID 525), so this capture shows them missing.")
  :sequences ((:csi "1;Pf;Pb," #\| :name "DECAC"))
  :area :colour :observability (:status) :encoding-axis :any :detection (:da1-feature 22) :required nil
  :level 5
  :sources ((:doc :dec-vt520-doc :where "Chapter 5, DECAC—Assign Color, p. 5-16")
            (:doc :dec-vt520-doc :where "Chapter 2, 2.9.4 Select Color Mode, Table 2-5 Default Graphic Renditions, p. 2-32")
            (:doc :dec-vt520-doc :where "Chapter 5, DECRQSS—Request Selection or Setting, p. 5-112 (Assign Color, , |)")
            (:doc :ctlseqs :where "CSI Ps ; Pf ; Pb , |, Assign Color (DECAC), VT525 only"))
  :status :draft
  :notes "VT525 only (DA1 extension 22, colour); a VT520 does not report 22 and the behaviour is not applicable there. Colour indices 3 and 4 are yellow and blue in the VT525 default map (VT520 RM 4.7.5 SGR table, p. 4-20). The VT520 RM (p. 5-16) says DECAC is reported by DECRQSS with Ps1 selecting the item but does not print the reply; the reply shape 1;Pf;Pb,| follows the DECRPSS rule (p. 5-102) that D...D repeats the control function without CSI, and vttest (vt520.c rpt_DECAC) expects the same three numbers with Ps1 first. No available subject answers it, so the behaviour stays :draft. xterm 412 implements DECAC only at decTerminalID 525, and its DECRPSS for 1,| omits Ps1 and separates the colours with a comma (misc.c); xterm at 520 advertises 22 in DA1 for SGR colour but ignores DECAC, so this behaviour fails on the xterm-520 stand-in. Observed on xterm 412 with decTerminalID 525 (scratch run, allowWindowOps false; no such subject yet): the colours change as requested and the report reads \"3,4,|\", so the reply shape fails there too. The test restores the factory pair 7 on 0 (Table 2-5)."
  :tests ((test :slug :normal-text :kind :status
            :steps ((:send (:csi "1;3;4," #\|))
                    (:expect-status "1,|" :params (1 3 4)))
            :restore ((:send (:csi "1;7;0," #\|))))
          (test :slug :demo :kind :status
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Changing the colours of ordinary text (VT525)")
                           (:csi "3;1" #\H)
                           (:text "Normal text was set to colour 3 (yellow) on colour 4 (blue), then the terminal")
                           (:csi "4;1" #\H) (:text "was asked for that setting.")
                           (:csi "6;1" #\H) (:text "Correct answer:      DECRQSS \"1,|\" answered \"1;3;4,|\"")
                           (:csi "1;3;4," #\|))
                    (:expect-status "1,|" :params (1 3 4))
                    (:show-observation :at (7 1) :label "Terminal answered:   ")
                    (:send (:csi "9;1" #\H)
                           (:text "This line was written after the change and should be yellow on blue.")
                           (:csi "11;1" #\H))
                    (:snapshot))
            :restore ((:send (:csi "1;7;0," #\|))))))

(behaviour :id dec-vt520/colour/decatc-assigns-attribute-colours :origin :dec-vt520
  :title "DECATC assigns colours to an attribute combination, reported back by DECRQSS"
  :description "On the colour VT525, CSI Ps1 ; Pf ; Pb , } selects colour-map entries Pf and Pb for text with the attribute combination Ps1 (0 normal … 15 bold reverse underline blink) in alternate colour mode; DECRQSS Ps1 , } reports Ps1 ; Pf ; Pb , }."
  :plain-title "Colours for bold, underlined or reverse text (VT525)"
  :explain "Older terminals showed bold, underlined, blinking or reverse text in one colour. The colour VT525 can instead show each combination of these styles in its own pair of colours, chosen by the program, and can be asked which pair it uses for each one."
  :you-should-see "The terminal was told to show reverse text as colour 1 (red) on colour 6 (cyan) in its alternate colour mode and then asked for that setting. The line \"Terminal answered:\" must end like the \"Correct answer:\" line above it, with answered \"2;1;6,}\" (a \"flag\" number after it does not matter). Nothing else on the screen changes, because the terminal is not in alternate colour mode. A terminal without the VT525 colour functions shows \"answered nothing\"."
  :exemplar (:system :xterm-520 :stand-in t
             :caveat "Stand-in: no VT525 emulator is available, so this is xterm 412 configured as a VT520 (decTerminalID 520), not DEC firmware. xterm implements the VT525 colour functions only when configured as a VT525 (decTerminalID 525), so this capture shows them missing.")
  :sequences ((:csi "Ps1;Pf;Pb," #\} :name "DECATC"))
  :area :colour :observability (:status) :encoding-axis :any :detection (:da1-feature 22) :required nil
  :level 5
  :sources ((:doc :dec-vt520-doc :where "Chapter 5, DECATC—Alternate Text Color, p. 5-22")
            (:doc :dec-vt520-doc :where "Chapter 2, 2.9.2 Alternate Text Colors, p. 2-30")
            (:doc :dec-vt520-doc :where "Chapter 5, DECRQSS—Request Selection or Setting, p. 5-112 (Alternate Text Color, ,})")
            (:doc :ctlseqs :where "CSI Ps ; Pf ; Pb , }, Alternate Text Color (DECATC), VT525 only"))
  :status :draft
  :notes "VT525 only (DA1 extension 22); not applicable on a VT520. The alternate colours apply only when the colour mode is Alternate color (DECSTGLT 1 or 2), so the setting is invisible in the default ANSI SGR colour mode and only the report can be scored. vttest (vt520.c rpt_DECATC) expects Ps1;Pf;Pb back. xterm 412 implements DECATC only at decTerminalID 525 and then reports Ps1;Pf;Pb,} as expected; at 520 it advertises 22 but ignores DECATC, so this behaviour fails on the xterm-520 stand-in. It passes on xterm 412 with decTerminalID 525 (scratch run, allowWindowOps false; no such subject yet), and xterm misc.c formats its DECATC report as Ps1;Pf;Pb,}. No available subject answers it, so the behaviour stays :draft. The RMs give no factory default per attribute combination, so the test changes entry 2 (reverse) and does not restore it; the change has no visible effect outside alternate colour mode."
  :tests ((test :slug :reverse :kind :status
            :steps ((:send (:csi "2;1;6," #\}))
                    (:expect-status "2,}" :params (2 1 6))))
          (test :slug :demo :kind :status
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Colours for bold, underlined or reverse text (VT525)")
                           (:csi "3;1" #\H)
                           (:text "The terminal was told to show reverse text as colour 1 (red) on colour 6")
                           (:csi "4;1" #\H)
                           (:text "(cyan) when it uses its alternate colour mode, then asked for that setting.")
                           (:csi "6;1" #\H) (:text "Correct answer:      DECRQSS \"2,}\" answered \"2;1;6,}\"")
                           (:csi "2;1;6," #\}))
                    (:expect-status "2,}" :params (2 1 6))
                    (:show-observation :at (7 1) :label "Terminal answered:   ")
                    (:send (:csi "10;1" #\H))
                    (:snapshot)))))
