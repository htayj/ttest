(behaviour :id ecma-48/reports/cpr-reply :origin :ecma-48
  :title "DSR 6 is answered with a CPR"
  :description "A device status request with parameter 6 makes the terminal send CSI Pl ; Pc R carrying the line and column of the cursor, counted from 1; a missing or empty parameter (and, in DEC terminals, 0) stands for 1."
  :sequences ((:csi "6" #\n :name "DSR")
              (:csi "Pl;Pc" #\R :name "CPR"))
  :area :reports :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :ecma-48-5 :where "8.3.35 DSR, 8.3.14 CPR")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, DSR and CPR")
            (:doc :vt102-ug :where "Chapter 5, 5.5.2.26 Reports")
            (:doc :ctlseqs :where "CSI Ps n"))
  :status :verified-provisional
  :notes "Positions are reached from the home position the per-test reset leaves, with CUD and CUF rather than CUP, so a CUP fault is not reported as a CPR fault. The runner reads CPR parameters with the defaults applied."
  :tests ((test :slug :answered :kind :reply
            :steps ((:send (:csi "6" #\n))
                    (:expect-reply (:csi :final #\R))))
          (test :slug :home-is-one-one :kind :reply
            :steps ((:expect-cursor 1 1)))
          (test :slug :reports-position :kind :reply
            :steps ((:send (:csi "2" #\B) (:csi "4" #\C))
                    (:expect-cursor 3 5)))))

(behaviour :id ecma-48/reports/da-request-answered :origin :ecma-48
  :title "A DA request is answered with a DA response"
  :description "CSI c, or CSI 0 c, asks the device to identify itself; it answers with a DA control function (final c) whose parameter identifies the device. ECMA-48 leaves the identification register open, so any parameter string is accepted, including a private one such as DEC's CSI ? Pp ; … c."
  :sequences ((:csi "" #\c :name "DA"))
  :area :reports :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :ecma-48-5 :where "8.3.24 DA")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, DA")
            (:doc :ctlseqs :where "CSI Ps c"))
  :status :verified-provisional
  :notes "8.3.24 says the reply's parameter is not 0; the pattern requires a leading integer but cannot exclude 0. The DEC ? form is the subject of dec-vt100/reports/da1-vt100-parameters."
  :tests ((test :slug :no-parameter :kind :reply
            :steps ((:send (:csi "" #\c))
                    (:expect-reply (:csi :private :any :params (:int :*) :final #\c))))
          (test :slug :zero-parameter :kind :reply
            :steps ((:send (:csi "0" #\c))
                    (:expect-reply (:csi :private :any :params (:int :*) :final #\c))))))
