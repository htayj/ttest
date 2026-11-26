(behaviour :id linux-console/alt-screen/1049-restores-visible-screen-on-exit :origin :linux-console
  :alternative-to xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit
  :title "Getting the Linux console screen back"
  :plain-title "Getting the Linux console screen back"
  :explain "A full-screen program uses a second screen. On exit the shell screen should reappear. The fixture reads the visible character cells (vcsa), not the Unicode shadow (vcsu), which still contains the alternate text on the pinned Linux 6.18.0."
  :you-should-see "Row 4 shows MAIN, not AWAY."
  :exemplar (:system :linux-console-6.18
             :caveat "Planned exemplar: linux-console subject, pinned Linux 6.18.0 tty1 under headless QEMU, using fbcon. No catalogue run recorded yet.")
  :sequences ((:csi "?1049" #\h :name "?1049"))
  :area :alt-screen :observability (:grid) :encoding-axis :any :detection :none
  :sources ((:doc :linux-vt-1049))
  :status :draft :when (>= :kernel "6.18")
  :tests ((test :slug :demo :kind :grid :geometry (48 128)
            :steps ((:send (:csi "0" #\m) (:csi "2" #\J) (:csi "4;7" #\H) (:text "MAIN"))
                    (:expect-linux-vt (:vcsa-cells 4 7 "MAIN"))
                    (:send (:csi "?1049" #\h) (:csi "4;7" #\H) (:text "AWAY"))
                    (:expect-linux-vt (:vcsa-cells 4 7 "AWAY"))
                    (:send (:csi "?1049" #\l))
                    (:expect-linux-vt (:vcsa-cells 4 7 "MAIN"))
                    (:snapshot))
            :restore ((:send (:csi "?1049" #\l))))))
