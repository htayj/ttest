(behaviour :id dec-vt220/reports/da2-reply-shape :origin :dec-vt220
  :title "Secondary DA (CSI > c) is answered with CSI > Pp ; Pv ; Po c"
  :description "CSI > c or CSI > 0 c asks for the terminal's identification code, firmware version and options; the terminal answers CSI > Pp ; Pv ; Po c, the identification code, the firmware version and zero or more option parameters (a VT220 sends Pp 1 and one option parameter, three numbers in all)."
  :plain-title "Asking the terminal for its model number and version"
  :explain "Besides asking what kind of device the terminal is, a program can ask a second question: which model it is, which firmware version it runs and which options are fitted. The answer is a short coded reply with a few numbers, which programs use to work around known quirks of particular models."
  :you-should-see "The terminal was asked for its model number and version. The line \"Terminal answered:\" shows its reply character by character: ESC [ >, at least two numbers separated by ; and a final c, like the example on the line \"Correct answer:\" (a VT220 sends 1 as its first number and three numbers in all; the version and options vary). \"(no answer)\", a reply without the >, or one with fewer than two numbers, is a failure."
  :exemplar (:system :xterm-220 :stand-in t
             :caveat "Stand-in: no VT220 emulator runs here without ROMs (MAME vt240 needs them), so this is xterm configured to identify as a VT220 (decTerminalID 220), not DEC VT220 firmware.")
  :sequences ((:csi ">Ps" #\c :name "DA2"))
  :area :reports :level 2 :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :dec-vt220-doc :where "Chapter 4, 4.17.1.2 Secondary DA")
            (:doc :dec-std-070 :where "Chapter 4, DEVICE ATTRIBUTES (Secondary) DA2")
            (:doc :dec-vt510-doc :where "DA2—Secondary Device Attributes")
            (:doc :ctlseqs :where "CSI > Ps c"))
  :status :verified-provisional
  :notes "The tests check the shape, not the model number: Pp is 1 for a VT220, but later models in the spine (VT320 24, VT420 41, VT510 61, VT520 64/65) inherit this behaviour and answer their own code. The VT220 manual shows three parameters (CSI > 1 ; Pv ; Po c); STD 070 makes the option parameters a variable number of implementation-defined values after the two mandatory ones, so the tests require at least two integers and accept more. vttest and esctest2 both expect exactly three. A real VT100 answers CSI > c with its primary DA reply; that is why DA2 is a Level 2 function on the spine."
  :tests ((test :slug :no-parameter :kind :reply
            :steps ((:send (:csi ">" #\c))
                    (:expect-reply (:csi :private ">" :params (:int :int :*) :final #\c))))
          (test :slug :zero-parameter :kind :reply
            :steps ((:send (:csi ">0" #\c))
                    (:expect-reply (:csi :private ">" :params (:int :int :*) :final #\c))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking the terminal for its model number and version")
                           (:csi "3;1" #\H) (:text "The terminal was asked for its model number, version and options.")
                           (:csi "6;1" #\H) (:text "Correct answer:      ESC [ > 1 ; 1 0 ; 0 c  (VT220 version 1.0)")
                           (:csi "8;1" #\H)
                           (:text "Any ESC [ > with two or more numbers and a final c is a correct shape;")
                           (:csi "9;1" #\H)
                           (:text "the first number is the model (1 for a VT220), the second the version.")
                           (:csi ">" #\c))
                    (:expect-reply (:csi :private ">" :params (:int :int :*) :final #\c))
                    (:show-observation :at (5 1) :label "Terminal answered:   ")
                    (:send (:csi "11;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt220/reports/dsr-printer-status-answered :origin :dec-vt220
  :title "DSR ?15 (printer status) is answered with CSI ? 10 n, ? 11 n or ? 13 n"
  :description "CSI ? 15 n asks for the printer port's status; the terminal answers CSI ? 10 n (printer ready), CSI ? 11 n (printer not ready) or CSI ? 13 n (no printer). Two-session models add CSI ? 18 n (printer busy) and CSI ? 19 n (printer assigned to the other session), which the tests also accept."
  :plain-title "Asking whether a printer is attached"
  :explain "A VT220 has a socket for a local printer, and a program can ask the terminal whether a printer is attached and ready before sending it anything to print. The terminal answers with one of three coded replies: ready, not ready, or no printer. (Later DEC terminals that can serve two sessions at once have two more: busy, and in use by the other session.)"
  :you-should-see "The terminal was asked about its printer. The line \"Terminal answered:\" must show one of the answers listed under it: ESC [ ? 1 0 n (ready), ESC [ ? 1 1 n (not ready) or ESC [ ? 1 3 n (no printer), or the two-session answers ESC [ ? 1 8 n and ESC [ ? 1 9 n; a terminal with no printer port at all would normally say ESC [ ? 1 3 n. \"(no answer)\" or anything else is a failure."
  :exemplar (:system :xterm-220 :stand-in t
             :caveat "Stand-in: no VT220 emulator runs here without ROMs (MAME vt240 needs them), so this is xterm configured to identify as a VT220 (decTerminalID 220), not DEC VT220 firmware.")
  :sequences ((:csi "?15" #\n :name "DSR"))
  :area :reports :level 2 :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :dec-vt220-doc :where "Chapter 4, 4.17.2 Device Status Report (DSR), DSR – Printer Port")
            (:doc :dec-vt510-doc :where "DSR—Printer Port (adds CSI ? 18 n and CSI ? 19 n)")
            (:doc :ctlseqs :where "CSI ? Ps n, Ps = 1 5"))
  :status :verified-provisional
  :notes "Only that one of the documented answers comes back is checked. Which one is right depends on the printer, and printing itself is deferred to M3 (m2-design §1.3), so ?10/?11/?13 are all accepted; ?18/?19 are the VT510's two-session answers, accepted so that the VT510 and VT520, which inherit this behaviour, are not failed for a documented reply (vttest and esctest2 accept the same five). ctlseqs lists only ?10 and ?11 for xterm."
  :tests ((test :slug :answered :kind :reply
            :steps ((:send (:csi "?15" #\n))
                    (:expect-reply (:csi :private "?" :params ((:one-of 10 11 13 18 19)) :final #\n))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking whether a printer is attached")
                           (:csi "3;1" #\H) (:text "The terminal was asked about its printer.")
                           (:csi "6;1" #\H) (:text "Correct answer:      ESC [ ? 1 0 n   printer ready, or")
                           (:csi "7;1" #\H) (:text "                     ESC [ ? 1 1 n   printer not ready, or")
                           (:csi "8;1" #\H) (:text "                     ESC [ ? 1 3 n   no printer, or")
                           (:csi "9;1" #\H) (:text "                     ESC [ ? 1 8 n / ESC [ ? 1 9 n   busy (two-session models)")
                           (:csi "?15" #\n))
                    (:expect-reply (:csi :private "?" :params ((:one-of 10 11 13 18 19)) :final #\n))
                    (:show-observation :at (5 1) :label "Terminal answered:   ")
                    (:send (:csi "11;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt220/reports/dsr-udk-status-answered :origin :dec-vt220
  :title "DSR ?25 (user-defined key status) is answered with CSI ? 20 n or CSI ? 21 n"
  :description "CSI ? 25 n asks whether the user-defined keys are locked; the terminal answers CSI ? 20 n (unlocked) or CSI ? 21 n (locked)."
  :plain-title "Asking whether the programmable keys are locked"
  :explain "On a VT220 a program can load its own text into the function keys, unless the user has locked them in the terminal's set-up. A program asks first whether the keys are locked, and the terminal answers with one of two coded replies: unlocked or locked."
  :you-should-see "The terminal was asked whether its programmable keys are locked. The line \"Terminal answered:\" must show ESC [ ? 2 0 n (unlocked) or ESC [ ? 2 1 n (locked), as listed under it. \"(no answer)\" or anything else is a failure."
  :exemplar (:system :xterm-220 :stand-in t
             :caveat "Stand-in: no VT220 emulator runs here without ROMs (MAME vt240 needs them), so this is xterm configured to identify as a VT220 (decTerminalID 220), not DEC VT220 firmware.")
  :sequences ((:csi "?25" #\n :name "DSR"))
  :area :reports :level 2 :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :dec-vt220-doc :where "Chapter 4, 4.17.2 Device Status Report (DSR), DSR – User Defined Keys (VT220 mode only)")
            (:doc :dec-vt510-doc :where "DSR—User-Defined Keys (VT Level 4 Only)")
            (:doc :ctlseqs :where "CSI ? Ps n, Ps = 2 5"))
  :status :verified-provisional
  :notes "Loading the keys (DECUDK) needs key injection and is deferred to M3; only the status reply is checked here. The VT220, VT420 and VT520 manuals all give exactly ?20 and ?21; vttest additionally tolerates ?23 (\"UDKs unsupported\"), which no DEC manual here documents, so it is not accepted."
  :tests ((test :slug :answered :kind :reply
            :steps ((:send (:csi "?25" #\n))
                    (:expect-reply (:csi :private "?" :params ((:one-of 20 21)) :final #\n))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking whether the programmable keys are locked")
                           (:csi "3;1" #\H) (:text "The terminal was asked whether its programmable keys are locked.")
                           (:csi "6;1" #\H) (:text "Correct answer:      ESC [ ? 2 0 n   keys unlocked, or")
                           (:csi "7;1" #\H) (:text "                     ESC [ ? 2 1 n   keys locked")
                           (:csi "?25" #\n))
                    (:expect-reply (:csi :private "?" :params ((:one-of 20 21)) :final #\n))
                    (:show-observation :at (5 1) :label "Terminal answered:   ")
                    (:send (:csi "9;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt220/reports/dsr-keyboard-language-answered :origin :dec-vt220
  :title "DSR ?26 (keyboard language) is answered with CSI ? 27 ; Pn n"
  :description "CSI ? 26 n asks for the keyboard language; the terminal answers CSI ? 27 ; Pn n. The VT220 documents codes 1 (North American) through 15 (Spanish) and says it never sends 0 (unknown). Later models add languages and trailing parameters. This behaviour checks the reply structure, not the language code's validity."
  :plain-title "Asking which keyboard language is set"
  :explain "DEC keyboards came in many national layouts, and a program can ask the terminal which one it has, for example to know which characters the user can type. The terminal answers with a coded reply that carries a number for the language, such as 1 for North American or 7 for German."
  :you-should-see "The terminal was asked for its keyboard language. The line \"Terminal answered:\" must start with ESC [ ? 2 7 ; followed by a language number and end in n, like the example under it (1 is North American); later terminals add more numbers before the n. \"(no answer)\" or a reply that does not start ESC [ ? 2 7 is a failure."
  :exemplar (:system :xterm-220 :stand-in t
             :caveat "Stand-in: no VT220 emulator runs here without ROMs (MAME vt240 needs them), so this is xterm configured to identify as a VT220 (decTerminalID 220), not DEC VT220 firmware.")
  :sequences ((:csi "?26" #\n :name "DSR"))
  :area :reports :level 2 :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :dec-vt220-doc :where "Chapter 4, 4.17.2 Device Status Report (DSR), DSR – Keyboard Language")
            (:doc :dec-vt510-doc :where "DSR—Keyboard")
            (:doc :ctlseqs :where "CSI ? Ps n, Ps = 2 6"))
  :status :verified-provisional
  :notes "The VT220 sends one parameter after 27; ctlseqs documents two more (keyboard ready, VT300 and up; keyboard type, VT400 and up), so trailing parameters are allowed."
  :tests ((test :slug :answered :kind :reply
            :steps ((:send (:csi "?26" #\n))
                    (:expect-reply (:csi :private "?" :params (27 :int :*) :final #\n))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking which keyboard language is set")
                           (:csi "3;1" #\H) (:text "The terminal was asked for its keyboard language.")
                           (:csi "6;1" #\H) (:text "Correct answer:      ESC [ ? 2 7 ; 1 n   (1 = North American)")
                           (:csi "8;1" #\H)
                           (:text "This check reads the reply shape, not whether the language number is valid.")
                           (:csi "?26" #\n))
                    (:expect-reply (:csi :private "?" :params (27 :int :*) :final #\n))
                    (:show-observation :at (5 1) :label "Terminal answered:   ")
                    (:send (:csi "10;1" #\H))
                    (:snapshot)))))
