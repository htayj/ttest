# alacritty--xterm-modified-keys

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Changing the spelling of Control-1](../../library/xterm-modified-keys/encoding/format-other-keys-selects-csi-u/README.md) · demo <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 4 9 ; 5 u`; it sent `1` | <img src="../media/25/25378a01ae14647361fb0d1f453dd2e50c2ef262877021fb946e69b1aa209ae5.png" alt="Captured terminal output" width="240"> | [2026-11-16T205919Z-f723](../alacritty/pairs/2026-11-16T205919Z-f723.tar.zst) |
| scored <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 4 9 ; 5 u`; it sent `1` |  | [2026-11-16T205830Z-7d61](../alacritty/pairs/2026-11-16T205830Z-7d61.tar.zst) |
| [Spelling out Control-1](../../library/xterm-modified-keys/encoding/modify-other-keys-level-one/README.md) · demo <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 2 7 ; 5 ; 4 9 ~`; it sent `1` | <img src="../media/8f/8fb66ce69265fb00e83855036d0a805b9c7a0f3fa9dc7e46a3370783c479e8de.png" alt="Captured terminal output" width="240"> | [2026-11-16T205851Z-09ba](../alacritty/pairs/2026-11-16T205851Z-09ba.tar.zst) |
| scored <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 2 7 ; 5 ; 4 9 ~`; it sent `1` |  | [2026-11-16T205806Z-cf2d](../alacritty/pairs/2026-11-16T205806Z-cf2d.tar.zst) |
| [Telling Control-Space apart from a zero byte](../../library/xterm-modified-keys/encoding/modify-other-keys-level-two/README.md) · demo <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 2 7 ; 5 ; 3 2 ~`; it sent `0x00` | <img src="../media/9c/9cac8ef588d67fabd1d6d160aef719ec0da51babaabb47d92432f4a26b9f709c.png" alt="Captured terminal output" width="240"> | [2026-11-16T205909Z-fb02](../alacritty/pairs/2026-11-16T205909Z-fb02.tar.zst) |
| scored <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 2 7 ; 5 ; 3 2 ~`; it sent `0x00` |  | [2026-11-16T205735Z-d2a1](../alacritty/pairs/2026-11-16T205735Z-d2a1.tar.zst) |
| [Asking the keyboard to report Ctrl and Alt combinations in full](../../library/xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys/README.md) · reset-to-initial <sub>Awaiting re-verification (recorded: verified)</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-11-16T205937Z-6a13](../alacritty/pairs/2026-11-16T205937Z-6a13.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | unsupported ×2 | no reply before the sentinel | <img src="../media/27/27c31a1f2b6b5e619b239b233bd794d711f128c359757e888a2aa87214840a36.png" alt="Captured terminal output" width="240"> | [2026-11-16T205855Z-a978](../alacritty/pairs/2026-11-16T205855Z-a978.tar.zst) |
| set-and-query <sub>Awaiting re-verification (recorded: verified)</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-11-16T205801Z-3a50](../alacritty/pairs/2026-11-16T205801Z-3a50.tar.zst) |
| [Asking for the keyboard setting through the general settings report](../../library/xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss/README.md) · reported <sub>Awaiting re-verification (recorded: verified)</sub> | unobservable ×2 | no route: needs one of :decrqss |  | [2026-11-16T205947Z-981b](../alacritty/pairs/2026-11-16T205947Z-981b.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | unobservable ×2 | no route: needs one of :decrqss | <img src="../media/35/35b214f7a83d7cd9d8a111ec1fbc881f0b0437a61ce3abf347478cfd31c1f9af.png" alt="Captured terminal output" width="240"> | [2026-11-16T205825Z-ca34](../alacritty/pairs/2026-11-16T205825Z-ca34.tar.zst) |
