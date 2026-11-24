(override :of dec-vt100/reports/da1-vt100-parameters :in :dec-vt102
  :description "DA1 answers CSI ? 6 c."
  :plain-title "Fixture VT102 identity"
  :explain "Answers as a VT102."
  :you-should-see "The terminal was asked what kind of device it is. The line \"Terminal answered:\" shows ESC [ ? 6 c, matching the correct answer printed below it. A VT100-style answer such as ESC [ ? 1 ; 2 c, or any other code, means the terminal is not identifying as a VT102."
  :exemplar (:system :xterm-102 :caveat "Fixture stand-in.")
  :sources ((:doc :vt102-ug :where "Chapter 5, 5.5.2.26 Reports, DA")
            (:doc :ctlseqs :where "CSI Ps c"))
  :notes "VT102 User Guide 5.5.2.26 gives ESC [ ? 6 c as the VT102 response; ctlseqs lists it for decTerminalID 102."
  :tests ((test :slug :da1 :kind :reply
            :steps ((:send (:csi "" #\c))
                    (:expect-reply (:csi :private "?" :params (6) :final #\c))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Identifying as a VT102")
                           (:csi "3;1" #\H) (:text "The terminal was asked what kind of device it is.")
                           (:csi "7;1" #\H) (:text "Correct answer:      ESC [ ? 6 c")
                           (:csi "" #\c))
                    (:expect-reply (:csi :private "?" :params (6) :final #\c))
                    (:show-observation :at (5 1) :label "Terminal answered:   ")
                    (:snapshot)))))
