# The client declines an option it cannot use

The host asks the client to enable a feature that the client does not support. The client must say no instead of silently ignoring the request or saying yes.

## What you should see

The connection record shows the client declining the same feature the host asked for. Nothing needs to change on screen.

This demo is a connection record, not a picture. ttest plays the host end of the connection, and the record lists the bytes each side sent, anything typed at the client and anything the client printed. Bytes the host sent never count as the client's answer.

## The original

No originating client capture.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [GNU inetutils 2.7 telnet](../../../../results/inetutils-telnet/telnet-nvt.card.md#telnet-nvt-negotiation-refuses-unsupported-option) | TELNET Network Virtual Terminal (RFC 854) | ✅ pass |  |
| [plink (PuTTY 0.85) as a TELNET client](../../../../results/plink-telnet/telnet-nvt.card.md#telnet-nvt-negotiation-refuses-unsupported-option)<br><sub>Earlier runs: [2026-12-07T113542Z-6a80](../../../../results/plink-telnet/pairs/2026-12-07T113542Z-6a80.tar.zst)</sub> | TELNET Network Virtual Terminal (RFC 854) | ✅ pass |  |

Selected cold-run evidence: [inetutils-telnet--telnet-nvt](../../../../results/matrix/inetutils-telnet--telnet-nvt.md), [plink-telnet--telnet-nvt](../../../../results/matrix/plink-telnet--telnet-nvt.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [RFC 854 Telnet Protocol Specification](https://www.rfc-editor.org/rfc/rfc854.txt), May 1983 — General Considerations, option negotiation and rejection; Telnet Command Structure
- [RFC 855 Telnet Option Specifications](https://www.rfc-editor.org/rfc/rfc855.txt), May 1983 — Sections 2 and 3, Command Meanings and Default Specification
- [RFC 1091 Telnet Terminal-Type Option](https://www.rfc-editor.org/rfc/rfc1091.txt), February 1989 — Section 2, Command Meanings (TERMINAL-TYPE direction)
- [RFC 1073 Telnet Window Size Option](https://www.rfc-editor.org/rfc/rfc1073.txt), October 1988 — Section 2, Command Meanings (NAWS direction)

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`telnet-nvt/negotiation/refuses-unsupported-option` · status draft · origin telnet-nvt · home `telnet-nvt`</sub>
