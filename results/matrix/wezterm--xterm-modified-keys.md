# wezterm--xterm-modified-keys

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Changing the spelling of Control-1](../../library/xterm-modified-keys/encoding/format-other-keys-selects-csi-u/README.md) · scored <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 4 9 ; 5 u`; it sent `ESC [ 2 7 ; 5 ; 4 9 ~` |  | [2026-11-17T112136Z-e747](../wezterm/pairs/2026-11-17T112136Z-e747.tar.zst) |
| demo <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 4 9 ; 5 u`; it sent `ESC [ 2 7 ; 5 ; 4 9 ~` | <img src="../media/3c/3c0bae8daa91fe661ce800dc4a4ea4564be78ea7e27655555a3913bab2671643.png" alt="Captured terminal output" width="240"> | [2026-11-17T112136Z-e747](../wezterm/pairs/2026-11-17T112136Z-e747.tar.zst) |
| [Spelling out Control-1](../../library/xterm-modified-keys/encoding/modify-other-keys-level-one/README.md) · scored <sub>verified</sub> | pass ×2 | input bytes `0x00 [hex: 00] (gui)` |  | [2026-11-17T112136Z-e747](../wezterm/pairs/2026-11-17T112136Z-e747.tar.zst) |
| demo <sub>verified</sub> | pass ×2 | input bytes `0x00 [hex: 00] (gui)` | <img src="../media/16/16660ef29ab316516ec827db95191446679a99bdf98728849a22a8513ae0ac05.png" alt="Captured terminal output" width="240"> | [2026-11-17T112136Z-e747](../wezterm/pairs/2026-11-17T112136Z-e747.tar.zst) |
| [Telling Control-Space apart from a zero byte](../../library/xterm-modified-keys/encoding/modify-other-keys-level-two/README.md) · scored <sub>verified</sub> | pass ×2 | input bytes `ESC [ 2 7 ; 5 ; 3 2 ~ [hex: 1B 5B 32 37 3B 35 3B 33 32 7E] (gui)` |  | [2026-11-17T112136Z-e747](../wezterm/pairs/2026-11-17T112136Z-e747.tar.zst) |
| demo <sub>verified</sub> | pass ×2 | input bytes `ESC [ 2 7 ; 5 ; 3 2 ~ [hex: 1B 5B 32 37 3B 35 3B 33 32 7E] (gui)` | <img src="../media/04/040d01d17e906d5b8a3de2a31bcdbdc977f9da374ef1c280e65701c7d0fae06a.png" alt="Captured terminal output" width="240"> | [2026-11-17T112136Z-e747](../wezterm/pairs/2026-11-17T112136Z-e747.tar.zst) |
| [Asking the keyboard to report Ctrl and Alt combinations in full](../../library/xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys/README.md) · set-and-query <sub>Awaiting re-verification (recorded: verified)</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-11-17T112136Z-e747](../wezterm/pairs/2026-11-17T112136Z-e747.tar.zst) |
| reset-to-initial <sub>Awaiting re-verification (recorded: verified)</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-11-17T112136Z-e747](../wezterm/pairs/2026-11-17T112136Z-e747.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | unsupported ×2 | no reply before the sentinel | <img src="../media/3c/3c67f80a94a9f20b17bd35d2793f9531184b3f4d63930a0fa19922bd34edf51c.png" alt="Captured terminal output" width="240"> | [2026-11-17T112136Z-e747](../wezterm/pairs/2026-11-17T112136Z-e747.tar.zst) |
| [Asking for the keyboard setting through the general settings report](../../library/xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss/README.md) · reported <sub>Awaiting re-verification (recorded: verified)</sub> | unsupported ×2 | DECRQSS cannot report this setting |  | [2026-11-17T112136Z-e747](../wezterm/pairs/2026-11-17T112136Z-e747.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | unsupported ×2 | DECRQSS cannot report this setting | <img src="../media/65/65c5e895c13963011f7732c12bddb842c55bfa21da1b91063238f6eb8cd6b2ee.png" alt="Captured terminal output" width="240"> | [2026-11-17T112136Z-e747](../wezterm/pairs/2026-11-17T112136Z-e747.tar.zst) |
