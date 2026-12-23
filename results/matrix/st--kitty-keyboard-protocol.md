# st--kitty-keyboard-protocol

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Reporting a letter as a key rather than text](../../library/kitty-keyboard-protocol/keyboard/all-keys-as-escape/README.md) · scored <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 9 7 u`; it sent `a` |  | [2026-11-17T102644Z-086b](../st/pairs/2026-11-17T102644Z-086b.tar.zst) |
| demo <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 9 7 u`; it sent `a` | <img src="../media/6e/6e209e0a17834db4a0bb9d9ddb79fcd9700e32d6603f266973384cfc56e7329e.png" alt="Captured terminal output" width="240"> | [2026-11-16T214754Z-a7a9](../st/pairs/2026-11-16T214754Z-a7a9.tar.zst) |
| [Including a shifted shortcut identity](../../library/kitty-keyboard-protocol/keyboard/alternate-key-identity/README.md) · scored <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 1 0 5 ; 6 u` or `ESC [ 1 0 5 : 7 3 ; 6 u` or `ESC [ 1 0 5 : 7 3 : 1 0 5 ; 6 u` or `ESC [ 1 0 5 : : 1 0 5 ; 6 u`; it sent `0x09` |  | [2026-11-16T214910Z-0f74](../st/pairs/2026-11-16T214910Z-0f74.tar.zst) |
| demo <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 1 0 5 ; 6 u` or `ESC [ 1 0 5 : 7 3 ; 6 u` or `ESC [ 1 0 5 : 7 3 : 1 0 5 ; 6 u` or `ESC [ 1 0 5 : : 1 0 5 ; 6 u`; it sent `0x09` | <img src="../media/5c/5cd008651f369903e8bbbfe673f2b12d6f3a2f997f292fd8cc95cfa927148ea8.png" alt="Captured terminal output" width="240"> | [2026-11-16T214848Z-3e1d](../st/pairs/2026-11-16T214848Z-3e1d.tar.zst) |
| [Including the typed letter inside a key report](../../library/kitty-keyboard-protocol/keyboard/associated-text/README.md) · demo <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 9 7 ; ; 9 7 u` or `ESC [ 9 7 ; 1 ; 9 7 u`; it sent `a` | <img src="../media/e1/e16fd40b34b4070c411dc6efee0cbfb91eebf583cec8c05b6b78d292d4f7825f.png" alt="Captured terminal output" width="240"> | [2026-11-16T214822Z-ace8](../st/pairs/2026-11-16T214822Z-ace8.tar.zst) |
| scored <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 9 7 ; ; 9 7 u` or `ESC [ 9 7 ; 1 ; 9 7 u`; it sent `a` |  | [2026-11-16T214706Z-4a78](../st/pairs/2026-11-16T214706Z-4a78.tar.zst) |
| [A shortcut can report its US key position](../../library/kitty-keyboard-protocol/keyboard/base-layout-alternate-key/README.md) · y <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 1 2 1 : : 1 2 1 ; 5 u` or `ESC [ 1 2 1 ; 5 u`; it sent `0x19` |  | [2026-12-20T134709Z-378b](../st/pairs/2026-12-20T134709Z-378b.tar.zst) |
| [Turning off selected keyboard settings](../../library/kitty-keyboard-protocol/keyboard/clear-selected-flags/README.md) · scored <sub>verified</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-11-16T214936Z-8872](../st/pairs/2026-11-16T214936Z-8872.tar.zst) |
| demo <sub>verified</sub> | unsupported ×2 | no reply before the sentinel | <img src="../media/80/808219eccd08fcea65ef9d2c39a89f8b800aeb5f6fb46e98cae7845a13f2fd55.png" alt="Captured terminal output" width="240"> | [2026-11-16T214916Z-f90a](../st/pairs/2026-11-16T214916Z-f90a.tar.zst) |
| [Distinguishing shortcuts from typed text](../../library/kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords/README.md) · escape <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 2 7 u`; it sent `ESC` |  | [2026-12-20T134709Z-378b](../st/pairs/2026-12-20T134709Z-378b.tar.zst) |
| i <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 1 0 5 ; 3 u`; it sent `ESC i` |  | [2026-12-20T134709Z-378b](../st/pairs/2026-12-20T134709Z-378b.tar.zst) |
| semicolon <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 5 9 ; 5 u`; it sent `;` |  | [2026-12-20T134709Z-378b](../st/pairs/2026-12-20T134709Z-378b.tar.zst) |
| digit-3 <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 5 1 ; 5 u`; it sent `ESC` |  | [2026-12-20T134709Z-378b](../st/pairs/2026-12-20T134709Z-378b.tar.zst) |
| space <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 3 2 ; 5 u`; it sent `0x00` |  | [2026-12-20T134709Z-378b](../st/pairs/2026-12-20T134709Z-378b.tar.zst) |
| enter <sub>verified</sub> | pass ×2 | input bytes `0x0D [hex: 0D] (gui)` |  | [2026-12-20T134709Z-378b](../st/pairs/2026-12-20T134709Z-378b.tar.zst) |
| tab <sub>verified</sub> | pass ×2 | input bytes `0x09 [hex: 09] (gui)` |  | [2026-12-20T134709Z-378b](../st/pairs/2026-12-20T134709Z-378b.tar.zst) |
| backspace <sub>verified</sub> | pass ×2 | input bytes `0x7F [hex: 7F] (gui)` |  | [2026-12-20T134709Z-378b](../st/pairs/2026-12-20T134709Z-378b.tar.zst) |
| [Telling Control-I apart from Tab](../../library/kitty-keyboard-protocol/keyboard/disambiguated-control-i/README.md) · demo <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 1 0 5 ; 5 u`; it sent `0x09` | <img src="../media/6f/6f0fc60b462d6452d0843e0a1eb76f4954ab9923513feb68aca3b0fd34eccb2e.png" alt="Captured terminal output" width="240"> | [2026-11-16T214849Z-458f](../st/pairs/2026-11-16T214849Z-458f.tar.zst) |
| scored <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 1 0 5 ; 5 u`; it sent `0x09` |  | [2026-11-16T214734Z-bf05](../st/pairs/2026-11-16T214734Z-bf05.tar.zst) |
| [Telling Escape apart from the start of a command](../../library/kitty-keyboard-protocol/keyboard/disambiguated-escape/README.md) · scored <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 2 7 u`; it sent `ESC` |  | [2026-11-16T215002Z-5dcd](../st/pairs/2026-11-16T215002Z-5dcd.tar.zst) |
| demo <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 2 7 u`; it sent `ESC` | <img src="../media/01/0116661a1ccb753de53c02e82003dfe80fc40e8704cd081aa458c50ec2516d52.png" alt="Captured terminal output" width="240"> | [2026-11-16T214943Z-9dc0](../st/pairs/2026-11-16T214943Z-9dc0.tar.zst) |
| [When Enter, Tab and Backspace report releases](../../library/kitty-keyboard-protocol/keyboard/editing-key-release-gated/README.md) · enter <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 1 3 u`; it sent `0x0D` |  | [2026-12-20T134709Z-378b](../st/pairs/2026-12-20T134709Z-378b.tar.zst) |
| tab <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 9 u`; it sent `0x09` |  | [2026-12-20T134709Z-378b](../st/pairs/2026-12-20T134709Z-378b.tar.zst) |
| backspace <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 1 2 7 u`; it sent `0x7F` |  | [2026-12-20T134709Z-378b](../st/pairs/2026-12-20T134709Z-378b.tar.zst) |
| [Codes for keys that do not type text](../../library/kitty-keyboard-protocol/keyboard/functional-key-codes/README.md) · escape <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 2 7 u`; it sent `ESC` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| enter <sub>draft</sub> | pass ×2 | input bytes `0x0D [hex: 0D] (gui)` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| tab <sub>draft</sub> | pass ×2 | input bytes `0x09 [hex: 09] (gui)` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| backspace <sub>draft</sub> | pass ×2 | input bytes `0x7F [hex: 7F] (gui)` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| insert <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 2 ~`; it sent `ESC [ 4 h` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| delete <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 3 ~`; it sent `ESC [ P` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| page-up <sub>draft</sub> | pass ×2 | input bytes `ESC [ 5 ~ [hex: 1B 5B 35 7E] (gui)` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| page-down <sub>draft</sub> | pass ×2 | input bytes `ESC [ 6 ~ [hex: 1B 5B 36 7E] (gui)` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| up <sub>draft</sub> | pass ×2 | input bytes `ESC [ A [hex: 1B 5B 41] (gui)` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| down <sub>draft</sub> | pass ×2 | input bytes `ESC [ B [hex: 1B 5B 42] (gui)` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| right <sub>draft</sub> | pass ×2 | input bytes `ESC [ C [hex: 1B 5B 43] (gui)` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| left <sub>draft</sub> | pass ×2 | input bytes `ESC [ D [hex: 1B 5B 44] (gui)` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| home <sub>draft</sub> | pass ×2 | input bytes `ESC [ H [hex: 1B 5B 48] (gui)` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| end <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ F` or `ESC [ 8 ~`; it sent `ESC [ 4 ~` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| print-screen <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 6 1 u`; it sent nothing |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| pause <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 6 2 u`; it sent nothing |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| menu <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 6 3 u`; it sent nothing |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f1 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ P` or `ESC [ 1 1 ~`; it sent `ESC O P` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f2 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ Q` or `ESC [ 1 2 ~`; it sent `ESC O Q` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f3 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 3 ~`; it sent `ESC O R` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f4 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ S` or `ESC [ 1 4 ~`; it sent `ESC O S` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f5 <sub>draft</sub> | pass ×2 | input bytes `ESC [ 1 5 ~ [hex: 1B 5B 31 35 7E] (gui)` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f6 <sub>draft</sub> | pass ×2 | input bytes `ESC [ 1 7 ~ [hex: 1B 5B 31 37 7E] (gui)` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f7 <sub>draft</sub> | pass ×2 | input bytes `ESC [ 1 8 ~ [hex: 1B 5B 31 38 7E] (gui)` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f8 <sub>draft</sub> | pass ×2 | input bytes `ESC [ 1 9 ~ [hex: 1B 5B 31 39 7E] (gui)` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f9 <sub>draft</sub> | pass ×2 | input bytes `ESC [ 2 0 ~ [hex: 1B 5B 32 30 7E] (gui)` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f10 <sub>draft</sub> | pass ×2 | input bytes `ESC [ 2 1 ~ [hex: 1B 5B 32 31 7E] (gui)` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f11 <sub>draft</sub> | pass ×2 | input bytes `ESC [ 2 3 ~ [hex: 1B 5B 32 33 7E] (gui)` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f12 <sub>draft</sub> | pass ×2 | input bytes `ESC [ 2 4 ~ [hex: 1B 5B 32 34 7E] (gui)` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f13 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 7 6 u`; it sent `ESC [ 1 ; 2 P` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f14 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 7 7 u`; it sent `ESC [ 1 ; 2 Q` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f15 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 7 8 u`; it sent `ESC [ 1 ; 2 R` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f16 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 7 9 u`; it sent `ESC [ 1 ; 2 S` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f17 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 8 0 u`; it sent `ESC [ 1 5 ; 2 ~` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f18 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 8 1 u`; it sent `ESC [ 1 7 ; 2 ~` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f19 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 8 2 u`; it sent `ESC [ 1 8 ; 2 ~` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f20 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 8 3 u`; it sent `ESC [ 1 9 ; 2 ~` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f21 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 8 4 u`; it sent `ESC [ 2 0 ; 2 ~` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f22 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 8 5 u`; it sent `ESC [ 2 1 ; 2 ~` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f23 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 8 6 u`; it sent `ESC [ 2 3 ; 2 ~` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f24 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 8 7 u`; it sent `ESC [ 2 4 ; 2 ~` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f25 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 8 8 u`; it sent `ESC [ 1 ; 5 P` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f26 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 8 9 u`; it sent `ESC [ 1 ; 5 Q` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f27 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 9 0 u`; it sent `ESC [ 1 ; 5 R` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f28 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 9 1 u`; it sent `ESC [ 1 ; 5 S` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f29 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 9 2 u`; it sent `ESC [ 1 5 ; 5 ~` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f30 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 9 3 u`; it sent `ESC [ 1 7 ; 5 ~` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f31 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 9 4 u`; it sent `ESC [ 1 8 ; 5 ~` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f32 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 9 5 u`; it sent `ESC [ 1 9 ; 5 ~` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f33 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 9 6 u`; it sent `ESC [ 2 0 ; 5 ~` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f34 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 9 7 u`; it sent `ESC [ 2 1 ; 5 ~` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| f35 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 9 8 u`; it sent `ESC [ 2 3 ; 5 ~` |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| media-play <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 2 8 u`; it sent nothing |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| media-pause <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 2 9 u`; it sent nothing |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| media-play-pause <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 3 0 u`; it sent nothing |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| media-stop <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 3 2 u`; it sent nothing |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| media-fast-forward <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 3 3 u`; it sent nothing |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| media-rewind <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 3 4 u`; it sent nothing |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| media-track-next <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 3 5 u`; it sent nothing |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| media-track-previous <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 3 6 u`; it sent nothing |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| media-record <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 3 7 u`; it sent nothing |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| lower-volume <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 3 8 u`; it sent nothing |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| raise-volume <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 3 9 u`; it sent nothing |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| mute-volume <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 4 0 u`; it sent nothing |  | [2026-12-20T134844Z-4a4b](../st/pairs/2026-12-20T134844Z-4a4b.tar.zst) |
| [Keeping function-key endings distinct](../../library/kitty-keyboard-protocol/keyboard/functional-key-table/README.md) · scored <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 1 3 ~`; it sent `ESC O R` |  | [2026-11-17T102108Z-6af8](../st/pairs/2026-11-17T102108Z-6af8.tar.zst) |
| demo <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 1 3 ~`; it sent `ESC O R` | <img src="../media/ca/cafdb50d5a1e7fc830f1ff7785cc7deb372ee825cadf475560a575c34ac6eaa3.png" alt="Captured terminal output" width="240"> | [2026-11-16T214917Z-7b3d](../st/pairs/2026-11-16T214917Z-7b3d.tar.zst) |
| [Keeping main and alternate screen settings separate](../../library/kitty-keyboard-protocol/keyboard/independent-screen-stacks/README.md) · scored <sub>verified</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-11-16T215027Z-0a9b](../st/pairs/2026-11-16T215027Z-0a9b.tar.zst) |
| demo <sub>verified</sub> | unsupported ×2 | no reply before the sentinel | <img src="../media/84/8432068478958504b1169eb36a484e2b0e2e1e1e9e73a8587aecb2124fe95f7f.png" alt="Captured terminal output" width="240"> | [2026-11-16T215010Z-107e](../st/pairs/2026-11-16T215010Z-107e.tar.zst) |
| [The number pad can report its own keys](../../library/kitty-keyboard-protocol/keyboard/keypad-distinct-identity/README.md) · demo <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 2 4 u`; it sent `ESC [ 4 ~` | <img src="../media/25/255c6af31b0f6d03c21bf491a8dd78abfa7080e6d6e3ce6749d2169762e54026.png" alt="Captured terminal output" width="240"> | [2026-12-23T015619Z-82ff](../st/pairs/2026-12-23T015619Z-82ff.tar.zst) |
| kp-0 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 2 ~`; it sent `ESC [ 4 h` |  | [2026-12-23T015619Z-82ff](../st/pairs/2026-12-23T015619Z-82ff.tar.zst) |
| kp-1 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 2 4 u`; it sent `ESC [ 4 ~` |  | [2026-12-23T015619Z-82ff](../st/pairs/2026-12-23T015619Z-82ff.tar.zst) |
| kp-2 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 2 0 u`; it sent `ESC [ B` |  | [2026-12-23T015619Z-82ff](../st/pairs/2026-12-23T015619Z-82ff.tar.zst) |
| kp-3 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 2 2 u`; it sent `ESC [ 6 ~` |  | [2026-12-23T015619Z-82ff](../st/pairs/2026-12-23T015619Z-82ff.tar.zst) |
| kp-4 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 1 7 u`; it sent `ESC [ D` |  | [2026-12-23T015619Z-82ff](../st/pairs/2026-12-23T015619Z-82ff.tar.zst) |
| kp-5 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 5 7 4 0 4 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `5` |  | [2026-12-23T015619Z-82ff](../st/pairs/2026-12-23T015619Z-82ff.tar.zst) |
| kp-6 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 1 8 u`; it sent `ESC [ C` |  | [2026-12-23T015619Z-82ff](../st/pairs/2026-12-23T015619Z-82ff.tar.zst) |
| kp-7 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 ~` or `ESC [ 7 ~`; it sent `ESC [ H` |  | [2026-12-23T015619Z-82ff](../st/pairs/2026-12-23T015619Z-82ff.tar.zst) |
| kp-8 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 1 9 u`; it sent `ESC [ A` |  | [2026-12-23T015619Z-82ff](../st/pairs/2026-12-23T015619Z-82ff.tar.zst) |
| kp-9 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 2 1 u`; it sent `ESC [ 5 ~` |  | [2026-12-23T015619Z-82ff](../st/pairs/2026-12-23T015619Z-82ff.tar.zst) |
| kp-add <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 1 3 u`; it sent `+` |  | [2026-12-23T015619Z-82ff](../st/pairs/2026-12-23T015619Z-82ff.tar.zst) |
| kp-decimal <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 3 ~`; it sent `ESC [ P` |  | [2026-12-23T015619Z-82ff](../st/pairs/2026-12-23T015619Z-82ff.tar.zst) |
| kp-divide <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 1 0 u`; it sent `/` |  | [2026-12-23T015619Z-82ff](../st/pairs/2026-12-23T015619Z-82ff.tar.zst) |
| kp-enter <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 1 4 u`; it sent `0x0D` |  | [2026-12-23T015619Z-82ff](../st/pairs/2026-12-23T015619Z-82ff.tar.zst) |
| kp-equal <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 1 5 u`; it sent `=` |  | [2026-12-23T015619Z-82ff](../st/pairs/2026-12-23T015619Z-82ff.tar.zst) |
| kp-multiply <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 1 1 u`; it sent `*` |  | [2026-12-23T015619Z-82ff](../st/pairs/2026-12-23T015619Z-82ff.tar.zst) |
| kp-separator <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 1 6 u`; it sent `,` |  | [2026-12-23T015619Z-82ff](../st/pairs/2026-12-23T015619Z-82ff.tar.zst) |
| kp-subtract <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 1 2 u`; it sent `-` |  | [2026-12-23T015619Z-82ff](../st/pairs/2026-12-23T015619Z-82ff.tar.zst) |
| [Traditional Enter, Escape and Tab bytes](../../library/kitty-keyboard-protocol/keyboard/legacy-c0-keys/README.md) · enter <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC 0x0D`; it sent `0x0D` |  | [2026-12-20T135626Z-f740](../st/pairs/2026-12-20T135626Z-f740.tar.zst) |
| escape <sub>draft</sub> | pass ×2 | input bytes `ESC ESC [hex: 1B 1B] (gui)` |  | [2026-12-20T135626Z-f740](../st/pairs/2026-12-20T135626Z-f740.tar.zst) |
| backspace <sub>draft</sub> | fail ×2 | expected the terminal to send `0x7F`; it sent `0x08` |  | [2026-12-20T135626Z-f740](../st/pairs/2026-12-20T135626Z-f740.tar.zst) |
| tab <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ Z`; it sent nothing |  | [2026-12-20T135626Z-f740](../st/pairs/2026-12-20T135626Z-f740.tar.zst) |
| space <sub>draft</sub> | pass ×2 | input bytes `ESC 0x00 [hex: 1B 00] (gui)` |  | [2026-12-20T135626Z-f740](../st/pairs/2026-12-20T135626Z-f740.tar.zst) |
| [Which bytes Control shortcuts send](../../library/kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map/README.md) · slash <sub>draft</sub> | pass ×2 | input bytes `0x1F [hex: 1F] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| digit-0 <sub>draft</sub> | pass ×2 | input bytes `0 [hex: 30] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| digit-1 <sub>draft</sub> | pass ×2 | input bytes `1 [hex: 31] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| digit-2 <sub>draft</sub> | pass ×2 | input bytes `0x00 [hex: 00] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| digit-3 <sub>draft</sub> | pass ×2 | input bytes `ESC [hex: 1B] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| digit-4 <sub>draft</sub> | pass ×2 | input bytes `0x1C [hex: 1C] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| digit-5 <sub>draft</sub> | pass ×2 | input bytes `0x1D [hex: 1D] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| digit-6 <sub>draft</sub> | pass ×2 | input bytes `0x1E [hex: 1E] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| digit-7 <sub>draft</sub> | pass ×2 | input bytes `0x1F [hex: 1F] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| digit-8 <sub>draft</sub> | pass ×2 | input bytes `0x7F [hex: 7F] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| digit-9 <sub>draft</sub> | pass ×2 | input bytes `9 [hex: 39] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| bracket-left <sub>draft</sub> | pass ×2 | input bytes `ESC [hex: 1B] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| backslash <sub>draft</sub> | pass ×2 | input bytes `0x1C [hex: 1C] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| bracket-right <sub>draft</sub> | pass ×2 | input bytes `0x1D [hex: 1D] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| question-mark <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 4 7 ; 6 u`; it sent `?` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| at-sign <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 0 ; 6 u`; it sent `0x00` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| caret <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 4 ; 6 u`; it sent `0x1E` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| underscore <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 4 5 ; 6 u`; it sent `0x1F` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| tilde <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 9 6 ; 6 u`; it sent `0x1E` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| a <sub>draft</sub> | pass ×2 | input bytes `0x01 [hex: 01] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| b <sub>draft</sub> | pass ×2 | input bytes `0x02 [hex: 02] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| c <sub>draft</sub> | pass ×2 | input bytes `0x03 [hex: 03] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| d <sub>draft</sub> | pass ×2 | input bytes `0x04 [hex: 04] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| e <sub>draft</sub> | pass ×2 | input bytes `0x05 [hex: 05] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| f <sub>draft</sub> | pass ×2 | input bytes `0x06 [hex: 06] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| g <sub>draft</sub> | pass ×2 | input bytes `0x07 [hex: 07] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| h <sub>draft</sub> | pass ×2 | input bytes `0x08 [hex: 08] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| i <sub>draft</sub> | pass ×2 | input bytes `0x09 [hex: 09] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| j <sub>draft</sub> | pass ×2 | input bytes `0x0A [hex: 0A] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| k <sub>draft</sub> | pass ×2 | input bytes `0x0B [hex: 0B] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| l <sub>draft</sub> | pass ×2 | input bytes `0x0C [hex: 0C] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| m <sub>draft</sub> | pass ×2 | input bytes `0x0D [hex: 0D] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| n <sub>draft</sub> | pass ×2 | input bytes `0x0E [hex: 0E] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| o <sub>draft</sub> | pass ×2 | input bytes `0x0F [hex: 0F] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| p <sub>draft</sub> | pass ×2 | input bytes `0x10 [hex: 10] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| q <sub>draft</sub> | pass ×2 | input bytes `0x11 [hex: 11] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| r <sub>draft</sub> | pass ×2 | input bytes `0x12 [hex: 12] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| s <sub>draft</sub> | pass ×2 | input bytes `0x13 [hex: 13] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| t <sub>draft</sub> | pass ×2 | input bytes `0x14 [hex: 14] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| u <sub>draft</sub> | pass ×2 | input bytes `0x15 [hex: 15] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| v <sub>draft</sub> | pass ×2 | input bytes `0x16 [hex: 16] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| w <sub>draft</sub> | pass ×2 | input bytes `0x17 [hex: 17] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| x <sub>draft</sub> | pass ×2 | input bytes `0x18 [hex: 18] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| y <sub>draft</sub> | pass ×2 | input bytes `0x19 [hex: 19] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| z <sub>draft</sub> | pass ×2 | input bytes `0x1A [hex: 1A] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| space <sub>draft</sub> | pass ×2 | input bytes `0x00 [hex: 00] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| [Arrow keys in application mode](../../library/kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode/README.md) · end <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 ; 2 F` or `ESC [ 8 ; 2 ~`; it sent `ESC [ K` |  | [2026-12-23T015619Z-82ff](../st/pairs/2026-12-23T015619Z-82ff.tar.zst) |
| home <sub>draft</sub> | unobservable ×2 | input bytes `(input unavailable: No pinned terminfo bytes for this key chord) [hex: 1B 5B 31 7E] (gui)` |  | [2026-12-23T015619Z-82ff](../st/pairs/2026-12-23T015619Z-82ff.tar.zst) |
| up <sub>draft</sub> | unobservable ×2 | input bytes `(input unavailable: No pinned terminfo bytes for this key chord) [hex: 1B 5B 31 3B 32 41] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| down <sub>draft</sub> | unobservable ×2 | input bytes `(input unavailable: No pinned terminfo bytes for this key chord) [hex: 1B 5B 31 3B 32 42] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| left <sub>draft</sub> | unobservable ×2 | input bytes `(input unavailable: No pinned terminfo bytes for this key chord) [hex: 1B 5B 31 3B 36 44] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| right <sub>draft</sub> | unobservable ×2 | input bytes `(input unavailable: No pinned terminfo bytes for this key chord) [hex: 1B 5B 31 3B 36 43] (gui)` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| [Keeping Enter usable with disambiguation](../../library/kitty-keyboard-protocol/keyboard/legacy-enter-exception/README.md) · demo <sub>verified</sub> | pass ×2 | input bytes `0x0D [hex: 0D] (gui)` | <img src="../media/da/daf49ce1b366c49b6a161719841faaadae6774f21f4c986cd581352084607fb9.png" alt="Captured terminal output" width="240"> | [2026-11-16T214946Z-afe5](../st/pairs/2026-11-16T214946Z-afe5.tar.zst) |
| scored <sub>verified</sub> | pass ×2 | input bytes `0x0D [hex: 0D] (gui)` |  | [2026-11-16T214829Z-4818](../st/pairs/2026-11-16T214829Z-4818.tar.zst) |
| [Arrow keys in normal mode](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys/README.md) · demo <sub>draft</sub> | pass ×2 | input bytes `ESC [ A [hex: 1B 5B 41] (gui)` | <img src="../media/8a/8a2c6a97cae89877a309f2f0bb3704713ef1b5cad72d4544b0b09af0c80bcab3.png" alt="Captured terminal output" width="240"> | [2026-12-23T015908Z-f45e](../st/pairs/2026-12-23T015908Z-f45e.tar.zst) |
| down <sub>draft</sub> | unobservable ×2 | input bytes `(input unavailable: No pinned terminfo bytes for this key chord) [hex: 1B 5B 31 3B 32 42] (gui)` |  | [2026-12-23T015908Z-f45e](../st/pairs/2026-12-23T015908Z-f45e.tar.zst) |
| end <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 ; 2 F` or `ESC [ 8 ; 2 ~`; it sent `ESC [ K` |  | [2026-12-23T015908Z-f45e](../st/pairs/2026-12-23T015908Z-f45e.tar.zst) |
| home <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 ~` or `ESC [ 7 ~`; it sent `ESC [ H` |  | [2026-12-23T015908Z-f45e](../st/pairs/2026-12-23T015908Z-f45e.tar.zst) |
| left <sub>draft</sub> | unobservable ×2 | input bytes `(input unavailable: No pinned terminfo bytes for this key chord) [hex: 1B 5B 31 3B 36 44] (gui)` |  | [2026-12-23T015908Z-f45e](../st/pairs/2026-12-23T015908Z-f45e.tar.zst) |
| right <sub>draft</sub> | unobservable ×2 | input bytes `(input unavailable: No pinned terminfo bytes for this key chord) [hex: 1B 5B 31 3B 36 43] (gui)` |  | [2026-12-23T015908Z-f45e](../st/pairs/2026-12-23T015908Z-f45e.tar.zst) |
| up <sub>draft</sub> | unobservable ×2 | input bytes `(input unavailable: No pinned terminfo bytes for this key chord) [hex: 1B 5B 31 3B 32 41] (gui)` |  | [2026-12-23T015908Z-f45e](../st/pairs/2026-12-23T015908Z-f45e.tar.zst) |
| [Traditional editing-key reports](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys/README.md) · insert <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 2 ~`; it sent `ESC [ 4 h` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| delete <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 3 ~`; it sent `ESC [ P` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| page-up <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 ; 3 ~`; it sent `ESC [ 5 ~` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| page-down <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 6 ; 3 ~`; it sent `ESC [ 6 ~` |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| menu <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 ; 2 S`; it sent nothing |  | [2026-12-20T135947Z-e6f5](../st/pairs/2026-12-20T135947Z-e6f5.tar.zst) |
| [Traditional function-key reports](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12/README.md) · f1 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 ; 6 P` or `ESC [ 1 1 ; 6 ~`; it sent nothing |  | [2026-12-20T140743Z-d958](../st/pairs/2026-12-20T140743Z-d958.tar.zst) |
| f2 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 ; 6 Q` or `ESC [ 1 2 ; 6 ~`; it sent nothing |  | [2026-12-20T140743Z-d958](../st/pairs/2026-12-20T140743Z-d958.tar.zst) |
| f3 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 ; 6 R`; it sent nothing |  | [2026-12-20T140743Z-d958](../st/pairs/2026-12-20T140743Z-d958.tar.zst) |
| f4 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 ; 6 S` or `ESC [ 1 4 ; 6 ~`; it sent nothing |  | [2026-12-20T140743Z-d958](../st/pairs/2026-12-20T140743Z-d958.tar.zst) |
| f5 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 5 ; 6 ~`; it sent nothing |  | [2026-12-20T140743Z-d958](../st/pairs/2026-12-20T140743Z-d958.tar.zst) |
| f6 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 7 ; 6 ~`; it sent nothing |  | [2026-12-20T140743Z-d958](../st/pairs/2026-12-20T140743Z-d958.tar.zst) |
| f7 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 8 ; 6 ~`; it sent nothing |  | [2026-12-20T140743Z-d958](../st/pairs/2026-12-20T140743Z-d958.tar.zst) |
| f8 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 9 ; 6 ~`; it sent nothing |  | [2026-12-20T140743Z-d958](../st/pairs/2026-12-20T140743Z-d958.tar.zst) |
| f9 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 2 0 ; 6 ~`; it sent nothing |  | [2026-12-20T140743Z-d958](../st/pairs/2026-12-20T140743Z-d958.tar.zst) |
| f10 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 2 1 ; 6 ~`; it sent nothing |  | [2026-12-20T140743Z-d958](../st/pairs/2026-12-20T140743Z-d958.tar.zst) |
| f11 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 2 3 ; 6 ~`; it sent nothing |  | [2026-12-20T140743Z-d958](../st/pairs/2026-12-20T140743Z-d958.tar.zst) |
| f12 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 2 4 ; 6 ~`; it sent nothing |  | [2026-12-20T140743Z-d958](../st/pairs/2026-12-20T140743Z-d958.tar.zst) |
| [Typing with the keypad in legacy mode](../../library/kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence/README.md) · demo <sub>draft</sub> | pass ×2 | input bytes `4 [hex: 34] (gui)` | <img src="../media/56/56f25ec9a98fa70f6740706cd5818cc80917f474e1b0e7faa52a383a569edb23.png" alt="Captured terminal output" width="240"> | [2026-12-23T020009Z-dca8](../st/pairs/2026-12-23T020009Z-dca8.tar.zst) |
| kp-0 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 2 ~`; it sent `ESC [ 4 h` |  | [2026-12-23T020009Z-dca8](../st/pairs/2026-12-23T020009Z-dca8.tar.zst) |
| kp-1 <sub>draft</sub> | pass ×2 | input bytes `1 [hex: 31] (gui)` |  | [2026-12-23T020009Z-dca8](../st/pairs/2026-12-23T020009Z-dca8.tar.zst) |
| kp-2 <sub>draft</sub> | pass ×2 | input bytes `2 [hex: 32] (gui)` |  | [2026-12-23T020009Z-dca8](../st/pairs/2026-12-23T020009Z-dca8.tar.zst) |
| kp-3 <sub>draft</sub> | pass ×2 | input bytes `3 [hex: 33] (gui)` |  | [2026-12-23T020009Z-dca8](../st/pairs/2026-12-23T020009Z-dca8.tar.zst) |
| kp-4 <sub>draft</sub> | pass ×2 | input bytes `4 [hex: 34] (gui)` |  | [2026-12-23T020009Z-dca8](../st/pairs/2026-12-23T020009Z-dca8.tar.zst) |
| kp-5 <sub>draft</sub> | unobservable ×2 | input bytes `(input unavailable: No pinned terminfo bytes for this key chord) [hex: 1B 5B 45] (gui)` |  | [2026-12-23T020009Z-dca8](../st/pairs/2026-12-23T020009Z-dca8.tar.zst) |
| kp-6 <sub>draft</sub> | pass ×2 | input bytes `6 [hex: 36] (gui)` |  | [2026-12-23T020009Z-dca8](../st/pairs/2026-12-23T020009Z-dca8.tar.zst) |
| kp-7 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 ~` or `ESC [ 7 ~`; it sent `ESC [ H` |  | [2026-12-23T020009Z-dca8](../st/pairs/2026-12-23T020009Z-dca8.tar.zst) |
| kp-8 <sub>draft</sub> | pass ×2 | input bytes `8 [hex: 38] (gui)` |  | [2026-12-23T020009Z-dca8](../st/pairs/2026-12-23T020009Z-dca8.tar.zst) |
| kp-9 <sub>draft</sub> | pass ×2 | input bytes `9 [hex: 39] (gui)` |  | [2026-12-23T020009Z-dca8](../st/pairs/2026-12-23T020009Z-dca8.tar.zst) |
| kp-add <sub>draft</sub> | pass ×2 | input bytes `+ [hex: 2B] (gui)` |  | [2026-12-23T020009Z-dca8](../st/pairs/2026-12-23T020009Z-dca8.tar.zst) |
| kp-decimal <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 3 ~`; it sent `ESC [ P` |  | [2026-12-23T020009Z-dca8](../st/pairs/2026-12-23T020009Z-dca8.tar.zst) |
| kp-divide <sub>draft</sub> | pass ×2 | input bytes `/ [hex: 2F] (gui)` |  | [2026-12-23T020009Z-dca8](../st/pairs/2026-12-23T020009Z-dca8.tar.zst) |
| kp-enter <sub>draft</sub> | pass ×2 | input bytes `0x0D [hex: 0D] (gui)` |  | [2026-12-23T020009Z-dca8](../st/pairs/2026-12-23T020009Z-dca8.tar.zst) |
| kp-equal <sub>draft</sub> | pass ×2 | input bytes `= [hex: 3D] (gui)` |  | [2026-12-23T020009Z-dca8](../st/pairs/2026-12-23T020009Z-dca8.tar.zst) |
| kp-multiply <sub>draft</sub> | pass ×2 | input bytes `* [hex: 2A] (gui)` |  | [2026-12-23T020009Z-dca8](../st/pairs/2026-12-23T020009Z-dca8.tar.zst) |
| kp-separator <sub>draft</sub> | pass ×2 | input bytes `, [hex: 2C] (gui)` |  | [2026-12-23T020009Z-dca8](../st/pairs/2026-12-23T020009Z-dca8.tar.zst) |
| kp-subtract <sub>draft</sub> | pass ×2 | input bytes `- [hex: 2D] (gui)` |  | [2026-12-23T020009Z-dca8](../st/pairs/2026-12-23T020009Z-dca8.tar.zst) |
| [Traditional shortcuts on printable keys](../../library/kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix/README.md) · a <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 9 7 ; 6 u`; it sent `0x01` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| b <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 9 8 ; 6 u`; it sent `0x02` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| c <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 9 9 ; 6 u`; it sent nothing |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| d <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 0 0 ; 6 u`; it sent `0x04` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| e <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 0 1 ; 6 u`; it sent `0x05` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| f <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 0 2 ; 6 u`; it sent `0x06` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| g <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 0 3 ; 6 u`; it sent `0x07` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| h <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 0 4 ; 6 u`; it sent `0x08` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| i <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 0 5 ; 6 u`; it sent `0x09` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| j <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 0 6 ; 6 u`; it sent `0x0A` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| k <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 0 7 ; 6 u`; it sent `0x0B` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| l <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 0 8 ; 6 u`; it sent `0x0C` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| m <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 0 9 ; 6 u`; it sent `0x0D` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| n <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 1 0 ; 6 u`; it sent `0x0E` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| o <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 1 1 ; 6 u`; it sent `0x0F` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| p <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 1 2 ; 6 u`; it sent `0x10` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| q <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 1 3 ; 6 u`; it sent `0x11` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| r <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 1 4 ; 6 u`; it sent `0x12` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| s <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 1 5 ; 6 u`; it sent `0x13` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| t <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 1 6 ; 6 u`; it sent `0x14` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| u <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 1 7 ; 6 u`; it sent `0x15` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| v <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 1 8 ; 6 u`; it sent nothing |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| w <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 1 9 ; 6 u`; it sent `0x17` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| x <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 2 0 ; 6 u`; it sent `0x18` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| y <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 2 1 ; 6 u`; it sent nothing |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| z <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 1 2 2 ; 6 u`; it sent `0x1A` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| digit-0 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 4 8 ; 6 u`; it sent `)` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| digit-1 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 4 9 ; 6 u`; it sent `!` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| digit-2 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 0 ; 6 u`; it sent `0x00` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| digit-3 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 1 ; 6 u`; it sent `#` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| digit-4 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 2 ; 6 u`; it sent `$` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| digit-5 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 3 ; 6 u`; it sent `%` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| digit-6 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 4 ; 6 u`; it sent `0x1E` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| digit-7 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 5 ; 6 u`; it sent `&` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| digit-8 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 6 ; 6 u`; it sent `*` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| digit-9 <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 ; 6 u`; it sent `(` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| grave <sub>draft</sub> | fail ×2 | expected the terminal to send `````; it sent `0x00` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| minus <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 4 5 ; 6 u`; it sent `0x1F` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| equal <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 6 1 ; 6 u`; it sent `+` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| bracket-left <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 9 1 ; 6 u`; it sent `ESC` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| bracket-right <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 9 3 ; 6 u`; it sent `0x1D` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| backslash <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 9 2 ; 6 u`; it sent `0x1C` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| semicolon <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 9 ; 6 u`; it sent `:` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| apostrophe <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 3 9 ; 6 u`; it sent `"` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| comma <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 4 4 ; 6 u`; it sent `<` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| period <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 4 6 ; 6 u`; it sent `>` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| slash <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 4 7 ; 6 u`; it sent `?` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| [Caps Lock and Num Lock in key reports](../../library/kitty-keyboard-protocol/keyboard/lock-modifier-bits/README.md) · caps-lock <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 9 7 u`; it sent `a` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| num-lock <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 9 7 u`; it sent `a` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| caps-lock-and-num-lock <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 9 7 u`; it sent `a` |  | [2026-12-20T141211Z-6919](../st/pairs/2026-12-20T141211Z-6919.tar.zst) |
| [When a modifier reports itself](../../library/kitty-keyboard-protocol/keyboard/modifier-as-key/README.md) · both-control-keys <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 4 2 ; 5 u + ESC [ 5 7 4 4 8 ; 5 u + ESC [ 5 7 4 4 8 ; 5 : 3 u + ESC [ 5 7 4 4 2 ; 1 : 3 u` or `ESC [ 5 7 4 4 2 ; 5 u + ESC [ 5 7 4 4 8 ; 5 : 1 u + ESC [ 5 7 4 4 8 ; 5 : 3 u + ESC [ 5 7 4 4 2 ; 1 : 3 u` or `ESC [ 5 7 4 4 2 ; 5 : 1 u + ESC [ 5 7 4 4 8 ; 5 u + ESC [ 5 7 4 4 8 ; 5 : 3 u + ESC [ 5 7 4 4 2 ; 1 : 3 u` or `ESC [ 5 7 4 4 2 ; 5 : 1 u + ESC [ 5 7 4 4 8 ; 5 : 1 u + ESC [ 5 7 4 4 8 ; 5 : 3 u + ESC [ 5 7 4 4 2 ; 1 : 3 u`; it sent nothing |  | [2026-12-20T142023Z-2332](../st/pairs/2026-12-20T142023Z-2332.tar.zst) |
| shift-left <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 4 1 ; 2 u`; it sent nothing |  | [2026-12-20T142023Z-2332](../st/pairs/2026-12-20T142023Z-2332.tar.zst) |
| shift-right <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 4 7 ; 2 u`; it sent nothing |  | [2026-12-20T142023Z-2332](../st/pairs/2026-12-20T142023Z-2332.tar.zst) |
| control-left <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 4 2 ; 5 u`; it sent nothing |  | [2026-12-20T142023Z-2332](../st/pairs/2026-12-20T142023Z-2332.tar.zst) |
| control-right <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 4 8 ; 5 u`; it sent nothing |  | [2026-12-20T142023Z-2332](../st/pairs/2026-12-20T142023Z-2332.tar.zst) |
| alt-left <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 4 3 ; 3 u`; it sent nothing |  | [2026-12-20T142023Z-2332](../st/pairs/2026-12-20T142023Z-2332.tar.zst) |
| alt-right <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 4 9 ; 3 u`; it sent nothing |  | [2026-12-20T142023Z-2332](../st/pairs/2026-12-20T142023Z-2332.tar.zst) |
| super-left <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 4 4 ; 9 u`; it sent nothing |  | [2026-12-20T142023Z-2332](../st/pairs/2026-12-20T142023Z-2332.tar.zst) |
| super-right <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 5 0 ; 9 u`; it sent nothing |  | [2026-12-20T142023Z-2332](../st/pairs/2026-12-20T142023Z-2332.tar.zst) |
| hyper-left <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 4 5 ; 1 7 u`; it sent nothing |  | [2026-12-20T142023Z-2332](../st/pairs/2026-12-20T142023Z-2332.tar.zst) |
| hyper-right <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 5 1 ; 1 7 u`; it sent nothing |  | [2026-12-20T142023Z-2332](../st/pairs/2026-12-20T142023Z-2332.tar.zst) |
| meta-left <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 4 6 ; 3 3 u`; it sent nothing |  | [2026-12-20T142023Z-2332](../st/pairs/2026-12-20T142023Z-2332.tar.zst) |
| meta-right <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 5 2 ; 3 3 u`; it sent nothing |  | [2026-12-20T142023Z-2332](../st/pairs/2026-12-20T142023Z-2332.tar.zst) |
| iso-level3-shift <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 5 3 u`; it sent nothing |  | [2026-12-20T142023Z-2332](../st/pairs/2026-12-20T142023Z-2332.tar.zst) |
| iso-level5-shift <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 4 5 4 u`; it sent nothing |  | [2026-12-20T142023Z-2332](../st/pairs/2026-12-20T142023Z-2332.tar.zst) |
| scroll-lock <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 5 9 u`; it sent nothing |  | [2026-12-20T142023Z-2332](../st/pairs/2026-12-20T142023Z-2332.tar.zst) |
| [Combining Shift and Control in a key report](../../library/kitty-keyboard-protocol/keyboard/modifier-mask/README.md) · scored <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 1 0 5 ; 6 u`; it sent `0x09` |  | [2026-11-16T215052Z-0aef](../st/pairs/2026-11-16T215052Z-0aef.tar.zst) |
| demo <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 1 0 5 ; 6 u`; it sent `0x09` | <img src="../media/fa/fa44d7311c072bad7c5f215349b37c13f547230ac324b8eff8cd079dec73642c.png" alt="Captured terminal output" width="240"> | [2026-11-16T215037Z-a0bc](../st/pairs/2026-11-16T215037Z-a0bc.tar.zst) |
| [Restoring several saved settings at once](../../library/kitty-keyboard-protocol/keyboard/multi-pop/README.md) · demo <sub>verified</sub> | unsupported ×2 | no reply before the sentinel | <img src="../media/01/0102774d3683ee1d0da94b332427fb0ed1400cd6acf95fcad028e9a0bb9c64d5.png" alt="Captured terminal output" width="240"> | [2026-11-16T215013Z-b839](../st/pairs/2026-11-16T215013Z-b839.tar.zst) |
| scored <sub>verified</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-11-16T214855Z-4dca](../st/pairs/2026-11-16T214855Z-4dca.tar.zst) |
| [Restoring nested keyboard settings in order](../../library/kitty-keyboard-protocol/keyboard/nested-stack/README.md) · scored <sub>verified</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-11-16T215118Z-a34a](../st/pairs/2026-11-16T215118Z-a34a.tar.zst) |
| demo <sub>verified</sub> | unsupported ×2 | no reply before the sentinel | <img src="../media/70/70b356c4d706816bbc06354cda7be3cac69c935d5993225e3e4bcda1089b1f8c.png" alt="Captured terminal output" width="240"> | [2026-11-16T215105Z-cda6](../st/pairs/2026-11-16T215105Z-cda6.tar.zst) |
| [Adding keyboard settings without clearing others](../../library/kitty-keyboard-protocol/keyboard/or-flags/README.md) · demo <sub>verified</sub> | unsupported ×2 | no reply before the sentinel | <img src="../media/0c/0c3468bc7ebfe237f1faa28a31c2e00767de0e469bfc6fd2ebba199a0bcfc2c8.png" alt="Captured terminal output" width="240"> | [2026-11-16T215039Z-c228](../st/pairs/2026-11-16T215039Z-c228.tar.zst) |
| scored <sub>verified</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-11-16T214920Z-e3e4](../st/pairs/2026-11-16T214920Z-e3e4.tar.zst) |
| [Restoring one saved keyboard setting](../../library/kitty-keyboard-protocol/keyboard/pop-default-one/README.md) · scored <sub>verified</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-11-16T215142Z-8637](../st/pairs/2026-11-16T215142Z-8637.tar.zst) |
| demo <sub>verified</sub> | unsupported ×2 | no reply before the sentinel | <img src="../media/1c/1c616f8fe6bfc3137e1f4d946ecc86a0e7b19ae2512d3858eb34692d194c5771.png" alt="Captured terminal output" width="240"> | [2026-11-16T215131Z-153c](../st/pairs/2026-11-16T215131Z-153c.tar.zst) |
| [Saving settings with a temporary empty mask](../../library/kitty-keyboard-protocol/keyboard/push-default-zero/README.md) · demo <sub>verified</sub> | unsupported ×2 | no reply before the sentinel | <img src="../media/a7/a761354b8d5dc2103c2a9a5487d51a559131010949f8ebe9d63d05e969c5683d.png" alt="Captured terminal output" width="240"> | [2026-11-16T215106Z-6c47](../st/pairs/2026-11-16T215106Z-6c47.tar.zst) |
| scored <sub>verified</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-11-16T214944Z-75ba](../st/pairs/2026-11-16T214944Z-75ba.tar.zst) |
| [Reading the current keyboard settings](../../library/kitty-keyboard-protocol/keyboard/query-current-flags/README.md) · scored <sub>verified</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-11-16T215207Z-e6e1](../st/pairs/2026-11-16T215207Z-e6e1.tar.zst) |
| demo <sub>verified</sub> | unsupported ×2 | no reply before the sentinel | <img src="../media/1c/1c6d28024b28ea62fe6a48e0961530bab5302ae264e079980f13278eba0dbd6a.png" alt="Captured terminal output" width="240"> | [2026-11-16T215157Z-fd4d](../st/pairs/2026-11-16T215157Z-fd4d.tar.zst) |
| [Reporting when Escape is released](../../library/kitty-keyboard-protocol/keyboard/release-event/README.md) · demo <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 2 7 u + ESC [ 2 7 ; 1 : 3 u` or `ESC [ 2 7 ; 1 : 1 u + ESC [ 2 7 ; 1 : 3 u`; it sent `ESC` | <img src="../media/47/47ae3baa729bea8fd229dda9dd18ab45a44a1f9867249b1c110214e0d00fbac7.png" alt="Captured terminal output" width="240"> | [2026-11-16T215132Z-0b57](../st/pairs/2026-11-16T215132Z-0b57.tar.zst) |
| scored <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 2 7 u + ESC [ 2 7 ; 1 : 3 u` or `ESC [ 2 7 ; 1 : 1 u + ESC [ 2 7 ; 1 : 3 u`; it sent `ESC` |  | [2026-11-16T215009Z-4f5a](../st/pairs/2026-11-16T215009Z-4f5a.tar.zst) |
| [Distinguishing a repeated key from its first press](../../library/kitty-keyboard-protocol/keyboard/repeat-event/README.md) · scored <sub>draft</sub> | unobservable ×2 | input bytes `(input unavailable: Controller action capability :KEY-REPEAT is unavailable) (gui)` |  | [2026-11-16T215231Z-78eb](../st/pairs/2026-11-16T215231Z-78eb.tar.zst) |
| demo <sub>draft</sub> | unobservable ×2 | input bytes `(input unavailable: Controller action capability :KEY-REPEAT is unavailable) (gui)` | <img src="../media/44/44319f9e503ebcaabc0457134608739b69aee2ab6a8b7c81a9025578690c1bb0.png" alt="Captured terminal output" width="240"> | [2026-11-16T215223Z-1ceb](../st/pairs/2026-11-16T215223Z-1ceb.tar.zst) |
| [Replacing keyboard settings](../../library/kitty-keyboard-protocol/keyboard/replace-flags/README.md) · demo <sub>verified</sub> | unsupported ×2 | no reply before the sentinel | <img src="../media/65/654304d6aa369fb89c2394b2cca40ebd258bfa41f0a26534f156978cce4f7933.png" alt="Captured terminal output" width="240"> | [2026-11-16T215200Z-6dbb](../st/pairs/2026-11-16T215200Z-6dbb.tar.zst) |
| scored <sub>verified</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-11-16T215035Z-f2e5](../st/pairs/2026-11-16T215035Z-f2e5.tar.zst) |
| [How Shift changes a shortcut report](../../library/kitty-keyboard-protocol/keyboard/shifted-alternate-key/README.md) · i <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 1 0 5 : : 1 0 5 ; 5 u` or `ESC [ 1 0 5 ; 5 u`; it sent `0x09` |  | [2026-12-20T142023Z-2332](../st/pairs/2026-12-20T142023Z-2332.tar.zst) |
| [Resetting settings after popping past saved levels](../../library/kitty-keyboard-protocol/keyboard/stack-underflow/README.md) · scored <sub>verified</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-11-16T215256Z-93f5](../st/pairs/2026-11-16T215256Z-93f5.tar.zst) |
| demo <sub>verified</sub> | unsupported ×2 | no reply before the sentinel | <img src="../media/53/53f033eb24dd8555956e9b61ffb654a832e035dec3fd29d7f4e56c48ccc8bb42.png" alt="Captured terminal output" width="240"> | [2026-11-16T215249Z-ddbc](../st/pairs/2026-11-16T215249Z-ddbc.tar.zst) |
| [Separate bits for Super, Hyper and Meta](../../library/kitty-keyboard-protocol/keyboard/super-hyper-meta-mask/README.md) · super <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 9 7 u`; it sent `a` |  | [2026-12-20T142023Z-2332](../st/pairs/2026-12-20T142023Z-2332.tar.zst) |
| hyper <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 9 7 u`; it sent `a` |  | [2026-12-20T142023Z-2332](../st/pairs/2026-12-20T142023Z-2332.tar.zst) |
| meta <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 9 7 u`; it sent `a` |  | [2026-12-20T142023Z-2332](../st/pairs/2026-12-20T142023Z-2332.tar.zst) |
| super-and-hyper-and-meta <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 9 7 u`; it sent `a` |  | [2026-12-20T142023Z-2332](../st/pairs/2026-12-20T142023Z-2332.tar.zst) |
