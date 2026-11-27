(behaviour :id linux-console/alt-screen/1049-saves-and-restores-cursor :origin :linux-console
  :alternative-to xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor
  :title "Getting the Linux console cursor back"
  :plain-title "Getting the Linux console cursor back"
  :explain "The cursor moves on the second screen. The fixture asks the console for its cursor position before and after leaving the second screen. Neither grid supplies text to this assertion."
  :you-should-see "The last cursor position is row 4, column 7, between the brackets."
  :exemplar (:system :linux-console-6.18
             :caveat "Planned exemplar: linux-console subject, pinned Linux 6.18.0 tty1 under headless QEMU, using fbcon. No catalogue run recorded yet.")
  :sequences ((:csi "?1049" #\h :name "?1049"))
  :area :alt-screen :observability (:cursor) :encoding-axis :any :detection :none
  :sources ((:doc :linux-vt-1049))
  :status :draft :when (>= :kernel "6.18")
  :tests ((test :slug :demo :kind :cursor :geometry (48 128)
            :steps ((:send (:csi "0" #\m) (:csi "2" #\J) (:csi "4;6" #\H) (:text "[ ]")
                           (:csi "4;7" #\H) (:csi "?1049" #\h) (:csi "8;12" #\H))
                    (:expect-cursor 8 12)
                    (:send (:csi "?1049" #\l))
                    (:expect-cursor 4 7)
                    (:snapshot))
            :restore ((:send (:csi "?1049" #\l))))))
