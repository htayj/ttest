(behaviour :id ecma-48/controls/lf-ends-retained-line :origin :ecma-48 :level 1
  :alternative-to ecma-48/controls/lf-moves-to-following-line
  :title "LF splits retained text onto two lines."
  :plain-title "Starting a new line in retained text"
  :explain "A line feed divides the retained text into two lines. This text-window fixture cannot measure whether the print position keeps its column."
  :you-should-see "The retained text has A, a single line feed, then B. The picture does not establish column preservation."
  :exemplar (:gap "No origin capture for this narrower retained-text fixture. The existing ECMA-48 line-feed exemplar is unchanged.")
  :when (= :text-fixture "plan9port") :status :draft
  :sequences ((:c0 :lf :name "LF")) :area :cursor :observability (:transcript)
  :sources ((:doc :ecma-48-5 :where "8.3.74 LF - LINE FEED"))
  :tests ((test :slug :demo :kind :transcript
            :steps ((:send (:bytes 65 10 66)) (:expect-transcript (:bytes 65 10 66))
                    (:snapshot)))))

(behaviour :id ecma-48/controls/crlf-retained-text-comparison :origin :ecma-48 :level 1
  :alternative-to ecma-48/controls/cr-moves-to-line-home
  :title "Host-only, non-equivalent comparison: CR followed by LF."
  :plain-title "How a text window stores a carriage return next to a line feed"
  :explain "The fixture writes A and a carriage return, then waits to see A and a line break before sending a line feed and B. Without that witness it cannot tell how separate reads were handled. This is not a cursor test."
  :you-should-see "A line break is already present before the line feed is written. The final bytes show A, two line breaks and B; this casts no vote on cursor motion."
  :exemplar (:gap "Non-equivalent host comparison, not an origin exemplar.")
  :when (= :text-fixture "plan9port") :status :draft :required nil
  :sequences ((:c0 :cr :name "CR")) :area :cursor :observability (:transcript)
  :sources ((:doc :ecma-48-5 :where "8.3.15 CR - CARRIAGE RETURN")
            (:doc :plan9port-bell-source :where "src/cmd/9term/wind.c WCwrite; src/cmd/9term/win.c stdoutproc and dropcr; src/cmd/9term/rcstart.c dropcrnl"))
  :tests ((test :slug :demo :kind :transcript
            :steps ((:expect-transcript (:bytes 65 10 10 66) :after-prefix ((:bytes 65 13) (:bytes 65 10) (:bytes 10 66))
                      :comparison "Separate CR and LF batches; no cursor motion measured")
                    (:snapshot)))))

(behaviour :id ecma-48/controls/bel-alert-in-text-window :origin :ecma-48 :level 1
  :title "BEL requests an alert; retaining BEL as text is not an alert."
  :plain-title "Requesting a bell from a text window"
  :explain "The retained text and any audible or visual alert are separate outputs. Only a calibrated alert observer can test the bell."
  :you-should-see "The comparison records whether the bell byte remains between A and B. The separate alert measurement needs a working X bell control before and after the stimulus."
  :exemplar (:gap "No ECMA origin capture for this host fixture.")
  :when (= :text-fixture "plan9port") :status :draft
  :sequences ((:c0 :bel :name "BEL")) :area :output :observability (:transcript)
  :sources ((:doc :ecma-48-5 :where "8.3.3 BEL - BELL"))
  :tests ((test :slug :demo :kind :transcript
            :steps ((:send (:bytes 65 7 66))
                    (:expect-transcript (:bytes 65 7 66) :comparison "Retained bytes only; the separate X bell observation decides the alert result")
                    (:snapshot)))))
