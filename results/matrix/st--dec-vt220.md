# st--dec-vt220

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [A soft reset brings back ordinary letters](../../library/dec-vt220/reset/decstr-resets-character-sets/README.md) · g0-designation <sub>draft</sub> | fail ×2 | expected row 3 to read “qx”; row 3 read “─│” |  | [2026-12-20T063920Z-0cc9](../st/pairs/2026-12-20T063920Z-0cc9.tar.zst) |
| locking-shift <sub>draft</sub> | fail ×2 | expected row 3 to read “qx”; row 3 read “─│” |  | [2026-12-20T063920Z-0cc9](../st/pairs/2026-12-20T063920Z-0cc9.tar.zst) |
| designation-and-shift <sub>draft</sub> | fail ×2 | expected row 8 to read “lqqk”; row 8 read “┌──┐”; expected row 9 to read “lqqk”; row 9 read “┌──┐” |  | [2026-12-20T063920Z-0cc9](../st/pairs/2026-12-20T063920Z-0cc9.tar.zst) |
| demo <sub>draft</sub> | fail ×2 | expected row 4 to read “lqqk”; row 4 read “┌──┐”; expected row 5 to read “lqqk”; row 5 read “┌──┐” | <img src="../media/3a/3a7f08bd732148c8981392d06cfaa9aaa6c3aed056659c03f11c33a1920cc9f6.png" alt="Captured terminal output" width="240"> | [2026-12-20T063920Z-0cc9](../st/pairs/2026-12-20T063920Z-0cc9.tar.zst) |
| [Flipping between the two character sets](../../library/ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md) · so-then-si <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | Readback: screen grid |  | [2026-12-20T063920Z-0cc9](../st/pairs/2026-12-20T063920Z-0cc9.tar.zst) |
| shift-lasts <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | Readback: screen grid |  | [2026-12-20T063920Z-0cc9](../st/pairs/2026-12-20T063920Z-0cc9.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 |  | <img src="../media/b7/b7d072ea71786721409ad4330c0c95cbfda078c0c01533e1916908c44806d5ed.png" alt="Captured terminal output" width="240"> | [2026-12-20T063920Z-0cc9](../st/pairs/2026-12-20T063920Z-0cc9.tar.zst) |
| [Switching the main character set](../../library/ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md) · designate-special-graphics <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | Readback: screen grid |  | [2026-12-20T063920Z-0cc9](../st/pairs/2026-12-20T063920Z-0cc9.tar.zst) |
| designate-ascii-again <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | Readback: screen grid |  | [2026-12-20T063920Z-0cc9](../st/pairs/2026-12-20T063920Z-0cc9.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 |  | <img src="../media/e6/e639728485a5884638366aeeefca347b0a79a6adb65e9836d81c80236c20c95d.png" alt="Captured terminal output" width="240"> | [2026-12-20T063920Z-0cc9](../st/pairs/2026-12-20T063920Z-0cc9.tar.zst) |
