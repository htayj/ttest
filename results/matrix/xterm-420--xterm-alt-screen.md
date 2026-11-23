# xterm-420--xterm-alt-screen

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Declared diagnostic; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Leaving the second screen wipes it behind you](../../library/xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit/README.md) · left-empty <sub>verified</sub> | pass ×2 | (:route :checksum) |  | [2026-11-21T133650Z-0604](../xterm-420/pairs/2026-11-21T133650Z-0604/run.lisp) |
| demo <sub>verified</sub> | pass · visual-unconfirmed ×2 | (:route :checksum) | <img src="../xterm-420/pairs/2026-11-21T133650Z-0604/run.lisp.evidence/2026-11-21T133650Z-0604/1/9/captures/xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit--demo.png" alt="Captured terminal output" width="240"> | [2026-11-21T133650Z-0604](../xterm-420/pairs/2026-11-21T133650Z-0604/run.lisp) |
| [Remembering the cursor position with the screen-switching codes](../../library/xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor/README.md) · cursor-returns <sub>verified</sub> | pass ×2 |  |  | [2026-11-21T133650Z-0604](../xterm-420/pairs/2026-11-21T133650Z-0604/run.lisp) |
| demo <sub>verified</sub> | pass · visual-unconfirmed ×2 |  | <img src="../xterm-420/pairs/2026-11-21T133650Z-0604/run.lisp.evidence/2026-11-21T133650Z-0604/1/11/captures/xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor--demo.png" alt="Captured terminal output" width="240"> | [2026-11-21T133650Z-0604](../xterm-420/pairs/2026-11-21T133650Z-0604/run.lisp) |
| [A full-screen program starts on an empty second screen](../../library/xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry/README.md) · stale-text-cleared <sub>verified</sub> | pass ×2 | (:route :checksum) |  | [2026-11-21T133650Z-0604](../xterm-420/pairs/2026-11-21T133650Z-0604/run.lisp) |
| demo <sub>verified</sub> | pass · visual-unconfirmed ×2 | (:route :checksum) | <img src="../xterm-420/pairs/2026-11-21T133650Z-0604/run.lisp.evidence/2026-11-21T133650Z-0604/1/4/captures/xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry--demo.png" alt="Captured terminal output" width="240"> | [2026-11-21T133650Z-0604](../xterm-420/pairs/2026-11-21T133650Z-0604/run.lisp) |
| [The shell's text comes back after a full-screen program exits](../../library/xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit/README.md) · contents-return <sub>verified</sub> | pass ×2 | (:route :checksum) |  | [2026-11-21T133650Z-0604](../xterm-420/pairs/2026-11-21T133650Z-0604/run.lisp) |
| mode-reported <sub>verified</sub> | pass ×2 |  |  | [2026-11-21T133650Z-0604](../xterm-420/pairs/2026-11-21T133650Z-0604/run.lisp) |
| demo <sub>verified</sub> | pass · visual-unconfirmed ×2 | (:route :checksum) | <img src="../xterm-420/pairs/2026-11-21T133650Z-0604/run.lisp.evidence/2026-11-21T133650Z-0604/1/7/captures/xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit--demo.png" alt="Captured terminal output" width="240"> | [2026-11-21T133650Z-0604](../xterm-420/pairs/2026-11-21T133650Z-0604/run.lisp) |
| [Coming back from a full-screen program with the cursor where it was](../../library/xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor/README.md) · cursor-returns <sub>verified</sub> | pass ×2 |  |  | [2026-11-21T133650Z-0604](../xterm-420/pairs/2026-11-21T133650Z-0604/run.lisp) |
| demo <sub>verified</sub> | pass · visual-unconfirmed ×2 |  | <img src="../xterm-420/pairs/2026-11-21T133650Z-0604/run.lisp.evidence/2026-11-21T133650Z-0604/1/2/captures/xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor--demo.png" alt="Captured terminal output" width="240"> | [2026-11-21T133650Z-0604](../xterm-420/pairs/2026-11-21T133650Z-0604/run.lisp) |
