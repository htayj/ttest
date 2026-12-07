(behaviour :id supdup/handshake/sends-terminal-variables :origin :supdup
  :status :draft
  :title "The client sends a counted startup block of terminal variables"
  :description "The client sends 36-bit words, each represented by six octets carrying six bits apiece, most significant group first. The high 18 bits of the first word encode the negated number of following words; its low half is ignored. The five base words are TCTYP (7), TTYOPT (capabilities and preferences), TCMXV (line count), TCMXH (usable width minus one), and TTYROL (lines per scroll, or zero for no scrolling)."
  :plain-title "The client describes its screen when it connects"
  :explain "Before the host sends its greeting, the client tells it how much text fits on the screen and what the screen can do. A count lets the host tell where this description ends."
  :you-should-see "The connection record starts with a count followed by five base fields: terminal type, features, height, width and scroll size. Any extra words are included in the count. Nothing needs to be drawn."
  :exemplar (:gap "No ITS origin capture.")
  :area :handshake :observability (:reply) :encoding-axis :supdup :detection :none
  :sources ((:doc :rfc-734 :where "Initialization, pp. 3–4, terminal descriptor words and TTYOPT bits")
            (:doc :rfc-749 :where "Section 5, Description of the Option, pp. 2–3, terminal-parameters subnegotiation"))
  :notes "Observe native startup on the admitted client's connection before sending the greeting. Independently decode the word framing and compare the base fields with the pinned client configuration and calibrated geometry, including the RFC 734 extra width deduction if the rightmost cell unavoidably wraps. Do not hardcode all valid blocks to five words, 24 rows, 80 columns or one line per scroll. This covers the block format, not the TELNET wrapper of RFC 749 or whether advertised capabilities work."
  :tests ((test :slug :demo :kind :transport
            :steps ((:expect-client-startup)))))
