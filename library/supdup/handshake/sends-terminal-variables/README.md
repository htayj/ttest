# The client describes its screen when it connects

Before the host sends its greeting, the client tells it how much text fits on the screen and what the screen can do. A count lets the host tell where this description ends.

## What you should see

The connection record starts with a count followed by five base fields: terminal type, features, height, width and scroll size. Any extra words are included in the count. Nothing needs to be drawn.

This demo is a connection record, not a picture. ttest plays the host end of the connection, and the record lists the bytes each side sent, anything typed at the client and anything the client printed. Bytes the host sent never count as the client's answer.

## The original

No ITS origin capture.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [RFC 734 SUPDUP Protocol](https://www.rfc-editor.org/rfc/rfc734.txt), October 1977 — Initialization, pp. 3–4, terminal descriptor words and TTYOPT bits
- [RFC 749 Telnet SUPDUP-OUTPUT Option](https://www.rfc-editor.org/rfc/rfc749.txt), September 1978 — Section 5, Description of the Option, pp. 2–3, terminal-parameters subnegotiation

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`supdup/handshake/sends-terminal-variables` · status draft · origin supdup · home `supdup`</sub>
