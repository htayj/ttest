(override :of dec-vt100/reports/da1-vt100-parameters :in :dec-vt420
  :description "With its native terminal identity selected, DA1 starts with architectural class 64."
  :plain-title "Identifying as a VT420"
  :explain "A VT420 answers a device-identification question with 64, followed by numbers for its optional features. This tells programs which generation of terminal they are using."
  :you-should-see "The terminal's answer starts with ESC [ ? 6 4, like the correct answer above it. Numbers after 64 describe optional features and may differ."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "xterm configured as a VT420, not DEC firmware or hardware.")
  :sources ((:doc :dec-vt420-doc :where "Chapter 12, Primary DA, pp. 229-230")
            (:doc :dec-std-070 :where "Chapter 4, DA, pp. 17-18")
            (:doc :ctlseqs :where "CSI Ps c, primary device attributes"))
  :notes "VT420 RM p. 230 gives native DA1 64. Its preceding table also lists 62 and 63 for the VT400 family; the assertion assumes the native terminal identity, not a configured alias."
  :tests ((test :slug :da1 :kind :reply
            :steps ((:send (:csi "" #\c))
                    (:expect-reply (:csi :private "?" :params (64 :*) :final #\c))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "Identifying as a VT420")
                           (:csi "3;1" #\H) (:text "The terminal was asked what kind of device it is.")
                           (:csi "5;1" #\H) (:text "Correct answer:      ESC [ ? 6 4 ; ... c")
                           (:csi "" #\c))
                    (:expect-reply (:csi :private "?" :params (64 :*) :final #\c))
                    (:show-observation :at (6 1) :label "Terminal answered:   ")
                    (:send (:csi "10;1" #\H))
                    (:snapshot)))))

(override :of dec-vt320/level/da1-keeps-level-three-after-decscl :in :dec-vt420
  :description "DA1 retains native identity 64 when DECSCL selects an older operating level."
  :plain-title "An older operating mode does not change the VT420's identity"
  :explain "A VT420 can run programs written for older terminals without concealing which terminal it really is. Its identity answer should still start with 64 after selecting an older mode."
  :you-should-see "After selecting VT100 mode, the terminal's answer starts with ESC [ ? 6 4, like the correct answer above it. Numbers after 64 describe optional features and may differ."
  :exemplar (:system :xterm-420 :stand-in t
             :caveat "xterm configured as a VT420, not DEC firmware or hardware.")
  :sources ((:doc :dec-std-070 :where "Chapter 4, DA, p. 18: device code is the highest supported level, not current operation")
            (:doc :dec-vt420-doc :where "Chapter 12, Primary DA, pp. 229-230")
            (:doc :ctlseqs :where "CSI Ps c, response depends on decTerminalID"))
  :notes "Source disagreement retained: VT420 RM p. 229 describes Psc in terms of current operation and lists 61 for VT100 mode. STD 070 Chapter 4 p. 18 explicitly says the code identifies the highest supported level, independently of DECSCL. This test follows STD 070; xterm's configured identity agrees. No VT420 firmware observation resolves the wording conflict."
  :tests ((test :slug :vt100-mode :kind :reply
            :steps ((:send (:csi "61\"" #\p) (:csi "" #\c))
                    (:expect-reply (:csi :private "?" :params (64 :*) :final #\c)))
            :restore ((:send (:decscl :probed))))
          (test :slug :back-to-level-three :kind :reply
            :steps ((:send (:csi "61\"" #\p) (:csi "63;1\"" #\p) (:csi "" #\c))
                    (:expect-reply (:csi :private "?" :params (64 :*) :final #\c)))
            :restore ((:send (:decscl :probed))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "61\"" #\p) (:csi "2" #\J) (:csi "1;1" #\H)
                           (:text "An older operating mode does not change the VT420's identity")
                           (:csi "3;1" #\H) (:text "VT100 mode was selected before asking for the terminal's identity.")
                           (:csi "5;1" #\H) (:text "Correct answer:      ESC [ ? 6 4 ; ... c")
                           (:csi "" #\c))
                    (:expect-reply (:csi :private "?" :params (64 :*) :final #\c))
                    (:show-observation :at (6 1) :label "Terminal answered:   ")
                    (:send (:csi "10;1" #\H))
                    (:snapshot))
            :restore ((:send (:decscl :probed))))))
