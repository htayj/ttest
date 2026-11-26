(behaviour :id linux-console/setterm/csi-bracket-controls :origin :linux-console
  :title "Changing the Linux console’s special colours"
  :plain-title "Changing the Linux console’s special colours"
  :explain "Private commands choose colours for underline and half intensity, or store the current attributes as defaults. The cases compare numbered palette attributes against ordinary rendering."
  :you-should-see "In the underline and half-intensity cases the first H is red and the second is green. In the default-colour case the first H is grey and the next two are red."
  :exemplar (:system :linux-console-5.15
             :caveat "Planned exemplar: linux-console with exact Linux 5.15.226 on tty1 under headless QEMU fbcon. No catalogue run recorded yet.")
  :area :setterm :observability (:grid) :encoding-axis :any :detection :none
  :sources ((:doc :console-codes-4 :where "Linux console private CSI bracket sequences, selectors 1, 2 and 8")
            (:doc :linux-vt-private :where "drivers/tty/vt/vt.c: setterm_command and color_table"))
  :status :draft
  :tests ((test :slug :underline-colour :kind :grid :geometry (48 128)
            :steps ((:send (:csi "8;1" #\H) (:csi "1;1" #\]) (:csi "4" #\m) (:text "H")
                           (:csi "1;2" #\]) (:text "H"))
                    (:expect-linux-vt (:vcsa-cells 8 1 "H" 4))
                    (:expect-linux-vt (:vcsa-cells 8 2 "H" 2))
                    (:snapshot))
            :restore ((:send (:csi "0" #\m))))
          (test :slug :half-intensity-colour :kind :grid :geometry (48 128)
            :steps ((:send (:csi "8;1" #\H) (:csi "2;1" #\]) (:csi "2" #\m) (:text "H")
                           (:csi "2;2" #\]) (:text "H"))
                    (:expect-linux-vt (:vcsa-cells 8 1 "H" 4))
                    (:expect-linux-vt (:vcsa-cells 8 2 "H" 2))
                    (:snapshot))
            :restore ((:send (:csi "0" #\m))))
          (test :slug :demo :kind :grid :geometry (48 128)
            :steps ((:send (:csi "8;1" #\H) (:csi "0" #\m) (:text "H")
                           (:csi "31" #\m) (:text "H") (:csi "8" #\]) (:csi "0" #\m) (:text "H"))
                    (:expect-linux-vt (:vcsa-cells 8 1 "H" 7))
                    (:expect-linux-vt (:vcsa-cells 8 2 "HH" 4))
                    (:snapshot))
            :restore ((:send (:csi "37;40" #\m) (:csi "8" #\]) (:csi "0" #\m))))))
