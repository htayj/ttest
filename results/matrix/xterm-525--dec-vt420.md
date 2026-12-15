# xterm-525--dec-vt420

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Declared ratchet selection; without drafts

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Cursor jumps inside a scrolling region (origin mode)](../../library/dec-vt100/cursor/cup-honours-origin-mode/README.md) · relative-line <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 | grid assertions skipped: the terminal's policy refuses DECRQCRA |  | [2026-11-18T190624Z-36ad](../xterm-525/pairs/2026-11-18T190624Z-36ad.tar.zst) |
| clamped-to-region <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 | grid assertions skipped: the terminal's policy refuses DECRQCRA |  | [2026-11-18T190624Z-36ad](../xterm-525/pairs/2026-11-18T190624Z-36ad.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 | grid assertions skipped: the terminal's policy refuses DECRQCRA | <img src="../media/ae/ae3acdccd1fd3b3a77224aad1fd525e4c049728d414d0c7777f6cba1c9cbb400.png" alt="Captured terminal output" width="240"> | [2026-11-18T190624Z-36ad](../xterm-525/pairs/2026-11-18T190624Z-36ad.tar.zst) |
| [Cursor reports inside a scrolling region (origin mode)](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md) · home-of-region <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 | grid assertions skipped: the terminal's policy refuses DECRQCRA |  | [2026-11-18T190624Z-36ad](../xterm-525/pairs/2026-11-18T190624Z-36ad.tar.zst) |
| after-relative-motion <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 | grid assertions skipped: the terminal's policy refuses DECRQCRA |  | [2026-11-18T190624Z-36ad](../xterm-525/pairs/2026-11-18T190624Z-36ad.tar.zst) |
| after-margin-clamp <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 | grid assertions skipped: the terminal's policy refuses DECRQCRA |  | [2026-11-18T190624Z-36ad](../xterm-525/pairs/2026-11-18T190624Z-36ad.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 | grid assertions skipped: the terminal's policy refuses DECRQCRA | <img src="../media/f7/f7510b7d27143684d30ea1206be8b6a438a4460f9a2afa5421775918ece34512.png" alt="Captured terminal output" width="240"> | [2026-11-18T190624Z-36ad](../xterm-525/pairs/2026-11-18T190624Z-36ad.tar.zst) |
| [Choosing a compatibility level also tidies up the terminal](../../library/dec-vt220/level/decscl-performs-soft-reset/README.md) · origin-mode <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | reprobed after DECSCL: level 5 |  | [2026-11-18T190624Z-36ad](../xterm-525/pairs/2026-11-18T190624Z-36ad.tar.zst) |
| margins <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | reprobed after DECSCL: level 5 |  | [2026-11-18T190624Z-36ad](../xterm-525/pairs/2026-11-18T190624Z-36ad.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | grid assertions skipped: the terminal's policy refuses DECRQCRA; reprobed after DECSCL: level 5 | <img src="../media/6e/6e693090653ecfcbf9ccceb5558d25fdbe3e427e0f5e3b14deefac11b980e46d.png" alt="Captured terminal output" width="240"> | [2026-11-18T190624Z-36ad](../xterm-525/pairs/2026-11-18T190624Z-36ad.tar.zst) |
| [Imitating a VT100 does not change what the terminal says it is](../../library/dec-vt320/level/da1-keeps-level-three-after-decscl/README.md) · back-to-level-three <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | not-applicable ×2 | identity assertion is for dec-vt420; subject is configured to identify as dec-vt520 |  | [2026-11-18T190624Z-36ad](../xterm-525/pairs/2026-11-18T190624Z-36ad.tar.zst) |
| [Asking the terminal where the cursor is](../../library/ecma-48/reports/cpr-reply/README.md) · answered <sub>verified</sub> | pass ×2 |  |  | [2026-11-18T190624Z-36ad](../xterm-525/pairs/2026-11-18T190624Z-36ad.tar.zst) |
| home-is-one-one <sub>verified</sub> | pass ×2 |  |  | [2026-11-18T190624Z-36ad](../xterm-525/pairs/2026-11-18T190624Z-36ad.tar.zst) |
| reports-position <sub>verified</sub> | pass ×2 |  |  | [2026-11-18T190624Z-36ad](../xterm-525/pairs/2026-11-18T190624Z-36ad.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/17/17ca98483e69213d40874c5a465e0d73f330708dac451b3867965bc448498603.png" alt="Captured terminal output" width="240"> | [2026-11-18T190624Z-36ad](../xterm-525/pairs/2026-11-18T190624Z-36ad.tar.zst) |
