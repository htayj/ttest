(behaviour :id dumb/output/auto-margin-wraps :origin :dumb
  :title "Text can wrap at the right edge without inserting a line feed."
  :plain-title "Wrapping at the right edge"
  :explain "Compare a continuous ruler with the same ruler broken by an explicit line feed. Retained bytes tell which break was actually written. Only the picture can show where the continuous ruler wrapped."
  :you-should-see "The continuous ruler wraps on screen but contains no line feed. The matching control has an explicit, earlier break after the first 71 characters."
  :exemplar (:gap "No origin exemplar identified for the terminfo dumb profile.")
  :status :draft :area :output :observability (:transcript :visual)
  :sources ((:doc :ncurses-terminfo :where "dumb, am"))
  :tests ((test :slug :demo :kind :transcript
            :steps ((:send (:text "A01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
A0123456789012345678901234567890123456789012345678901234567890123456789
0123456789012345678901234567890123456789012345678901234567890123456789"))
                    (:expect-transcript (:text "A01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
A0123456789012345678901234567890123456789012345678901234567890123456789
0123456789012345678901234567890123456789012345678901234567890123456789") :comparison "Retained bytes only; screen wrap is not inferred from the buffer")
                    (:snapshot)))))

(behaviour :id dumb/output/unknown-controls-have-no-effect :origin :dumb
  :title "Unknown control sequences do not act as cursor, erase, or colour commands."
  :plain-title "Leaving unfamiliar controls uninterpreted"
  :explain "These three probes use commands that would move a cursor, erase text or change colour on a VT. A retained control byte on its own does not prove that none of those effects occurred. A Plan 9 label sequence is not part of the probe."
  :you-should-see "The comparison records the bytes from each probe. An independent display observation and a matched positive control are needed for each effect before it can be scored."
  :exemplar (:gap "No origin exemplar identified for the terminfo dumb profile.")
  :status :draft :area :output :observability (:transcript :visual)
  :sources ((:doc :ncurses-terminfo :where "dumb; no cursor-addressing, erase or colour capability"))
  :tests ((test :slug :demo :kind :transcript
            :steps ((:send (:bytes 65 27 91 49 68 66))
                    (:expect-transcript (:bytes 65 27 91 49 68 66) :comparison "Retention only; cursor effect was not observed")
                    (:snapshot)))
          (test :slug :erase :kind :transcript
            :steps ((:send (:bytes 65 27 91 50 74 66))
                    (:expect-transcript (:bytes 65 27 91 50 74 66) :comparison "Retention only; erase effect was not observed")
                    (:snapshot)))
          (test :slug :colour :kind :transcript
            :steps ((:send (:bytes 65 27 91 51 49 109 66))
                    (:expect-transcript (:bytes 65 27 91 51 49 109 66) :comparison "Retention only; colour effect was not observed")
                    (:snapshot)))))
