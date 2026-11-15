(behaviour :id xterm-queries/checksum/xtchecksum-bit-one-stops-negation :origin :xterm
  :title "XTCHECKSUM 1 makes DECRQCRA report the checksum without negating it; XTCHECKSUM 0 restores the default"
  :description "CSI Ps # y selects how DECRQCRA computes its checksum; each bit of Ps turns off one step of the default recipe. With bit 0 set (Ps = 1) the sum is reported as is instead of negated, so a rectangle holding only an unattributed A reports 0041 where the default reports FFBF (the 16-bit negation of 41 hexadecimal). Ps = 0 returns to the default recipe."
  :plain-title "Switching how the screen checksum is worked out"
  :explain "A terminal can add up the character codes in a rectangle of the screen and report the total, a checksum that test programs use to check what is on the screen. By default xterm reports the total turned negative, as DEC's VT420 did; a program can ask for the plain total instead and switch back afterwards. Programs that compare checksums across terminals need to know which way the total is reported."
  :you-should-see "An A was written on row 15 and the terminal was asked three times for the checksum of that one cell. First the default, which must read ESC P 1 ! ~ F F B F ESC \\ (the negative total); then, after switching to the plain total, ESC P 2 ! ~ 0 0 4 1 ESC \\ (41 is the code of A); then, after switching back, ESC P 3 ! ~ F F B F ESC \\ again. Each \"Terminal answered:\" line must match the \"Correct answer:\" line above it. The same number in all three answers means the switch did nothing; \"(no answer)\" means the terminal does not report checksums at all."
  :exemplar (:system :xterm-420
             :caveat "xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed, which xterm needs before it answers checksum requests. xterm is where this feature comes from, so it is the reference itself, not a stand-in; the picture is xterm's own window.")
  :sequences ((:csi "Ps#" #\y :name "XTCHECKSUM"))
  :area :checksum :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :ctlseqs :where "Functions using CSI, CSI Ps # y, Select checksum extension (XTCHECKSUM), bit 0 \"do not negate the result\"")
            (:doc :ctlseqs :where "Functions using CSI, CSI Pi ; Pg ; Pt ; Pl ; Pb ; Pr * y, Request Checksum of Rectangular Area (DECRQCRA)")
            (:doc :xterm-man :where "RESOURCES, VT100 Widget Resources, checksumExtension"))
  :status :verified
  :notes "The expected values assume xterm's default recipe (checksumExtension 0): an unattributed A in one cell sums to 41 hexadecimal and is reported negated as FFBF. xterm answers DECRQCRA only at a VT420 level or higher and only when window operations allow GetChecksum, so the test needs a subject like xterm-420; elsewhere the request is unanswered and the behaviour unsupported. :restore puts the default recipe back so later checksum readback is not affected."
  :tests ((test :slug :plain-total :kind :reply
            :steps ((:send (:csi "0#" #\y) (:csi "2" #\J) (:csi "15;1" #\H) (:text "A"))
                    (:send (:csi "1;1;15;1;15;1*" #\y))
                    (:expect-reply (:dcs :terminator :st :params (1) :intermediate "!" :final #\~ :payload "FFBF"))
                    (:send (:csi "1#" #\y) (:csi "2;1;15;1;15;1*" #\y))
                    (:expect-reply (:dcs :terminator :st :params (2) :intermediate "!" :final #\~ :payload "0041"))
                    (:send (:csi "0#" #\y) (:csi "3;1;15;1;15;1*" #\y))
                    (:expect-reply (:dcs :terminator :st :params (3) :intermediate "!" :final #\~ :payload "FFBF")))
            :restore ((:send (:csi "0#" #\y))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "0#" #\y) (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Switching how the screen checksum is worked out")
                           (:csi "3;1" #\H)
                           (:text "The terminal was asked three times for the checksum of the A on row 15.")
                           (:csi "4;1" #\H) (:text "First with the default recipe (a negative total):")
                           (:csi "5;1" #\H) (:text "Correct answer:      ESC P 1 ! ~ F F B F ESC \\")
                           (:csi "7;1" #\H) (:text "Then after switching to the plain total (41 is the code of A):")
                           (:csi "8;1" #\H) (:text "Correct answer:      ESC P 2 ! ~ 0 0 4 1 ESC \\")
                           (:csi "10;1" #\H) (:text "Then after switching back to the default:")
                           (:csi "11;1" #\H) (:text "Correct answer:      ESC P 3 ! ~ F F B F ESC \\")
                           (:csi "15;1" #\H) (:text "A")
                           (:csi "15;3" #\H) (:text "<- the cell that was added up"))
                    (:send (:csi "1;1;15;1;15;1*" #\y))
                    (:expect-reply (:dcs :terminator :st :params (1) :intermediate "!" :final #\~ :payload "FFBF"))
                    (:show-observation :at (6 1) :label "Terminal answered:   ")
                    (:send (:csi "1#" #\y) (:csi "2;1;15;1;15;1*" #\y))
                    (:expect-reply (:dcs :terminator :st :params (2) :intermediate "!" :final #\~ :payload "0041"))
                    (:show-observation :at (9 1) :label "Terminal answered:   ")
                    (:send (:csi "0#" #\y) (:csi "3;1;15;1;15;1*" #\y))
                    (:expect-reply (:dcs :terminator :st :params (3) :intermediate "!" :final #\~ :payload "FFBF"))
                    (:show-observation :at (12 1) :label "Terminal answered:   ")
                    (:snapshot))
            :restore ((:send (:csi "0#" #\y))))))
