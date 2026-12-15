# ghostty--xterm-modified-keys

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Changing the spelling of Control-1](../../library/xterm-modified-keys/encoding/format-other-keys-selects-csi-u/README.md) · scored <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 4 9 ; 5 u`; it sent `1` |  | [2026-11-16T204042Z-2117](../ghostty/pairs/2026-11-16T204042Z-2117.tar.zst) |
| demo <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 4 9 ; 5 u`; it sent `1` | <img src="../media/68/688ee99e92d7d99a4e80a38829429ce5533c3aeed9bd8e1253ca0948e4c8f1ce.png" alt="Captured terminal output" width="240"> | [2026-11-16T204042Z-2117](../ghostty/pairs/2026-11-16T204042Z-2117.tar.zst) |
| [Spelling out Control-1](../../library/xterm-modified-keys/encoding/modify-other-keys-level-one/README.md) · scored <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 2 7 ; 5 ; 4 9 ~`; it sent `1` |  | [2026-11-16T204042Z-2117](../ghostty/pairs/2026-11-16T204042Z-2117.tar.zst) |
| demo <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 2 7 ; 5 ; 4 9 ~`; it sent `1` | <img src="../media/36/36d80a23b3fec8da24fb92b8fc963b3ac3708a4575862115a6fbe5444be43728.png" alt="Captured terminal output" width="240"> | [2026-11-16T204042Z-2117](../ghostty/pairs/2026-11-16T204042Z-2117.tar.zst) |
| [Telling Control-Space apart from a zero byte](../../library/xterm-modified-keys/encoding/modify-other-keys-level-two/README.md) · scored <sub>verified</sub> | pass ×2 | input bytes `ESC [ 2 7 ; 5 ; 3 2 ~ [hex: 1B 5B 32 37 3B 35 3B 33 32 7E] (gui)` |  | [2026-11-16T204042Z-2117](../ghostty/pairs/2026-11-16T204042Z-2117.tar.zst) |
| demo <sub>verified</sub> | pass ×2 | input bytes `ESC [ 2 7 ; 5 ; 3 2 ~ [hex: 1B 5B 32 37 3B 35 3B 33 32 7E] (gui)` | <img src="../media/a1/a1b505c738441479147f002ead9d46fbe7c2cbfba237bd058bdcad1752f6e98e.png" alt="Captured terminal output" width="240"> | [2026-11-16T204042Z-2117](../ghostty/pairs/2026-11-16T204042Z-2117.tar.zst) |
| [Asking the keyboard to report Ctrl and Alt combinations in full](../../library/xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys/README.md) · set-and-query <sub>Awaiting re-verification (recorded: verified)</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-11-16T204042Z-2117](../ghostty/pairs/2026-11-16T204042Z-2117.tar.zst) |
| reset-to-initial <sub>Awaiting re-verification (recorded: verified)</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-11-16T204042Z-2117](../ghostty/pairs/2026-11-16T204042Z-2117.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | unsupported ×2 | no reply before the sentinel | <img src="../media/0c/0cec1de5dc7a4735dedf8db2a4aa3423003ebcb66200884a5431b75ffa853508.png" alt="Captured terminal output" width="240"> | [2026-11-16T204042Z-2117](../ghostty/pairs/2026-11-16T204042Z-2117.tar.zst) |
| [Asking for the keyboard setting through the general settings report](../../library/xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss/README.md) · reported <sub>Awaiting re-verification (recorded: verified)</sub> | unobservable ×2 | DECRQSS not answered |  | [2026-11-28T075835Z-8294](../ghostty/pairs/2026-11-28T075835Z-8294.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | unobservable ×2 | DECRQSS not answered | <img src="../media/8c/8c4507ec42995eb4cf813393d322c7e3e576395c2457f31998a71169e7c3a8e5.png" alt="Captured terminal output" width="240"> | [2026-11-28T075835Z-8294](../ghostty/pairs/2026-11-28T075835Z-8294.tar.zst) |
