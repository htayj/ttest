(behaviour :id its-td-codes/report/tdors-reports-cursor :origin :its-td-codes
  :status :draft
  :title "%TDORS returns the client's current cursor coordinates"
  :description "On a native SUPDUP connection, the client answers %TDORS with octal 034, 020, followed by the zero-based row and column. This case covers the cursor reply with no interrupt pending, not interrupt accounting or display rendering."
  :plain-title "The client tells the host where its cursor is"
  :explain "The host moves the cursor to a fresh spot and asks where it is. Then it repeats the check at a different spot to make sure the client is not returning a fixed answer."
  :you-should-see "The connection record shows two different replies, and each names the spot the host asked the cursor to move to. This does not prove that anything was drawn."
  :exemplar (:gap "No ITS origin capture.")
  :sequences ((:bytes #o214))
  :area :report :observability (:reply) :encoding-axis :supdup :detection :none
  :sources ((:doc :rfc-734 :where "Output Resets, p. 8; Output — Display Protocol (%TD Codes), p. 10, %TDORS")
            (:doc :rfc-749 :where "Section 5, Description of the Option, p. 4, prohibition on %TDORS in a SUPDUP-OUTPUT block"))
  :notes "Use two distinct nonzero challenge-derived positions in bounds; require a fresh matching reply at each, with one reset outstanding at a time. No interrupt may be pending. Do not send scored output between the move and the reply: the client may discard output. Never send the reset inside a TELNET SUPDUP-OUTPUT block. A constant 0,0 or unavailable cursor report is unobservable, not a failed motion and never evidence of rendering."
  :tests ((test :slug :demo :kind :transport
            :steps ((:expect-tdors-report)))))
