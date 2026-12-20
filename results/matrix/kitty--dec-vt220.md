# kitty--dec-vt220

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [A soft reset brings back ordinary letters](../../library/dec-vt220/reset/decstr-resets-character-sets/README.md) · g0-designation <sub>draft</sub> | pass ×2 | Readback: screen grid |  | [2026-12-19T184843Z-25a8](../kitty/pairs/2026-12-19T184843Z-25a8.tar.zst) |
| locking-shift <sub>draft</sub> | pass ×2 | Readback: screen grid |  | [2026-12-19T184843Z-25a8](../kitty/pairs/2026-12-19T184843Z-25a8.tar.zst) |
| designation-and-shift <sub>draft</sub> | pass ×2 | Readback: screen grid |  | [2026-12-19T184843Z-25a8](../kitty/pairs/2026-12-19T184843Z-25a8.tar.zst) |
| demo <sub>draft</sub> | pass ×2 | Readback: screen grid | <img src="../media/69/69cbed2d665a83e1ba4e0b843f2aa30f90bfcab4479130e3dd26f1e539883fd6.png" alt="Captured terminal output" width="240"> | [2026-12-19T184843Z-25a8](../kitty/pairs/2026-12-19T184843Z-25a8.tar.zst) |
| [Flipping between the two character sets](../../library/ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md) · so-then-si <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | Readback: screen grid |  | [2026-12-19T184843Z-25a8](../kitty/pairs/2026-12-19T184843Z-25a8.tar.zst) |
| shift-lasts <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | Readback: screen grid |  | [2026-12-19T184843Z-25a8](../kitty/pairs/2026-12-19T184843Z-25a8.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 |  | <img src="../media/65/659599c3c686d33a2b8d6611361d30278e4c86cec8cfe864df4b2bfcc08645b0.png" alt="Captured terminal output" width="240"> | [2026-12-19T184843Z-25a8](../kitty/pairs/2026-12-19T184843Z-25a8.tar.zst) |
| [Switching the main character set](../../library/ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md) · designate-special-graphics <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | Readback: screen grid |  | [2026-12-19T184843Z-25a8](../kitty/pairs/2026-12-19T184843Z-25a8.tar.zst) |
| designate-ascii-again <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | Readback: screen grid |  | [2026-12-19T184843Z-25a8](../kitty/pairs/2026-12-19T184843Z-25a8.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 |  | <img src="../media/22/22b510014284590f278e4c8de6dadb4b81088794945a0d7b37c815f5ec4fce11.png" alt="Captured terminal output" width="240"> | [2026-12-19T184843Z-25a8](../kitty/pairs/2026-12-19T184843Z-25a8.tar.zst) |
