(behaviour :id dec-vt420/checksum/decrqcra-echoes-request-id :origin :dec-vt420
  :title "DECRQCRA is answered by DECCKSR carrying the request's identifier and four hex digits"
  :description "CSI Pid ; Pp ; Pt ; Pl ; Pb ; Pr * y is answered with DCS Pid ! ~ D D D D ST: the same Pid the request carried, followed by a four-digit hexadecimal checksum of the rectangle."
  :plain-title "Asking for a checksum of part of the screen"
  :explain "A program can ask the terminal for a checksum, a single number computed from the characters in a block of the screen, and tag the question with a number of its own; the answer carries the same tag, so the program can match answers to questions. Test tools use this to check what is on the screen without seeing it."
  :you-should-see "The line \"Terminal answered:\" shows a checksum report for row 8, columns 1 to 12, tagged \"pid 11\" like the request, with some value after it, as the line \"Correct answer:\" above it describes. The value itself does not matter here. \"(no answer)\" means the terminal does not report checksums; a different pid means it lost the request's tag."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware. xterm answers checksum requests only at level 4 and with window operations allowed.")
  :sequences ((:csi "Pid;Pp;Pt;Pl;Pb;Pr*" #\y :name "DECRQCRA"))
  :area :checksum :observability (:checksum) :encoding-axis :any :detection :none :level 4
  :sources ((:doc :dec-vt420-doc :where "Chapter 12, Request Checksum of Rectangular Area (DECRQCRA), p. 243, and Checksum Report, p. 244")
            (:doc :dec-std-070 :where "Chapter 5, DECRQCRA, p. 5-179")
            (:doc :dec-vt510-doc :where "DECRQCRA—Request Checksum of Rectangular Area")
            (:doc :ctlseqs :where "CSI Pi ; Pg ; Pt ; Pl ; Pb ; Pr * y, Request Checksum of Rectangular Area (DECRQCRA)"))
  :notes "The checksum formula is not part of the behaviour (m2-design §2.3); only the reply shape and the echoed identifier are."
  :status :verified-provisional
  :tests ((test :slug :reply-shape :kind :reply
            :steps ((:send (:csi "3;1" #\H) (:text "Hello, world"))
                    (:expect-checksum (3 1 3 12) :reply-shape t)))
          (test :slug :demo :kind :reply :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Asking for a checksum of part of the screen")
                           (:csi "3;1" #\H)
                           (:text "The terminal was asked for a checksum of row 8, columns 1 to 12, with the")
                           (:csi "4;1" #\H)
                           (:text "request tagged 11. The answer must carry the same tag.")
                           (:csi "8;1" #\H) (:text "Hello, world")
                           (:csi "11;1" #\H) (:text "Correct answer:      checksum of 8;1;8;12 pid 11 value (any)"))
                    (:expect-checksum (8 1 8 12) :reply-shape t)
                    (:show-observation :at (12 1) :label "Terminal answered:   ")
                    (:send (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt420/checksum/decrqcra-same-text-same-sum :origin :dec-vt420
  :title "DECRQCRA reports equal checksums for two rectangles holding the same characters"
  :description "Two rectangles of the same size whose cells hold the same characters with the same attributes yield the same DECCKSR value, whatever the formula."
  :plain-title "The same text gives the same checksum"
  :explain "A checksum is only useful if the same screen contents always give the same number. Asked for checksums of two places on the screen that hold identical text, the terminal must report the same value for both."
  :you-should-see "Rows 8 and 10 both read \"Hello, world\". Below the line \"Terminal answered:\" the terminal's checksum for row 8 is shown as \"value\" and its checksum for row 10 as \"other-value\": the two numbers must be the same. Different numbers mean the checksum depends on something other than the text; \"(no answer)\" means the terminal does not report checksums."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware. xterm answers checksum requests only at level 4 and with window operations allowed.")
  :sequences ((:csi "Pid;Pp;Pt;Pl;Pb;Pr*" #\y :name "DECRQCRA"))
  :area :checksum :observability (:checksum) :encoding-axis :any :detection :none :level 4
  :sources ((:doc :dec-vt420-doc :where "Chapter 12, Request Checksum of Rectangular Area (DECRQCRA), p. 243, and Checksum Report, p. 244")
            (:doc :dec-std-070 :where "Chapter 5, DECRQCRA, p. 5-179")
            (:doc :dec-vt510-doc :where "DECRQCRA—Request Checksum of Rectangular Area"))
  :notes "Self-consistency only: the formula differs between terminals (m2-design §2.3), but any checksum must be a function of the rectangle's contents."
  :status :verified-provisional
  :tests ((test :slug :equal :kind :reply
            :steps ((:send (:csi "3;1" #\H) (:text "Hello, world") (:csi "5;1" #\H) (:text "Hello, world"))
                    (:expect-checksum (3 1 3 12) :equals (:rect 5 1 5 12))))
          (test :slug :equal-with-offset :kind :reply
            :steps ((:send (:csi "3;5" #\H) (:text "abc") (:csi "6;40" #\H) (:text "abc"))
                    (:expect-checksum (3 5 3 7) :equals (:rect 6 40 6 42))))
          (test :slug :demo :kind :reply :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "The same text gives the same checksum")
                           (:csi "3;1" #\H)
                           (:text "The terminal was asked for checksums of row 8 and of row 10, columns 1 to")
                           (:csi "4;1" #\H)
                           (:text "12. Both hold the same text, so both values must be the same number.")
                           (:csi "8;1" #\H) (:text "Hello, world")
                           (:csi "10;1" #\H) (:text "Hello, world")
                           (:csi "13;1" #\H) (:text "Correct answer: value and other-value are the same number.")
                           (:csi "14;1" #\H) (:text "Terminal answered:"))
                    (:expect-checksum (8 1 8 12) :equals (:rect 10 1 10 12))
                    (:show-observation :at (15 1) :label "")
                    (:send (:csi "22;1" #\H))
                    (:snapshot)))))

(behaviour :id dec-vt420/checksum/decrqcra-one-cell-changes-sum :origin :dec-vt420
  :title "DECRQCRA reports different checksums when one character differs"
  :description "For the ASCII substitutions exercised here (w to W, and c to a drawn space), two otherwise identical rectangles yield different DECCKSR values. This is a change-detection check, not a claim that a 16-bit checksum uniquely identifies arbitrary screen contents."
  :plain-title "A single changed letter changes the checksum"
  :explain "A checksum is only useful if it notices changes. Asked for checksums of two places on the screen whose text differs in just one letter, the terminal must report different values."
  :you-should-see "Row 8 reads \"Hello, world\" and row 10 \"Hello, World\", with a capital W. Below the line \"Terminal answered:\" the terminal's checksum for row 8 is shown as \"value\" and its checksum for row 10 as \"other-value\": the two numbers must differ. Equal numbers mean the checksum missed the change; \"(no answer)\" means the terminal does not report checksums."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware. xterm answers checksum requests only at level 4 and with window operations allowed.")
  :sequences ((:csi "Pid;Pp;Pt;Pl;Pb;Pr*" #\y :name "DECRQCRA"))
  :area :checksum :observability (:checksum) :encoding-axis :any :detection :none :level 4
  :sources ((:doc :dec-vt420-doc :where "Chapter 12, Request Checksum of Rectangular Area (DECRQCRA), p. 243, and Checksum Report, p. 244")
            (:doc :dec-std-070 :where "Chapter 5, DECRQCRA, p. 5-179")
            (:doc :dec-vt510-doc :where "DECRQCRA—Request Checksum of Rectangular Area"))
  :notes "The manuals specify a four-hex-digit checksum and its change-detection purpose, not a formula or a collision-free mapping. These two chosen ASCII changes are a derived sanity check required by M2, not a universal guarantee about every single-character replacement."
  :status :verified-provisional
  :tests ((test :slug :differs :kind :reply
            :steps ((:send (:csi "3;1" #\H) (:text "Hello, world") (:csi "5;1" #\H) (:text "Hello, World"))
                    (:expect-checksum (3 1 3 12) :differs-from (:rect 5 1 5 12))))
          (test :slug :differs-by-blank :kind :reply
            :steps ((:send (:csi "3;1" #\H) (:text "abcde") (:csi "5;1" #\H) (:text "ab de"))
                    (:expect-checksum (3 1 3 5) :differs-from (:rect 5 1 5 5))))
          (test :slug :demo :kind :reply :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "A single changed letter changes the checksum")
                           (:csi "3;1" #\H)
                           (:text "The terminal was asked for checksums of row 8 and of row 10, columns 1 to")
                           (:csi "4;1" #\H)
                           (:text "12. They differ in one letter, so the two values must differ.")
                           (:csi "8;1" #\H) (:text "Hello, world")
                           (:csi "10;1" #\H) (:text "Hello, World")
                           (:csi "13;1" #\H) (:text "Correct answer: value and other-value are different numbers.")
                           (:csi "14;1" #\H) (:text "Terminal answered:"))
                    (:expect-checksum (8 1 8 12) :differs-from (:rect 10 1 10 12))
                    (:show-observation :at (15 1) :label "")
                    (:send (:csi "22;1" #\H))
                    (:snapshot)))))
