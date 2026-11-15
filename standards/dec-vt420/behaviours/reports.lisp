(behaviour :id dec-vt420/reports/decrqde-reports-displayed-extent :origin :dec-vt420
  :title "DECRQDE is answered with DECRPDE giving the displayed lines, columns, top-left position and page"
  :description "CSI \" v is answered with CSI Ph ; Pw ; Pml ; Pmt ; Pmp \" w: the number of lines and columns of the current page that are displayed, the page column and line shown in the top-left corner of the window, and the page number; on a 24x80 screen showing the top of page 1 that is CSI 24 ; 80 ; 1 ; 1 ; 1 \" w."
  :plain-title "Asking how much of the page is on view"
  :explain "A program can ask the terminal how many lines and columns of the current page are on the screen, which part of the page is showing, and which page it is. Programs use the answer to find out the size of the window they are drawing in."
  :you-should-see "The terminal was asked how much of the page it shows. The line \"Terminal answered:\" must match the line \"Correct answer:\" above it, ESC [ 2 4 ; 8 0 ; 1 ; 1 ; 1 \" w: 24 lines and 80 columns, starting at column 1, line 1, of page 1. \"(no answer)\" means the terminal does not support the request; other numbers mean it reported the wrong size or position."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.")
  :sequences ((:csi "\"" #\v :name "DECRQDE"))
  :area :reports :observability (:reply) :encoding-axis :any :detection :none :level 4
  :sources ((:doc :dec-vt420-doc :where "Chapter 12, Request Displayed Extent (DECRQDE), p. 271, and Report Displayed Extent (DECRPDE), p. 272")
            (:doc :dec-std-070 :where "Chapter 5, DECRQDE, p. 5-88")
            (:doc :dec-vt510-doc :where "DECRPDE—Report Displayed Extent")
            (:doc :ctlseqs :where "CSI \" v, Request Displayed Extent (DECRQDE)"))
  :status :verified-provisional
  :tests ((test :slug :extent :kind :reply :geometry (24 80)
            :steps ((:send (:csi "\"" #\v))
                    (:expect-reply (:csi :params (24 80 1 1 1) :intermediate "\"" :final #\w))))
          (test :slug :demo :kind :reply :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking how much of the page is on view")
                           (:csi "3;1" #\H)
                           (:text "The terminal was asked how many lines and columns of the page it shows,")
                           (:csi "4;1" #\H)
                           (:text "from which column and line, and of which page.")
                           (:csi "7;1" #\H) (:text "Correct answer:      ESC [ 2 4 ; 8 0 ; 1 ; 1 ; 1 \" w")
                           (:csi "\"" #\v))
                    (:expect-reply (:csi :params (24 80 1 1 1) :intermediate "\"" :final #\w))
                    (:show-observation :at (8 1) :label "Terminal answered:   ")
                    (:send (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt420/reports/decxcpr-reports-page :origin :dec-vt420
  :title "DECXCPR reports the cursor line, column and page"
  :description "CSI ? 6 n is answered with the extended cursor position report CSI ? Pl ; Pc ; Pp R: line, column and page number of the cursor (page 1 on a terminal with a single page)."
  :plain-title "Asking where the cursor is, including the page"
  :explain "Besides the ordinary question \"where is the cursor?\", a VT420 answers an extended form whose reply also names the page the cursor is on, for terminals that keep several pages in memory."
  :you-should-see "The cursor was placed on row 5, column 10, and the terminal was asked for its extended position report. The line \"Terminal answered:\" must match the line \"Correct answer:\" above it, ESC [ ? 5 ; 1 0 ; 1 R: row 5, column 10, page 1. A reply without the page number, or without the question mark, means the terminal sends a different form of the report."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.")
  :sequences ((:csi "?6" #\n :name "DECXCPR"))
  :area :reports :observability (:reply) :encoding-axis :any :detection :none :level 4
  :sources ((:doc :dec-vt420-doc :where "Chapter 12, DSR—Extended Cursor Position Report (DECXCPR), p. 236 to 237")
            (:doc :dec-std-070 :where "Chapter 5, 5.4.4, EXTENDED CURSOR POSITION REPORT DECXCPR, Report Format, p. 5-55")
            (:doc :dec-vt510-doc :where "DECXCPR—Extended Cursor Position")
            (:doc :ctlseqs :where "CSI ? Ps n, Ps = 6, Report Cursor Position (DECXCPR)"))
  :notes "Reply-form discrepancy: STD 070 (Report Format and algorithm, p. 5-55 to 5-56) gives CSI ? Pl ; Pc ; Pp R; the VT420 manual (p. 237) and VT510 DECXCPR page omit the question mark. The local xterm ctlseqs snapshot instead prints a question mark but only row and column, with page 1 assumed. These tests follow STD 070, matching esctest2's level-4 expectation and the observed xterm reply. No VT420 hardware observation settles the manual discrepancies. The registry assigns origin dec-vt420 and level 4, although STD 070 also lists a level-3 windowing extension."
  :status :verified-provisional
  :tests ((test :slug :position-and-page :kind :reply
            :steps ((:send (:csi "5;10" #\H) (:csi "?6" #\n))
                    (:expect-reply (:csi :private "?" :params (5 10 1) :final #\R))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking where the cursor is, including the page")
                           (:csi "8;1" #\H)
                           (:text "The cursor was put on row 5, column 10, and the terminal was asked for its")
                           (:csi "9;1" #\H)
                           (:text "extended position report, which also gives the page.")
                           (:csi "11;1" #\H) (:text "Correct answer:      ESC [ ? 5 ; 1 0 ; 1 R")
                           (:csi "5;1" #\H) (:text "row 5 ->") (:csi "5;10" #\H) (:csi "?6" #\n))
                    (:expect-reply (:csi :private "?" :params (5 10 1) :final #\R))
                    (:show-observation :at (12 1) :label "Terminal answered:   ")
                    (:send (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt420/reports/da3-reports-unit-id :origin :dec-vt420
  :title "Tertiary DA is answered with DECRPTUI carrying an eight-hex-digit unit ID"
  :description "CSI = c (or CSI = 0 c) is answered with the report terminal unit ID control string DCS ! | D…D ST, where D…D is four hexadecimal pairs: a site code and a three-pair terminal number."
  :plain-title "Asking for the terminal's unit number"
  :explain "Each VT420 carries a factory-set identification number, and a program can ask for it to tell terminals on a system apart. The answer is a short message holding eight hexadecimal digits."
  :you-should-see "The terminal was asked for its unit number. The line \"Terminal answered:\" shows ESC P ! | followed by eight hexadecimal digits (0 to 9 and A to F) and ESC \\, like the example in the line \"Correct answer:\" above it; the digits themselves differ from terminal to terminal (xterm reports zeros). \"(no answer)\" means the terminal does not support the request."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.")
  :sequences ((:csi "=" #\c :name "DA3"))
  :area :reports :observability (:reply) :encoding-axis :any :detection :none :level 4
  :sources ((:doc :dec-vt420-doc :where "Chapter 12, Tertiary DA (VT400 Mode Only), p. 233 to 234")
            (:doc :dec-vt510-doc :where "DA3—Tertiary Device Attributes")
            (:doc :ctlseqs :where "CSI = Ps c, Send Device Attributes (Tertiary DA)"))
  :notes "Homed in dec-vt420 because the registry gives DA3 origin dec-vt420 (the xterm-queries standard cannot home it under the home rule). The pattern checks the report's shape; the eight-hex-digit payload is checked by eye in the demo."
  :status :verified-provisional
  :tests ((test :slug :unit-id :kind :reply
            :steps ((:send (:csi "=" #\c))
                    (:expect-reply (:dcs :intermediate "!" :final #\| :payload (:str)))))
          (test :slug :explicit-zero :kind :reply
            :steps ((:send (:csi "=0" #\c))
                    (:expect-reply (:dcs :intermediate "!" :final #\| :payload (:str)))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking for the terminal's unit number")
                           (:csi "3;1" #\H)
                           (:text "The terminal was asked for its unit number: eight hexadecimal digits")
                           (:csi "4;1" #\H)
                           (:text "that differ from one terminal to the next.")
                           (:csi "7;1" #\H) (:text "Correct answer:      ESC P ! | 0 0 0 0 0 0 0 0 ESC \\ (any digits)")
                           (:csi "=" #\c))
                    (:expect-reply (:dcs :intermediate "!" :final #\| :payload (:str)))
                    (:show-observation :at (8 1) :label "Terminal answered:   ")
                    (:send (:csi "22;1" #\H))
                    (:snapshot)))))
