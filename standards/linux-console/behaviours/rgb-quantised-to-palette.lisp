(behaviour :id linux-console/colour/rgb-quantised-to-palette :origin :linux-console
  :title "Approximating a requested RGB colour"
  :plain-title "Approximating a requested RGB colour"
  :explain "The framebuffer console uses a palette entry for the requested foreground. The fixture compares it with the default and the matching indexed green."
  :you-should-see "The first H is grey. The next two H characters use the same green, not the exact RGB in the request."
  :exemplar (:system :linux-console-5.15
             :caveat "Planned exemplar: linux-console with exact Linux 5.15.226 on tty1 under headless QEMU fbcon. No catalogue run recorded yet.")
  :area :colour :observability (:grid) :encoding-axis :any :detection :none
  :sources ((:doc :console-codes-4 :where "ECMA-48 SGR 38")
            (:doc :linux-vt-private :where "drivers/tty/vt/vt.c: rgb_foreground and color_table"))
  :status :draft :sequences ((:csi "38;2;0;180;0" #\m :name "SGR"))
  :tests ((test :slug :demo :kind :grid :geometry (48 128)
            :steps ((:send (:csi "?25" #\l) (:csi "8;1" #\H) (:csi "0" #\m) (:text "H")
                           (:csi "38;2;0;180;0" #\m) (:text "H") (:csi "0;92" #\m) (:text "H"))
                    (:expect-linux-vt (:vcsa-cells 8 1 "H" 7))
                    (:expect-linux-vt (:vcsa-cells 8 2 "HH" 10))
                    (:expect-linux-vt (:pixel-cell 8 2 "H" (85 255 85) (0 0 0)))
                    (:expect-linux-vt (:pixel-cell 8 3 "H" (85 255 85) (0 0 0)))
                    (:snapshot))
            :restore ((:send (:csi "0" #\m) (:csi "?25" #\h))))))
