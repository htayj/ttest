(behaviour :id xterm-mouse/modes/mouse-tracking-modes-are-stored :origin :xterm
  :title "Mouse tracking modes 1000, 1002 and 1003 are set and reset by DECSET/DECRST and reported by DECRQM"
  :description "CSI ? 1000 h, CSI ? 1002 h and CSI ? 1003 h turn on button, button-motion and any-motion mouse tracking; the matching CSI ? Pm l turns each off. A DECRQM for the mode answers 1 (set) while it is on and 2 (reset) after it was turned off. Only the stored state is checked here; the mouse reports themselves need mouse input."
  :plain-title "Turning mouse reporting on and off"
  :explain "Programs such as editors, file managers and tmux ask the terminal to report mouse clicks and movement so the mouse can be used inside them. They switch reporting on when they start and off when they exit; if the terminal does not keep track of the switch, clicks either never reach the program or keep arriving as garbage after it has gone."
  :you-should-see "Mouse reporting of clicks (mode 1000) was switched on and the terminal was asked whether it is on. The line \"Terminal answered:\" must read \"DECRQM says ?1000 is set (1)\", like the line \"Correct answer:\" above it: the terminal's own report that the setting is on. \"reset (2)\" means the switch was ignored, \"not recognised (0)\" means the terminal has no such setting, and \"(no answer)\" means it cannot report settings at all."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where these mouse modes come from, so it is the reference itself; the picture is xterm's own window.")
  :sequences ((:csi "?1000" #\h :name "?1000")
              (:csi "?1002" #\h :name "?1002")
              (:csi "?1003" #\h :name "?1003"))
  :area :modes :observability (:mode) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Functions using CSI, CSI ? Pm h, DECSET, Ps = 1 0 0 0, Send Mouse X & Y on button press and release; Ps = 1 0 0 2, Use Cell Motion Mouse Tracking; Ps = 1 0 0 3, Use All Motion Mouse Tracking")
            (:doc :ctlseqs :where "Mouse Tracking"))
  :status :verified
  :notes "Mode storage only, per m2-design 1.3: the event encodings need mouse injection and are deferred to M3. Every test turns the mode off again in :restore."
  :tests ((test :slug :button-tracking :kind :mode
            :steps ((:send (:csi "?1000" #\h))
                    (:expect-mode (:dec 1000) :set)
                    (:send (:csi "?1000" #\l))
                    (:expect-mode (:dec 1000) :reset))
            :restore ((:send (:csi "?1000" #\l))))
          (test :slug :button-motion :kind :mode
            :steps ((:send (:csi "?1002" #\h))
                    (:expect-mode (:dec 1002) :set)
                    (:send (:csi "?1002" #\l))
                    (:expect-mode (:dec 1002) :reset))
            :restore ((:send (:csi "?1002" #\l))))
          (test :slug :any-motion :kind :mode
            :steps ((:send (:csi "?1003" #\h))
                    (:expect-mode (:dec 1003) :set)
                    (:send (:csi "?1003" #\l))
                    (:expect-mode (:dec 1003) :reset))
            :restore ((:send (:csi "?1003" #\l))))
          (test :slug :demo :kind :mode
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Turning mouse reporting on and off")
                           (:csi "3;1" #\H)
                           (:text "Reporting of mouse clicks (setting 1000) was switched on, then the")
                           (:csi "4;1" #\H) (:text "terminal was asked whether it is on.")
                           (:csi "6;1" #\H) (:text "Correct answer:      DECRQM says ?1000 is set (1)")
                           (:csi "9;1" #\H)
                           (:text "\"reset (2)\" means the switch was ignored; \"not recognised (0)\" means the")
                           (:csi "10;1" #\H) (:text "terminal has no such setting.")
                           (:csi "?1000" #\h))
                    (:expect-mode (:dec 1000) :set)
                    (:show-observation :at (7 1) :label "Terminal answered:   ")
                    (:snapshot))
            :restore ((:send (:csi "?1000" #\l))))))

(behaviour :id xterm-mouse/modes/mouse-protocols-are-mutually-exclusive :origin :xterm
  :title "Setting one mouse tracking protocol resets the others"
  :description "The mouse protocols (9, 1000, 1001, 1002, 1003) form one mutually exclusive set: setting one of them resets whichever was set before, so after CSI ? 1000 h CSI ? 1002 h DECRQM reports 1000 reset and 1002 set."
  :plain-title "Only one kind of mouse reporting at a time"
  :explain "There are several kinds of mouse reporting: clicks only, clicks and dragging, or every movement. A terminal uses one of them at a time, so switching on a new kind switches off the old one. A program that changes its mind about which kind it wants, or two programs in a row with different wishes, then get exactly what they asked for last."
  :you-should-see "Reporting of clicks (setting 1000) was switched on, then reporting of clicks and dragging (setting 1002). The terminal was asked about both. For 1000 the line \"Terminal answered:\" must read \"DECRQM says ?1000 is reset (2)\" (switched off by the newer choice), and for 1002 \"DECRQM says ?1002 is set (1)\", each like the \"Correct answer:\" line above it. \"set (1)\" for 1000 means the terminal keeps both kinds on at once."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where these mouse modes come from, so it is the reference itself; the picture is xterm's own window.")
  :sequences ((:csi "?1000" #\h :name "?1000")
              (:csi "?1002" #\h :name "?1002")
              (:csi "?1003" #\h :name "?1003"))
  :area :modes :observability (:mode) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Mouse Tracking, \"There are two sets of mutually exclusive modes: mouse protocol, protocol encoding\""))
  :status :verified
  :notes "ctlseqs lists the protocol set as DEC locator mode plus 9, 1000, 1001, 1002, 1003; 1001 (highlight tracking) needs a cooperating program and is not set here. libvterm reports the modes the same way (17state_mouse); libghostty-vt (M2 cross-check) answers DECRQM ?1000 set after ?1002 was set, so it fails here."
  :tests ((test :slug :button-then-motion :kind :mode
            :steps ((:send (:csi "?1000" #\h) (:csi "?1002" #\h))
                    (:expect-mode (:dec 1000) :reset)
                    (:expect-mode (:dec 1002) :set))
            :restore ((:send (:csi "?1003" #\l) (:csi "?1002" #\l) (:csi "?1000" #\l))))
          (test :slug :motion-then-any :kind :mode
            :steps ((:send (:csi "?1002" #\h) (:csi "?1003" #\h))
                    (:expect-mode (:dec 1002) :reset)
                    (:expect-mode (:dec 1003) :set))
            :restore ((:send (:csi "?1003" #\l) (:csi "?1002" #\l) (:csi "?1000" #\l))))
          (test :slug :demo :kind :mode
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Only one kind of mouse reporting at a time")
                           (:csi "3;1" #\H)
                           (:text "Reporting of clicks (setting 1000) was switched on, then reporting of")
                           (:csi "4;1" #\H)
                           (:text "clicks and dragging (setting 1002). The newer choice replaces the older.")
                           (:csi "6;1" #\H) (:text "Is clicks-only reporting still on?")
                           (:csi "7;1" #\H) (:text "Correct answer:      DECRQM says ?1000 is reset (2)")
                           (:csi "10;1" #\H) (:text "Is click-and-drag reporting on?")
                           (:csi "11;1" #\H) (:text "Correct answer:      DECRQM says ?1002 is set (1)")
                           (:csi "14;1" #\H) (:text "Each pair of lines should match.")
                           (:csi "?1000" #\h) (:csi "?1002" #\h))
                    (:expect-mode (:dec 1000) :reset)
                    (:show-observation :at (8 1) :label "Terminal answered:   ")
                    (:expect-mode (:dec 1002) :set)
                    (:show-observation :at (12 1) :label "Terminal answered:   ")
                    (:snapshot))
            :restore ((:send (:csi "?1003" #\l) (:csi "?1002" #\l) (:csi "?1000" #\l))))))

(behaviour :id xterm-mouse/modes/mouse-encodings-are-mutually-exclusive :origin :xterm
  :title "SGR mouse encoding (1006) is a stored mode, and setting another encoding resets it"
  :description "CSI ? 1006 h selects the SGR encoding for mouse reports and DECRQM then reports 1006 set. The encodings (1005, 1006, 1015, 1016) form a mutually exclusive set: setting 1015 afterwards resets 1006."
  :plain-title "Choosing how mouse reports are spelled"
  :explain "Mouse reports can be spelled in several ways; the modern one (called SGR) works on any screen size, while older ones break on wide screens. A program picks one spelling, and picking another replaces it, so the terminal never mixes two spellings that the program would misread."
  :you-should-see "The modern spelling (setting 1006) was chosen and the terminal asked about it: the first \"Terminal answered:\" line must read \"DECRQM says ?1006 is set (1)\". Then another spelling (setting 1015) was chosen and the terminal asked about 1006 again: the second line must read \"DECRQM says ?1006 is reset (2)\". Each must match the \"Correct answer:\" line above it; \"set (1)\" on the second means the terminal keeps two spellings on at once."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where the SGR mouse encoding comes from (1015 is rxvt-unicode's, adopted by xterm), so xterm is the reference; the picture is xterm's own window.")
  :sequences ((:csi "?1006" #\h :name "?1006")
              (:csi "?1015" #\h :name "?1015"))
  :area :modes :observability (:mode) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Functions using CSI, CSI ? Pm h, DECSET, Ps = 1 0 0 6, Enable SGR Mouse Mode; Ps = 1 0 1 5, Enable urxvt Mouse Mode")
            (:doc :ctlseqs :where "Mouse Tracking, \"There are two sets of mutually exclusive modes: mouse protocol, protocol encoding\""))
  :status :verified
  :notes "Storage of 1006 and the exclusivity of the encodings are one behaviour: a terminal that does not store 1006 cannot show the exclusivity either. Mode storage only; the encoded reports are deferred to M3. libvterm reports the encodings the same way (17state_mouse); libghostty-vt (M2 cross-check) keeps ?1006 reported set after ?1015 was set, so it fails the second test."
  :tests ((test :slug :sgr-stored :kind :mode
            :steps ((:send (:csi "?1006" #\h))
                    (:expect-mode (:dec 1006) :set)
                    (:send (:csi "?1006" #\l))
                    (:expect-mode (:dec 1006) :reset))
            :restore ((:send (:csi "?1006" #\l))))
          (test :slug :urxvt-replaces-sgr :kind :mode
            :steps ((:send (:csi "?1006" #\h) (:csi "?1015" #\h))
                    (:expect-mode (:dec 1006) :reset)
                    (:expect-mode (:dec 1015) :set))
            :restore ((:send (:csi "?1015" #\l) (:csi "?1006" #\l))))
          (test :slug :demo :kind :mode
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Choosing how mouse reports are spelled")
                           (:csi "3;1" #\H)
                           (:text "The modern spelling (setting 1006) was chosen. Is it on?")
                           (:csi "4;1" #\H) (:text "Correct answer:      DECRQM says ?1006 is set (1)")
                           (:csi "7;1" #\H)
                           (:text "Then another spelling (setting 1015) was chosen. Is 1006 still on?")
                           (:csi "8;1" #\H) (:text "Correct answer:      DECRQM says ?1006 is reset (2)")
                           (:csi "11;1" #\H) (:text "Each pair of lines should match.")
                           (:csi "?1006" #\h))
                    (:expect-mode (:dec 1006) :set)
                    (:show-observation :at (5 1) :label "Terminal answered:   ")
                    (:send (:csi "?1015" #\h))
                    (:expect-mode (:dec 1006) :reset)
                    (:show-observation :at (9 1) :label "Terminal answered:   ")
                    (:snapshot))
            :restore ((:send (:csi "?1015" #\l) (:csi "?1006" #\l))))))

(behaviour :id xterm-mouse/modes/focus-event-mode-is-stored :origin :xterm
  :title "Focus event mode 1004 is set and reset by DECSET/DECRST and reported by DECRQM"
  :description "CSI ? 1004 h asks the terminal to send CSI I and CSI O when its window gains or loses focus; CSI ? 1004 l stops it. DECRQM reports 1004 set while it is on and reset after. The focus reports themselves need window focus changes and are not checked here."
  :plain-title "Asking to be told when the window gains or loses focus"
  :explain "A program can ask the terminal to tell it when the user switches to or away from the terminal window. Editors use this to reload files changed elsewhere, and to stop a blinking cursor while the window is in the background. The program switches the setting on when it starts and off when it exits."
  :you-should-see "Focus reports (setting 1004) were switched on, then the terminal was asked whether they are on. The line \"Terminal answered:\" must read \"DECRQM says ?1004 is set (1)\", like the line \"Correct answer:\" above it. \"reset (2)\" means the switch was ignored, \"not recognised (0)\" that the terminal has no such setting."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where focus events come from, so it is the reference itself; the picture is xterm's own window.")
  :sequences ((:csi "?1004" #\h :name "?1004"))
  :area :modes :observability (:mode) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Functions using CSI, CSI ? Pm h, DECSET, Ps = 1 0 0 4, Send FocusIn/FocusOut events")
            (:doc :ctlseqs :where "Mouse Tracking, FocusIn/FocusOut, \"can be combined with any of the mouse events\""))
  :status :verified
  :notes "Mode storage only, per m2-design 1.3: the focus reports need focus changes under the e2e harness (M3)."
  :tests ((test :slug :stored :kind :mode
            :steps ((:send (:csi "?1004" #\h))
                    (:expect-mode (:dec 1004) :set)
                    (:send (:csi "?1004" #\l))
                    (:expect-mode (:dec 1004) :reset))
            :restore ((:send (:csi "?1004" #\l))))
          (test :slug :demo :kind :mode
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking to be told when the window gains or loses focus")
                           (:csi "3;1" #\H)
                           (:text "Focus reports (setting 1004) were switched on, then the terminal was")
                           (:csi "4;1" #\H) (:text "asked whether they are on.")
                           (:csi "6;1" #\H) (:text "Correct answer:      DECRQM says ?1004 is set (1)")
                           (:csi "9;1" #\H)
                           (:text "\"reset (2)\" means the switch was ignored; \"not recognised (0)\" means the")
                           (:csi "10;1" #\H) (:text "terminal has no such setting.")
                           (:csi "?1004" #\h))
                    (:expect-mode (:dec 1004) :set)
                    (:show-observation :at (7 1) :label "Terminal answered:   ")
                    (:snapshot))
            :restore ((:send (:csi "?1004" #\l))))))
