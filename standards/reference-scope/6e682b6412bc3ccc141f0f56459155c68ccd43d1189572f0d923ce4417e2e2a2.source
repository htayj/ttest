(override :of dec-vt100/reports/da1-vt100-parameters :in :dec-vt220
  :description "With its native terminal identity selected, DA1 starts with service class 62."
  :plain-title "Identifying as a VT220"
  :explain "A VT220 answers a device-identification question with 62, followed by numbers for its optional features. This tells programs which generation of terminal they are using."
  :you-should-see "The terminal's answer starts with ESC [ ? 6 2, like the correct answer above it. Numbers after 62 describe optional features and may differ."
  :exemplar (:system :xterm-220 :stand-in t
             :caveat "xterm configured as a VT220, not DEC firmware or hardware.")
  :sources ((:doc :dec-vt220-doc :where "VT220 Reference Manual 4.17.1 Device Attributes, primary DA exchange")
            (:doc :ctlseqs :where "CSI Ps c, primary device attributes"))
  :notes "The VT220 manual's native response begins 62; its VT100 alias responses apply when another terminal ID is selected. Only the native service class is compared."
  :tests ((test :slug :da1 :kind :reply
            :steps ((:send (:csi "" #\c))
                    (:expect-reply (:csi :private "?" :params (62 :*) :final #\c))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "Identifying as a VT220")
                           (:csi "3;1" #\H) (:text "The terminal was asked what kind of device it is.")
                           (:csi "5;1" #\H) (:text "Correct answer:      ESC [ ? 6 2 ; ... c")
                           (:csi "" #\c))
                    (:expect-reply (:csi :private "?" :params (62 :*) :final #\c))
                    (:show-observation :at (6 1) :label "Terminal answered:   ")
                    (:send (:csi "10;1" #\H))
                    (:snapshot)))))
