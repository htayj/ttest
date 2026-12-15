# foot--xterm-modified-keys

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Changing the spelling of Control-1](../../library/xterm-modified-keys/encoding/format-other-keys-selects-csi-u/README.md) · scored <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 4 9 ; 5 u`; it sent `ESC [ 2 7 ; 5 ; 4 9 ~` |  | [2026-11-17T140226Z-fa68](../foot/pairs/2026-11-17T140226Z-fa68.tar.zst) |
| demo <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 4 9 ; 5 u`; it sent `ESC [ 2 7 ; 5 ; 4 9 ~` | <img src="../media/a7/a76c68763691c9cbcda47707fd38bd80c9a59e85aee175b5aaf6208bf06a6827.png" alt="Captured terminal output" width="240"> | [2026-11-17T140226Z-fa68](../foot/pairs/2026-11-17T140226Z-fa68.tar.zst) |
| [Spelling out Control-1](../../library/xterm-modified-keys/encoding/modify-other-keys-level-one/README.md) · scored <sub>verified</sub> | pass ×2 | input bytes `0x00 [hex: 00] (gui)` |  | [2026-11-17T140226Z-fa68](../foot/pairs/2026-11-17T140226Z-fa68.tar.zst) |
| demo <sub>verified</sub> | pass ×2 | input bytes `0x00 [hex: 00] (gui)` | <img src="../media/45/4590542273423a99e3c0dd08b46978f5699822bd3662b7c835e362f057c784ca.png" alt="Captured terminal output" width="240"> | [2026-11-17T140226Z-fa68](../foot/pairs/2026-11-17T140226Z-fa68.tar.zst) |
| [Telling Control-Space apart from a zero byte](../../library/xterm-modified-keys/encoding/modify-other-keys-level-two/README.md) · scored <sub>verified</sub> | pass ×2 | input bytes `ESC [ 2 7 ; 5 ; 3 2 ~ [hex: 1B 5B 32 37 3B 35 3B 33 32 7E] (gui)` |  | [2026-11-17T140226Z-fa68](../foot/pairs/2026-11-17T140226Z-fa68.tar.zst) |
| demo <sub>verified</sub> | pass ×2 | input bytes `ESC [ 2 7 ; 5 ; 3 2 ~ [hex: 1B 5B 32 37 3B 35 3B 33 32 7E] (gui)` | <img src="../media/b8/b8a9c8d4bf09a63cb5c0ab5f18e7c23567610d7ee81bda9ad154d0a236745ff6.png" alt="Captured terminal output" width="240"> | [2026-11-17T140226Z-fa68](../foot/pairs/2026-11-17T140226Z-fa68.tar.zst) |
| [Asking the keyboard to report Ctrl and Alt combinations in full](../../library/xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys/README.md) · set-and-query <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-11-17T140226Z-fa68](../foot/pairs/2026-11-17T140226Z-fa68.tar.zst) |
| reset-to-initial <sub>Awaiting re-verification (recorded: verified)</sub> | fail ×2 | expected an answer like `ESC [ > 4 ; 0 m`; it answered `ESC [ > 4 ; 1 m` |  | [2026-11-17T140226Z-fa68](../foot/pairs/2026-11-17T140226Z-fa68.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | fail ×2 | expected an answer like `ESC [ > 4 ; 0 m`; it answered `ESC [ > 4 ; 1 m` | <img src="../media/9b/9b9ebf0200098f273b25d910c2771bcea4ac10b6be987e89147079d004d0d09d.png" alt="Captured terminal output" width="240"> | [2026-11-17T140226Z-fa68](../foot/pairs/2026-11-17T140226Z-fa68.tar.zst) |
| [Asking for the keyboard setting through the general settings report](../../library/xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss/README.md) · reported <sub>Awaiting re-verification (recorded: verified)</sub> | unsupported ×2 | DECRQSS cannot report this setting |  | [2026-11-17T140226Z-fa68](../foot/pairs/2026-11-17T140226Z-fa68.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | unsupported ×2 | DECRQSS cannot report this setting | <img src="../media/60/605ca99412311b5d942634ebe4f3f4d6f98c0f1ffdc641d5ec072524a8006e8c.png" alt="Captured terminal output" width="240"> | [2026-11-17T140226Z-fa68](../foot/pairs/2026-11-17T140226Z-fa68.tar.zst) |
