(override :of dec-vt100/reports/da1-vt100-parameters :in :dec-vt320
  :description "DA1 answers CSI ? 63 ; Ps … c: service class 63 (a Level 3 character-cell terminal) followed by its extensions."
  :plain-title "Identifying as a VT300-series terminal"
  :explain "Asked what kind of device it is, a VT320 answers 63, the code for a Level 3 (VT300-series) terminal, followed by numbers for its optional features. Programs use the first number to decide whether they can rely on the VT300 series' features, such as the reports that let them save and restore the terminal's settings."
  :you-should-see "The terminal was asked what kind of device it is. The line \"Terminal answered:\" must start ESC [ ? 6 3, like the correct answer above it; the numbers after 63 list optional features (for example 1 for 132 columns, 2 for a printer port) and may differ. A first number other than 63, such as 62 for a VT220-class terminal or 1 for a VT100, means the terminal is not identifying as a VT300-series terminal; \"(no answer)\" means it did not reply."
  :exemplar (:system :xterm-320 :stand-in t
             :caveat "Stand-in: no VT320 emulator is available, so this is xterm configured to identify as a VT320 (decTerminalID 320), not DEC VT320 firmware.")
  :sources ((:doc :dec-vt320-doc :where "Appendix E, VT320 Programming Summary, 11 Reports, Primary Device Attributes")
            (:doc :dec-vt330-vt340-doc :where "Chapter 12, VT300 Reports, Primary DA, pp. 197-198")
            (:doc :dec-std-070 :where "Chapter 4 (EL-00070-04), DEVICE ATTRIBUTES (Primary) DA, pp. 17-18")
            (:doc :ctlseqs :where "CSI Ps c"))
  :notes "The VT320 user guide's example extensions are 1, 2, 6, 7, 8, 9; the VT330/VT340 add graphics and windowing codes. Only the service class 63 is checked."
  :tests ((test :slug :da1 :kind :reply
            :steps ((:send (:csi "" #\c))
                    (:expect-reply (:csi :private "?" :params (63 :*) :final #\c))))
          (test :slug :demo :kind :reply
            :steps ((:send (:csi "2" #\J) (:csi "" #\H))
                    (:send (:csi "1;1" #\H) (:text "Identifying as a VT300-series terminal")
                           (:csi "3;1" #\H) (:text "The terminal was asked what kind of device it is.")
                           (:csi "5;1" #\H) (:text "Correct answer:      ESC [ ? 6 3 ; ... c")
                           (:csi "9;1" #\H)
                           (:text "63 means a Level 3 (VT300-series) terminal; the numbers after it list")
                           (:csi "10;1" #\H) (:text "optional features and may differ.")
                           (:csi "" #\c))
                    (:expect-reply (:csi :private "?" :params (63 :*) :final #\c))
                    (:show-observation :at (6 1) :label "Terminal answered:   ")
                    (:snapshot)))))
