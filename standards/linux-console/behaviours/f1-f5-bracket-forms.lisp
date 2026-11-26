(behaviour :id linux-console/keyboard/f1-f5-bracket-forms :origin :linux-console
  :title "Reading the first five Linux console function keys"
  :plain-title "Reading the first five Linux console function keys"
  :explain "On the default Linux keymap the first five function keys each produce an escape followed by two opening brackets and one letter. Each key needs its own delivery witness."
  :you-should-see "The input report lists the exact bytes, or explains why the key could not be observed."
  :exemplar (:system :linux-console-5.15
             :caveat "Planned exemplar: linux-console with exact Linux 5.15.226 on tty1 under headless QEMU fbcon. No catalogue run recorded yet.")
  :area :keyboard :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :console-codes-4 :where "Linux console CSI handling of echoed function keys")
            (:doc :linux-vt-private :where "drivers/tty/vt/defkeymap.map: unmodified F1 through F5 strings"))
  :status :draft
  :tests ((test :slug :demo :kind :input :geometry (48 128)
            :steps ((:expect-linux-vt (:function-key 1 (27 91 91 65)))
                    (:expect-linux-vt (:function-key 2 (27 91 91 66)))
                    (:expect-linux-vt (:function-key 3 (27 91 91 67)))
                    (:expect-linux-vt (:function-key 4 (27 91 91 68)))
                    (:expect-linux-vt (:function-key 5 (27 91 91 69)))
                    (:snapshot)))))
