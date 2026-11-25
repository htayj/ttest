(override :of dec-vt100/reports/da1-vt100-parameters :in :dec-vt520
  :description "DA1 answers CSI ? 65 ; Ps … c: service class 65 (VT Level 5) followed by the supported extensions."
  :plain-title "Identifying as a VT520"
  :explain "Asked what kind of device it is, a VT520 answers with 65, the code for a level 5 DEC terminal, followed by a list of numbers naming its optional features, such as 132 columns or a printer port. Programs read the first number to learn which generation of DEC functions they can use."
  :you-should-see "The terminal was asked what kind of device it is. The line \"Terminal answered:\" must start with ESC [ ? 6 5, as the \"Correct answer:\" line above it does; the numbers after 65 list optional features and may differ from terminal to terminal, and a long answer continues on the next line. A VT100-style answer such as ESC [ ? 1 ; 2 c, or 6 4 (a VT420 or VT510) in place of 6 5, means the terminal is not identifying as a VT520."
  :exemplar (:system :xterm-520 :stand-in t
             :caveat "Stand-in: no VT520 emulator is available, so this is xterm 412 configured to identify as a VT520 (decTerminalID 520), not DEC VT520 firmware.")
  :sources ((:doc :dec-vt520-doc :where "Chapter 5, DA1—Primary Device Attributes, p. 5-9")
            (:doc :dec-vt520-doc :where "Chapter 4, 4.7 ANSI Control Function Tables, Device Attributes, Primary Device Attributes, p. 4-35")
            (:doc :ctlseqs :where "CSI Ps c, Send Device Attributes (Primary DA), CSI ? 6 5 ; Ps c"))
  :notes "The VT520 RM's DA1 page example is ?65;1;2;7;9;12;18;19;21;23;24;42;44;45;46c and says 6, 8 and 15 are not reported at Level 5, while its own chapter 4 table lists 8 for the VT520 (and 22, colour, for the VT525). Only the leading 65 is compared. xterm reports 65 for decTerminalID 510 to 525 (ctlseqs); the VT510 itself answers 64."
  :tests ((test :slug :da1 :kind :reply
            :steps ((:send (:csi "" #\c))
                    (:expect-reply (:csi :private "?" :params (65 :*) :final #\c))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Identifying as a VT520")
                           (:csi "3;1" #\H) (:text "The terminal was asked what kind of device it is.")
                           (:csi "5;1" #\H)
                           (:text "Correct answer:      ESC [ ? 6 5 ; ... c   (the list after 65 may vary)")
                           (:csi "" #\c))
                    (:expect-reply (:csi :private "?" :params (65 :*) :final #\c))
                    (:show-observation :at (6 1) :label "Terminal answered:   ")
                    (:send (:csi "10;1" #\H))
                    (:snapshot)))))

(override :of dec-vt320/level/da1-keeps-level-three-after-decscl :in :dec-vt520
  :description "After DECSCL selects a lower conformance level (Level 1 VT100 mode, or Level 4), the primary DA reply still starts CSI ? 65: on the VT520, DECSCL changes only how extensions are reported, not the operating level that identifies the terminal."
  :plain-title "Still identifying as a VT520 after switching to an older mode"
  :explain "When a VT520 is told to behave like an older terminal, it still tells programs that ask what it is that it is a level 5 terminal. A program can therefore find out what the terminal really is, even after some other program has switched it into a compatibility mode."
  :you-should-see "The terminal was switched to its level 1 (VT100) mode and then asked what kind of device it is. The line \"Terminal answered:\" must start with ESC [ ? 6 5, as the \"Correct answer:\" line above it does; the numbers after 65 list optional features and may differ, and a long answer continues on the next line. A terminal that changes its identity with the level answers something else, for example ESC [ ? 1 ; 2 c, the answer of a VT100."
  :exemplar (:system :xterm-520 :stand-in t
             :caveat "Stand-in: no VT520 emulator is available, so this is xterm 412 configured to identify as a VT520 (decTerminalID 520), not DEC VT520 firmware.")
  :sources ((:doc :dec-vt520-doc :where "Chapter 2, 2.10.1 Emulation Mode, p. 2-33")
            (:doc :dec-vt520-doc :where "Chapter 5, DA1—Primary Device Attributes, p. 5-9")
            (:doc :ctlseqs :where "CSI Ps c, Send Device Attributes (Primary DA): the response depends on the decTerminalID resource setting"))
  :notes "VT520 RM 2.10.1: changing the conformance level (DECSCL) does not change the operating level reported to identify the terminal; it changes only how extensions are reported. DA1 p. 5-9 says the response depends on the current operating VT level, which the Set-Up text ties to the Terminal ID (DECTID), not to DECSCL. ctlseqs and xterm agree (DA1 follows decTerminalID). The extension list after 65 is not compared. The level-four test adds a lower Level 2-4 selection, which the VT520 RM's DECSCL table maps to VT Level 5 mode anyway (n = 2, 3, 4 or 5). The DA1 page's example is explicitly the answer when the conformance level is Level 5, so the extension list after 65 may be shorter in VT100 mode; that is why only the 65 is compared. xterm keeps DA1 on decTerminalID (display_da1) and tracks DECSCL in a separate operating level, which is why the stand-in passes; ghostty-vt has no conformance levels and answers 62, so the cross-check fails there."
  :tests ((test :slug :vt100-mode :kind :reply
            :steps ((:send (:csi "61\"" #\p) (:csi "" #\c))
                    (:expect-reply (:csi :private "?" :params (65 :*) :final #\c)))
            :restore ((:send (:decscl :probed))))
          (test :slug :level-four :kind :reply
            :steps ((:send (:csi "64;1\"" #\p) (:csi "" #\c))
                    (:expect-reply (:csi :private "?" :params (65 :*) :final #\c)))
            :restore ((:send (:decscl :probed))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "61\"" #\p))
                    (:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Still identifying as a VT520 after switching to an older mode")
                           (:csi "3;1" #\H)
                           (:text "The terminal was switched to its level 1 (VT100) mode, then asked what kind of")
                           (:csi "4;1" #\H)
                           (:text "device it is. A VT520 keeps identifying as a level 5 terminal: the answer must")
                           (:csi "5;1" #\H) (:text "start with ESC [ ? 6 5, whatever follows.")
                           (:csi "7;1" #\H)
                           (:text "Correct answer:      ESC [ ? 6 5 ; ... c   (the list after 65 may vary)")
                           (:csi "" #\c))
                    (:expect-reply (:csi :private "?" :params (65 :*) :final #\c))
                    (:show-observation :at (8 1) :label "Terminal answered:   ")
                    (:send (:csi "11;1" #\H))
                    (:snapshot))
            :restore ((:send (:decscl :probed))))))
