(behaviour :id linux-console/cursor/softcursor-parameters :origin :linux-console
  :title "Changing the software cursor background"
  :plain-title "Changing the software cursor background"
  :explain "The software cursor overlays a background only while it occupies a cell. The fixture hides the hardware cursor shape and checks the cell pixels before, during and after the overlay."
  :you-should-see "The red rectangle marks the software cursor position on row 8."
  :exemplar (:system :linux-console-5.15
             :caveat "Planned exemplar: linux-console with exact Linux 5.15.226 on tty1 under headless QEMU fbcon. No catalogue run recorded yet.")
  :area :cursor :observability (:grid) :encoding-axis :any :detection :none
  :sources ((:doc :console-codes-4 :where "DEC private cursor visibility")
            (:doc :linux-vt-private :where "Documentation/admin-guide/vga-softcursor.rst: cursor type and set mask"))
  :status :draft
  :tests ((test :slug :demo :kind :grid :geometry (48 128)
            :steps ((:send (:csi "?25" #\h) (:csi "?1;0;0" #\c) (:csi "0" #\m) (:csi "8;2" #\H) (:text " ") (:csi "8;2" #\H))
                    (:expect-linux-vt (:pixel-cell 8 2 " " (170 170 170) (0 0 0)))
                    (:send (:csi "?17;0;64" #\c))
                    (:expect-linux-vt (:pixel-cell 8 2 " " (170 170 170) (170 0 0)))
                    (:send (:csi "8;3" #\H))
                    (:expect-linux-vt (:pixel-cell 8 2 " " (170 170 170) (0 0 0)))
                    (:expect-linux-vt (:pixel-cell 8 3 " " (170 170 170) (170 0 0)))
                    (:snapshot))
            :restore ((:send (:csi "?0;0;0" #\c))))))
