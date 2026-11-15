(override :of dec-vt100/reports/da1-vt100-parameters :in :dec-vt102
  :description "DA1 answers CSI ? 6 c."
  :notes "VT102 User Guide 5.5.2.26 gives ESC [ ? 6 c as the VT102 response; ctlseqs lists it for decTerminalID 102."
  :tests ((test :slug :da1 :kind :reply
            :steps ((:send (:csi "" #\c))
                    (:expect-reply (:csi :private "?" :params (6) :final #\c))))))
