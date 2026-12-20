# alacritty--dec-vt220

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [A soft reset brings back ordinary letters](../../library/dec-vt220/reset/decstr-resets-character-sets/README.md) · g0-designation <sub>draft</sub> | fail ×2 | expected row 3 to read “qx”; row 3 read “─│” |  | [2026-12-19T184434Z-841e](../alacritty/pairs/2026-12-19T184434Z-841e.tar.zst) |
| locking-shift <sub>draft</sub> | fail ×2 | expected row 3 to read “qx”; row 3 read “─│” |  | [2026-12-19T184434Z-841e](../alacritty/pairs/2026-12-19T184434Z-841e.tar.zst) |
| designation-and-shift <sub>draft</sub> | fail ×2 | expected row 8 to read “lqqk”; row 8 read “┌──┐”; expected row 9 to read “lqqk”; row 9 read “┌──┐” |  | [2026-12-19T184434Z-841e](../alacritty/pairs/2026-12-19T184434Z-841e.tar.zst) |
| demo <sub>draft</sub> | fail ×2 | expected row 4 to read “lqqk”; row 4 read “┌──┐”; expected row 5 to read “lqqk”; row 5 read “┌──┐” | <img src="../media/c5/c51464cbe7d6abbd078e6f7a0d4149183a72b9cd6dcf5f0fe304e963eb787f83.png" alt="Captured terminal output" width="240"> | [2026-12-19T184434Z-841e](../alacritty/pairs/2026-12-19T184434Z-841e.tar.zst) |
| [Flipping between the two character sets](../../library/ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md) · so-then-si <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | Readback: screen grid |  | [2026-12-19T184434Z-841e](../alacritty/pairs/2026-12-19T184434Z-841e.tar.zst) |
| shift-lasts <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | Readback: screen grid |  | [2026-12-19T184434Z-841e](../alacritty/pairs/2026-12-19T184434Z-841e.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 |  | <img src="../media/85/85ba0318a7a9b85d7a3b32436a7d79f4a3daec64ea439fd1ac7c10385118b7cc.png" alt="Captured terminal output" width="240"> | [2026-12-19T184434Z-841e](../alacritty/pairs/2026-12-19T184434Z-841e.tar.zst) |
| [Switching the main character set](../../library/ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md) · designate-special-graphics <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | Readback: screen grid |  | [2026-12-19T184434Z-841e](../alacritty/pairs/2026-12-19T184434Z-841e.tar.zst) |
| designate-ascii-again <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | Readback: screen grid |  | [2026-12-19T184434Z-841e](../alacritty/pairs/2026-12-19T184434Z-841e.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 |  | <img src="../media/c2/c23577b68b50a9cde169a283cf790216d41fc9e1286aa143d2b94119b31d150c.png" alt="Captured terminal output" width="240"> | [2026-12-19T184434Z-841e](../alacritty/pairs/2026-12-19T184434Z-841e.tar.zst) |
