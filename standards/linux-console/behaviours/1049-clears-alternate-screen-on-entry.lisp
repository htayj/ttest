(behaviour :id linux-console/alt-screen/1049-clears-alternate-screen-on-entry :origin :linux-console
  :alternative-to xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry
  :title "Starting with an empty second screen"
  :plain-title "Starting with an empty second screen"
  :explain "The fixture uses the Linux screen switch twice. It reads visible cells (vcsa) on entry, without relying on mode 47 or the Unicode shadow."
  :you-should-see "Below the heading, rows 4 and 5 are blank: neither MAIN nor AWAY remains."
  :exemplar (:system :linux-console-6.18
             :caveat "Planned exemplar: linux-console subject, pinned Linux 6.18.0 tty1 under headless QEMU, using fbcon. No catalogue run recorded yet.")
  :sequences ((:csi "?1049" #\h :name "?1049"))
  :area :alt-screen :observability (:grid) :encoding-axis :any :detection :none
  :sources ((:doc :linux-vt-1049))
  :status :draft :when (>= :kernel "6.18")
  :tests ((test :slug :demo :kind :grid :geometry (48 128)
            :steps ((:send (:csi "0" #\m) (:csi "2" #\J) (:csi "4;7" #\H) (:text "MAIN")
                           (:csi "?1049" #\h) (:csi "5;7" #\H) (:text "AWAY"))
                    (:expect-linux-vt (:vcsa-cells 5 7 "AWAY"))
                    (:send (:csi "?1049" #\l))
                    (:expect-linux-vt (:vcsa-cells 4 7 "MAIN"))
                    (:send (:csi "?1049" #\h))
                    (:send (:csi "1;1" #\H) (:text "Second screen: check rows 4 and 5"))
                    (:expect-linux-vt (:vcsa-cells 1 1 "Second screen:"))
                    (:expect-linux-vt (:vcsa-cells 4 7 "    "))
                    (:expect-linux-vt (:vcsa-cells 5 7 "    "))
                    (:snapshot))
            :restore ((:send (:csi "?1049" #\l))))))
