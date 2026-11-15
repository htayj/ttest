(behaviour :id dec-vt520/cursor/decscusr-zero-selects-blinking-block :origin :dec-vt510
  :title "DECSCUSR with Ps 0 or no parameter selects the blinking block cursor"
  :description "CSI 0 SP q and CSI SP q select the same cursor style as CSI 1 SP q, the blinking block, which is the factory default; DECRQSS SP q then reports style 1."
  :plain-title "Asking for the standard cursor shape"
  :explain "A program can choose how the cursor looks: a block or an underline, blinking or steady. Asking for style 0, or leaving the number out, must give the standard look of these terminals, a blinking block, so a program that changed the cursor can put it back the way it was when it exits."
  :you-should-see "The cursor style was first set to a steady underline and then reset with the number 0. The terminal was asked which style is now in force: the line \"Terminal answered:\" must end like the \"Correct answer:\" line above it, with answered \"1 q\", where 1 means a blinking block (a \"flag\" number after it does not matter). The cursor sits as a block on the gap between the brackets at the end of the last text line (drawn as an outline box when the window is not the active one); it blinks, so a still picture can catch it switched off. A terminal that treats 0 as something else answers another number, such as \"2 q\" for a steady block, and one that ignores the change still shows \"4 q\" and an underline cursor."
  :exemplar (:system :xterm-520 :stand-in t
             :caveat "Stand-in: no VT520 emulator is available, so this is xterm 412 configured to identify as a VT520 (decTerminalID 520), not DEC VT520 firmware.")
  :sequences ((:csi "0 " #\q :name "DECSCUSR"))
  :area :cursor :observability (:status) :encoding-axis :any :detection :none :level 4
  :sources ((:doc :dec-vt510-doc :where "DECSCUSR—Set Cursor Style")
            (:doc :dec-vt520-doc :where "Chapter 5, DECSCUSR—Set Cursor Style, p. 5-127")
            (:doc :dec-vt520-doc :where "Chapter 5, DECRQSS—Request Selection or Setting, p. 5-113 (Set Cursor Style, SP q)")
            (:doc :ctlseqs :where "CSI Ps SP q, Set cursor style (DECSCUSR)"))
  :status :verified-provisional
  :notes "Both RMs list \"0, 1 or none\" as the blinking block; neither says how DECRPSS spells style 0. vttest (vt520.c rpt_DECSCUSR) expects 1 for a request of 0, and so does this behaviour. The style is a picture-only property, so the rule is scored through the DECRQSS SP q report (Level 3 and up, available at Level 5); the cursor's look is evidence in the demo screenshot only. Each test restores the steady block (2) because xterm starts with a steady block (cursorBlink false) and a blinking cursor would make later screenshots unstable; on a real VT520 the power-up style is the blinking block. libvterm (state.c, DECSCUSR and the DECRQSS query) also maps 0 to the blinking block and reports 1. ghostty-vt reports 2 after CSI 0 SP q: it reads 0 as the configured default cursor, which for libghostty is a steady block, so the cross-check fails there; the RMs, ctlseqs, vttest and libvterm all read 0 as the blinking block."
  :tests ((test :slug :zero :kind :status
            :steps ((:send (:csi "4 " #\q) (:csi "0 " #\q))
                    (:expect-status " q" :params (1)))
            :restore ((:send (:csi "2 " #\q))))
          (test :slug :no-parameter :kind :status
            :steps ((:send (:csi "2 " #\q) (:csi " " #\q))
                    (:expect-status " q" :params (1)))
            :restore ((:send (:csi "2 " #\q))))
          (test :slug :demo :kind :status
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking for the standard cursor shape")
                           (:csi "3;1" #\H)
                           (:text "The cursor was set to a steady underline (style 4), then to style 0, which")
                           (:csi "4;1" #\H)
                           (:text "means the standard look: a blinking block (style 1). Then the terminal was")
                           (:csi "5;1" #\H) (:text "asked which cursor style is in force.")
                           (:csi "7;1" #\H) (:text "Correct answer:      DECRQSS \" q\" answered \"1 q\"")
                           (:csi "10;1" #\H)
                           (:text "The cursor should be a block on the gap in these brackets: [ ]")
                           (:csi "11;1" #\H)
                           (:text "It blinks, so a still picture may catch it switched off.")
                           (:csi "4 " #\q) (:csi "0 " #\q))
                    (:expect-status " q" :params (1))
                    (:show-observation :at (8 1) :label "Terminal answered:   ")
                    (:send (:csi "10;61" #\H))
                    (:expect-cursor 10 61)
                    (:snapshot))
            :restore ((:send (:csi "2 " #\q))))))

(behaviour :id dec-vt520/cursor/decscusr-selects-block-styles :origin :dec-vt510
  :title "DECSCUSR 1 and 2 select the blinking and the steady block cursor"
  :description "CSI 1 SP q selects a blinking block cursor and CSI 2 SP q a steady block; DECRQSS SP q reports the style in force as 1 or 2."
  :plain-title "Choosing a block cursor, blinking or steady"
  :explain "A program can ask for the cursor to be a solid block that either blinks or stays lit. Editors use this to show which mode they are in, for example a block while moving around and something thinner while typing, and they rely on the terminal to keep the style they chose."
  :you-should-see "The cursor style was set to a steady block (style 2) after being an underline. The line \"Terminal answered:\" must end like the \"Correct answer:\" line above it, with answered \"2 q\" (a \"flag\" number after it does not matter), and the cursor is a block that does not blink, covering the gap between the brackets at the end of the last text line (a terminal whose window is not the active one may draw it as an outline box). A terminal that ignores the change still shows an underline cursor and answers \"3 q\"; one that cannot tell blinking from steady answers \"1 q\"."
  :exemplar (:system :xterm-520 :stand-in t
             :caveat "Stand-in: no VT520 emulator is available, so this is xterm 412 configured to identify as a VT520 (decTerminalID 520), not DEC VT520 firmware.")
  :sequences ((:csi "Ps " #\q :name "DECSCUSR"))
  :area :cursor :observability (:status) :encoding-axis :any :detection :none :level 4
  :sources ((:doc :dec-vt510-doc :where "DECSCUSR—Set Cursor Style")
            (:doc :dec-vt520-doc :where "Chapter 5, DECSCUSR—Set Cursor Style, p. 5-127")
            (:doc :dec-vt520-doc :where "Chapter 5, DECRQSS—Request Selection or Setting, p. 5-113 (Set Cursor Style, SP q)")
            (:doc :ctlseqs :where "CSI Ps SP q, Set cursor style (DECSCUSR)"))
  :status :verified-provisional
  :notes "The bar styles 5 and 6 are xterm extensions (ctlseqs), not VT510/VT520 styles, and belong to an xterm-family standard. Each test starts from a different style so a terminal that never changes style cannot pass, and restores the steady block (see decscusr-zero-selects-blinking-block)."
  :tests ((test :slug :blinking-block :kind :status
            :steps ((:send (:csi "4 " #\q) (:csi "1 " #\q))
                    (:expect-status " q" :params (1)))
            :restore ((:send (:csi "2 " #\q))))
          (test :slug :steady-block :kind :status
            :steps ((:send (:csi "3 " #\q) (:csi "2 " #\q))
                    (:expect-status " q" :params (2)))
            :restore ((:send (:csi "2 " #\q))))
          (test :slug :demo :kind :status
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Choosing a block cursor, blinking or steady")
                           (:csi "3;1" #\H)
                           (:text "The cursor was a blinking underline (style 3) and was then set to a steady")
                           (:csi "4;1" #\H)
                           (:text "block (style 2). Then the terminal was asked which cursor style is in force.")
                           (:csi "6;1" #\H) (:text "Correct answer:      DECRQSS \" q\" answered \"2 q\"")
                           (:csi "9;1" #\H)
                           (:text "The cursor should be a solid block covering the gap in these brackets: [ ]")
                           (:csi "10;1" #\H)
                           (:text "It should stay lit. A thin line under the gap means the style did not change.")
                           (:csi "3 " #\q) (:csi "2 " #\q))
                    (:expect-status " q" :params (2))
                    (:show-observation :at (7 1) :label "Terminal answered:   ")
                    (:send (:csi "9;73" #\H))
                    (:expect-cursor 9 73)
                    (:snapshot))
            :restore ((:send (:csi "2 " #\q))))))

(behaviour :id dec-vt520/cursor/decscusr-selects-underline-styles :origin :dec-vt510
  :title "DECSCUSR 3 and 4 select the blinking and the steady underline cursor"
  :description "CSI 3 SP q selects a blinking underline cursor and CSI 4 SP q a steady underline; DECRQSS SP q reports the style in force as 3 or 4."
  :plain-title "Choosing an underline cursor, blinking or steady"
  :explain "Instead of a solid block, a program can ask for the cursor to be a thin line under the character position, blinking or steady. Editors commonly switch to it while text is being typed, so a terminal that ignores the request leaves the user unsure which mode they are in."
  :you-should-see "The cursor style was set to a steady underline (style 4) after being a block. The line \"Terminal answered:\" must end like the \"Correct answer:\" line above it, with answered \"4 q\" (a \"flag\" number after it does not matter), and the cursor is a thin steady line under the gap between the brackets at the end of the last text line. A terminal that ignores the change still shows a block cursor and answers \"1 q\"; one that cannot tell blinking from steady answers \"3 q\"."
  :exemplar (:system :xterm-520 :stand-in t
             :caveat "Stand-in: no VT520 emulator is available, so this is xterm 412 configured to identify as a VT520 (decTerminalID 520), not DEC VT520 firmware.")
  :sequences ((:csi "Ps " #\q :name "DECSCUSR"))
  :area :cursor :observability (:status) :encoding-axis :any :detection :none :level 4
  :sources ((:doc :dec-vt510-doc :where "DECSCUSR—Set Cursor Style")
            (:doc :dec-vt520-doc :where "Chapter 5, DECSCUSR—Set Cursor Style, p. 5-127")
            (:doc :dec-vt520-doc :where "Chapter 5, DECRQSS—Request Selection or Setting, p. 5-113 (Set Cursor Style, SP q)")
            (:doc :ctlseqs :where "CSI Ps SP q, Set cursor style (DECSCUSR)"))
  :status :verified-provisional
  :notes "Each test starts from a block style so a terminal that never changes style cannot pass, and restores the steady block (see decscusr-zero-selects-blinking-block)."
  :tests ((test :slug :blinking-underline :kind :status
            :steps ((:send (:csi "2 " #\q) (:csi "3 " #\q))
                    (:expect-status " q" :params (3)))
            :restore ((:send (:csi "2 " #\q))))
          (test :slug :steady-underline :kind :status
            :steps ((:send (:csi "1 " #\q) (:csi "4 " #\q))
                    (:expect-status " q" :params (4)))
            :restore ((:send (:csi "2 " #\q))))
          (test :slug :demo :kind :status
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Choosing an underline cursor, blinking or steady")
                           (:csi "3;1" #\H)
                           (:text "The cursor was a blinking block (style 1) and was then set to a steady")
                           (:csi "4;1" #\H)
                           (:text "underline (style 4). Then the terminal was asked which cursor style is in")
                           (:csi "5;1" #\H) (:text "force.")
                           (:csi "7;1" #\H) (:text "Correct answer:      DECRQSS \" q\" answered \"4 q\"")
                           (:csi "10;1" #\H)
                           (:text "The cursor should be a thin line under the gap in these brackets: [ ]")
                           (:csi "11;1" #\H)
                           (:text "A solid block on the gap means the style did not change.")
                           (:csi "1 " #\q) (:csi "4 " #\q))
                    (:expect-status " q" :params (4))
                    (:show-observation :at (8 1) :label "Terminal answered:   ")
                    (:send (:csi "10;68" #\H))
                    (:expect-cursor 10 68)
                    (:snapshot))
            :restore ((:send (:csi "2 " #\q))))))
