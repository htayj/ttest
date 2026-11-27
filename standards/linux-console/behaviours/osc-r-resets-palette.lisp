(behaviour :id linux-console/palette/osc-r-resets-palette :origin :linux-console
  :title "Restoring the Linux console palette"
  :plain-title "Restoring the Linux console palette"
  :explain "The console restores the default palette after changing blue. The global default table is the reference, not a readback of the per-console change."
  :you-should-see "The last blue cell uses the original dark blue."
  :exemplar (:system :linux-console-5.15
             :caveat "Planned exemplar: linux-console with exact Linux 5.15.226 on tty1 under headless QEMU fbcon. No catalogue run recorded yet.")
  :area :palette :observability (:grid) :encoding-axis :any :detection :none
  :sources ((:doc :console-codes-4 :where "Operating system commands, OSC P and OSC R")
            (:doc :linux-vt-private :where "drivers/tty/vt/vt.c: reset_palette and con_get_cmap"))
  :status :draft
  :tests ((test :slug :demo :kind :grid :geometry (48 128)
            :steps ((:send (:csi "?25" #\l) (:csi "2" #\J) (:csi "8;5" #\H) (:csi "41" #\m) (:text " ")
                           (:csi "8;1" #\H) (:csi "44" #\m) (:text " "))
                    (:expect-linux-vt (:palette 4 (0 0 170)))
                    (:expect-linux-vt (:pixel-cell 8 1 " " (170 170 170) (0 0 170)))
                    (:send (:bytes 27 93 80 52 50 51 54 52 98 101)
                           (:csi "8;2" #\H) (:text " "))
                    (:expect-linux-vt (:palette 4 (0 0 170)))
                    (:expect-linux-vt (:pixel-cell 8 2 " " (170 170 170) (35 100 190)))
                    (:send (:bytes 27 93 82) (:csi "8;3" #\H) (:text " "))
                    (:expect-linux-vt (:palette 4 (0 0 170)))
                    (:expect-linux-vt (:pixel-cell 8 3 " " (170 170 170) (0 0 170)))
                    (:send (:csi "8;6" #\H) (:csi "41" #\m) (:text " "))
                    (:expect-linux-vt (:pixel-cell 8 5 " " (170 170 170) (170 0 0)))
                    (:expect-linux-vt (:pixel-cell 8 6 " " (170 170 170) (170 0 0)))
                    (:snapshot))
            :restore ((:send (:bytes 27 93 82) (:csi "0" #\m))))))
