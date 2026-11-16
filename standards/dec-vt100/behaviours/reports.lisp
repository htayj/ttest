(behaviour :id dec-vt100/reports/cpr-honours-origin-mode :origin :dec-vt100
  :title "With DECOM set, CPR counts lines from the top margin"
  :description "While origin mode is set, the line reported by CPR is relative to the top margin of the scrolling region, so the region's first line reports as line 1. Two of the cases reach the region through the home position that setting DECOM moves the cursor to, so they also observe that homing; the margin-clamp case does not."
  :plain-title "Cursor reports inside a scrolling region (origin mode)"
  :explain "With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. A program working inside the region gets the position back in the terms it used to move there."
  :you-should-see "Two bars of = mark the scrolling region, rows 5 to 10, and the cursor was moved into the gap of the brackets on row 7 before the terminal was asked where it is. The line \"Terminal answered:\" matches the line above it, \"Correct answer: ESC [ 3 ; 4 R\": row 3 counted from the top of the region, column 4. A terminal that counts from the top of the screen shows ESC [ 7 ; 4 R instead."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:csi "6" #\n :name "DSR")
              (:csi "Pl;Pc" #\R :name "CPR")
              (:csi "?6" #\h :name "DECOM")
              (:csi "Pt;Pb" #\r :name "DECSTBM"))
  :area :reports :observability (:cursor :grid) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, CPR and DECOM")
            (:doc :vt102-ug :where "Chapter 5, 5.5.2.26 Reports, CPR")
            (:doc :dec-std-070 :where "Chapter 5, 5.4.4, CURSOR POSITION REPORT (CPR), note 1"))
  :status :verified
  :notes "Positioning uses DECSTBM, DECOM homing and CUU/CUD/CUF, never CUP, so this does not depend on cup-honours-origin-mode. The margin-clamp case relies on CUU stopping at the top margin (VT100 UG 3.3.3 CUU) instead of on DECOM homing. Where the backend reads the grid, each case also checks the absolute cursor line, which separates a relative CPR from a cursor that did not move."
  :tests ((test :slug :home-of-region :kind :cursor
            :steps ((:send (:csi "12;40" #\H) (:csi "5;10" #\r) (:csi "?6" #\h))
                    (:expect-cursor 1 1)
                    (:expect-grid (:cursor 5 1))
                    (:send (:csi "?6" #\l) (:csi "" #\r))))
          (test :slug :after-relative-motion :kind :cursor
            :steps ((:send (:csi "5;10" #\r) (:csi "?6" #\h) (:csi "2" #\B) (:csi "3" #\C))
                    (:expect-cursor 3 4)
                    (:expect-grid (:cursor 7 4))
                    (:send (:csi "?6" #\l) (:csi "" #\r))))
          (test :slug :after-margin-clamp :kind :cursor
            :steps ((:send (:csi "5;10" #\r) (:csi "6" #\B) (:csi "?6" #\h) (:csi "99" #\A))
                    (:expect-cursor 1 1)
                    (:expect-grid (:cursor 5 1))
                    (:send (:csi "?6" #\l) (:csi "" #\r))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Cursor reports inside a scrolling region (origin mode)")
                           (:csi "2;1" #\H)
                           (:text "Rows 5 to 10, between the bars, are the scrolling region; origin mode is on.")
                           (:csi "4;1" #\H) (:repeat 23 (:text "="))
                           (:text " scrolling region: rows 5 to 10 ") (:repeat 23 (:text "="))
                           (:csi "7;3" #\H) (:text "[ ]")
                           (:csi "7;8" #\H) (:text "<- the cursor was moved into this gap: region row 3, column 4")
                           (:csi "11;1" #\H) (:repeat 23 (:text "="))
                           (:text " end of the scrolling region ") (:repeat 26 (:text "="))
                           (:csi "13;1" #\H)
                           (:text "Correct answer:      ESC [ 3 ; 4 R   (row 3 of the region, column 4)")
                           (:csi "16;1" #\H)
                           (:text "Counting from the top of the screen instead gives ESC [ 7 ; 4 R."))
                    (:send (:csi "5;10" #\r) (:csi "?6" #\h) (:csi "2" #\B) (:csi "3" #\C))
                    (:expect-grid (:cursor 7 4))
                    (:send (:csi "6" #\n))
                    (:expect-reply (:csi :params (3 4) :final #\R))
                    (:send (:csi "?6" #\l) (:csi "" #\r))
                    (:show-observation :at (14 1) :label "Terminal answered:   ")
                    (:snapshot)))))

(behaviour :id dec-vt100/reports/da1-vt100-parameters :origin :dec-vt100
  :title "DA1 identifies a VT100, with or without AVO"
  :requires-config (:identity-standard :resolved)
  :description "The primary DA reply is CSI ? 1 ; Ps c, where Ps is 0 for a terminal without options and 2 for one with the Advanced Video Option."
  :plain-title "Identifying as a VT100"
  :explain "Asked what kind of device it is, a VT100 answers with the code for a VT100 followed by its options: 0 for none, 2 for the Advanced Video Option, an add-on board that gives more character styles. Programs written for DEC terminals read this answer to decide which features they can use."
  :you-should-see "The terminal was asked what kind of device it is. The line \"Terminal answered:\" shows ESC [ ? 1 ; 0 c (a VT100 without options) or ESC [ ? 1 ; 2 c (a VT100 with the Advanced Video Option), matching one of the two correct answers printed below it. Any other code means the terminal is not identifying as a plain VT100 or one with the Advanced Video Option (the VT100 has other option codes, for its processor and graphics options, but this standard does not accept them)."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:csi "" #\c :name "DA"))
  :area :reports :observability (:reply) :encoding-axis :any :detection :none :level 1
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, DA (option table)")
            (:doc :ctlseqs :where "CSI Ps c"))
  :status :verified
  :notes "The VT100 option table also lists STP and GPO codes (1, 3-7); dec-vt100 is the strict terminal with AVO optional, so only 0 and 2 are accepted."
  :tests ((test :slug :da1 :kind :reply
            :steps ((:send (:csi "" #\c))
                    (:expect-reply (:csi :private "?" :params (1 (:one-of 0 2)) :final #\c))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Identifying as a VT100")
                           (:csi "3;1" #\H) (:text "The terminal was asked what kind of device it is.")
                           (:csi "7;1" #\H)
                           (:text "Correct answers:     ESC [ ? 1 ; 0 c   a VT100 without options")
                           (:csi "8;1" #\H)
                           (:text "                     ESC [ ? 1 ; 2 c   a VT100 with the Advanced Video Option")
                           (:csi "" #\c))
                    (:expect-reply (:csi :private "?" :params (1 (:one-of 0 2)) :final #\c))
                    (:show-observation :at (5 1) :label "Terminal answered:   ")
                    (:snapshot)))))

(behaviour :id dec-vt100/reports/decreqtparm-reply-shape :origin :dec-vt100
  :title "DECREQTPARM is answered with a DECREPTPARM of seven parameters"
  :description "CSI 0 x (or CSI x) is answered with CSI 2 ; par ; nbits ; xspeed ; rspeed ; 1 ; flags x, and CSI 1 x with the same report starting 3: parity 1, 4 or 5, bits 1 or 2, the two speed codes, clock multiplier 1 and the flags."
  :plain-title "Asking the terminal for its line settings"
  :explain "A program can ask a VT100 for its serial-line settings, such as parity, bits per character and line speeds, and the terminal answers with a coded report. Old communication programs used it; the answer's first number says whether the terminal may also send the report on its own."
  :you-should-see "The terminal was asked for its line settings twice. Each \"Terminal answered:\" line shows ESC [ followed by seven numbers separated by ; and a final x: the first answer starts with 2 and the second with 3, and both have 1 in the sixth place. \"(no answer)\" or a different shape means the request is not supported."
  :exemplar (:system :terminal-simulator-vt100 :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.")
  :sequences ((:csi "Ps" #\x :name "DECREQTPARM") (:csi "Ps;…" #\x :name "DECREPTPARM"))
  :area :reports :observability (:reply) :encoding-axis :any :detection :none :level 1
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.3.3, DECREQTPARM and DECREPTPARM (parameter table)")
            (:doc :vt100-tm :where "Chapter 7, 7.4.2.3 (DECREPTPARM parameters, defaults and ranges)")
            (:doc :ctlseqs :where "CSI Ps x (DECREQTPARM)"))
  :notes "Only the reply's shape is checked: parity, bit count and speeds depend on the terminal's setup. The VT102 drops this report (registry note), so dec-vt102 should exclude this behaviour; proposed in the E2 report as an edge patch."
  :status :verified
  :tests ((test :slug :unsolicited-allowed :kind :reply
            :steps ((:send (:csi "0" #\x))
                    (:expect-reply (:csi :params (2 (:one-of 1 4 5) (:one-of 1 2) :int :int 1 :int) :final #\x))))
          (test :slug :no-parameter :kind :reply
            :steps ((:send (:csi "" #\x))
                    (:expect-reply (:csi :params (2 (:one-of 1 4 5) (:one-of 1 2) :int :int 1 :int) :final #\x))))
          (test :slug :on-request-only :kind :reply
            :steps ((:send (:csi "1" #\x))
                    (:expect-reply (:csi :params (3 (:one-of 1 4 5) (:one-of 1 2) :int :int 1 :int) :final #\x))))
          (test :slug :demo :kind :reply :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking the terminal for its line settings")
                           (:csi "3;1" #\H) (:text "The terminal was asked twice. A correct answer is ESC [ then seven numbers")
                           (:csi "4;1" #\H) (:text "separated by ; and a final x. The sixth number is always 1.")
                           (:csi "6;1" #\H) (:text "Correct answer:      ESC [ 2 ; parity ; bits ; speed ; speed ; 1 ; flags x")
                           (:csi "9;1" #\H) (:text "Correct answer:      ESC [ 3 ; parity ; bits ; speed ; speed ; 1 ; flags x")
                           (:csi "0" #\x))
                    (:expect-reply (:csi :params (2 (:one-of 1 4 5) (:one-of 1 2) :int :int 1 :int) :final #\x))
                    (:show-observation :at (7 1) :label "Terminal answered:   ")
                    (:send (:csi "1" #\x))
                    (:expect-reply (:csi :params (3 (:one-of 1 4 5) (:one-of 1 2) :int :int 1 :int) :final #\x))
                    (:show-observation :at (10 1) :label "Terminal answered:   ")
                    (:send (:csi "13;1" #\H))
                    (:snapshot)))))
