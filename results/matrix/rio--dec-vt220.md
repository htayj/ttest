# rio--dec-vt220

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [A soft reset brings back ordinary letters](../../library/dec-vt220/reset/decstr-resets-character-sets/README.md) · g0-designation <sub>draft</sub> | fail ×2 | expected row 3 to read “qx”; row 3 read “─│” |  | [2026-12-19T184952Z-5aae](../rio/pairs/2026-12-19T184952Z-5aae.tar.zst) |
| locking-shift <sub>draft</sub> | fail ×2 | expected row 3 to read “qx”; row 3 read “─│” |  | [2026-12-19T184952Z-5aae](../rio/pairs/2026-12-19T184952Z-5aae.tar.zst) |
| designation-and-shift <sub>draft</sub> | fail ×2 | expected row 8 to read “lqqk”; row 8 read “┌──┐”; expected row 9 to read “lqqk”; row 9 read “┌──┐” |  | [2026-12-19T184952Z-5aae](../rio/pairs/2026-12-19T184952Z-5aae.tar.zst) |
| demo <sub>draft</sub> | fail ×2 | expected row 4 to read “lqqk”; row 4 read “┌──┐”; expected row 5 to read “lqqk”; row 5 read “┌──┐” | <img src="../media/8c/8c9615ab39da5ae484769969d2f81d963551adef4c2da7a838d8b319d902c1f0.png" alt="Captured terminal output" width="240"> | [2026-12-19T184952Z-5aae](../rio/pairs/2026-12-19T184952Z-5aae.tar.zst) |
| [Flipping between the two character sets](../../library/ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md) · so-then-si <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | Readback: screen grid |  | [2026-12-19T184952Z-5aae](../rio/pairs/2026-12-19T184952Z-5aae.tar.zst) |
| shift-lasts <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | Readback: screen grid |  | [2026-12-19T184952Z-5aae](../rio/pairs/2026-12-19T184952Z-5aae.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 |  | <img src="../media/cb/cbb9d0bcf1b9b3b8417d8a7559adaac452de2ef37a80a4586a61613cad103631.png" alt="Captured terminal output" width="240"> | [2026-12-19T184952Z-5aae](../rio/pairs/2026-12-19T184952Z-5aae.tar.zst) |
| [Switching the main character set](../../library/ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md) · designate-special-graphics <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | Readback: screen grid |  | [2026-12-19T184952Z-5aae](../rio/pairs/2026-12-19T184952Z-5aae.tar.zst) |
| designate-ascii-again <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | Readback: screen grid |  | [2026-12-19T184952Z-5aae](../rio/pairs/2026-12-19T184952Z-5aae.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 |  | <img src="../media/1c/1c2fede0edf7fe5c7ed14c8c25330fc1c055a1c758092efbd1d2d0304b5d7d05.png" alt="Captured terminal output" width="240"> | [2026-12-19T184952Z-5aae](../rio/pairs/2026-12-19T184952Z-5aae.tar.zst) |
