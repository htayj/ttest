# foot--dec-vt220

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [A soft reset brings back ordinary letters](../../library/dec-vt220/reset/decstr-resets-character-sets/README.md) · g0-designation <sub>draft</sub> | pass ×2 | Readback: screen grid |  | [2026-12-19T184641Z-28f5](../foot/pairs/2026-12-19T184641Z-28f5.tar.zst) |
| locking-shift <sub>draft</sub> | pass ×2 | Readback: screen grid |  | [2026-12-19T184641Z-28f5](../foot/pairs/2026-12-19T184641Z-28f5.tar.zst) |
| designation-and-shift <sub>draft</sub> | pass ×2 | Readback: screen grid |  | [2026-12-19T184641Z-28f5](../foot/pairs/2026-12-19T184641Z-28f5.tar.zst) |
| demo <sub>draft</sub> | pass ×2 | Readback: screen grid | <img src="../media/63/63510a49bde04aec32c0fe84000f8ce9ec04b480ebffacc8857d985ce7a01954.png" alt="Captured terminal output" width="240"> | [2026-12-19T184641Z-28f5](../foot/pairs/2026-12-19T184641Z-28f5.tar.zst) |
| [Flipping between the two character sets](../../library/ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md) · so-then-si <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | Readback: screen grid |  | [2026-12-19T184641Z-28f5](../foot/pairs/2026-12-19T184641Z-28f5.tar.zst) |
| shift-lasts <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | Readback: screen grid |  | [2026-12-19T184641Z-28f5](../foot/pairs/2026-12-19T184641Z-28f5.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 |  | <img src="../media/1a/1af74aa0d8c2c668c9bd015bad1a5ddf09f87715400d67363a4f041a129a91f9.png" alt="Captured terminal output" width="240"> | [2026-12-19T184641Z-28f5](../foot/pairs/2026-12-19T184641Z-28f5.tar.zst) |
| [Switching the main character set](../../library/ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md) · designate-special-graphics <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | Readback: screen grid |  | [2026-12-19T184641Z-28f5](../foot/pairs/2026-12-19T184641Z-28f5.tar.zst) |
| designate-ascii-again <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | Readback: screen grid |  | [2026-12-19T184641Z-28f5](../foot/pairs/2026-12-19T184641Z-28f5.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 |  | <img src="../media/d2/d28b17a8cb1d976c5d21cab248764f96ddb439d830d48344e7507c07671bbe0d.png" alt="Captured terminal output" width="240"> | [2026-12-19T184641Z-28f5](../foot/pairs/2026-12-19T184641Z-28f5.tar.zst) |
| [Jumping the cursor to a row and column](../../library/ecma-48/cursor/cup/README.md) · positions <sub>verified</sub> | pass ×2 |  |  | [2026-12-21T093840Z-bedf](../foot/pairs/2026-12-21T093840Z-bedf.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/f0/f04154634198331e4bf63b0c2e89a5f4fafc7467401ff9288531dda0a80e8544.png" alt="Captured terminal output" width="240"> | [2026-12-21T093840Z-bedf](../foot/pairs/2026-12-21T093840Z-bedf.tar.zst) |
| [Opening a gap in a row](../../library/ecma-48/edit/ich-inserts-blank-characters/README.md) · demo <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | Readback: screen grid | <img src="../media/7f/7f20cc86f80d3df0646af777dbdf0a8e1dfd459a2840d31b5417b33499730668.png" alt="Captured terminal output" width="240"> | [2026-12-21T093840Z-bedf](../foot/pairs/2026-12-21T093840Z-bedf.tar.zst) |
| by-count <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | Readback: screen grid |  | [2026-12-21T083438Z-982e](../foot/pairs/2026-12-21T083438Z-982e.tar.zst) |
| no-parameter <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | Readback: screen grid |  | [2026-12-21T083438Z-982e](../foot/pairs/2026-12-21T083438Z-982e.tar.zst) |
| [Typing in insert mode](../../library/ecma-48/edit/irm-inserts-written-characters/README.md) · demo <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | Readback: screen grid | <img src="../media/57/5757943244fb5bfa07f2d8184a85e31d2d9c863c305861f80a9cef58c2525821.png" alt="Captured terminal output" width="240"> | [2026-12-21T093840Z-bedf](../foot/pairs/2026-12-21T093840Z-bedf.tar.zst) |
| insert <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | Readback: screen grid |  | [2026-12-21T083438Z-982e](../foot/pairs/2026-12-21T083438Z-982e.tar.zst) |
| reset-replaces <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | Readback: screen grid |  | [2026-12-21T083438Z-982e](../foot/pairs/2026-12-21T083438Z-982e.tar.zst) |
| [Blanking out a few characters](../../library/ecma-48/erase/ech-erases-characters-at-cursor/README.md) · by-count <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 |  |  | [2026-12-21T083438Z-982e](../foot/pairs/2026-12-21T083438Z-982e.tar.zst) |
| no-parameter <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 |  |  | [2026-12-21T083438Z-982e](../foot/pairs/2026-12-21T083438Z-982e.tar.zst) |
| [Asking the terminal where the cursor is](../../library/ecma-48/reports/cpr-reply/README.md) · answered <sub>verified</sub> | pass ×2 |  |  | [2026-12-21T093840Z-bedf](../foot/pairs/2026-12-21T093840Z-bedf.tar.zst) |
| home-is-one-one <sub>verified</sub> | pass ×2 |  |  | [2026-12-21T093840Z-bedf](../foot/pairs/2026-12-21T093840Z-bedf.tar.zst) |
| reports-position <sub>verified</sub> | pass ×2 |  |  | [2026-12-21T093840Z-bedf](../foot/pairs/2026-12-21T093840Z-bedf.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/91/91ee0b4974dbd29be9b98fbd303352d73d5669d96c247301deb957ae35df3592.png" alt="Captured terminal output" width="240"> | [2026-12-21T093840Z-bedf](../foot/pairs/2026-12-21T093840Z-bedf.tar.zst) |
