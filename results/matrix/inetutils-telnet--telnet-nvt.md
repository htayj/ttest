# inetutils-telnet--telnet-nvt

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Transport validation of a client, not origin evidence; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [A reserved byte travels as data](../../library/telnet-nvt/input/doubles-iac-in-binary-data/README.md) · demo <sub>draft</sub> | pass ×2 |  · repeat: `(:SERVE-TRANSCRIPT :PROTOCOL :TELNET :RECORDS  ((:SERVER (255 253 0)) (:CLIENT (255 251 0))   (:TYPED (67 66 90 87 255 87 71 68 75 13))   (:CLIENT (67 66 90 87 255 255 87 71 68 75 10)))  :DECODED (67 66 90 87 255 87 71 68 75 10))` |  | [2026-12-07T114006Z-c82a](../inetutils-telnet/pairs/2026-12-07T114006Z-c82a/run.lisp) |
| [Return sends a line break](../../library/telnet-nvt/input/return-sends-nvt-newline/README.md) · demo <sub>draft</sub> | pass ×2 |  · repeat: `(:SERVE-TRANSCRIPT :PROTOCOL :TELNET :RECORDS  ((:TYPED (66 76 85 75 13 86 83 88 76 13))   (:CLIENT (66 76 85 75 13 10 86 83 88 76 13 10)))  :DECODED (66 76 85 75 :NEWLINE 86 83 88 76 :NEWLINE))` |  | [2026-12-07T114006Z-c82a](../inetutils-telnet/pairs/2026-12-07T114006Z-c82a/run.lisp) |
| [The client declines an option it cannot use](../../library/telnet-nvt/negotiation/refuses-unsupported-option/README.md) · demo <sub>draft</sub> | pass ×2 |  |  | [2026-12-07T114006Z-c82a](../inetutils-telnet/pairs/2026-12-07T114006Z-c82a/run.lisp) |
| second-option <sub>draft</sub> | pass ×2 |  |  | [2026-12-07T114006Z-c82a](../inetutils-telnet/pairs/2026-12-07T114006Z-c82a/run.lisp) |
