(behaviour :id plan9-rio-text/output/backspace-deletes-preceding-rune :origin :research-muxterm
  :title "A backspace erases the previous output rune."
  :plain-title "Erasing the previous character with a backspace"
  :explain "A text window can delete the previous character instead of moving a cursor over it. An ASCII letter and a two-byte character are tested in separate output batches."
  :you-should-see "The retained text contains A followed by X. The previous character was already present before the backspace arrived."
  :exemplar (:gap "Research muxterm origin capture is pending; plan9port is only a host observation.")
  :status :draft :area :output :observability (:transcript)
  :sources ((:doc :plan9-rio-text-doc :where "Terminal output")
            (:doc :plan9port-bell-source :where "src/cmd/9term/wind.c WCwrite"))
  :tests ((test :slug :demo :kind :transcript
            :steps ((:expect-transcript (:bytes 65 88) :after-prefix ((:bytes 65 66) (:bytes 8 88)))
                    (:snapshot)))
          (test :slug :multibyte :kind :transcript
            :steps ((:expect-transcript (:bytes 65 88) :after-prefix ((:bytes 65 194 162) (:bytes 8 88)))))
          (test :slug :bare-at-start :kind :transcript
            :steps ((:expect-transcript (:bytes) :guard-crossing t)))))

(behaviour :id plan9-rio-text/output/nul-dropped :origin :plan9-rio-text
  :title "A NUL in output is not retained."
  :plain-title "Dropping a zero byte in output"
  :explain "A zero byte between two characters does not appear in the retained text."
  :you-should-see "The text contains exactly A and B, with no byte between them."
  :exemplar (:gap "Native rio origin capture is pending; host observations are not exemplars.")
  :status :draft :area :output :observability (:transcript)
  :sources ((:doc :plan9-rio-text-doc :where "Terminal output")
            (:doc :plan9port-bell-source :where "src/cmd/9term/wind.c WCwrite and win.c stdoutproc"))
  :tests ((test :slug :demo :kind :transcript
            :steps ((:send (:bytes 65 0 66)) (:expect-transcript (:bytes 65 66)) (:snapshot)))))

(behaviour :id plan9-rio-text/output/control-retained-as-rune :origin :plan9-rio-text
  :title "An uninterpreted control can be retained as a rune."
  :plain-title "Keeping an uninterpreted control in retained text"
  :explain "The test reads a C0 control back from the text buffer. It does not judge whether anything moved, changed colour, or made a sound."
  :you-should-see "The captured octets show A, byte 01 in hexadecimal, and B."
  :exemplar (:gap "Native rio origin capture is pending; host observations are not exemplars.")
  :status :draft :area :output :observability (:transcript)
  :sources ((:doc :plan9-rio-text-doc :where "Terminal output")
            (:doc :plan9port-bell-source :where "src/cmd/9term/wind.c WCwrite and win.c stdoutproc"))
  :tests ((test :slug :demo :kind :transcript
            :steps ((:send (:bytes 65 1 66)) (:expect-transcript (:bytes 65 1 66)) (:snapshot)))))
