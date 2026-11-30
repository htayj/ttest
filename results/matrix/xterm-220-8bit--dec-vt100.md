# xterm-220-8bit--dec-vt100

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Declared diagnostic; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Arrow keys switch their reports](../../library/dec-vt100/keyboard/decckm-selects-cursor-encoding/README.md) · demo <sub>draft</sub> | pass ×2 | input bytes `ESC O A ESC O B ESC O C ESC O D [hex: 1B 4F 41 1B 4F 42 1B 4F 43 1B 4F 44] (gui)` | <img src="../xterm-220-8bit/pairs/2026-11-16T201310Z-e06c/run.lisp.evidence/2026-11-16T201310Z-e06c/1/1/captures/dec-vt100-keyboard-decckm-selects-cursor-encoding--demo.png" alt="Captured terminal output" width="240"> | [2026-11-16T201310Z-e06c](../xterm-220-8bit/pairs/2026-11-16T201310Z-e06c/run.lisp) |
