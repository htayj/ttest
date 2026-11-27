(override :of plan9-rio-text/output/backspace-deletes-preceding-rune :in :plan9port-win-text
  :description "win strips output backspaces before sending text to acme."
  :plain-title "How win treats an output backspace"
  :explain "In win, a filter strips the backspace before the text reaches acme. This is not equivalent to a rio text window deleting the previous character."
  :you-should-see "The transcript still contains the letter or two-byte character immediately before the stripped backspace."
  :exemplar (:gap "Host deviation only, not a Research muxterm exemplar.")
  :sources ((:doc :plan9port-bell-source :where "src/cmd/9term/win.c stdoutproc and src/cmd/9term/rcstart.c dropcrnl"))
  :tests ((test :slug :demo :kind :transcript
            :steps ((:expect-transcript (:bytes 65 66 88) :after-prefix ((:bytes 65 66) (:bytes 8 88))
                      :comparison "win strips BS; this is not rio's erase operation")
                    (:snapshot)))
          (test :slug :win-multibyte :kind :transcript
            :steps ((:expect-transcript (:bytes 65 194 162 88) :after-prefix ((:bytes 65 194 162) (:bytes 8 88))
                      :comparison "win strips BS; this is not rio's erase operation")))))
