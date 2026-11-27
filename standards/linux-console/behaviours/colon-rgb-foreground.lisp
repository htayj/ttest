(behaviour :id linux-console/colour/colon-rgb-foreground :origin :linux-console
  :title "Choosing a Linux console foreground with a colon-separated colour code"
  :plain-title "Choosing a Linux console foreground with a colon-separated colour code"
  :explain "The Linux console chooses a colour from its palette instead of showing the requested RGB value exactly. The fixture compares the console cell attributes for the default colour, an unrecognised code, the established semicolon form, and the colon form without a colour-space field."
  :you-should-see "On row 8, the first two H characters are plain. The last two both have a bright green letter."
  :exemplar (:system :linux-console-7.1
             :caveat "Planned exemplar: linux-console subject, pinned Linux 7.1.0 tty1 under headless QEMU, using fbcon. No catalogue run recorded yet.")
  :sequences ((:csi "38:2:0:180:0" #\m :name "SGR"))
  :area :colour :observability (:grid) :encoding-axis :any :detection :none
  :sources ((:doc :linux-vt-colon-rgb))
  :status :draft :when (>= :kernel "7.1")
  :tests ((test :slug :demo :kind :grid :geometry (48 128)
            :steps ((:send (:csi "0" #\m) (:csi "2" #\J) (:csi "8;1" #\H) (:text "H")
                           (:csi "999" #\m) (:text "H")
                           (:csi "38:2:0:180:0" #\m) (:text "H")
                           (:csi "0" #\m) (:csi "38;2;0;180;0" #\m) (:text "H")
                           (:csi "12;1" #\H))
                    (:expect-linux-vt (:vcsa-cells 8 1 "H" 7))
                    (:expect-linux-vt (:vcsa-cells 8 2 "H" 7))
                    (:expect-linux-vt (:vcsa-cells 8 3 "H" 10))
                    (:expect-linux-vt (:vcsa-cells 8 4 "H" 10))
                    (:snapshot))
            :restore ((:send (:csi "0" #\m))))))
