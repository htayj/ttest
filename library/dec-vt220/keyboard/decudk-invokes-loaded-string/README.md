# A loaded Shift-function key sends its text

The program loads UDK into Shift-F6, presses Shift-F6 and then clears the user-defined keys. Only one unlocked key definition is tested, not the whole programmable keyboard.

## What you should see

The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

## The original

![A loaded Shift-function key sends its text as the original showed it](exemplar.png)

Capture environment recorded; paired-acquisition metadata is retained when available.

Captured on **xterm with a VT220 programmable keyboard (stand-in)** <sub>`xterm-220-udk 412` · run `2026-11-16T195929Z-3572`, 2026-11-16T19:59:29Z, test `dec-vt220/keyboard/decudk-invokes-loaded-string#demo`</sub>

*Caveat:* Xterm stand-in with the admitted VT220 keyboard profile on an owned display, not DEC firmware. Diagnostic evidence does not establish hardware conformance.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/references/2026-11-19T004315Z-36b5/dec-vt220.lisp.card.md)<br><sub>Earlier runs: [2026-11-16T173304Z-e426](../../../../results/ghostty-vt/references/2026-11-16T173304Z-e426/v7-ghostty-vt220.lisp)</sub> | DEC VT220 (DEC Level 2) | ❌ fail | <a href="../../../../results/ghostty-vt/references/2026-11-19T004315Z-36b5/dec-vt220.lisp.evidence/dec-vt220/keyboard/decudk-invokes-loaded-string--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004315Z-36b5/dec-vt220.lisp.evidence/dec-vt220/keyboard/decudk-invokes-loaded-string--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004315Z-36b5/dec-vt220.lisp.evidence/dec-vt220/keyboard/decudk-invokes-loaded-string--demo.txt) |
| [xterm acting as a VT220](../../../../results/xterm-220/pairs/2026-11-21T203639Z-d89a/run.lisp.card.md)<br><sub>Earlier runs: [2026-11-16T173256Z-1540](../../../../results/xterm-220/references/2026-11-16T173256Z-1540/dec-vt220_keyboard_decudk-invokes-loaded-string_demo.lisp.card.md), [2026-11-16T173232Z-312d](../../../../results/xterm-220/references/2026-11-16T173232Z-312d/dec-vt220_keyboard_decudk-invokes-loaded-string_scored.lisp.card.md)</sub> | DEC VT220 (DEC Level 2) · all levels | ❌ fail | <a href="../../../../results/xterm-220/pairs/2026-11-21T203639Z-d89a/run.lisp.evidence/2026-11-21T203639Z-d89a/1/39/captures/dec-vt220-keyboard-decudk-invokes-loaded-string--demo.png"><img src="../../../../results/xterm-220/pairs/2026-11-21T203639Z-d89a/run.lisp.evidence/2026-11-21T203639Z-d89a/1/39/captures/dec-vt220-keyboard-decudk-invokes-loaded-string--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT220](../../../../results/xterm-220/pairs/2026-11-21T194936Z-e88f/run.lisp.card.md)<br><sub>Earlier runs: [2026-11-16T200618Z-9720](../../../../results/xterm-220/pairs/2026-11-16T200618Z-9720/run.lisp.card.md), [2026-11-16T200531Z-cbe9](../../../../results/xterm-220/pairs/2026-11-16T200531Z-cbe9/run.lisp.card.md)</sub> | DEC VT220 (DEC Level 2) · capped at level 2 | ❌ fail | <a href="../../../../results/xterm-220/pairs/2026-11-21T194936Z-e88f/run.lisp.evidence/2026-11-21T194936Z-e88f/1/39/captures/dec-vt220-keyboard-decudk-invokes-loaded-string--demo.png"><img src="../../../../results/xterm-220/pairs/2026-11-21T194936Z-e88f/run.lisp.evidence/2026-11-21T194936Z-e88f/1/39/captures/dec-vt220-keyboard-decudk-invokes-loaded-string--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm with a VT220 programmable keyboard](../../../../results/xterm-220-udk/pairs/2026-11-21T012714Z-8be6/run.lisp.card.md)<br><sub>Earlier runs: [2026-11-17T144414Z-5a27](../../../../results/xterm-220-udk/pairs/2026-11-17T144414Z-5a27/run.lisp.card.md), [2026-11-16T195929Z-3572](../../../../results/xterm-220-udk/pairs/2026-11-16T195929Z-3572/run.lisp.card.md)</sub> | DEC VT220 (DEC Level 2) | ✅ pass | <a href="../../../../results/xterm-220-udk/pairs/2026-11-21T012714Z-8be6/run.lisp.evidence/2026-11-21T012714Z-8be6/1/2/captures/dec-vt220-keyboard-decudk-invokes-loaded-string--demo.png"><img src="../../../../results/xterm-220-udk/pairs/2026-11-21T012714Z-8be6/run.lisp.evidence/2026-11-21T012714Z-8be6/1/2/captures/dec-vt220-keyboard-decudk-invokes-loaded-string--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm-220--dec-vt220](../../../../results/matrix/xterm-220--dec-vt220.md), [xterm-220-8bit--dec-vt220](../../../../results/matrix/xterm-220-8bit--dec-vt220.md), [xterm-220-udk--dec-vt220](../../../../results/matrix/xterm-220-udk--dec-vt220.md), [xterm-320--dec-vt320](../../../../results/matrix/xterm-320--dec-vt320.md), [xterm-420--dec-vt220](../../../../results/matrix/xterm-420--dec-vt220.md), [xterm-420--dec-vt420](../../../../results/matrix/xterm-420--dec-vt420.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [VT220 Programmer Reference Manual EK-VT220-RM-002](https://vt100.net/docs/vt220-rm/contents.html), EK-VT220-RM-002 — Chapter 4, §§4.15, 4.15.1, User Defined Keys (DECUDK), F6 selector 17, clear parameter Pc and lock parameter Pl

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt220/keyboard/decudk-invokes-loaded-string` · status verified-provisional · origin dec-vt220 · home `dec-vt220` · sequences `DCS Pc;Pl|Ky/St ST`</sub>
