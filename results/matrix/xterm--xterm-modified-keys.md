# xterm--xterm-modified-keys

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Changing the spelling of Control-1](../../library/xterm-modified-keys/encoding/format-other-keys-selects-csi-u/README.md) · scored <sub>verified</sub> | pass ×2 | input bytes `ESC [ 4 9 ; 5 u [hex: 1B 5B 34 39 3B 35 75] (gui)` |  | [2026-11-20T235942Z-40cc](../xterm/pairs/2026-11-20T235942Z-40cc.tar.zst) |
| demo <sub>verified</sub> | pass ×2 | input bytes `ESC [ 4 9 ; 5 u [hex: 1B 5B 34 39 3B 35 75] (gui)` | <img src="../media/e9/e9e850515eb3acc2dcca297d08b815211a7d731d98ecb04d976e65e30fe69122.png" alt="Captured terminal output" width="240"> | [2026-11-20T235942Z-40cc](../xterm/pairs/2026-11-20T235942Z-40cc.tar.zst) |
| [Spelling out Control-1](../../library/xterm-modified-keys/encoding/modify-other-keys-level-one/README.md) · scored <sub>verified</sub> | pass ×2 | input bytes `0x00 [hex: 00] (gui)` |  | [2026-11-20T235942Z-40cc](../xterm/pairs/2026-11-20T235942Z-40cc.tar.zst) |
| demo <sub>verified</sub> | pass ×2 | input bytes `0x00 [hex: 00] (gui)` | <img src="../media/b4/b4ffb8050db988a35bf9db330bd8d4d47b4cebd5eb17763b4fbec9bc544a9639.png" alt="Captured terminal output" width="240"> | [2026-11-20T235942Z-40cc](../xterm/pairs/2026-11-20T235942Z-40cc.tar.zst) |
| [Telling Control-Space apart from a zero byte](../../library/xterm-modified-keys/encoding/modify-other-keys-level-two/README.md) · scored <sub>verified</sub> | pass ×2 | input bytes `ESC [ 2 7 ; 5 ; 3 2 ~ [hex: 1B 5B 32 37 3B 35 3B 33 32 7E] (gui)` |  | [2026-11-20T235942Z-40cc](../xterm/pairs/2026-11-20T235942Z-40cc.tar.zst) |
| demo <sub>verified</sub> | pass ×2 | input bytes `ESC [ 2 7 ; 5 ; 3 2 ~ [hex: 1B 5B 32 37 3B 35 3B 33 32 7E] (gui)` | <img src="../media/a4/a44878a12a8734a967aa7224938adbb611ae4ac35acfb0338643a89dfef19661.png" alt="Captured terminal output" width="240"> | [2026-11-20T235942Z-40cc](../xterm/pairs/2026-11-20T235942Z-40cc.tar.zst) |
| [Asking the keyboard to report Ctrl and Alt combinations in full](../../library/xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys/README.md) · set-and-query <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-11-20T235942Z-40cc](../xterm/pairs/2026-11-20T235942Z-40cc.tar.zst) |
| reset-to-initial <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-11-20T235942Z-40cc](../xterm/pairs/2026-11-20T235942Z-40cc.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  | <img src="../media/5c/5c4c601bc20119d91dc90726352053e0851c3d3d65bed9d93c659c9187c8222c.png" alt="Captured terminal output" width="240"> | [2026-11-20T235942Z-40cc](../xterm/pairs/2026-11-20T235942Z-40cc.tar.zst) |
| [Asking for the keyboard setting through the general settings report](../../library/xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss/README.md) · reported <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-11-20T235942Z-40cc](../xterm/pairs/2026-11-20T235942Z-40cc.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  | <img src="../media/0f/0fd099c09b38f313a58151443a2d8f4b49e0f9d9625d007eaa99831e349e6595.png" alt="Captured terminal output" width="240"> | [2026-11-20T235942Z-40cc](../xterm/pairs/2026-11-20T235942Z-40cc.tar.zst) |
