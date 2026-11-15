# The one-byte form of the command prefix works

Most terminal commands start with the two characters ESC and \[. VT220-class terminals also accept a single special byte that means the same thing, which 8-bit programs use to save a character per command. A terminal with this ability must treat the one-byte form exactly like the two-character one.

## What you should see

The cursor was moved with the one-byte form of the command prefix to row 6, column 40, and a \* was written there, so it covers the dot after "one-byte jump here -&gt;". The line "Terminal answered:" must match "Correct answer: row 6, column 41", the place after the \*. A terminal that does not accept the one-byte form prints the rest of the command as text, "6;40H", near the top-left, and the \* lands next to it.

## The original

![The one-byte form of the command prefix works as the original showed it](exemplar.png)

Captured on **xterm acting as an eight-bit VT220 (stand-in)** <sub>`xterm-220-8bit 412` · run `2026-11-15T221217Z-1afc`, 2026-11-15T22:12:17Z, test `dec-vt220/level/c1-csi-byte-starts-control-sequence#demo`</sub>

*Caveat:* Stand-in: xterm configured as a VT220 with UTF-8 disabled for raw eight-bit controls, not DEC VT220 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.card.md#dec-vt220-level-c1-csi-byte-starts-control-sequence) | DEC VT220 (DEC Level 2) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.evidence/dec-vt220/level/c1-csi-byte-starts-control-sequence--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.evidence/dec-vt220/level/c1-csi-byte-starts-control-sequence--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt220-level-c1-csi-byte-starts-control-sequence) | DEC VT320 (DEC Level 3) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt220/level/c1-csi-byte-starts-control-sequence--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt220/level/c1-csi-byte-starts-control-sequence--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.card.md#dec-vt220-level-c1-csi-byte-starts-control-sequence) | DEC VT420 (DEC Level 4) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.evidence/dec-vt220/level/c1-csi-byte-starts-control-sequence--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.evidence/dec-vt220/level/c1-csi-byte-starts-control-sequence--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#dec-vt220-level-c1-csi-byte-starts-control-sequence) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.evidence/dec-vt220/level/c1-csi-byte-starts-control-sequence--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.evidence/dec-vt220/level/c1-csi-byte-starts-control-sequence--demo.txt) |
| [xterm acting as a VT220](../../../../results/xterm-220/run-2026-11-15T221135Z.lisp.card.md#dec-vt220-level-c1-csi-byte-starts-control-sequence) | DEC VT220 (DEC Level 2) | ❌ fail | [screenshot demo](../../../../results/xterm-220/run-2026-11-15T221135Z.lisp.evidence/dec-vt220/level/c1-csi-byte-starts-control-sequence--demo.png) |
| [xterm acting as an eight-bit VT220](../../../../results/xterm-220-8bit/run-2026-11-15T221217Z.lisp.card.md#dec-vt220-level-c1-csi-byte-starts-control-sequence) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-220-8bit/run-2026-11-15T221217Z.lisp.evidence/dec-vt220/level/c1-csi-byte-starts-control-sequence--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-15T221757Z.lisp.card.md#dec-vt220-level-c1-csi-byte-starts-control-sequence) | DEC VT320 (DEC Level 3) | ❌ fail | [screenshot demo](../../../../results/xterm-320/run-2026-11-15T221757Z.lisp.evidence/dec-vt220/level/c1-csi-byte-starts-control-sequence--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T221141Z.lisp.card.md#dec-vt220-level-c1-csi-byte-starts-control-sequence) | DEC VT220 (DEC Level 2) | ❌ fail | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T221141Z.lisp.evidence/dec-vt220/level/c1-csi-byte-starts-control-sequence--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.card.md#dec-vt220-level-c1-csi-byte-starts-control-sequence) | DEC VT420 (DEC Level 4) | ❌ fail | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.evidence/dec-vt220/level/c1-csi-byte-starts-control-sequence--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#dec-vt220-level-c1-csi-byte-starts-control-sequence) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | [screenshot demo](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.evidence/dec-vt220/level/c1-csi-byte-starts-control-sequence--demo.png) |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#dec-vt220-level-c1-csi-byte-starts-control-sequence) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | [screenshot demo](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.evidence/dec-vt220/level/c1-csi-byte-starts-control-sequence--demo.png) |

## Sources

- [VT220 Programmer Reference Manual EK-VT220-RM-002](https://vt100.net/docs/vt220-rm/contents.html), EK-VT220-RM-002 — Chapter 4, 4.2 Control Characters, Table 4-2 C1 Control Characters Recognized, CSI
- [VT220 Programmer Reference Manual EK-VT220-RM-002](https://vt100.net/docs/vt220-rm/contents.html), EK-VT220-RM-002 — Chapter 4, 4.3 Compatibility Level (DECSCL), Table 4-3, 7 or 8 bits
- [VT220 Programmer Reference Manual EK-VT220-RM-002](https://vt100.net/docs/vt220-rm/contents.html), EK-VT220-RM-002 — Chapter 4, 4.5 Select C1 Controls ("The terminal always accepts 7-bit or 8-bit forms for C1 controls")

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt220/level/c1-csi-byte-starts-control-sequence` · status verified-provisional · origin dec-vt220 · home `dec-vt220` · sequences `9B NAME CSI`</sub>
