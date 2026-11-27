(behaviour :id linux-console/sgr/sgr-10-11-12-mapping :origin :linux-console
  :title "Switching the Linux console character mapping"
  :plain-title "Switching the Linux console character mapping"
  :explain "The ordinary mapping ignores Delete. The first alternate mapping draws it, and the second also sets the high bit of a printable byte before drawing it. The fixture reads the glyph slots on the screen."
  :you-should-see "Look for two 3s, a small house, a vertical line, then 3!. If the line is another 3, the high-bit mapping did not take effect."
  :exemplar (:system :linux-console-5.15
             :caveat "Planned exemplar: linux-console with exact Linux 5.15.226 on tty1 under headless QEMU fbcon. No catalogue run recorded yet.")
  :area :sgr :observability (:grid) :encoding-axis :any :detection :none
  :sources ((:doc :console-codes-4 :where "ECMA-48 SGR 10, 11 and 12")
            (:doc :linux-vt-private :where "drivers/tty/vt/vt.c: csi_m, vc_translate_ascii and vc_con_write_normal; drivers/tty/vt/cp437.uni: glyphs 127 and 179"))
  :status :draft :sequences ((:csi "10" #\m :name "SGR") (:csi "11" #\m :name "SGR") (:csi "12" #\m :name "SGR"))
  :tests ((test :slug :demo :kind :grid :geometry (48 128)
            :steps ((:send (:csi "8;1" #\H) (:csi "10" #\m) (:bytes 51 127)
                           (:csi "11" #\m) (:bytes 51 127) (:csi "12" #\m) (:bytes 51)
                           (:csi "10" #\m) (:bytes 51 127 33))
                    (:expect-linux-vt (:vcsa-cells 8 1 "33"))
                    (:expect-linux-vt (:vcsa-glyph 8 3 127))
                    (:expect-linux-vt (:vcsa-cells 8 5 "3!"))
                    (:expect-linux-vt (:vcsa-glyph 8 4 179))
                    (:snapshot)))))
