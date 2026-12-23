# xterm--kitty-keyboard-protocol

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Reporting a letter as a key rather than text](../../library/kitty-keyboard-protocol/keyboard/all-keys-as-escape/README.md) · scored <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 9 7 u`; it sent `a` |  | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| demo <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 9 7 u`; it sent `a` | <img src="../media/0f/0f4b26a535561271a67a6950f0080a63c25a474c31dc6fdd9cc51835c32d47a9.png" alt="Captured terminal output" width="240"> | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| [Including a shifted shortcut identity](../../library/kitty-keyboard-protocol/keyboard/alternate-key-identity/README.md) · scored <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 1 0 5 ; 6 u` or `ESC [ 1 0 5 : 7 3 ; 6 u` or `ESC [ 1 0 5 : 7 3 : 1 0 5 ; 6 u` or `ESC [ 1 0 5 : : 1 0 5 ; 6 u`; it sent `0x09` |  | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| demo <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 1 0 5 ; 6 u` or `ESC [ 1 0 5 : 7 3 ; 6 u` or `ESC [ 1 0 5 : 7 3 : 1 0 5 ; 6 u` or `ESC [ 1 0 5 : : 1 0 5 ; 6 u`; it sent `0x09` | <img src="../media/6c/6c0a5b639959f43ff44653dab1baaa997b4841d234f7771464f7f072ffdbfd25.png" alt="Captured terminal output" width="240"> | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| [Including the typed letter inside a key report](../../library/kitty-keyboard-protocol/keyboard/associated-text/README.md) · scored <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 9 7 ; ; 9 7 u` or `ESC [ 9 7 ; 1 ; 9 7 u`; it sent `a` |  | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| demo <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 9 7 ; ; 9 7 u` or `ESC [ 9 7 ; 1 ; 9 7 u`; it sent `a` | <img src="../media/15/15b7dae8d9a229e97653ec289600609c1fc12b8a776c713b1dcc6c8f61c050c4.png" alt="Captured terminal output" width="240"> | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| [A shortcut can report its US key position](../../library/kitty-keyboard-protocol/keyboard/base-layout-alternate-key/README.md) · y <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 1 2 1 : : 1 2 1 ; 5 u` or `ESC [ 1 2 1 ; 5 u`; it sent `0x19` |  | [2026-12-20T093832Z-83fc](../xterm/pairs/2026-12-20T093832Z-83fc.tar.zst) |
| [Turning off selected keyboard settings](../../library/kitty-keyboard-protocol/keyboard/clear-selected-flags/README.md) · scored <sub>verified</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| demo <sub>verified</sub> | unsupported ×2 | no reply before the sentinel | <img src="../media/5c/5c2d79dff7c6b32dabb11ba826b42fdbe2566ae2f789f9029707ffd367adcc1e.png" alt="Captured terminal output" width="240"> | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| [Distinguishing shortcuts from typed text](../../library/kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords/README.md) · escape <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 2 7 u`; it sent `ESC` |  | [2026-12-20T093832Z-83fc](../xterm/pairs/2026-12-20T093832Z-83fc.tar.zst) |
| i <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC i`; it sent `0xC3 0xA9` |  | [2026-12-20T093832Z-83fc](../xterm/pairs/2026-12-20T093832Z-83fc.tar.zst) |
| semicolon <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 5 9 ; 5 u`; it sent `;` |  | [2026-12-20T093832Z-83fc](../xterm/pairs/2026-12-20T093832Z-83fc.tar.zst) |
| digit-3 <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 5 1 ; 5 u`; it sent `ESC` |  | [2026-12-20T093832Z-83fc](../xterm/pairs/2026-12-20T093832Z-83fc.tar.zst) |
| space <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 3 2 ; 5 u`; it sent `0x00` |  | [2026-12-20T093832Z-83fc](../xterm/pairs/2026-12-20T093832Z-83fc.tar.zst) |
| enter <sub>verified</sub> | pass ×2 | input bytes `0x0D [hex: 0D] (gui)` |  | [2026-12-20T093832Z-83fc](../xterm/pairs/2026-12-20T093832Z-83fc.tar.zst) |
| tab <sub>verified</sub> | pass ×2 | input bytes `0x09 [hex: 09] (gui)` |  | [2026-12-20T093832Z-83fc](../xterm/pairs/2026-12-20T093832Z-83fc.tar.zst) |
| backspace <sub>verified</sub> | fail ×2 | expected the terminal to send `0x7F`; it sent `0x08` |  | [2026-12-20T093832Z-83fc](../xterm/pairs/2026-12-20T093832Z-83fc.tar.zst) |
| [Telling Control-I apart from Tab](../../library/kitty-keyboard-protocol/keyboard/disambiguated-control-i/README.md) · scored <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 1 0 5 ; 5 u`; it sent `0x09` |  | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| demo <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 1 0 5 ; 5 u`; it sent `0x09` | <img src="../media/8a/8aed440f0f14c4b89110c86bcc5a5489674bad9c01217091dace495024017797.png" alt="Captured terminal output" width="240"> | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| [Telling Escape apart from the start of a command](../../library/kitty-keyboard-protocol/keyboard/disambiguated-escape/README.md) · scored <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 2 7 u`; it sent `ESC` |  | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| demo <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 2 7 u`; it sent `ESC` | <img src="../media/12/12d908d74d712b077b2466bebc58443e953835d9d73400945ea95ef489d4f173.png" alt="Captured terminal output" width="240"> | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| [When Enter, Tab and Backspace report releases](../../library/kitty-keyboard-protocol/keyboard/editing-key-release-gated/README.md) · enter <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 1 3 u`; it sent `0x0D` |  | [2026-12-20T093832Z-83fc](../xterm/pairs/2026-12-20T093832Z-83fc.tar.zst) |
| tab <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 9 u`; it sent `0x09` |  | [2026-12-20T093832Z-83fc](../xterm/pairs/2026-12-20T093832Z-83fc.tar.zst) |
| backspace <sub>verified</sub> | fail ×2 | expected the terminal to send `0x7F`; it sent `0x08` |  | [2026-12-20T093832Z-83fc](../xterm/pairs/2026-12-20T093832Z-83fc.tar.zst) |
| [Codes for keys that do not type text](../../library/kitty-keyboard-protocol/keyboard/functional-key-codes/README.md) · escape <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 2 7 u`; it sent `ESC` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| enter <sub>draft</sub> | pass ×2 | input bytes `0x0D [hex: 0D] (gui)` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| tab <sub>draft</sub> | pass ×2 | input bytes `0x09 [hex: 09] (gui)` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| backspace <sub>draft</sub> | fail ×2 | expected the terminal to send `0x7F`; it sent `0x08` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| insert <sub>draft</sub> | pass ×2 | input bytes `ESC [ 2 ~ [hex: 1B 5B 32 7E] (gui)` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| delete <sub>draft</sub> | pass ×2 | input bytes `ESC [ 3 ~ [hex: 1B 5B 33 7E] (gui)` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| page-up <sub>draft</sub> | pass ×2 | input bytes `ESC [ 5 ~ [hex: 1B 5B 35 7E] (gui)` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| page-down <sub>draft</sub> | pass ×2 | input bytes `ESC [ 6 ~ [hex: 1B 5B 36 7E] (gui)` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| up <sub>draft</sub> | pass ×2 | input bytes `ESC [ A [hex: 1B 5B 41] (gui)` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| down <sub>draft</sub> | pass ×2 | input bytes `ESC [ B [hex: 1B 5B 42] (gui)` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| right <sub>draft</sub> | pass ×2 | input bytes `ESC [ C [hex: 1B 5B 43] (gui)` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| left <sub>draft</sub> | pass ×2 | input bytes `ESC [ D [hex: 1B 5B 44] (gui)` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| home <sub>draft</sub> | pass ×2 | input bytes `ESC [ H [hex: 1B 5B 48] (gui)` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| end <sub>draft</sub> | pass ×2 | input bytes `ESC [ F [hex: 1B 5B 46] (gui)` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| print-screen <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 6 1 u`; it sent nothing |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| pause <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 6 2 u`; it sent nothing |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| menu <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 6 3 u`; it sent `ESC [ 2 9 ~` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| f1 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ P` or `ESC [ 1 1 ~`; it sent `ESC O P` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| f2 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ Q` or `ESC [ 1 2 ~`; it sent `ESC O Q` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| f3 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 3 ~`; it sent `ESC O R` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| f4 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ S` or `ESC [ 1 4 ~`; it sent `ESC O S` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| f5 <sub>draft</sub> | pass ×2 | input bytes `ESC [ 1 5 ~ [hex: 1B 5B 31 35 7E] (gui)` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| f6 <sub>draft</sub> | pass ×2 | input bytes `ESC [ 1 7 ~ [hex: 1B 5B 31 37 7E] (gui)` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| f7 <sub>draft</sub> | pass ×2 | input bytes `ESC [ 1 8 ~ [hex: 1B 5B 31 38 7E] (gui)` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| f8 <sub>draft</sub> | pass ×2 | input bytes `ESC [ 1 9 ~ [hex: 1B 5B 31 39 7E] (gui)` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| f9 <sub>draft</sub> | pass ×2 | input bytes `ESC [ 2 0 ~ [hex: 1B 5B 32 30 7E] (gui)` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| f10 <sub>draft</sub> | pass ×2 | input bytes `ESC [ 2 1 ~ [hex: 1B 5B 32 31 7E] (gui)` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| f11 <sub>draft</sub> | pass ×2 | input bytes `ESC [ 2 3 ~ [hex: 1B 5B 32 33 7E] (gui)` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| f12 <sub>draft</sub> | pass ×2 | input bytes `ESC [ 2 4 ~ [hex: 1B 5B 32 34 7E] (gui)` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| f14 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 7 7 u`; it sent `ESC [ 2 6 ~` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| f15 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 7 8 u`; it sent `ESC [ 2 8 ~` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| f16 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 7 9 u`; it sent `ESC [ 2 9 ~` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| f17 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 8 0 u`; it sent `ESC [ 3 1 ~` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| f18 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 8 1 u`; it sent `ESC [ 3 2 ~` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| f19 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 8 2 u`; it sent `ESC [ 3 3 ~` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| f20 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 8 3 u`; it sent `ESC [ 3 4 ~` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| f21 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 8 4 u`; it sent `ESC [ 4 2 ~` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| f22 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 8 5 u`; it sent `ESC [ 4 3 ~` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| f23 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 8 6 u`; it sent `ESC [ 4 4 ~` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| f25 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 8 8 u`; it sent `ESC [ 4 6 ~` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| f26 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 8 9 u`; it sent `ESC [ 4 7 ~` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| f27 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 9 0 u`; it sent `ESC [ 4 8 ~` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| f28 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 9 1 u`; it sent `ESC [ 4 9 ~` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| f29 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 9 2 u`; it sent `ESC [ 5 0 ~` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| f30 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 9 3 u`; it sent `ESC [ 5 1 ~` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| f31 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 9 4 u`; it sent `ESC [ 5 2 ~` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| f32 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 9 5 u`; it sent `ESC [ 5 3 ~` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| f33 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 9 6 u`; it sent `ESC [ 5 4 ~` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| f34 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 9 7 u`; it sent `ESC [ 5 5 ~` |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| media-play <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 2 8 u`; it sent nothing |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| media-pause <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 2 9 u`; it sent nothing |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| media-stop <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 3 2 u`; it sent nothing |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| media-fast-forward <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 3 3 u`; it sent nothing |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| media-rewind <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 3 4 u`; it sent nothing |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| media-track-next <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 3 5 u`; it sent nothing |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| media-track-previous <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 3 6 u`; it sent nothing |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| media-record <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 3 7 u`; it sent nothing |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| lower-volume <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 3 8 u`; it sent nothing |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| raise-volume <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 3 9 u`; it sent nothing |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| mute-volume <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 4 0 u`; it sent nothing |  | [2026-12-20T094007Z-d7f9](../xterm/pairs/2026-12-20T094007Z-d7f9.tar.zst) |
| f13 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 7 6 u`; it sent `ESC [ 2 5 ~` |  | [2026-12-19T093601Z-b602](../xterm/pairs/2026-12-19T093601Z-b602.tar.zst) |
| f24 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 8 7 u`; it sent `ESC [ 4 5 ~` |  | [2026-12-19T093601Z-b602](../xterm/pairs/2026-12-19T093601Z-b602.tar.zst) |
| f35 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 9 8 u`; it sent `ESC [ 5 6 ~` |  | [2026-12-19T093601Z-b602](../xterm/pairs/2026-12-19T093601Z-b602.tar.zst) |
| media-play-pause <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 3 0 u`; it sent nothing |  | [2026-12-19T093601Z-b602](../xterm/pairs/2026-12-19T093601Z-b602.tar.zst) |
| [Keeping function-key endings distinct](../../library/kitty-keyboard-protocol/keyboard/functional-key-table/README.md) · scored <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 1 3 ~`; it sent `ESC O R` |  | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| demo <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 1 3 ~`; it sent `ESC O R` | <img src="../media/d9/d925e79828f2f70fa6b328988c84fd34f9eeb3386ce00139bab8d1674cc42b5d.png" alt="Captured terminal output" width="240"> | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| [Keeping main and alternate screen settings separate](../../library/kitty-keyboard-protocol/keyboard/independent-screen-stacks/README.md) · scored <sub>verified</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| demo <sub>verified</sub> | unsupported ×2 | no reply before the sentinel | <img src="../media/74/7403f70222a30f3819c7727cb48c3809f7141dc01265f498d8034a5eee2257a2.png" alt="Captured terminal output" width="240"> | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| [The number pad can report its own keys](../../library/kitty-keyboard-protocol/keyboard/keypad-distinct-identity/README.md) · demo <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 2 4 u`; it sent `ESC [ F` | <img src="../media/42/42fd78e957e9fd00bcb739327e5adc35a6dd39c4dbe330a3e9b7e8540369284f.png" alt="Captured terminal output" width="240"> | [2026-12-23T055646Z-0108](../xterm/pairs/2026-12-23T055646Z-0108.tar.zst) |
| kp-0 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 2 5 u`; it sent `ESC [ 2 ~` |  | [2026-12-23T055646Z-0108](../xterm/pairs/2026-12-23T055646Z-0108.tar.zst) |
| kp-1 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 2 4 u`; it sent `ESC [ F` |  | [2026-12-23T055646Z-0108](../xterm/pairs/2026-12-23T055646Z-0108.tar.zst) |
| kp-2 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 2 0 u`; it sent `ESC [ B` |  | [2026-12-23T055646Z-0108](../xterm/pairs/2026-12-23T055646Z-0108.tar.zst) |
| kp-3 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 2 2 u`; it sent `ESC [ 6 ~` |  | [2026-12-23T055646Z-0108](../xterm/pairs/2026-12-23T055646Z-0108.tar.zst) |
| kp-4 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 1 7 u`; it sent `ESC [ D` |  | [2026-12-23T055646Z-0108](../xterm/pairs/2026-12-23T055646Z-0108.tar.zst) |
| kp-5 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 5 7 4 0 4 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `5` |  | [2026-12-23T055646Z-0108](../xterm/pairs/2026-12-23T055646Z-0108.tar.zst) |
| kp-6 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 1 8 u`; it sent `ESC [ C` |  | [2026-12-23T055646Z-0108](../xterm/pairs/2026-12-23T055646Z-0108.tar.zst) |
| kp-7 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 2 3 u`; it sent `ESC [ H` |  | [2026-12-23T055646Z-0108](../xterm/pairs/2026-12-23T055646Z-0108.tar.zst) |
| kp-8 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 1 9 u`; it sent `ESC [ A` |  | [2026-12-23T055646Z-0108](../xterm/pairs/2026-12-23T055646Z-0108.tar.zst) |
| kp-9 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 2 1 u`; it sent `ESC [ 5 ~` |  | [2026-12-23T055646Z-0108](../xterm/pairs/2026-12-23T055646Z-0108.tar.zst) |
| kp-add <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 1 3 u`; it sent `+` |  | [2026-12-23T055646Z-0108](../xterm/pairs/2026-12-23T055646Z-0108.tar.zst) |
| kp-decimal <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 2 6 u`; it sent `ESC [ 3 ~` |  | [2026-12-23T055646Z-0108](../xterm/pairs/2026-12-23T055646Z-0108.tar.zst) |
| kp-divide <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 1 0 u`; it sent `/` |  | [2026-12-23T055646Z-0108](../xterm/pairs/2026-12-23T055646Z-0108.tar.zst) |
| kp-enter <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 1 4 u`; it sent `0x0D` |  | [2026-12-23T055646Z-0108](../xterm/pairs/2026-12-23T055646Z-0108.tar.zst) |
| kp-equal <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 1 5 u`; it sent `=` |  | [2026-12-23T055646Z-0108](../xterm/pairs/2026-12-23T055646Z-0108.tar.zst) |
| kp-multiply <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 1 1 u`; it sent `*` |  | [2026-12-23T055646Z-0108](../xterm/pairs/2026-12-23T055646Z-0108.tar.zst) |
| kp-separator <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 1 6 u`; it sent `,` |  | [2026-12-23T055646Z-0108](../xterm/pairs/2026-12-23T055646Z-0108.tar.zst) |
| kp-subtract <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 1 2 u`; it sent `-` |  | [2026-12-23T055646Z-0108](../xterm/pairs/2026-12-23T055646Z-0108.tar.zst) |
| [Traditional Enter, Escape and Tab bytes](../../library/kitty-keyboard-protocol/keyboard/legacy-c0-keys/README.md) · enter <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC 0x0D`; it sent nothing |  | [2026-12-20T094712Z-8d59](../xterm/pairs/2026-12-20T094712Z-8d59.tar.zst) |
| escape <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC ESC`; it sent `0xC2 0x9B` |  | [2026-12-20T094712Z-8d59](../xterm/pairs/2026-12-20T094712Z-8d59.tar.zst) |
| backspace <sub>draft</sub> | fail ×2 | expected the terminal to send `0x7F`; it sent `0x08` |  | [2026-12-20T094712Z-8d59](../xterm/pairs/2026-12-20T094712Z-8d59.tar.zst) |
| tab <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC 0x09`; it sent `0xC2 0x89` |  | [2026-12-20T094712Z-8d59](../xterm/pairs/2026-12-20T094712Z-8d59.tar.zst) |
| space <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC 0x20`; it sent `0xC2 0xA0` |  | [2026-12-20T094712Z-8d59](../xterm/pairs/2026-12-20T094712Z-8d59.tar.zst) |
| [Which bytes Control shortcuts send](../../library/kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map/README.md) · slash <sub>draft</sub> | pass ×2 | input bytes `0x1F [hex: 1F] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| digit-0 <sub>draft</sub> | pass ×2 | input bytes `0 [hex: 30] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| digit-1 <sub>draft</sub> | pass ×2 | input bytes `1 [hex: 31] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| digit-2 <sub>draft</sub> | pass ×2 | input bytes `0x00 [hex: 00] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| digit-3 <sub>draft</sub> | pass ×2 | input bytes `ESC [hex: 1B] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| digit-4 <sub>draft</sub> | pass ×2 | input bytes `0x1C [hex: 1C] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| digit-5 <sub>draft</sub> | pass ×2 | input bytes `0x1D [hex: 1D] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| digit-6 <sub>draft</sub> | pass ×2 | input bytes `0x1E [hex: 1E] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| digit-7 <sub>draft</sub> | pass ×2 | input bytes `0x1F [hex: 1F] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| digit-8 <sub>draft</sub> | pass ×2 | input bytes `0x7F [hex: 7F] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| digit-9 <sub>draft</sub> | pass ×2 | input bytes `9 [hex: 39] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| bracket-left <sub>draft</sub> | pass ×2 | input bytes `ESC [hex: 1B] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| backslash <sub>draft</sub> | pass ×2 | input bytes `0x1C [hex: 1C] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| bracket-right <sub>draft</sub> | pass ×2 | input bytes `0x1D [hex: 1D] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| question-mark <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 4 7 ; 6 u`; it sent `0x7F` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| at-sign <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 0 ; 6 u`; it sent `0x00` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| caret <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 4 ; 6 u`; it sent `0x1E` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| underscore <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 4 5 ; 6 u`; it sent `0x1F` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| tilde <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 9 6 ; 6 u`; it sent `0x1E` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| a <sub>draft</sub> | pass ×2 | input bytes `0x01 [hex: 01] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| b <sub>draft</sub> | pass ×2 | input bytes `0x02 [hex: 02] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| c <sub>draft</sub> | pass ×2 | input bytes `0x03 [hex: 03] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| d <sub>draft</sub> | pass ×2 | input bytes `0x04 [hex: 04] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| e <sub>draft</sub> | pass ×2 | input bytes `0x05 [hex: 05] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| f <sub>draft</sub> | pass ×2 | input bytes `0x06 [hex: 06] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| g <sub>draft</sub> | pass ×2 | input bytes `0x07 [hex: 07] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| h <sub>draft</sub> | pass ×2 | input bytes `0x08 [hex: 08] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| i <sub>draft</sub> | pass ×2 | input bytes `0x09 [hex: 09] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| j <sub>draft</sub> | pass ×2 | input bytes `0x0A [hex: 0A] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| k <sub>draft</sub> | pass ×2 | input bytes `0x0B [hex: 0B] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| l <sub>draft</sub> | pass ×2 | input bytes `0x0C [hex: 0C] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| m <sub>draft</sub> | pass ×2 | input bytes `0x0D [hex: 0D] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| n <sub>draft</sub> | pass ×2 | input bytes `0x0E [hex: 0E] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| o <sub>draft</sub> | pass ×2 | input bytes `0x0F [hex: 0F] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| p <sub>draft</sub> | pass ×2 | input bytes `0x10 [hex: 10] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| q <sub>draft</sub> | pass ×2 | input bytes `0x11 [hex: 11] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| r <sub>draft</sub> | pass ×2 | input bytes `0x12 [hex: 12] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| s <sub>draft</sub> | pass ×2 | input bytes `0x13 [hex: 13] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| t <sub>draft</sub> | pass ×2 | input bytes `0x14 [hex: 14] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| u <sub>draft</sub> | pass ×2 | input bytes `0x15 [hex: 15] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| v <sub>draft</sub> | pass ×2 | input bytes `0x16 [hex: 16] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| w <sub>draft</sub> | pass ×2 | input bytes `0x17 [hex: 17] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| x <sub>draft</sub> | pass ×2 | input bytes `0x18 [hex: 18] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| y <sub>draft</sub> | pass ×2 | input bytes `0x19 [hex: 19] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| z <sub>draft</sub> | pass ×2 | input bytes `0x1A [hex: 1A] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| space <sub>draft</sub> | pass ×2 | input bytes `0x00 [hex: 00] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| [Arrow keys in application mode](../../library/kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode/README.md) · up <sub>draft</sub> | pass ×2 | input bytes `ESC [ 1 ; 7 A [hex: 1B 5B 31 3B 37 41] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| down <sub>draft</sub> | pass ×2 | input bytes `ESC [ 1 ; 7 B [hex: 1B 5B 31 3B 37 42] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| left <sub>draft</sub> | pass ×2 | input bytes `ESC [ 1 ; 7 D [hex: 1B 5B 31 3B 37 44] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| right <sub>draft</sub> | pass ×2 | input bytes `ESC [ 1 ; 7 C [hex: 1B 5B 31 3B 37 43] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| home <sub>draft</sub> | pass ×2 | input bytes `ESC [ 1 ; 7 H [hex: 1B 5B 31 3B 37 48] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| end <sub>draft</sub> | pass ×2 | input bytes `ESC [ 1 ; 7 F [hex: 1B 5B 31 3B 37 46] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| [Keeping Enter usable with disambiguation](../../library/kitty-keyboard-protocol/keyboard/legacy-enter-exception/README.md) · scored <sub>verified</sub> | pass ×2 | input bytes `0x0D [hex: 0D] (gui)` |  | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| demo <sub>verified</sub> | pass ×2 | input bytes `0x0D [hex: 0D] (gui)` | <img src="../media/ad/ad2701996d280dcd443588f1bce727f04e367a48a6374c384dc683a09d144911.png" alt="Captured terminal output" width="240"> | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| [Arrow keys in normal mode](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys/README.md) · demo <sub>draft</sub> | pass ×2 | input bytes `ESC [ A [hex: 1B 5B 41] (gui)` | <img src="../media/be/be15d8d77bf90d25ebce83fb9409e6c363814c76b57dfdf86c04584aee482639.png" alt="Captured terminal output" width="240"> | [2026-12-23T055925Z-0b56](../xterm/pairs/2026-12-23T055925Z-0b56.tar.zst) |
| down <sub>draft</sub> | pass ×2 | input bytes `ESC [ 1 ; 7 B [hex: 1B 5B 31 3B 37 42] (gui)` |  | [2026-12-23T055925Z-0b56](../xterm/pairs/2026-12-23T055925Z-0b56.tar.zst) |
| end <sub>draft</sub> | pass ×2 | input bytes `ESC [ 1 ; 7 F [hex: 1B 5B 31 3B 37 46] (gui)` |  | [2026-12-23T055925Z-0b56](../xterm/pairs/2026-12-23T055925Z-0b56.tar.zst) |
| home <sub>draft</sub> | pass ×2 | input bytes `ESC [ 1 ; 7 H [hex: 1B 5B 31 3B 37 48] (gui)` |  | [2026-12-23T055925Z-0b56](../xterm/pairs/2026-12-23T055925Z-0b56.tar.zst) |
| left <sub>draft</sub> | pass ×2 | input bytes `ESC [ 1 ; 7 D [hex: 1B 5B 31 3B 37 44] (gui)` |  | [2026-12-23T055925Z-0b56](../xterm/pairs/2026-12-23T055925Z-0b56.tar.zst) |
| right <sub>draft</sub> | pass ×2 | input bytes `ESC [ 1 ; 7 C [hex: 1B 5B 31 3B 37 43] (gui)` |  | [2026-12-23T055925Z-0b56](../xterm/pairs/2026-12-23T055925Z-0b56.tar.zst) |
| up <sub>draft</sub> | pass ×2 | input bytes `ESC [ 1 ; 7 A [hex: 1B 5B 31 3B 37 41] (gui)` |  | [2026-12-23T055925Z-0b56](../xterm/pairs/2026-12-23T055925Z-0b56.tar.zst) |
| [Traditional editing-key reports](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys/README.md) · insert <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 2 ; 2 ~`; it sent nothing |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| delete <sub>draft</sub> | pass ×2 | input bytes `ESC [ 3 ; 7 ~ [hex: 1B 5B 33 3B 37 7E] (gui)` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| page-up <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 ; 2 ~`; it sent nothing |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| page-down <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 6 ; 2 ~`; it sent nothing |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| menu <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 ; 2 S`; it sent `ESC [ 2 9 ~` |  | [2026-12-20T095011Z-62a4](../xterm/pairs/2026-12-20T095011Z-62a4.tar.zst) |
| [Traditional function-key reports](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12/README.md) · f1 <sub>draft</sub> | pass ×2 | input bytes `ESC [ 1 ; 7 P [hex: 1B 5B 31 3B 37 50] (gui)` |  | [2026-12-23T055925Z-0b56](../xterm/pairs/2026-12-23T055925Z-0b56.tar.zst) |
| f10 <sub>draft</sub> | pass ×2 | input bytes `ESC [ 2 1 ; 7 ~ [hex: 1B 5B 32 31 3B 37 7E] (gui)` |  | [2026-12-23T055925Z-0b56](../xterm/pairs/2026-12-23T055925Z-0b56.tar.zst) |
| f11 <sub>draft</sub> | pass ×2 | input bytes `ESC [ 2 3 ; 7 ~ [hex: 1B 5B 32 33 3B 37 7E] (gui)` |  | [2026-12-23T055925Z-0b56](../xterm/pairs/2026-12-23T055925Z-0b56.tar.zst) |
| f12 <sub>draft</sub> | pass ×2 | input bytes `ESC [ 2 4 ; 7 ~ [hex: 1B 5B 32 34 3B 37 7E] (gui)` |  | [2026-12-23T055925Z-0b56](../xterm/pairs/2026-12-23T055925Z-0b56.tar.zst) |
| f2 <sub>draft</sub> | pass ×2 | input bytes `ESC [ 1 ; 7 Q [hex: 1B 5B 31 3B 37 51] (gui)` |  | [2026-12-23T055925Z-0b56](../xterm/pairs/2026-12-23T055925Z-0b56.tar.zst) |
| f4 <sub>draft</sub> | pass ×2 | input bytes `ESC [ 1 ; 7 S [hex: 1B 5B 31 3B 37 53] (gui)` |  | [2026-12-23T055925Z-0b56](../xterm/pairs/2026-12-23T055925Z-0b56.tar.zst) |
| f5 <sub>draft</sub> | pass ×2 | input bytes `ESC [ 1 5 ; 7 ~ [hex: 1B 5B 31 35 3B 37 7E] (gui)` |  | [2026-12-23T055925Z-0b56](../xterm/pairs/2026-12-23T055925Z-0b56.tar.zst) |
| f6 <sub>draft</sub> | pass ×2 | input bytes `ESC [ 1 7 ; 7 ~ [hex: 1B 5B 31 37 3B 37 7E] (gui)` |  | [2026-12-23T055925Z-0b56](../xterm/pairs/2026-12-23T055925Z-0b56.tar.zst) |
| f7 <sub>draft</sub> | pass ×2 | input bytes `ESC [ 1 8 ; 7 ~ [hex: 1B 5B 31 38 3B 37 7E] (gui)` |  | [2026-12-23T055925Z-0b56](../xterm/pairs/2026-12-23T055925Z-0b56.tar.zst) |
| f8 <sub>draft</sub> | pass ×2 | input bytes `ESC [ 1 9 ; 7 ~ [hex: 1B 5B 31 39 3B 37 7E] (gui)` |  | [2026-12-23T055925Z-0b56](../xterm/pairs/2026-12-23T055925Z-0b56.tar.zst) |
| f9 <sub>draft</sub> | pass ×2 | input bytes `ESC [ 2 0 ; 7 ~ [hex: 1B 5B 32 30 3B 37 7E] (gui)` |  | [2026-12-23T055925Z-0b56](../xterm/pairs/2026-12-23T055925Z-0b56.tar.zst) |
| f3 <sub>draft</sub> | unobservable ×2 | input bytes `(input unavailable: No pinned terminfo bytes for this key chord) [hex: 1B 5B 31 3B 37 52] (gui)` |  | [2026-12-20T095819Z-e560](../xterm/pairs/2026-12-20T095819Z-e560.tar.zst) |
| [Typing with the keypad in legacy mode](../../library/kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence/README.md) · demo <sub>draft</sub> | pass ×2 | input bytes `4 [hex: 34] (gui)` | <img src="../media/b4/b477c3cab589de4c768ab6365b9bb2575795db79c61a36c5ccc919c2481e5e82.png" alt="Captured terminal output" width="240"> | [2026-12-23T060229Z-dea6](../xterm/pairs/2026-12-23T060229Z-dea6.tar.zst) |
| kp-0 <sub>draft</sub> | pass ×2 | input bytes `0 [hex: 30] (gui)` |  | [2026-12-23T060229Z-dea6](../xterm/pairs/2026-12-23T060229Z-dea6.tar.zst) |
| kp-1 <sub>draft</sub> | pass ×2 | input bytes `1 [hex: 31] (gui)` |  | [2026-12-23T060229Z-dea6](../xterm/pairs/2026-12-23T060229Z-dea6.tar.zst) |
| kp-2 <sub>draft</sub> | pass ×2 | input bytes `2 [hex: 32] (gui)` |  | [2026-12-23T060229Z-dea6](../xterm/pairs/2026-12-23T060229Z-dea6.tar.zst) |
| kp-3 <sub>draft</sub> | pass ×2 | input bytes `3 [hex: 33] (gui)` |  | [2026-12-23T060229Z-dea6](../xterm/pairs/2026-12-23T060229Z-dea6.tar.zst) |
| kp-4 <sub>draft</sub> | pass ×2 | input bytes `4 [hex: 34] (gui)` |  | [2026-12-23T060229Z-dea6](../xterm/pairs/2026-12-23T060229Z-dea6.tar.zst) |
| kp-5 <sub>draft</sub> | pass ×2 | input bytes `5 [hex: 35] (gui)` |  | [2026-12-23T060229Z-dea6](../xterm/pairs/2026-12-23T060229Z-dea6.tar.zst) |
| kp-6 <sub>draft</sub> | pass ×2 | input bytes `6 [hex: 36] (gui)` |  | [2026-12-23T060229Z-dea6](../xterm/pairs/2026-12-23T060229Z-dea6.tar.zst) |
| kp-7 <sub>draft</sub> | pass ×2 | input bytes `7 [hex: 37] (gui)` |  | [2026-12-23T060229Z-dea6](../xterm/pairs/2026-12-23T060229Z-dea6.tar.zst) |
| kp-8 <sub>draft</sub> | pass ×2 | input bytes `8 [hex: 38] (gui)` |  | [2026-12-23T060229Z-dea6](../xterm/pairs/2026-12-23T060229Z-dea6.tar.zst) |
| kp-9 <sub>draft</sub> | pass ×2 | input bytes `9 [hex: 39] (gui)` |  | [2026-12-23T060229Z-dea6](../xterm/pairs/2026-12-23T060229Z-dea6.tar.zst) |
| kp-add <sub>draft</sub> | pass ×2 | input bytes `+ [hex: 2B] (gui)` |  | [2026-12-23T060229Z-dea6](../xterm/pairs/2026-12-23T060229Z-dea6.tar.zst) |
| kp-decimal <sub>draft</sub> | pass ×2 | input bytes `. [hex: 2E] (gui)` |  | [2026-12-23T060229Z-dea6](../xterm/pairs/2026-12-23T060229Z-dea6.tar.zst) |
| kp-divide <sub>draft</sub> | pass ×2 | input bytes `/ [hex: 2F] (gui)` |  | [2026-12-23T060229Z-dea6](../xterm/pairs/2026-12-23T060229Z-dea6.tar.zst) |
| kp-enter <sub>draft</sub> | pass ×2 | input bytes `0x0D [hex: 0D] (gui)` |  | [2026-12-23T060229Z-dea6](../xterm/pairs/2026-12-23T060229Z-dea6.tar.zst) |
| kp-equal <sub>draft</sub> | pass ×2 | input bytes `= [hex: 3D] (gui)` |  | [2026-12-23T060229Z-dea6](../xterm/pairs/2026-12-23T060229Z-dea6.tar.zst) |
| kp-multiply <sub>draft</sub> | pass ×2 | input bytes `* [hex: 2A] (gui)` |  | [2026-12-23T060229Z-dea6](../xterm/pairs/2026-12-23T060229Z-dea6.tar.zst) |
| kp-separator <sub>draft</sub> | pass ×2 | input bytes `, [hex: 2C] (gui)` |  | [2026-12-23T060229Z-dea6](../xterm/pairs/2026-12-23T060229Z-dea6.tar.zst) |
| kp-subtract <sub>draft</sub> | pass ×2 | input bytes `- [hex: 2D] (gui)` |  | [2026-12-23T060229Z-dea6](../xterm/pairs/2026-12-23T060229Z-dea6.tar.zst) |
| [Traditional shortcuts on printable keys](../../library/kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix/README.md) · a <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC a`; it sent `0xC3 0xA1` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| b <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC b`; it sent `0xC3 0xA2` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| c <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC c`; it sent `0xC3 0xA3` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| d <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC d`; it sent `0xC3 0xA4` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| e <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC e`; it sent `0xC3 0xA5` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| f <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC f`; it sent `0xC3 0xA6` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| g <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC g`; it sent `0xC3 0xA7` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| h <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC h`; it sent `0xC3 0xA8` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| i <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC i`; it sent `0xC3 0xA9` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| j <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC j`; it sent `0xC3 0xAA` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| k <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC k`; it sent `0xC3 0xAB` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| l <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC l`; it sent `0xC3 0xAC` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| m <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC m`; it sent `0xC3 0xAD` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| n <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC n`; it sent `0xC3 0xAE` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| o <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC o`; it sent `0xC3 0xAF` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| p <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC p`; it sent `0xC3 0xB0` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| q <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC q`; it sent `0xC3 0xB1` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| r <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC r`; it sent `0xC3 0xB2` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| s <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC s`; it sent `0xC3 0xB3` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| t <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC t`; it sent `0xC3 0xB4` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| u <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC u`; it sent `0xC3 0xB5` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| v <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC v`; it sent `0xC3 0xB6` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| w <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC w`; it sent `0xC3 0xB7` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| x <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC x`; it sent `0xC3 0xB8` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| y <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC y`; it sent `0xC3 0xB9` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| z <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC z`; it sent `0xC3 0xBA` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| digit-0 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC 0`; it sent `0xC2 0xB0` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| digit-1 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC 1`; it sent `0xC2 0xB1` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| digit-2 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC 2`; it sent `0xC2 0xB2` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| digit-3 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC 3`; it sent `0xC2 0xB3` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| digit-4 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC 4`; it sent `0xC2 0xB4` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| digit-5 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC 5`; it sent `0xC2 0xB5` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| digit-6 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC 6`; it sent `0xC2 0xB6` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| digit-7 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC 7`; it sent `0xC2 0xB7` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| digit-8 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC 8`; it sent `0xC2 0xB8` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| digit-9 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC 9`; it sent `0xC2 0xB9` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| grave <sub>draft</sub> | fail ×2 | expected the terminal to send ``ESC ```; it sent `0xC3 0xA0` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| minus <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC -`; it sent `0xC2 0xAD` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| equal <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC =`; it sent `0xC2 0xBD` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| bracket-left <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [`; it sent `0xC3 0x9B` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| bracket-right <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC ]`; it sent `0xC3 0x9D` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| backslash <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC \\`; it sent `0xC3 0x9C` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| semicolon <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC ;`; it sent `0xC2 0xBB` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| apostrophe <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC '`; it sent `0xC2 0xA7` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| comma <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC ,`; it sent `0xC2 0xAC` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| period <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC .`; it sent `0xC2 0xAE` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| slash <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC /`; it sent `0xC2 0xAF` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| [Caps Lock and Num Lock in key reports](../../library/kitty-keyboard-protocol/keyboard/lock-modifier-bits/README.md) · caps-lock <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 9 7 u`; it sent `a` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| num-lock <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 9 7 u`; it sent `a` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| caps-lock-and-num-lock <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 9 7 u`; it sent `a` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| [When a modifier reports itself](../../library/kitty-keyboard-protocol/keyboard/modifier-as-key/README.md) · both-control-keys <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 4 2 ; 5 u + ESC [ 5 7 4 4 8 ; 5 u + ESC [ 5 7 4 4 8 ; 5 : 3 u + ESC [ 5 7 4 4 2 ; 1 : 3 u` or `ESC [ 5 7 4 4 2 ; 5 u + ESC [ 5 7 4 4 8 ; 5 : 1 u + ESC [ 5 7 4 4 8 ; 5 : 3 u + ESC [ 5 7 4 4 2 ; 1 : 3 u` or `ESC [ 5 7 4 4 2 ; 5 : 1 u + ESC [ 5 7 4 4 8 ; 5 u + ESC [ 5 7 4 4 8 ; 5 : 3 u + ESC [ 5 7 4 4 2 ; 1 : 3 u` or `ESC [ 5 7 4 4 2 ; 5 : 1 u + ESC [ 5 7 4 4 8 ; 5 : 1 u + ESC [ 5 7 4 4 8 ; 5 : 3 u + ESC [ 5 7 4 4 2 ; 1 : 3 u`; it sent nothing |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| shift-left <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 4 1 ; 2 u`; it sent nothing |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| shift-right <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 4 7 ; 2 u`; it sent nothing |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| control-left <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 4 2 ; 5 u`; it sent nothing |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| control-right <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 4 8 ; 5 u`; it sent nothing |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| alt-left <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 4 3 ; 3 u`; it sent nothing |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| alt-right <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 4 9 ; 3 u`; it sent nothing |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| super-left <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 4 4 ; 9 u`; it sent nothing |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| super-right <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 5 0 ; 9 u`; it sent nothing |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| hyper-right <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 5 1 ; 1 7 u`; it sent nothing |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| meta-right <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 5 2 ; 3 3 u`; it sent nothing |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| iso-level3-shift <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 5 3 u`; it sent nothing |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| iso-level5-shift <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 5 4 u`; it sent nothing |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| scroll-lock <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 5 9 u`; it sent nothing |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| hyper-left <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 4 5 ; 1 7 u`; it sent nothing |  | [2026-12-19T093601Z-b602](../xterm/pairs/2026-12-19T093601Z-b602.tar.zst) |
| meta-left <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 4 6 ; 3 3 u`; it sent nothing |  | [2026-12-19T093601Z-b602](../xterm/pairs/2026-12-19T093601Z-b602.tar.zst) |
| [Combining Shift and Control in a key report](../../library/kitty-keyboard-protocol/keyboard/modifier-mask/README.md) · scored <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 1 0 5 ; 6 u`; it sent `0x09` |  | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| demo <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 1 0 5 ; 6 u`; it sent `0x09` | <img src="../media/87/878e9422989baf8b8d7a896d23d5afdc4d0b1871e39c647f5d78a96564b22889.png" alt="Captured terminal output" width="240"> | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| [Restoring several saved settings at once](../../library/kitty-keyboard-protocol/keyboard/multi-pop/README.md) · scored <sub>verified</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| demo <sub>verified</sub> | unsupported ×2 | no reply before the sentinel | <img src="../media/9d/9d134742f2c216ff9e58af88bbddab46c2e6f7211b40c4e1261fc0bda7f905e7.png" alt="Captured terminal output" width="240"> | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| [Restoring nested keyboard settings in order](../../library/kitty-keyboard-protocol/keyboard/nested-stack/README.md) · scored <sub>verified</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| demo <sub>verified</sub> | unsupported ×2 | no reply before the sentinel | <img src="../media/e3/e31f2cb139a75083680b732d8022b7c01d9b342f07cf2d8016b9ceeab0b8729d.png" alt="Captured terminal output" width="240"> | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| [Adding keyboard settings without clearing others](../../library/kitty-keyboard-protocol/keyboard/or-flags/README.md) · scored <sub>verified</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| demo <sub>verified</sub> | unsupported ×2 | no reply before the sentinel | <img src="../media/b0/b090f9db07e50294b07eca08dd4802f9f5a5f5e147eb8a78e005d1e8e8071001.png" alt="Captured terminal output" width="240"> | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| [Restoring one saved keyboard setting](../../library/kitty-keyboard-protocol/keyboard/pop-default-one/README.md) · scored <sub>verified</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| demo <sub>verified</sub> | unsupported ×2 | no reply before the sentinel | <img src="../media/55/5573a780bcc9775d6d261f421dc5b0f5bba1ede86facffbacd74a0b4aa4b1f96.png" alt="Captured terminal output" width="240"> | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| [Saving settings with a temporary empty mask](../../library/kitty-keyboard-protocol/keyboard/push-default-zero/README.md) · scored <sub>verified</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| demo <sub>verified</sub> | unsupported ×2 | no reply before the sentinel | <img src="../media/f5/f554ab630b12561cd4e8e868af298c27c696c49616771362e87cf89c811bea1f.png" alt="Captured terminal output" width="240"> | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| [Reading the current keyboard settings](../../library/kitty-keyboard-protocol/keyboard/query-current-flags/README.md) · scored <sub>verified</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| demo <sub>verified</sub> | unsupported ×2 | no reply before the sentinel | <img src="../media/79/792d87918d092c213824b33b095f226596d6aaa2122dc3580789e5e1554dcf2e.png" alt="Captured terminal output" width="240"> | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| [Reporting when Escape is released](../../library/kitty-keyboard-protocol/keyboard/release-event/README.md) · scored <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 2 7 u + ESC [ 2 7 ; 1 : 3 u` or `ESC [ 2 7 ; 1 : 1 u + ESC [ 2 7 ; 1 : 3 u`; it sent `ESC` |  | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| demo <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 2 7 u + ESC [ 2 7 ; 1 : 3 u` or `ESC [ 2 7 ; 1 : 1 u + ESC [ 2 7 ; 1 : 3 u`; it sent `ESC` | <img src="../media/3e/3e1ec00d343c325e5e3588912588fa2ec232f9765ee0551bf065ad53bc8553b5.png" alt="Captured terminal output" width="240"> | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| [Distinguishing a repeated key from its first press](../../library/kitty-keyboard-protocol/keyboard/repeat-event/README.md) · scored <sub>draft</sub> | unobservable ×2 | input bytes `(input unavailable: Controller action capability :KEY-REPEAT is unavailable) (gui)` |  | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| demo <sub>draft</sub> | unobservable ×2 | input bytes `(input unavailable: Controller action capability :KEY-REPEAT is unavailable) (gui)` | <img src="../media/fb/fba4fbb1aa241696d89896d8bbb60eae28f40d644ffee9c4b66e3c9d7153ba67.png" alt="Captured terminal output" width="240"> | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| [Replacing keyboard settings](../../library/kitty-keyboard-protocol/keyboard/replace-flags/README.md) · scored <sub>verified</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| demo <sub>verified</sub> | unsupported ×2 | no reply before the sentinel | <img src="../media/f4/f43bcf09f22869aa05d6b1c3374ff99531f2b08b78ecdfc194cb158eb9922495.png" alt="Captured terminal output" width="240"> | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| [How Shift changes a shortcut report](../../library/kitty-keyboard-protocol/keyboard/shifted-alternate-key/README.md) · i <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 1 0 5 : : 1 0 5 ; 5 u` or `ESC [ 1 0 5 ; 5 u`; it sent `0x09` |  | [2026-12-20T100246Z-c0ee](../xterm/pairs/2026-12-20T100246Z-c0ee.tar.zst) |
| [Resetting settings after popping past saved levels](../../library/kitty-keyboard-protocol/keyboard/stack-underflow/README.md) · scored <sub>verified</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| demo <sub>verified</sub> | unsupported ×2 | no reply before the sentinel | <img src="../media/d8/d8b98a85f10011d94794cce95dff84abcd06fda4853f4bdb7737cfdd25a2bcff.png" alt="Captured terminal output" width="240"> | [2026-11-17T032113Z-1752](../xterm/pairs/2026-11-17T032113Z-1752.tar.zst) |
| [Separate bits for Super, Hyper and Meta](../../library/kitty-keyboard-protocol/keyboard/super-hyper-meta-mask/README.md) · super <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 9 7 u`; it sent `a` |  | [2026-12-20T101117Z-4da7](../xterm/pairs/2026-12-20T101117Z-4da7.tar.zst) |
| hyper <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 9 7 u`; it sent `a` |  | [2026-12-20T101117Z-4da7](../xterm/pairs/2026-12-20T101117Z-4da7.tar.zst) |
| meta <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 9 7 u`; it sent `a` |  | [2026-12-20T101117Z-4da7](../xterm/pairs/2026-12-20T101117Z-4da7.tar.zst) |
| super-and-hyper-and-meta <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 9 7 u`; it sent `a` |  | [2026-12-20T101117Z-4da7](../xterm/pairs/2026-12-20T101117Z-4da7.tar.zst) |
