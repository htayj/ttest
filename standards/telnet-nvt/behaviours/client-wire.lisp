(behaviour :id telnet-nvt/negotiation/refuses-unsupported-option :origin :telnet-nvt
  :status :draft
  :title "The client refuses an unsupported DO request with WONT"
  :description "For a fresh DO request for an option the client does not support locally, the client sends IAC WONT with the same option number."
  :plain-title "The client declines an option it cannot use"
  :explain "The host asks the client to enable a feature that the client does not support. The client must say no instead of silently ignoring the request or saying yes."
  :you-should-see "The connection record shows the client declining the same feature the host asked for. Nothing needs to change on screen."
  :exemplar (:gap "No originating client capture.")
  :area :negotiation :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :rfc-854 :where "General Considerations, option negotiation and rejection; Telnet Command Structure")
            (:doc :rfc-855 :where "Sections 2 and 3, Command Meanings and Default Specification")
            (:doc :rfc-1091 :where "Section 2, Command Meanings (TERMINAL-TYPE direction)")
            (:doc :rfc-1073 :where "Section 2, Command Meanings (NAWS direction)"))
  :notes "Use an option independently known to be unsupported in the pinned client configuration, not an option inferred to be unsupported from the reply. Send a fresh DO after admission, with no outstanding negotiation for that option; check for client-to-host FF FC followed by the requested option octet. TERMINAL-TYPE and NAWS are examples of legitimate client-side options, not assumed refusal stimuli. A WILL response would establish acceptance, not implementation."
  :tests ((test :slug :demo :kind :transport
            :steps ((:serve-send (:probe-do 99))
                    (:expect-client-wire (:negotiation :wont 99))))
          (test :slug :second-option :kind :transport
            :steps ((:serve-send (:probe-do 200))
                    (:expect-client-wire (:negotiation :wont 200))))))

(behaviour :id telnet-nvt/input/return-sends-nvt-newline :origin :telnet-nvt
  :status :draft
  :title "Return configured as newline sends CR LF in NVT mode"
  :description "With client-to-host BINARY disabled and Return configured to enter a newline, the client sends CR LF. CR NUL represents a carriage return without a line feed; a bare CR is not the NVT encoding of either operation."
  :plain-title "Return sends a line break"
  :explain "When Return is set to end a line, the client sends the network's two-byte newline. The standard distinguishes a line break from merely moving back to the start of the same line."
  :you-should-see "In the connection record, the text entered before and after Return is separated by a carriage return and line feed, with no extra byte between them."
  :exemplar (:gap "No originating client capture.")
  :area :input :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :rfc-854 :where "The Network Virtual Terminal, The NVT Printer and Keyboard, CR LF and CR NUL")
            (:doc :rfc-856 :where "Sections 3 and 5, Default and Description of the Option"))
  :notes "Use independently configured newline mapping and calibrated typed input with fresh text on both sides of Return. Read the raw client-to-host octets before newline normalization. RFC 854 specifies the encoding of a newline, not the mapping of a physical key; an unverified key mapping is not a valid stimulus."
  :tests ((test :slug :demo :kind :transport
            :steps ((:serve-require :wont 0)
                    (:serve-require-pty :return-is-newline)
                    (:serve-type (:marker :before) (:return) (:marker :after) (:return))
                    (:expect-client-wire (:raw (:marker :before) 13 10 (:marker :after)))))))

(behaviour :id telnet-nvt/input/doubles-iac-in-binary-data :origin :telnet-nvt
  :status :draft
  :title "A client-sent binary data octet FF is doubled on the wire"
  :description "With BINARY agreed in the client-to-host direction, a literal FF data octet is transmitted as FF FF, not as the start of a TELNET command."
  :plain-title "A reserved byte travels as data"
  :explain "The client normally uses byte 255 to start a command. When the same byte is part of binary input, the client sends it twice so the host can recover one data byte."
  :you-should-see "The wire record shows two adjacent copies of byte 255 between the surrounding input markers. After decoding, the host gets exactly one."
  :exemplar (:gap "No originating client capture.")
  :area :input :observability (:input) :encoding-axis :any :detection :none
  :sources ((:doc :rfc-854 :where "Telnet Command Structure, literal IAC quoting")
            (:doc :rfc-856 :where "Sections 2 and 5, Command Meanings and Description of the Option"))
  :notes "Negotiate DO BINARY from the host and require WILL BINARY from the client before stimulating input. Deliver literal FF over a verified binary-safe input route with fresh surrounding bytes; do not substitute a Unicode character or encode the data on the host. Assert the wire pair as well as the decoded byte. If BINARY is refused or literal FF cannot be delivered, the encoding case is unobservable."
  :tests ((test :slug :demo :kind :transport
            :steps ((:serve-require :will 0)
                    (:serve-require-pty :binary-safe)
                    (:serve-type (:marker :before) (:bytes 255) (:marker :after) (:return))
                    (:expect-client-wire (:all (:raw (:marker :before) 255 255 (:marker :after))
                                               (:decoded (:marker :before) 255 (:marker :after))))))))
