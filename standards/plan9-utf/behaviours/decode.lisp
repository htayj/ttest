(behaviour :id plan9-utf/decode/valid-sequences-round-trip :origin :plan9-utf
  :title "Valid one-, two-, three- and four-byte UTF sequences survive output."
  :plain-title "Keeping valid UTF bytes intact"
  :explain "The late Plan 9 encoding carries characters in one to four bytes. This test compares the bytes written with the bytes in the retained text, up through U+10FFFF. It does not test glyphs."
  :you-should-see "The captured hexadecimal bytes exactly match the original sequence."
  :exemplar (:gap "No native late-era origin capture; the early era is not executed.")
  :when (= :era "late") :status :draft :area :output :observability (:transcript)
  :sources ((:doc :plan9-utf-doc) (:doc :plan9port-bell-source :where "src/lib9/utf/rune.c"))
  :tests ((test :slug :demo :kind :transcript
            :steps ((:send (:bytes 65 194 162 226 130 172 240 159 152 128 244 143 191 191 90))
                    (:expect-transcript (:bytes 65 194 162 226 130 172 240 159 152 128 244 143 191 191 90))
                    (:snapshot)))
          (test :slug :split-vector-round-trip :kind :transcript
            :steps ((:send (:bytes 65 194 162 90)) (:expect-transcript (:bytes 65 194 162 90))))))

(behaviour :id plan9-utf/decode/invalid-sequence-becomes-rune-error :origin :plan9-utf
  :title "A malformed byte is replaced and decoding resumes at the next byte."
  :plain-title "Recovering from malformed UTF bytes"
  :explain "One vector each tests a stray continuation, a wrong continuation, an overlong encoding and a value beyond U+10FFFF. After an error, decoding resumes at the next byte, including any remaining continuation bytes."
  :you-should-see "Every offending byte becomes EF BF BD, the encoding of U+FFFD; the following printable guard is unchanged."
  :exemplar (:gap "No native late-era origin capture; the early era is not executed.")
  :when (= :era "late") :status :draft :area :output :observability (:transcript)
  :sources ((:doc :plan9-utf-doc) (:doc :plan9port-bell-source :where "src/lib9/utf/rune.c chartorune"))
  :tests ((test :slug :demo :kind :transcript
            :steps ((:send (:bytes 65 128 90))
                    (:expect-transcript (:bytes 65 239 191 189 90)) (:snapshot)))
          (test :slug :bad-continuation :kind :transcript
            :steps ((:send (:bytes 65 226 130 90))
                    (:expect-transcript (:bytes 65 239 191 189 239 191 189 90))))
          (test :slug :overlong :kind :transcript
            :steps ((:send (:bytes 65 192 175 90))
                    (:expect-transcript (:bytes 65 239 191 189 239 191 189 90))))
          (test :slug :out-of-range :kind :transcript
            :steps ((:send (:bytes 65 244 144 128 128 90))
                    (:expect-transcript (:bytes 65 239 191 189 239 191 189 239 191 189 239 191 189 90))))))

(behaviour :id plan9-utf/decode/split-sequence-completes :origin :plan9-utf
  :title "The decoder completes a UTF sequence across a witnessed read boundary."
  :plain-title "Finishing a character delivered in two batches"
  :explain "The fixture waits for the first letter to appear while the incomplete UTF sequence is still pending. Only then does it send the rest of the character."
  :you-should-see "A stable prefix precedes the second batch, and the final transcript has the complete two-byte character followed by Z. Without the prefix witness, this is only a round trip."
  :exemplar (:gap "No native late-era origin capture; the early era is not executed.")
  :when (= :era "late") :status :draft :area :output :observability (:transcript)
  :sources ((:doc :plan9-utf-doc) (:doc :plan9port-bell-source :where "src/cmd/9term/9term.c and win.c incomplete-rune buffering"))
  :tests ((test :slug :demo :kind :transcript
            :steps ((:expect-transcript (:bytes 65 194 162 90)
                      :across-reads ((:bytes 65) (:bytes 194) (:bytes 162 90)
                                     "plan9-utf/decode/valid-sequences-round-trip#split-vector-round-trip"))
                    (:snapshot)))))

(behaviour :id plan9-utf/decode/surrogate-handling :origin :plan9-utf
  :title "Non-voting comparison of how the host stores a UTF surrogate."
  :plain-title "Recording how the host handles a surrogate"
  :explain "A surrogate is not a Unicode scalar. The pinned host library can decode it without replacing it. This comparison records the actual bytes, not a requirement that terminals accept surrogates."
  :you-should-see "The hex transcript shows whether ED A0 80 survived between A and Z."
  :exemplar (:gap "Host comparison only; no native origin capture.")
  :when (= :era "late") :status :draft :required nil :area :output :observability (:transcript)
  :sources ((:doc :plan9port-bell-source :where "src/lib9/utf/rune.c chartorune; no surrogate-range check"))
  :tests ((test :slug :demo :kind :transcript
            :steps ((:send (:bytes 65 237 160 128 90))
                    (:expect-transcript (:bytes 65 237 160 128 90) :comparison "Possible host deviation; surrogate acceptance is not a requirement")
                    (:snapshot)))))
