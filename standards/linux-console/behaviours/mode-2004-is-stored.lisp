(behaviour :id linux-console/paste/mode-2004-is-stored :origin :linux-console
  :alternative-to bracketed-paste/modes/bracketed-paste-mode-is-stored
  :title "Reading the Linux console paste setting"
  :plain-title "Reading the Linux console paste setting"
  :explain "A program switches marking of pasted text on and off. The fixture reads the setting through the Linux console ioctl, not through a terminal mode query."
  :you-should-see "The first report should show 1 (on) and the second 0 (off)."
  :exemplar (:system :linux-console-6.16
             :caveat "Planned exemplar: linux-console subject, pinned Linux 6.16.0 tty1 under headless QEMU, using fbcon. No catalogue run recorded yet.")
  :sequences ((:csi "?2004" #\h :name "?2004"))
  :area :paste :observability (:mode) :encoding-axis :any :detection :none
  :sources ((:doc :linux-vt-2004))
  :status :draft :when (>= :kernel "6.16")
  :tests ((test :slug :demo :kind :mode :geometry (48 128)
            :steps ((:send (:csi "0" #\m) (:csi "2" #\J) (:csi "?2004" #\h))
                    (:expect-linux-vt (:paste-mode 1))
                    (:show-observation :at (2 1) :label "Paste marking after enable (expected 1): ")
                    (:send (:csi "?2004" #\l))
                    (:expect-linux-vt (:paste-mode 0))
                    (:show-observation :at (3 1) :label "Paste marking after disable (expected 0): ")
                    (:snapshot))
            :restore ((:send (:csi "?2004" #\l))))))
