# urxvt--dec-vt220

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [A soft reset brings back ordinary letters](../../library/dec-vt220/reset/decstr-resets-character-sets/README.md) · g0-designation <sub>draft</sub> | unobservable ×2 | assumes ecma-35/designation/scs-into-g0-takes-effect-at-once, which came out unobservable |  | [2026-12-20T023301Z-fcc2](../urxvt/pairs/2026-12-20T023301Z-fcc2.tar.zst) |
| locking-shift <sub>draft</sub> | unobservable ×2 | assumes ecma-35/designation/scs-into-g0-takes-effect-at-once, which came out unobservable |  | [2026-12-20T023301Z-fcc2](../urxvt/pairs/2026-12-20T023301Z-fcc2.tar.zst) |
| designation-and-shift <sub>draft</sub> | unobservable ×2 | assumes ecma-35/designation/scs-into-g0-takes-effect-at-once, which came out unobservable |  | [2026-12-20T023301Z-fcc2](../urxvt/pairs/2026-12-20T023301Z-fcc2.tar.zst) |
| demo <sub>draft</sub> | unobservable ×2 | assumes ecma-35/designation/scs-into-g0-takes-effect-at-once, which came out unobservable |  | [2026-12-20T023301Z-fcc2](../urxvt/pairs/2026-12-20T023301Z-fcc2.tar.zst) |
| [Flipping between the two character sets](../../library/ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md) · so-then-si <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | unobservable ×2 | Readback: screen grid read through the screen print route; screen print cannot read U+2500; Readback: screen grid read through the screen print route; Readback: printed screen contents |  | [2026-12-20T023301Z-fcc2](../urxvt/pairs/2026-12-20T023301Z-fcc2.tar.zst) |
| shift-lasts <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | unobservable ×2 | Readback: screen grid read through the screen print route; screen print cannot read U+2500; Readback: screen grid read through the screen print route; Readback: printed screen contents |  | [2026-12-20T023301Z-fcc2](../urxvt/pairs/2026-12-20T023301Z-fcc2.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | screen print cannot read U+2500 | <img src="../media/85/85ba0318a7a9b85d7a3b32436a7d79f4a3daec64ea439fd1ac7c10385118b7cc.png" alt="Captured terminal output" width="240"> | [2026-12-20T023301Z-fcc2](../urxvt/pairs/2026-12-20T023301Z-fcc2.tar.zst) |
| [Switching the main character set](../../library/ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md) · designate-special-graphics <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | unobservable ×2 | Readback: screen grid read through the screen print route; screen print cannot read U+2500; Readback: screen grid read through the screen print route; Readback: printed screen contents |  | [2026-12-20T023301Z-fcc2](../urxvt/pairs/2026-12-20T023301Z-fcc2.tar.zst) |
| designate-ascii-again <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | Readback: screen grid read through the screen print route; Readback: printed screen contents |  | [2026-12-20T023301Z-fcc2](../urxvt/pairs/2026-12-20T023301Z-fcc2.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | screen print cannot read U+2500 | <img src="../media/c2/c23577b68b50a9cde169a283cf790216d41fc9e1286aa143d2b94119b31d150c.png" alt="Captured terminal output" width="240"> | [2026-12-20T023301Z-fcc2](../urxvt/pairs/2026-12-20T023301Z-fcc2.tar.zst) |
