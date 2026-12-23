# A reserved byte travels as data

The client normally uses byte 255 to start a command. When the same byte is part of binary input, the client sends it twice so the host can recover one data byte.

## What you should see

The wire record shows two adjacent copies of byte 255 between the surrounding input markers. After decoding, the host gets exactly one.

This demo is a connection record, not a picture. ttest plays the host end of the connection, and the record lists the bytes each side sent, anything typed at the client and anything the client printed. Bytes the host sent never count as the client's answer.

## The original

No originating client capture.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [GNU inetutils 2.7 telnet](../../../../results/inetutils-telnet/telnet-nvt.card.md#telnet-nvt-input-doubles-iac-in-binary-data) | TELNET Network Virtual Terminal (RFC 854) | ✅ pass |  |
| [plink (PuTTY 0.85) as a TELNET client](../../../../results/plink-telnet/telnet-nvt.card.md#telnet-nvt-input-doubles-iac-in-binary-data)<br><sub>Earlier runs: [2026-12-19T100910Z-b1ff](../../../../results/plink-telnet/pairs/2026-12-19T100910Z-b1ff.tar.zst), [2026-12-07T113542Z-6a80](../../../../results/plink-telnet/pairs/2026-12-07T113542Z-6a80.tar.zst)</sub> | TELNET Network Virtual Terminal (RFC 854) | ✅ pass |  |

Selected cold-run evidence: [inetutils-telnet--telnet-nvt](../../../../results/matrix/inetutils-telnet--telnet-nvt.md), [plink-telnet--telnet-nvt](../../../../results/matrix/plink-telnet--telnet-nvt.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [RFC 854 Telnet Protocol Specification](https://www.rfc-editor.org/rfc/rfc854.txt), May 1983 — Telnet Command Structure, literal IAC quoting
- [RFC 856 Telnet Binary Transmission](https://www.rfc-editor.org/rfc/rfc856.txt), May 1983 — Sections 2 and 5, Command Meanings and Description of the Option

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`telnet-nvt/input/doubles-iac-in-binary-data` · status draft · origin telnet-nvt · home `telnet-nvt`</sub>
