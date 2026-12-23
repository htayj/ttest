# Return sends a line break

When Return is set to end a line, the client sends the network's two-byte newline. The standard distinguishes a line break from merely moving back to the start of the same line.

## What you should see

In the connection record, the text entered before and after Return is separated by a carriage return and line feed, with no extra byte between them.

This demo is a connection record, not a picture. ttest plays the host end of the connection, and the record lists the bytes each side sent, anything typed at the client and anything the client printed. Bytes the host sent never count as the client's answer.

## The original

No originating client capture.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [GNU inetutils 2.7 telnet](../../../../results/inetutils-telnet/telnet-nvt.card.md#telnet-nvt-input-return-sends-nvt-newline) | TELNET Network Virtual Terminal (RFC 854) | ✅ pass |  |
| [plink (PuTTY 0.85) as a TELNET client](../../../../results/plink-telnet/telnet-nvt.card.md#telnet-nvt-input-return-sends-nvt-newline)<br><sub>Earlier runs: [2026-12-19T100910Z-b1ff](../../../../results/plink-telnet/pairs/2026-12-19T100910Z-b1ff.tar.zst), [2026-12-07T113542Z-6a80](../../../../results/plink-telnet/pairs/2026-12-07T113542Z-6a80.tar.zst)</sub> | TELNET Network Virtual Terminal (RFC 854) | ❔ not checked yet |  |

Selected cold-run evidence: [inetutils-telnet--telnet-nvt](../../../../results/matrix/inetutils-telnet--telnet-nvt.md), [plink-telnet--telnet-nvt](../../../../results/matrix/plink-telnet--telnet-nvt.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [RFC 854 Telnet Protocol Specification](https://www.rfc-editor.org/rfc/rfc854.txt), May 1983 — The Network Virtual Terminal, The NVT Printer and Keyboard, CR LF and CR NUL
- [RFC 856 Telnet Binary Transmission](https://www.rfc-editor.org/rfc/rfc856.txt), May 1983 — Sections 3 and 5, Default and Description of the Option

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`telnet-nvt/input/return-sends-nvt-newline` · status draft · origin telnet-nvt · home `telnet-nvt`</sub>
