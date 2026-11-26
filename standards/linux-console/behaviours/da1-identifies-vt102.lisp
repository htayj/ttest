(behaviour :id linux-console/reports/da1-identifies-vt102 :origin :linux-console
  :title "Reading the Linux console identity"
  :plain-title "Reading the Linux console identity"
  :explain "The console answers the primary device-attributes request with the same identification as a VT102. This does not establish VT102 compatibility."
  :you-should-see "The report shows CSI ? 6 c."
  :exemplar (:system :linux-console-5.15
             :caveat "Planned exemplar: linux-console with exact Linux 5.15.226 on tty1 under headless QEMU fbcon. No catalogue run recorded yet.")
  :area :reports :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :console-codes-4 :where "Linux console controls, ESC Z and CSI c")
            (:doc :linux-vt-private :where "drivers/tty/vt/vt.c: respond_ID"))
  :status :draft :sequences ((:csi "0" #\c :name "DA"))
  :tests ((test :slug :demo :kind :reply :geometry (48 128)
            :steps ((:send (:csi "0" #\c))
                    (:expect-reply (:csi :private "?" :params (6) :final #\c))
                    (:show-observation :at (2 1) :label "Console identity report: ")
                    (:snapshot)))))
