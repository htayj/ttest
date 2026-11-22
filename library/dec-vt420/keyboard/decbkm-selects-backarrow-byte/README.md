# Backarrow can send Backspace or Delete

The demo taps Backspace twice. Backarrow mode set sends byte 8; mode reset sends byte 127. Neither byte is printed directly: the page spells out the captured bytes.

## What you should see

The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

## The original

No exemplar has been captured yet; it will come from **xterm acting as a VT420**.

*Caveat:* Xterm stand-in on an owned display, not DEC firmware. Diagnostic evidence does not establish hardware conformance.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt420-keyboard-decbkm-selects-backarrow-byte)<br><sub>Earlier runs: [2026-11-16T173314Z-0951](../../../../results/ghostty-vt/references/2026-11-16T173314Z-0951/v7-ghostty-vt420.lisp)</sub> | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/ghostty-vt/references/2026-11-19T004326Z-c3a7/dec-vt420.lisp.evidence/dec-vt420/keyboard/decbkm-selects-backarrow-byte--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004326Z-c3a7/dec-vt420.lisp.evidence/dec-vt420/keyboard/decbkm-selects-backarrow-byte--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004326Z-c3a7/dec-vt420.lisp.evidence/dec-vt420/keyboard/decbkm-selects-backarrow-byte--demo.txt) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.card.md#dec-vt420-keyboard-decbkm-selects-backarrow-byte)<br><sub>Earlier runs: [2026-11-16T173550Z-7154](../../../../results/xterm-420/references/2026-11-16T173550Z-7154/dec-vt420_keyboard_decbkm-selects-backarrow-byte_scored.lisp.card.md)</sub> | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/xterm-420/references/2026-11-16T173615Z-4e53/dec-vt420_keyboard_decbkm-selects-backarrow-byte_demo.lisp.evidence/2026-11-16T173615Z-4e53/1/1/captures/dec-vt420-keyboard-decbkm-selects-backarrow-byte--demo.png"><img src="../../../../results/xterm-420/references/2026-11-16T173615Z-4e53/dec-vt420_keyboard_decbkm-selects-backarrow-byte_demo.lisp.evidence/2026-11-16T173615Z-4e53/1/1/captures/dec-vt420-keyboard-decbkm-selects-backarrow-byte--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm-420--dec-vt420](../../../../results/matrix/xterm-420--dec-vt420.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [VT420 Programmer Reference Manual EK-VT420-RM.002](https://vt100.net/mirror/mds-199909/cd3/term/vt420rm2.pdf), EK-VT420-RM.002, second edition, February 1992 — Chapter 11, Backarrow Key Mode (DECBKM), printed pp. 188–189
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECBKM—Backarrow Key Mode
- [Host Interface Functions Checklist (Peter Sichel, DEC)](https://invisible-island.net/xterm/ctlseqs/dec_term_function_checklist.pdf), 12 January 1994 — SM/RM DEC Private 67=DECBKM, first used VT340, VT420

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt420/keyboard/decbkm-selects-backarrow-byte` · status draft · origin dec-vt420 · home `dec-vt420` · sequences `DECBKM: CSI ?67 h`</sub>
