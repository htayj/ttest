(behaviour :id xterm-queries/queries/xtversion-reports-name-and-version :origin :xterm
  :title "XTVERSION is answered with DCS > | text ST naming the terminal and its version"
  :description "CSI > q, or CSI > 0 q, asks the terminal for its name and version; xterm answers with the device control string DCS > | text ST, where text is the program's name followed by its version (xterm sends XTerm(412) for patch 412)."
  :plain-title "Asking the terminal for its name and version"
  :explain "A program can ask the terminal which program it is and which version it runs, and the terminal answers with a short coded reply that spells out its name, for example XTerm(412). Editors and terminal libraries use the answer to switch features on or to work around a bug in one particular version, which the older device-identification replies cannot tell apart."
  :you-should-see "The terminal was asked for its name and version. The line \"Terminal answered:\" shows the reply character by character: it starts with ESC P > |, then comes the terminal's name and version, and it ends with ESC \\. xterm 412 answers ESC P > | X T e r m ( 4 1 2 ) ESC \\, the same as the line \"Correct answer:\" above it. Another terminal names itself instead, but the reply must still start with ESC P > | and end with ESC \\. \"(no answer)\" means the terminal does not support the question."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where this feature comes from, so it is the reference itself, not a stand-in; the picture is xterm's own window.")
  :sequences ((:csi ">0" #\q :name "XTVERSION"))
  :area :queries :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Functions using CSI, CSI > Ps q, Ps = 0, Report xterm name and version (XTVERSION)"))
  :status :verified
  :notes "ctlseqs fixes only the reply's frame (DCS > | text ST); the name(version) spelling inside it is xterm's own, so the scored tests accept any text."
  :tests ((test :slug :no-parameter :kind :reply
            :steps ((:send (:csi ">" #\q))
                    (:expect-reply (:dcs :terminator :st :private ">" :final #\| :payload (:str)))))
          (test :slug :zero-parameter :kind :reply
            :steps ((:send (:csi ">0" #\q))
                    (:expect-reply (:dcs :terminator :st :private ">" :final #\| :payload (:str)))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking the terminal for its name and version")
                           (:csi "3;1" #\H)
                           (:text "The terminal was asked which program it is and which version it runs.")
                           (:csi "4;1" #\H)
                           (:text "The reply starts with ESC P > |, names the terminal and ends with ESC \\.")
                           (:csi "6;1" #\H)
                           (:text "Correct answer:      ESC P > | X T e r m ( 4 1 2 ) ESC \\   (xterm 412)")
                           (:csi "9;1" #\H)
                           (:text "Another terminal names itself instead of XTerm(412); no answer is a failure."))
                    (:send (:csi ">0" #\q))
                    (:expect-reply (:dcs :terminator :st :private ">" :final #\| :payload (:str)))
                    (:show-observation :at (7 1) :label "Terminal answered:   ")
                    (:snapshot)))))

(behaviour :id xterm-queries/queries/xtgettcap-answers-known-capability :origin :xterm
  :title "XTGETTCAP answers a known capability with DCS 1 + r name=value ST"
  :description "DCS + q Pt ST asks for terminal capabilities named in Pt, each spelled in hexadecimal (two digits per character). For a name the terminal knows, xterm answers DCS 1 + r name = value ST, echoing the hexadecimal name and giving the value in hexadecimal; Co (number of colours) and TN (terminal name) are among the names ctlseqs lists."
  :plain-title "Asking the terminal for one of its capabilities by name"
  :explain "Instead of trusting a database of terminal descriptions that may be out of date, a program can ask the terminal itself about a capability, such as how many colours it can show. The terminal answers with the capability's name and its value, both spelled as hexadecimal digits. Editors such as vim use this to learn what the terminal really supports."
  :you-should-see "The terminal was asked how many colours it has (the capability Co, sent as the hexadecimal digits 4 3 6 f). The line \"Terminal answered:\" must start like the line \"Correct answer:\" above it: ESC P 1 + r, the name 4 3 6 f again, then =. After the = comes the number of colours in hexadecimal digits; xterm with 256 colours sends 3 2 3 5 3 6, the digits of \"256\", and the reply ends with ESC \\. A reply starting ESC P 0 + r means the terminal claims not to know the name; \"(no answer)\" means it does not support the question."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where this feature comes from, so it is the reference itself, not a stand-in; the picture is xterm's own window.")
  :sequences ((:dcs "+qPt" :name "XTGETTCAP"))
  :area :queries :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Device-Control functions, DCS + q Pt ST, Request Termcap/Terminfo String (XTGETTCAP)"))
  :status :verified
  :notes "The tests check the validity flag 1 and the echoed name; the value depends on the terminal's configuration (xterm 412 answers Co=256 and TN=xterm). ctlseqs does not say whether the hexadecimal digits are upper or lower case; xterm echoes the name as it was sent, so the requests use lower case."
  :tests ((test :slug :colours :kind :reply
            :steps ((:send (:dcs "+q436f"))
                    (:expect-reply (:dcs :terminator :st :params (1) :intermediate "+" :final #\r :payload (:prefix "436f=")))))
          (test :slug :terminal-name :kind :reply
            :steps ((:send (:dcs "+q544e"))
                    (:expect-reply (:dcs :terminator :st :params (1) :intermediate "+" :final #\r :payload (:prefix "544e=")))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking the terminal for one of its capabilities by name")
                           (:csi "3;1" #\H)
                           (:text "The terminal was asked how many colours it has. The question names the")
                           (:csi "4;1" #\H)
                           (:text "capability Co as hexadecimal digits: 4 3 6 f.")
                           (:csi "6;1" #\H)
                           (:text "Correct answer:      ESC P 1 + r 4 3 6 f = 3 2 3 5 3 6 ESC \\")
                           (:csi "9;1" #\H)
                           (:text "After the = comes the number of colours, here 3 2 3 5 3 6 for \"256\". The")
                           (:csi "10;1" #\H)
                           (:text "number may differ, but ESC P 1 + r 4 3 6 f = must be there."))
                    (:send (:dcs "+q436f"))
                    (:expect-reply (:dcs :terminator :st :params (1) :intermediate "+" :final #\r :payload (:prefix "436f=")))
                    (:show-observation :at (7 1) :label "Terminal answered:   ")
                    (:snapshot)))))

(behaviour :id xterm-queries/queries/xtgettcap-rejects-unknown-capability :origin :xterm
  :title "XTGETTCAP answers an unknown capability name with DCS 0 + r ST"
  :description "When a name in a DCS + q Pt ST request is not one the terminal recognises, xterm answers DCS 0 + r ST: the validity flag 0 marks the request as invalid."
  :plain-title "Being told plainly that a capability is unknown"
  :explain "When a program asks the terminal about a capability it does not know, the terminal should say so with a short \"invalid\" reply rather than stay silent. A program that gets no reply has to wait for a timeout before it can go on, so a clear refusal keeps start-up fast."
  :you-should-see "The terminal was asked about a capability called zz, which no terminal has (sent as the hexadecimal digits 7 a 7 a). The line \"Terminal answered:\" must read ESC P 0 + r ESC \\, like the line \"Correct answer:\" above it; the 0 after ESC P means \"not known\". A reply with 1 instead of 0 claims a capability that does not exist, and \"(no answer)\" means the terminal left the question unanswered."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where this feature comes from, so it is the reference itself, not a stand-in; the picture is xterm's own window.")
  :sequences ((:dcs "+qPt" :name "XTGETTCAP"))
  :area :queries :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Device-Control functions, DCS + q Pt ST, Request Termcap/Terminfo String (XTGETTCAP), \"DCS 0 + r ST for invalid requests\""))
  :status :verified
  :notes "The test does not constrain the payload: ctlseqs shows none, and some later implementers echo the name after the r."
  :tests ((test :slug :unknown-name :kind :reply
            :steps ((:send (:dcs "+q7a7a"))
                    (:expect-reply (:dcs :terminator :st :params (0) :intermediate "+" :final #\r))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Being told plainly that a capability is unknown")
                           (:csi "3;1" #\H)
                           (:text "The terminal was asked about a capability called zz, which does not exist")
                           (:csi "4;1" #\H)
                           (:text "(sent as the hexadecimal digits 7 a 7 a).")
                           (:csi "6;1" #\H)
                           (:text "Correct answer:      ESC P 0 + r ESC \\")
                           (:csi "9;1" #\H)
                           (:text "The 0 means \"not known\". A 1 there, or no answer at all, is a failure."))
                    (:send (:dcs "+q7a7a"))
                    (:expect-reply (:dcs :terminator :st :params (0) :intermediate "+" :final #\r))
                    (:show-observation :at (7 1) :label "Terminal answered:   ")
                    (:snapshot)))))

(behaviour :id xterm-queries/queries/xtreportsgr-reports-common-attributes :origin :xterm
  :title "XTREPORTSGR answers with the SGR attributes common to every cell of a rectangle"
  :description "CSI Pt ; Pl ; Pb ; Pr # | asks for the graphic rendition of the rectangle from line Pt, column Pl to line Pb, column Pr; xterm answers with an SGR control function (CSI Pm m) holding only the attributes that every cell of the rectangle shares."
  :plain-title "Asking which text styles a stretch of the screen has"
  :explain "A program can ask the terminal which styles, such as bold or underline, are used by the text in a given rectangle of the screen. The answer lists only the styles that every character in the rectangle has in common. Test programs use it to check that text was drawn in the right style without looking at the screen."
  :you-should-see "Row 5 holds AB in bold underlined letters followed by a plain C. The terminal was asked twice which styles the characters share. For A and B together the line \"Terminal answered:\" must read ESC [ 0 ; 1 ; 4 m (bold is 1, underline is 4). For A, B and C together it must read ESC [ 0 m, because the plain C shares no style with them. Each answer sits under its \"Correct answer:\" line; a different reply means the terminal reports styles the letters do not share, or misses ones they do."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where this feature comes from, so it is the reference itself, not a stand-in; the picture is xterm's own window.")
  :sequences ((:csi "Pt;Pl;Pb;Pr#" #\| :name "XTREPORTSGR"))
  :area :queries :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Functions using CSI, CSI Pt ; Pl ; Pb ; Pr # |, Report selected graphic rendition (XTREPORTSGR)"))
  :status :verified
  :notes "The expected replies start with 0, as xterm's do; ctlseqs does not require the leading 0."
  :tests ((test :slug :shared-attributes :kind :reply
            :steps ((:send (:csi "5;1" #\H) (:csi "1;4" #\m) (:text "AB") (:csi "0" #\m) (:text "C"))
                    (:send (:csi "5;1;5;2#" #\|))
                    (:expect-reply (:csi :params (0 1 4) :final #\m))))
          (test :slug :nothing-in-common :kind :reply
            :steps ((:send (:csi "5;1" #\H) (:csi "1;4" #\m) (:text "AB") (:csi "0" #\m) (:text "C"))
                    (:send (:csi "5;1;5;3#" #\|))
                    (:expect-reply (:csi :params (0) :final #\m))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking which text styles a stretch of the screen has")
                           (:csi "3;1" #\H)
                           (:text "Below, A and B are bold and underlined; C is plain.")
                           (:csi "5;1" #\H) (:csi "1;4" #\m) (:text "AB") (:csi "0" #\m) (:text "C")
                           (:csi "7;1" #\H) (:text "Styles shared by A and B:")
                           (:csi "8;1" #\H) (:text "Correct answer:      ESC [ 0 ; 1 ; 4 m")
                           (:csi "11;1" #\H) (:text "Styles shared by A, B and C:")
                           (:csi "12;1" #\H) (:text "Correct answer:      ESC [ 0 m")
                           (:csi "15;1" #\H)
                           (:text "1 means bold and 4 underline; each pair of lines should match."))
                    (:send (:csi "5;1;5;2#" #\|))
                    (:expect-reply (:csi :params (0 1 4) :final #\m))
                    (:show-observation :at (9 1) :label "Terminal answered:   ")
                    (:send (:csi "5;1;5;3#" #\|))
                    (:expect-reply (:csi :params (0) :final #\m))
                    (:show-observation :at (13 1) :label "Terminal answered:   ")
                    (:snapshot)))))
