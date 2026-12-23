# plink-telnet--telnet-nvt

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Transport validation of a client, not origin evidence; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [A reserved byte travels as data](../../library/telnet-nvt/input/doubles-iac-in-binary-data/README.md) · demo <sub>draft</sub> | pass ×2 |  · repeat: `(:SERVE-TRANSCRIPT :PROTOCOL :TELNET :RECORDS  ((:SERVER (255 253 0)) (:CLIENT (255 251 0))   (:TYPED (68 83 74 81 255 80 68 78 90 13))   (:CLIENT (68 83 74 81 255 255 80 68 78 90 13)))  :PTY  (:FEATURE :BINARY-SAFE :BEFORE   (:IFLAG 24 :CFLAG 983231 :LFLAG 35376 :ROWS 24 :COLS 80) :FF-DECODER   :PLINK-PARMRK :AFTER   (:IFLAG 24 :CFLAG 983231 :LFLAG 35376 :ROWS 24 :COLS 80))  :DECODED (68 83 74 81 255 80 68 78 90 13))` |  | [2026-12-23T032441Z-7691](../plink-telnet/pairs/2026-12-23T032441Z-7691.tar.zst) |
| [Return sends a line break](../../library/telnet-nvt/input/return-sends-nvt-newline/README.md) · demo <sub>draft</sub> | unobservable ×2 | the client's terminal passes Return as a bare carriage return, so no independent newline mapping exists |  | [2026-12-23T032441Z-7691](../plink-telnet/pairs/2026-12-23T032441Z-7691.tar.zst) |
| [The client declines an option it cannot use](../../library/telnet-nvt/negotiation/refuses-unsupported-option/README.md) · demo <sub>draft</sub> | pass ×2 |  |  | [2026-12-19T100910Z-b1ff](../plink-telnet/pairs/2026-12-19T100910Z-b1ff.tar.zst) |
| second-option <sub>draft</sub> | pass ×2 |  |  | [2026-12-19T100910Z-b1ff](../plink-telnet/pairs/2026-12-19T100910Z-b1ff.tar.zst) |
