(behaviour :id dec-vt100/reset/ris-reply-timing :origin :dec-vt100
  :title "Diagnostic: when CPR is answered again after RIS, and the margins and origin mode read once afterwards"
  :description "RIS runs the VT100 power-up self-test, during which received characters may be discarded. A fixed schedule of DSR 6 requests follows RIS; the first CPR time and every reply up to a stated limit are recorded, a quiet boundary follows, and only then are origin mode and the margins read once with CUP and CUU. A no-reset control runs the same schedule and reads without RIS."
  :plain-title "How long a full reset keeps the terminal from answering"
  :explain "A full reset makes a VT100 run its power-on self-test, and DEC's guide warns that characters arriving during it are thrown away. This check measures that pause. It resets the terminal, asks for the cursor position on a fixed timetable, notes when the first answer comes back and counts every answer. It then waits for a quiet line before reading the screen state once. The same timetable without the reset is the comparison. This is a measurement for the test suite's own use, not a conformance check."
  :you-should-see "The top rows explain the check: rows 5 to 10 were a scrolling region with origin mode on, then the terminal was fully reset and left alone for ten seconds before it was asked three times where its cursor was. Row 15 is empty: a line written there before the reset was erased by it. The bottom row starts with the letter A, written after a jump to row 99, and after a gap reads \"<- A belongs here\". If an answer is missing or the jump does not reach the bottom row, the check stops before the picture is taken and reports why, including how long the terminal stayed silent."
  :exemplar (:system :terminal-simulator-vt100
             :caveat "Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. In two cold diagnostic runs the immediate schedule missed one reply; after the ten-second wait all three replies arrived. This is not a measurement on physical hardware or an exemplar of reset conformance.")
  :sequences ((:esc "c" :name "RIS")
              (:csi "6" #\n :name "DSR")
              (:csi "Pl;Pc" #\R :name "CPR")
              (:csi "Pt;Pb" #\r :name "DECSTBM")
              (:csi "?6" #\h :name "DECOM"))
  :area :reset :observability (:cursor) :encoding-axis :any :detection :none :level 1
  :assumes (ecma-48/reports/cpr-reply dec-vt100/cursor/cup-clamps-to-screen dec-vt100/cursor/cuu-stops-at-top-margin)
  :sources ((:doc :vt100-ug :where "Chapter 3, 3.2 Communications Protocols (Reset and Self-Test reinitialize the terminal and erase its input buffer, so characters received meanwhile are destroyed; the host either waits for XON or delays at least 10 seconds)")
            (:doc :vt100-ug :where "Chapter 3, 3.3.3, RIS (reset to the power-on state, which runs the power-up self-test)")
            (:doc :dec-std-070 :where "Appendix D, D.2 Reset to Initial State (RIS), note 2 and Algorithm"))
  :status :draft
  :notes "M5b F3 diagnostic. It is not coverage of dec-vt100/reset/ris-resets-margins-and-origin-mode and never votes on it: it lives in its own file so reset.lisp keeps its digest, and it stays a draft. The :expect-reset-timing observation sends RIS itself, without the runner's DA1 resynchronization barrier, after a DA1 fence. Requests go out at start + k × interval from the moment before RIS; a CPR counts as a reply only while fewer replies than sent requests have arrived and the limit has not passed. The window ends when all requests are answered or at the limit; then the line must stay silent for the quiet period, so a late CPR cannot reach the reads. DC1 and DC3 (the XON/XOFF of 3.2) are recorded with their times, not counted as replies. A missing, late or unaccounted reply, or any byte inside the quiet period, makes the case unobservable with the measured silence; the probes are a timing measurement, never retries of the reads. The immediate schedule (12 requests, one per second from the reset, 12.5 s limit) measures the first-reply time; the delayed schedule (3 requests from 10 s, the host delay 3.2 documents) is the one whose reads can complete if the firmware finishes inside that delay. Each schedule has a no-reset control. Receipts: the step's observation and the :reset-timing-window entry of the case's I/O record."
  :tests ((test :slug :immediate-control :kind :cursor
            :steps ((:send (:csi "1;1" #\H))
                    (:expect-reset-timing :reset nil :start-ms 0 :requests 12 :interval-ms 1000 :limit-ms 12500 :quiet-ms 2000)
                    (:send (:csi "99;1" #\H))
                    (:expect-cursor (:rows) 1)
                    (:send (:csi "7;1" #\H) (:csi "99" #\A))
                    (:expect-cursor 1 1)))
          (test :slug :immediate :kind :cursor
            :steps ((:send (:csi "5;10" #\r) (:csi "?6" #\h))
                    (:expect-reset-timing :reset t :start-ms 0 :requests 12 :interval-ms 1000 :limit-ms 12500 :quiet-ms 2000)
                    (:send (:csi "99;1" #\H))
                    (:expect-cursor (:rows) 1)
                    (:send (:csi "7;1" #\H) (:csi "99" #\A))
                    (:expect-cursor 1 1)))
          (test :slug :delayed-control :kind :cursor
            :steps ((:send (:csi "1;1" #\H))
                    (:expect-reset-timing :reset nil :start-ms 10000 :requests 3 :interval-ms 500 :limit-ms 12000 :quiet-ms 2000)
                    (:send (:csi "99;1" #\H))
                    (:expect-cursor (:rows) 1)
                    (:send (:csi "7;1" #\H) (:csi "99" #\A))
                    (:expect-cursor 1 1)))
          (test :slug :delayed :kind :cursor
            :steps ((:send (:csi "5;10" #\r) (:csi "?6" #\h))
                    (:expect-reset-timing :reset t :start-ms 10000 :requests 3 :interval-ms 500 :limit-ms 12000 :quiet-ms 2000)
                    (:send (:csi "99;1" #\H))
                    (:expect-cursor (:rows) 1)
                    (:send (:csi "7;1" #\H) (:csi "99" #\A))
                    (:expect-cursor 1 1)))
          (test :slug :demo :kind :cursor :geometry (24 80)
            :steps ((:send (:csi "2" #\J) (:csi "15;1" #\H) (:text "this text must disappear") (:csi "5;10" #\r) (:csi "?6" #\h))
                    (:expect-reset-timing :reset t :start-ms 10000 :requests 3 :interval-ms 500 :limit-ms 12000 :quiet-ms 2000)
                    (:send (:csi "1;1" #\H) (:text "How long a full reset keeps the terminal from answering")
                           (:csi "3;1" #\H) (:text "Rows 5 to 10 were a scrolling region with origin mode on. Then the terminal")
                           (:csi "4;1" #\H) (:text "was fully reset and left alone for ten seconds before it was asked three")
                           (:csi "5;1" #\H) (:text "times where its cursor was. All three answers came back, so A was written")
                           (:csi "6;1" #\H) (:text "after a jump to row 99: it belongs on the dot at the start of the bottom row.")
                           (:csi "24;1" #\H) (:text ".") (:csi "24;4" #\H) (:text "<- A belongs here"))
                    (:send (:csi "99;1" #\H))
                    (:expect-cursor 24 1)
                    (:send (:text "A") (:csi "12;1" #\H))
                    (:snapshot)))))
