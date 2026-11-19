(behaviour :id xterm-title/title/osc-two-sets-window-title :origin :dtterm
  :title "OSC 2 ; Pt sets the window title, which XTWINOPS 21 reports back as OSC l Pt ST"
  :description "OSC 2 ; Pt ST changes the window title to Pt. CSI 21 t asks for the window title; the terminal answers OSC l title ST, so after OSC 2 ; Pt the report carries Pt."
  :plain-title "Setting the window title"
  :explain "A program can give the terminal window a title, the text the desktop shows in the window's title bar and task list. Shells put the current directory or command there and editors the name of the file being edited. The terminal can also be asked what the title is, which is how ttest checks that the title was set."
  :you-should-see "The window title was set to ttest-title and the terminal was then asked what its title is. The line \"Terminal answered:\" must read ESC ] l t t e s t - t i t l e ESC \\, like the line \"Correct answer:\" above it: the small letter l marks a window title. Another title means it was not set; \"(no answer)\" means the terminal does not report its title, so the setting could not be checked."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed, which xterm needs before it reports its title. Setting the title began in CDE dtterm; xterm is the reference implementation here. The picture shows xterm's text area only, without the title bar, so the title appears only as the terminal's answer.")
  :sequences ((:osc "2;Pt" :name "OSC2")
              (:csi "21" #\t :name "XTWINOPS"))
  :area :title :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Operating System Commands, OSC Ps ; Pt ST, Ps = 2, Change Window Title to Pt")
            (:doc :ctlseqs :where "Functions using CSI, CSI Ps ; Ps ; Ps t, Window manipulation (XTWINOPS), Ps = 2 1, Report xterm window's title")
            (:doc :xterm-man :where "RESOURCES, VT100 Widget Resources, allowWindowOps"))
  :status :verified-provisional
  :notes "Reporting the title is a window operation that xterm disables unless allowWindowOps is set (GetWinTitle is in the default disallowedWindowOps); a terminal that sets titles but never reports them is unsupported here because the setting cannot be observed in-band."
  :tests ((test :slug :reported :kind :reply
            :steps ((:send (:osc "2;ttest window title") (:csi "21" #\t))
                    (:expect-reply (:osc :terminator :st :payload "lttest window title"))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Setting the window title")
                           (:csi "3;1" #\H)
                           (:text "The window title was set to ttest-title, then the terminal was asked")
                           (:csi "4;1" #\H) (:text "what its title is.")
                           (:csi "6;1" #\H)
                           (:text "Correct answer:      ESC ] l t t e s t - t i t l e ESC \\")
                           (:csi "9;1" #\H)
                           (:text "The small l marks a window title. Another title, or no answer, is a failure."))
                    (:send (:osc "2;ttest-title") (:csi "21" #\t))
                    (:expect-reply (:osc :terminator :st :payload "lttest-title"))
                    (:show-observation :at (7 1) :label "Terminal answered:   ")
                    (:snapshot)))))

(behaviour :id xterm-title/title/osc-zero-sets-title-and-icon-label :origin :dtterm
  :title "OSC 0 ; Pt sets both the icon label and the window title"
  :description "OSC 0 ; Pt ST changes the icon name and the window title to Pt; afterwards CSI 20 t reports OSC L Pt ST (icon label) and CSI 21 t reports OSC l Pt ST (window title)."
  :plain-title "Setting the window title and the icon name together"
  :explain "Besides the window title, a terminal keeps a second, shorter name for when the window is shown as an icon or in a task list. The most common way programs set a title sets both names at once, and shells use it on every prompt, so a terminal that sets only one of them shows stale text in the other place."
  :you-should-see "Both names were set to ttest-both in one go, then the terminal was asked for each. For the icon name the line \"Terminal answered:\" must read ESC ] L t t e s t - b o t h ESC \\ (capital L), and for the window title ESC ] l t t e s t - b o t h ESC \\ (small l), each matching the \"Correct answer:\" line above it. A different name on either line means only one of the two was set; \"(no answer)\" means the terminal does not report the name."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed, which xterm needs before it reports its titles. Setting both names at once began in CDE dtterm; xterm is the reference implementation here. The picture shows xterm's text area only, so the names appear only as the terminal's answers.")
  :sequences ((:osc "0;Pt" :name "OSC0")
              (:csi "20" #\t :name "XTWINOPS")
              (:csi "21" #\t :name "XTWINOPS"))
  :area :title :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Operating System Commands, OSC Ps ; Pt ST, Ps = 0, Change Icon Name and Window Title to Pt")
            (:doc :ctlseqs :where "Functions using CSI, CSI Ps ; Ps ; Ps t, Window manipulation (XTWINOPS), Ps = 2 0, Report xterm window's icon label; Ps = 2 1, Report xterm window's title"))
  :status :verified-provisional
  :tests ((test :slug :icon-label :kind :reply
            :steps ((:send (:osc "0;ttest both names") (:csi "20" #\t))
                    (:expect-reply (:osc :terminator :st :payload "Lttest both names"))))
          (test :slug :window-title :kind :reply
            :steps ((:send (:osc "0;ttest both names") (:csi "21" #\t))
                    (:expect-reply (:osc :terminator :st :payload "lttest both names"))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Setting the window title and the icon name together")
                           (:csi "3;1" #\H)
                           (:text "Both names were set to ttest-both at once, then each was asked for.")
                           (:csi "5;1" #\H) (:text "The icon name (capital L):")
                           (:csi "6;1" #\H) (:text "Correct answer:      ESC ] L t t e s t - b o t h ESC \\")
                           (:csi "9;1" #\H) (:text "The window title (small l):")
                           (:csi "10;1" #\H) (:text "Correct answer:      ESC ] l t t e s t - b o t h ESC \\")
                           (:csi "13;1" #\H)
                           (:text "Each pair of lines should match; a different name means one was not set."))
                    (:send (:osc "0;ttest-both") (:csi "20" #\t))
                    (:expect-reply (:osc :terminator :st :payload "Lttest-both"))
                    (:show-observation :at (7 1) :label "Terminal answered:   ")
                    (:send (:csi "21" #\t))
                    (:expect-reply (:osc :terminator :st :payload "lttest-both"))
                    (:show-observation :at (11 1) :label "Terminal answered:   ")
                    (:snapshot)))))

(behaviour :id xterm-title/title/title-stack-push-and-pop :origin :xterm
  :title "XTWINOPS 22 pushes the titles on a stack and XTWINOPS 23 pops them back"
  :description "CSI 22 ; 0 t saves the icon label and window title on a stack; CSI 23 ; 0 t restores the most recently saved pair and removes it from the stack. A title set between the two is replaced by the saved one."
  :plain-title "Saving the window title and putting it back later"
  :explain "A program that changes the window title, such as an editor showing the file name, can first save the title the shell had set and put it back when it exits. Without this the window keeps showing the editor's title after the editor has gone."
  :you-should-see "The title was set to ttest-first and saved, then changed to ttest-second, then the saved one was put back. Asked in between, the terminal must answer ESC ] l t t e s t - s e c o n d ESC \\; asked at the end, ESC ] l t t e s t - f i r s t ESC \\. Each \"Terminal answered:\" line must match the \"Correct answer:\" line above it. If the last answer still says ttest-second, the saved title was not put back; \"(no answer)\" means the terminal does not report its title."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where the title stack comes from, so it is the reference itself; the picture shows xterm's text area only, so the titles appear only as the terminal's answers.")
  :sequences ((:csi "22;0" #\t :name "XTWINOPS")
              (:csi "23;0" #\t :name "XTWINOPS")
              (:osc "2;Pt" :name "OSC2"))
  :area :title :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Functions using CSI, CSI Ps ; Ps ; Ps t, Window manipulation (XTWINOPS), Ps = 2 2 ; 0, Save xterm icon and window title on stack; Ps = 2 3 ; 0, Restore xterm icon and window title from stack"))
  :status :verified
  :notes "Pushes and pops are balanced within each test so the stack is empty again afterwards."
  :tests ((test :slug :pop-restores :kind :reply
            :steps ((:send (:osc "2;ttest first") (:csi "22;0" #\t) (:osc "2;ttest second") (:csi "21" #\t))
                    (:expect-reply (:osc :terminator :st :payload "lttest second"))
                    (:send (:csi "23;0" #\t) (:csi "21" #\t))
                    (:expect-reply (:osc :terminator :st :payload "lttest first"))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Saving the window title and putting it back later")
                           (:csi "3;1" #\H)
                           (:text "The title was set to ttest-first and saved, then changed to ttest-second.")
                           (:csi "5;1" #\H) (:text "Asked for the title now:")
                           (:csi "6;1" #\H) (:text "Correct answer:      ESC ] l t t e s t - s e c o n d ESC \\")
                           (:csi "9;1" #\H) (:text "Then the saved title was put back. Asked again:")
                           (:csi "10;1" #\H) (:text "Correct answer:      ESC ] l t t e s t - f i r s t ESC \\")
                           (:csi "13;1" #\H)
                           (:text "Each pair of lines should match; ttest-second at the end is a failure."))
                    (:send (:osc "2;ttest-first") (:csi "22;0" #\t) (:osc "2;ttest-second") (:csi "21" #\t))
                    (:expect-reply (:osc :terminator :st :payload "lttest-second"))
                    (:show-observation :at (7 1) :label "Terminal answered:   ")
                    (:send (:csi "23;0" #\t) (:csi "21" #\t))
                    (:expect-reply (:osc :terminator :st :payload "lttest-first"))
                    (:show-observation :at (11 1) :label "Terminal answered:   ")
                    (:snapshot)))))

(behaviour :id xterm-title/title/xtsmtitle-reports-title-in-hexadecimal :origin :xterm
  :title "XTSMTITLE 1 makes title reports hexadecimal; XTRMTITLE 1 turns that off; DECRQSS > Ps t reports the mode"
  :description "CSI > 1 t enables the title-mode feature \"query window/icon labels using hexadecimal\": CSI 21 t then reports the title with every byte as two hexadecimal digits. CSI > 1 T resets the feature, so reports return to plain text. DCS $ q > 1 t ST asks whether the feature is set and is answered DCS 1 $ r > Ps t ST with Ps 1 (set) or 0 (reset)."
  :plain-title "Getting the window title back as hexadecimal digits"
  :explain "A window title can contain characters that would confuse a program reading the terminal's reply, or that a shell script cannot handle. A program can therefore ask the terminal to spell the title as hexadecimal digits when it reports it, and switch that off again afterwards."
  :you-should-see "The title was set to abc. With the hexadecimal setting on, asking for the title must give ESC ] l 6 1 6 2 6 3 ESC \\ (61, 62 and 63 are the codes of a, b and c); with it off again, ESC ] l a b c ESC \\. Each \"Terminal answered:\" line must match the \"Correct answer:\" line above it. Plain abc in the first answer means the setting was ignored; \"(no answer)\" means the terminal does not report its title."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where the title modes come from, so it is the reference itself; the picture shows xterm's text area only, so the titles appear only as the terminal's answers.")
  :sequences ((:csi ">1" #\t :name "XTSMTITLE")
              (:csi ">1" #\T :name "XTRMTITLE")
              (:csi "21" #\t :name "XTWINOPS"))
  :area :title :observability (:reply :status) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Functions using CSI, CSI > Pm t, Set one or more features of the title modes (XTSMTITLE), Ps = 1, Query window/icon labels using hexadecimal")
            (:doc :ctlseqs :where "Functions using CSI, CSI > Pm T, Reset title mode features to default value (XTRMTITLE)")
            (:doc :ctlseqs :where "Device-Control functions, DCS $ q Pt ST, Request Status String (DECRQSS), > Pm t -> XTSMTITLE (xterm)")
            (:doc :ctlseqs :where "Title Modes"))
  :status :verified
  :notes "Every test resets the feature in :restore so later title reports are plain text again. ctlseqs lists > Pm t as a DECRQSS selector and says the reply carries the corresponding CSI string; that xterm answers > 1 t with 1 or 0 in place of the feature number (DCS 1 $ r > 1 t ST while the feature is set, > 0 t when reset) is its implementation (misc.c, patch 412), which the status-report test pins down."
  :tests ((test :slug :hex-report :kind :reply
            :steps ((:send (:osc "2;abc") (:csi ">1" #\t) (:csi "21" #\t))
                    (:expect-reply (:osc :terminator :st :payload "l616263"))
                    (:send (:csi ">1" #\T) (:csi "21" #\t))
                    (:expect-reply (:osc :terminator :st :payload "labc")))
            :restore ((:send (:csi ">1" #\T))))
          (test :slug :status-report :kind :status
            :steps ((:send (:csi ">1" #\t))
                    (:expect-status ">1t" :params (1))
                    (:send (:csi ">1" #\T))
                    (:expect-status ">1t" :params (0)))
            :restore ((:send (:csi ">1" #\T))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Getting the window title back as hexadecimal digits")
                           (:csi "3;1" #\H)
                           (:text "The title was set to abc. With hexadecimal reports switched on:")
                           (:csi "4;1" #\H) (:text "Correct answer:      ESC ] l 6 1 6 2 6 3 ESC \\")
                           (:csi "7;1" #\H) (:text "With hexadecimal reports switched off again:")
                           (:csi "8;1" #\H) (:text "Correct answer:      ESC ] l a b c ESC \\")
                           (:csi "11;1" #\H)
                           (:text "61, 62 and 63 are the codes of a, b and c. Each pair of lines should match."))
                    (:send (:osc "2;abc") (:csi ">1" #\t) (:csi "21" #\t))
                    (:expect-reply (:osc :terminator :st :payload "l616263"))
                    (:show-observation :at (5 1) :label "Terminal answered:   ")
                    (:send (:csi ">1" #\T) (:csi "21" #\t))
                    (:expect-reply (:osc :terminator :st :payload "labc"))
                    (:show-observation :at (9 1) :label "Terminal answered:   ")
                    (:snapshot))
            :restore ((:send (:csi ">1" #\T))))))
