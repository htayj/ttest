(behaviour :id dec-vt520/reports/dectid-selects-primary-da-answer :origin :dec-vt510
  :title "DECTID selects which terminal the primary DA reply identifies"
  :description "CSI Ps , q selects the primary DA response: 2 makes DA1 answer CSI ? 6 c (VT102), 5 CSI ? 62 ; … c (VT220), and 10 the terminal's own answer, CSI ? 65 ; … c on a VT520."
  :plain-title "Choosing which terminal model to identify as"
  :explain "A VT520 can be told to identify itself as an older DEC model, so that old programs which only recognise, say, a VT102 accept it. The choice only changes the answer to \"what kind of device are you?\"; the terminal keeps all its own features."
  :you-should-see "The terminal was told to identify as a VT102 and then asked what kind of device it is. The line \"Terminal answered:\" must show ESC [ ? 6 c, matching the \"Correct answer:\" line above it. A terminal that ignores the request keeps giving its own answer, for example ESC [ ? 6 5 ; … c."
  :exemplar (:system :xterm-520 :stand-in t
             :caveat "Stand-in: no VT520 emulator is available, so this is xterm 412 configured to identify as a VT520 (decTerminalID 520), not DEC VT520 firmware.")
  :sequences ((:csi "Ps," #\q :name "DECTID"))
  :area :reports :observability (:reply) :encoding-axis :any :detection :none :level 4
  :sources ((:doc :dec-vt510-doc :where "DECTID—Select Terminal ID")
            (:doc :dec-vt520-doc :where "Chapter 5, DECTID—Select Terminal ID, p. 5-158")
            (:doc :dec-vt520-doc :where "Chapter 4, 4.7 ANSI Control Function Tables, Device Attributes, Select Terminal ID, p. 4-35")
            (:doc :dec-vt520-doc :where "Chapter 2, 2.10.2 Terminal ID to Host, p. 2-34"))
  :status :verified-provisional
  :notes "Ps 10 means the terminal's own ID: \"VT510\" in the VT510 RM, \"VT520\" in the VT520 RM; the vt520-id test expects the VT520's 65. The VT220 test compares only the leading 62, since the extension list differs between North American and international terminals. DECTID has no effect in VT52 mode (not tested). Every test restores the terminal's own ID with CSI 10 , q. xterm 412 parses CSI Ps , q only while its operating level is 5 (charproc.c routes the comma intermediate to its own table only when vtXX_level >= 5, which decTerminalID 5xx gives at start-up), and its DECTID 10 always selects the VT520 answer, even with decTerminalID 525. No cross-suite covers DECTID; ghostty-vt ignores it and keeps answering as a VT220, so the cross-check fails there."
  :tests ((test :slug :vt102-id :kind :reply
            :steps ((:send (:csi "2," #\q) (:csi "" #\c))
                    (:expect-reply (:csi :private "?" :params (6) :final #\c)))
            :restore ((:send (:csi "10," #\q))))
          (test :slug :vt220-id :kind :reply
            :steps ((:send (:csi "5," #\q) (:csi "" #\c))
                    (:expect-reply (:csi :private "?" :params (62 :*) :final #\c)))
            :restore ((:send (:csi "10," #\q))))
          (test :slug :vt520-id :kind :reply
            :steps ((:send (:csi "2," #\q) (:csi "10," #\q) (:csi "" #\c))
                    (:expect-reply (:csi :private "?" :params (65 :*) :final #\c)))
            :restore ((:send (:csi "10," #\q))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Choosing which terminal model to identify as")
                           (:csi "3;1" #\H)
                           (:text "The terminal was told to identify as a VT102, then asked what kind of device")
                           (:csi "4;1" #\H) (:text "it is. It must now answer like a VT102.")
                           (:csi "6;1" #\H) (:text "Correct answer:      ESC [ ? 6 c")
                           (:csi "2," #\q) (:csi "" #\c))
                    (:expect-reply (:csi :private "?" :params (6) :final #\c))
                    (:show-observation :at (7 1) :label "Terminal answered:   ")
                    (:send (:csi "10;1" #\H))
                    (:snapshot))
            :restore ((:send (:csi "10," #\q))))))

(behaviour :id dec-vt520/reports/da2-identifies-vt520 :origin :dec-vt520
  :title "DA2 identifies a VT520 with terminal type 64 (65 for the VT525)"
  :description "The secondary DA reply is CSI > 64 ; Pv ; Pc c on a VT520 and CSI > 65 ; Pv ; Pc c on the colour VT525, where Pv is the firmware version and Pc is 0 for a VT keyboard and 1 for a PC keyboard."
  :plain-title "Telling programs it is a VT520 when asked for model details"
  :explain "Besides the basic identification, a program can ask DEC terminals for a second, more detailed one: the exact model, its firmware version and the keyboard attached. The VT520 has its own model number in that answer, so programs can tell it from a VT420 or VT510."
  :you-should-see "The terminal was asked for its model, firmware version and keyboard. The line \"Terminal answered:\" must start ESC [ > 6 4 (or 6 5 for the colour VT525), followed by the firmware version, then 0 or 1 for the keyboard and a final c, as the \"Correct answer:\" line above it describes. Another model number, such as 4 1 for a VT420 or 6 1 for a VT510, or no answer, means the terminal is not identifying as a VT520."
  :exemplar (:system :xterm-520 :stand-in t
             :caveat "Stand-in: no VT520 emulator is available, so this is xterm 412 configured to identify as a VT520 (decTerminalID 520), not DEC VT520 firmware.")
  :sequences ((:csi ">" #\c :name "DA2"))
  :area :reports :observability (:reply) :encoding-axis :any :detection :none :level 5
  :assumes (dec-vt220/reports/da2-reply-shape)
  :sources ((:doc :dec-vt520-doc :where "Chapter 5, DA2—Secondary Device Attributes, p. 5-11")
            (:doc :dec-vt520-doc :where "Chapter 4, 4.7 ANSI Control Function Tables, Device Attributes, Secondary Device Attributes, p. 4-35")
            (:doc :ctlseqs :where "CSI > Ps c, Send Device Attributes (Secondary DA): Pp = 64 VT520, 65 VT525"))
  :status :verified-provisional
  :notes "The VT520 RM gives 64 for the VT520 and 65 for the colour terminal; the VT510 RM gives 61. Pv is the firmware version (10, 20 on DEC hardware); any integer is accepted. vttest (reports.c tst_DA_2) and esctest2 (da2.py, xterm at level 5) expect 64 for a VT520 and read Pc as the keyboard type for 64 and 65. ghostty-vt answers > 1 ; 0 ; 0 c, a VT220, so the cross-check fails there."
  :tests ((test :slug :da2 :kind :reply
            :steps ((:send (:csi ">" #\c))
                    (:expect-reply (:csi :private ">" :params ((:one-of 64 65) :int (:one-of 0 1)) :final #\c))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Telling programs it is a VT520 when asked for model details")
                           (:csi "3;1" #\H)
                           (:text "The terminal was asked for its model, firmware version and keyboard type.")
                           (:csi "4;1" #\H)
                           (:text "A VT520 answers 64 for its model (65 for the colour VT525), then its firmware")
                           (:csi "5;1" #\H) (:text "version, then 0 or 1 for its keyboard type.")
                           (:csi "7;1" #\H) (:text "Correct answer:      ESC [ > 6 4 ; (version) ; 0 c")
                           (:csi "10;1" #\H)
                           (:text "6 5 instead of 6 4 is a VT525; 1 instead of 0 means a PC-style keyboard.")
                           (:csi ">" #\c))
                    (:expect-reply (:csi :private ">" :params ((:one-of 64 65) :int (:one-of 0 1)) :final #\c))
                    (:show-observation :at (8 1) :label "Terminal answered:   ")
                    (:send (:csi "12;1" #\H))
                    (:snapshot)))))
