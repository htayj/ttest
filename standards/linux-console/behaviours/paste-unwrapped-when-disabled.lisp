(behaviour :id linux-console/paste/paste-unwrapped-when-disabled :origin :linux-console
  :alternative-to bracketed-paste/events/paste-unwrapped-when-disabled
  :title "Leaving a Linux console selection paste unmarked"
  :plain-title "Leaving a Linux console selection paste unmarked"
  :explain "The kernel selects eight characters on its own screen and sends them to the program on tty1. This uses the virtual console selection, not a desktop clipboard."
  :you-should-see "The screen shows PASTEVT1. The paste report below must contain only those eight characters, with no markers."
  :exemplar (:system :linux-console-6.16
             :caveat "Planned exemplar: linux-console subject, pinned Linux 6.16.0 tty1 under headless QEMU, using fbcon. No catalogue run recorded yet.")
  :sequences ((:csi "?2004" #\h :name "?2004"))
  :area :paste :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :linux-vt-2004))
  :status :draft :when (>= :kernel "6.16")
  :tests ((test :slug :demo :kind :input :geometry (48 128)
            :steps ((:send (:csi "0" #\m) (:csi "2" #\J) (:csi "1;1" #\H) (:text "PASTEVT1") (:csi "?2004" #\h))
                    (:expect-linux-vt (:selection-paste "PASTEVT1" :wrapped))
                    (:send (:csi "?2004" #\l))
                    (:expect-linux-vt (:selection-paste "PASTEVT1" :unwrapped))
                    (:show-observation :at (3 1) :label "Bytes read from the console: ")
                    (:snapshot))
            :restore ((:send (:csi "?2004" #\l))))))
