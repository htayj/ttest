# kitty--xterm-modified-keys

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Changing the spelling of Control-1](../../library/xterm-modified-keys/encoding/format-other-keys-selects-csi-u/README.md) · scored <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 4 9 ; 5 u`; it sent `1` |  | [2026-11-20T222203Z-d04c](../kitty/pairs/2026-11-20T222203Z-d04c.tar.zst) |
| demo <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 4 9 ; 5 u`; it sent `1` | <img src="../media/f9/f9692f7b373829129dc7219fba0d06e9c2c0cdb83b25085c9bfc5370cb745a35.png" alt="Captured terminal output" width="240"> | [2026-11-20T222203Z-d04c](../kitty/pairs/2026-11-20T222203Z-d04c.tar.zst) |
| [Spelling out Control-1](../../library/xterm-modified-keys/encoding/modify-other-keys-level-one/README.md) · scored <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 2 7 ; 5 ; 4 9 ~`; it sent `1` |  | [2026-11-20T222203Z-d04c](../kitty/pairs/2026-11-20T222203Z-d04c.tar.zst) |
| demo <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 2 7 ; 5 ; 4 9 ~`; it sent `1` | <img src="../media/ce/ce2af398b00c1fbc092b6b09b05e0c93ec1e2ab25447baec1613894fbe2bc642.png" alt="Captured terminal output" width="240"> | [2026-11-20T222203Z-d04c](../kitty/pairs/2026-11-20T222203Z-d04c.tar.zst) |
| [Telling Control-Space apart from a zero byte](../../library/xterm-modified-keys/encoding/modify-other-keys-level-two/README.md) · scored <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 2 7 ; 5 ; 3 2 ~`; it sent `0x00` |  | [2026-11-20T222203Z-d04c](../kitty/pairs/2026-11-20T222203Z-d04c.tar.zst) |
| demo <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 2 7 ; 5 ; 3 2 ~`; it sent `0x00` | <img src="../media/63/632b665ac9504739ac7261f237bf0f23cb93fae55ad3f3e9cbd83c4c4f73f9ce.png" alt="Captured terminal output" width="240"> | [2026-11-20T222203Z-d04c](../kitty/pairs/2026-11-20T222203Z-d04c.tar.zst) |
| [Asking the keyboard to report Ctrl and Alt combinations in full](../../library/xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys/README.md) · set-and-query <sub>Awaiting re-verification (recorded: verified)</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-11-20T222203Z-d04c](../kitty/pairs/2026-11-20T222203Z-d04c.tar.zst) |
| reset-to-initial <sub>Awaiting re-verification (recorded: verified)</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-11-20T222203Z-d04c](../kitty/pairs/2026-11-20T222203Z-d04c.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | unsupported ×2 | no reply before the sentinel | <img src="../media/78/78f6d852c7b52986b81328b106c0aec094b5afecd06b89a62ee78a32418227a7.png" alt="Captured terminal output" width="240"> | [2026-11-20T222203Z-d04c](../kitty/pairs/2026-11-20T222203Z-d04c.tar.zst) |
| [Asking for the keyboard setting through the general settings report](../../library/xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss/README.md) · reported <sub>Awaiting re-verification (recorded: verified)</sub> | unsupported ×2 | DECRQSS cannot report this setting |  | [2026-11-20T222203Z-d04c](../kitty/pairs/2026-11-20T222203Z-d04c.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | unsupported ×2 | DECRQSS cannot report this setting | <img src="../media/4a/4a6d40bcbf795917dc550ae5861197d32f7a488929c625b3663314b76aea6cba.png" alt="Captured terminal output" width="240"> | [2026-11-20T222203Z-d04c](../kitty/pairs/2026-11-20T222203Z-d04c.tar.zst) |
