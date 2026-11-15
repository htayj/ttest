(behaviour :id ecma-48/reports/cpr-reply :origin :ecma-48
  :title "DSR 6 is answered with a CPR"
  :description "A device status request with parameter 6 makes the terminal send CSI Pl ; Pc R carrying the line and column of the cursor, counted from 1; a missing or empty parameter (and, in DEC terminals, 0) stands for 1."
  :plain-title "Asking the terminal where the cursor is"
  :explain "A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen."
  :you-should-see "The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line \"Terminal answered:\" shows its reply character by character and matches the line above it, \"Correct answer: ESC [ 6 ; 2 0 R\" (row 6, column 20). A different reply means the terminal reported the wrong place; \"(no answer)\" means it never replied."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows. The VT100 is the first widely used implementer of these ECMA-48 / ANSI X3.64 functions, not the standard itself.")
  :sequences ((:csi "6" #\n :name "DSR")
              (:csi "Pl;Pc" #\R :name "CPR"))
  :area :reports :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :ecma-48-5 :where "8.3.35 DSR, parameter 6, p. 40")
            (:doc :ecma-48-5 :where "8.3.14 CPR, p. 35")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, DSR and CPR")
            (:doc :vt102-ug :where "Chapter 5, 5.5.2.26 Reports")
            (:doc :ctlseqs :where "CSI Ps n"))
  :status :verified
  :notes "Positions are reached from the home position the per-test reset leaves, with CUD and CUF rather than CUP, so a CUP fault is not reported as a CPR fault. The runner reads CPR parameters with the defaults applied."
  :tests ((test :slug :answered :kind :reply
            :steps ((:send (:csi "6" #\n))
                    (:expect-reply (:csi :final #\R))))
          (test :slug :home-is-one-one :kind :reply
            :steps ((:expect-cursor 1 1)))
          (test :slug :reports-position :kind :reply
            :steps ((:send (:csi "2" #\B) (:csi "4" #\C))
                    (:expect-cursor 3 5)))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking the terminal where the cursor is")
                           (:csi "3;1" #\H)
                           (:text "The cursor was moved into the gap of the brackets below (row 6, column 20)")
                           (:csi "4;1" #\H) (:text "and the terminal was asked to report where it is.")
                           (:csi "6;19" #\H) (:text "[ ]")
                           (:csi "6;24" #\H) (:text "<- the cursor was moved into this gap")
                           (:csi "8;1" #\H)
                           (:text "Correct answer:      ESC [ 6 ; 2 0 R   (row 6, column 20)")
                           (:csi "11;1" #\H) (:text "The two lines above should match exactly."))
                    (:send (:csi "1;1" #\H) (:csi "5" #\B) (:csi "19" #\C) (:csi "6" #\n))
                    (:expect-reply (:csi :params (6 20) :final #\R))
                    (:show-observation :at (9 1) :label "Terminal answered:   ")
                    (:snapshot)))))

(behaviour :id ecma-48/reports/da-request-answered :origin :ecma-48
  :title "A DA request is answered with a DA response"
  :description "CSI c, or CSI 0 c, asks the device to identify itself; it answers with a DA control function (final c) whose parameter identifies the device. ECMA-48 leaves the identification register open, so any parameter string is accepted, including a private one such as DEC's CSI ? Pp ; … c."
  :plain-title "Asking the terminal what kind of device it is"
  :explain "A program can ask the terminal to identify itself, and the terminal answers with a short coded reply describing what kind of device it is. Editors and terminal libraries use the answer to decide which features they can rely on, and some ask while starting up, so a terminal that never answers can leave them waiting."
  :you-should-see "The terminal was asked to identify itself. The line \"Terminal answered:\" shows its reply character by character: ESC [, possibly a mark such as ?, numbers separated by ; and a final c, for example ESC [ ? 1 ; 0 c from a VT100 without options. \"(no answer)\", or a reply that does not end in c, means the terminal did not identify itself."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows. The VT100 is the first widely used implementer of these ECMA-48 / ANSI X3.64 functions, not the standard itself.")
  :sequences ((:csi "" #\c :name "DA"))
  :area :reports :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :ecma-48-5 :where "8.3.24 DA, p. 37")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, DA")
            (:doc :ctlseqs :where "CSI Ps c"))
  :status :verified
  :notes "8.3.24 says the reply's parameter is not 0; the pattern requires a leading integer but cannot exclude 0. The DEC ? form is the subject of dec-vt100/reports/da1-vt100-parameters."
  :tests ((test :slug :no-parameter :kind :reply
            :steps ((:send (:csi "" #\c))
                    (:expect-reply (:csi :private :any :params (:int :*) :final #\c))))
          (test :slug :zero-parameter :kind :reply
            :steps ((:send (:csi "0" #\c))
                    (:expect-reply (:csi :private :any :params (:int :*) :final #\c))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking the terminal what kind of device it is")
                           (:csi "3;1" #\H) (:text "The terminal was asked to identify itself.")
                           (:csi "7;1" #\H)
                           (:text "A correct answer is ESC [, maybe a mark such as ?, numbers separated by ;")
                           (:csi "8;1" #\H)
                           (:text "and a final c. A VT100 without options, for example, answers ESC [ ? 1 ; 0 c.")
                           (:csi "10;1" #\H)
                           (:text "No answer at all, or one that does not end in c, is a failure.")
                           (:csi "" #\c))
                    (:expect-reply (:csi :private :any :params (:int :*) :final #\c))
                    (:show-observation :at (5 1) :label "Terminal answered:   ")
                    (:snapshot)))))

(behaviour :id ecma-48/reports/dsr-five-answered-with-status :origin :ecma-48 :level 1
  :title "DSR 5 is answered with a status DSR"
  :description "CSI 5 n requests a status report; the device answers with a DSR (final n) whose parameter is a status value: 0 ready, no malfunction detected; 1 to 4 busy or malfunctioning."
  :plain-title "Asking the terminal whether it is working"
  :explain "A program can ask the terminal whether it is in working order, and the terminal answers with a short coded reply, normally meaning \"ready, nothing wrong\". Programs use it to check that a terminal is connected and responding before sending it more work."
  :you-should-see "The terminal was asked whether it is working. The line \"Terminal answered:\" shows its reply character by character, normally ESC [ 0 n, meaning ready with no malfunction. Replies with 1 or 2 mean busy and replies with 3 or 4 mean a malfunction; these are also valid answers. \"(no answer)\" means it never replied."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows. The VT100 is the first widely used implementer of these ECMA-48 / ANSI X3.64 functions, not the standard itself.")
  :sequences ((:csi "5" #\n :name "DSR"))
  :area :reports :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :ecma-48-5 :where "8.3.35 DSR, parameters 0-5, p. 40")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, DSR – Device Status Report")
            (:doc :dec-vt510-doc :where "DSR—Operating Status"))
  :status :verified
  :notes "Both the scored case and the demo accept all five ECMA-48 status values. Busy or malfunctioning is a valid status report, not a protocol-conformance failure. The picture shows the usual ready reply as an example. DEC's narrower choice of 0 or 3 is homed in dec-vt100."
  :tests ((test :slug :answered :kind :reply
            :steps ((:send (:csi "5" #\n))
                    (:expect-reply (:csi :params ((:one-of 0 1 2 3 4)) :final #\n))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking the terminal whether it is working")
                           (:csi "3;1" #\H) (:text "The terminal was asked to report its status.")
                           (:csi "5;1" #\H)
                           (:text "Usual ready answer:  ESC [ 0 n   (ready, no malfunction)")
                           (:csi "8;1" #\H) (:text "Replies with numbers 0 to 4 are valid status reports.")
                           (:csi "9;1" #\H)
                           (:text "ESC [ 3 n would mean the terminal reports a malfunction.")
                           (:csi "5" #\n))
                    (:expect-reply (:csi :params ((:one-of 0 1 2 3 4)) :final #\n))
                    (:show-observation :at (6 1) :label "Terminal answered:   ")
                    (:snapshot)))))
