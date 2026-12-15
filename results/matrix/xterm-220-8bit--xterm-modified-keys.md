# xterm-220-8bit--xterm-modified-keys

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Changing the spelling of Control-1](../../library/xterm-modified-keys/encoding/format-other-keys-selects-csi-u/README.md) · demo <sub>verified</sub> | pass ×2 | input bytes `ESC [ 4 9 ; 5 u [hex: 1B 5B 34 39 3B 35 75] (gui)` | <img src="../media/cd/cd41e5dab75b6fce0fa40a8453ff423279cfbd2b9df9bc77abf0060d7c23bd8a.png" alt="Captured terminal output" width="240"> | [2026-11-18T122654Z-3bf4](../xterm-220-8bit/pairs/2026-11-18T122654Z-3bf4.tar.zst) |
| scored <sub>verified</sub> | pass ×2 | input bytes `ESC [ 4 9 ; 5 u [hex: 1B 5B 34 39 3B 35 75] (gui)` |  | [2026-11-18T122629Z-5959](../xterm-220-8bit/pairs/2026-11-18T122629Z-5959.tar.zst) |
| [Spelling out Control-1](../../library/xterm-modified-keys/encoding/modify-other-keys-level-one/README.md) · demo <sub>verified</sub> | pass ×2 | input bytes `0x00 [hex: 00] (gui)` | <img src="../media/23/23293a284b91b66667590708a037619a5f9e132d197236aa76c576d11d637a5c.png" alt="Captured terminal output" width="240"> | [2026-11-18T122509Z-3baa](../xterm-220-8bit/pairs/2026-11-18T122509Z-3baa.tar.zst) |
| scored <sub>verified</sub> | pass ×2 | input bytes `0x00 [hex: 00] (gui)` |  | [2026-11-18T122443Z-f109](../xterm-220-8bit/pairs/2026-11-18T122443Z-f109.tar.zst) |
| [Telling Control-Space apart from a zero byte](../../library/xterm-modified-keys/encoding/modify-other-keys-level-two/README.md) · demo <sub>verified</sub> | pass ×2 | input bytes `ESC [ 2 7 ; 5 ; 3 2 ~ [hex: 1B 5B 32 37 3B 35 3B 33 32 7E] (gui)` | <img src="../media/65/6563af356da01fdf07ccaa8595ff4a3490dab6c47cec54a4b85ce190b4bf3b1c.png" alt="Captured terminal output" width="240"> | [2026-11-18T122602Z-0f40](../xterm-220-8bit/pairs/2026-11-18T122602Z-0f40.tar.zst) |
| scored <sub>verified</sub> | pass ×2 | input bytes `ESC [ 2 7 ; 5 ; 3 2 ~ [hex: 1B 5B 32 37 3B 35 3B 33 32 7E] (gui)` |  | [2026-11-18T122537Z-c44f](../xterm-220-8bit/pairs/2026-11-18T122537Z-c44f.tar.zst) |
| [Asking the keyboard to report Ctrl and Alt combinations in full](../../library/xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys/README.md) · demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  | <img src="../media/5b/5b570201fed7da8173e1d13294c5dbc4c0d6a9f6b5a309eea6b93595b3cd0403.png" alt="Captured terminal output" width="240"> | [2026-11-18T122811Z-2891](../xterm-220-8bit/pairs/2026-11-18T122811Z-2891.tar.zst) |
| reset-to-initial <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-11-18T122746Z-36e6](../xterm-220-8bit/pairs/2026-11-18T122746Z-36e6.tar.zst) |
| set-and-query <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-11-18T122721Z-b3aa](../xterm-220-8bit/pairs/2026-11-18T122721Z-b3aa.tar.zst) |
| [Asking for the keyboard setting through the general settings report](../../library/xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss/README.md) · demo <sub>Awaiting re-verification (recorded: verified)</sub> | unobservable ×2 | no route: needs one of :decrqss | <img src="../media/35/35b214f7a83d7cd9d8a111ec1fbc881f0b0437a61ce3abf347478cfd31c1f9af.png" alt="Captured terminal output" width="240"> | [2026-11-18T122902Z-fc29](../xterm-220-8bit/pairs/2026-11-18T122902Z-fc29.tar.zst) |
| reported <sub>Awaiting re-verification (recorded: verified)</sub> | unobservable ×2 | no route: needs one of :decrqss |  | [2026-11-18T122837Z-7840](../xterm-220-8bit/pairs/2026-11-18T122837Z-7840.tar.zst) |
