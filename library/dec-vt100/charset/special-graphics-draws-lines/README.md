# Drawing boxes with the line-drawing characters

DEC terminals have a line-drawing character set. After switching to it, some lowercase letters appear as pieces of lines and corners, which programs use to draw boxes, menus and tables. A terminal that gets the mapping wrong draws broken frames or plain letters.

## What you should see

A closed rectangular frame with a vertical divider down its middle and a crossing where a horizontal divider meets it, drawn with continuous lines and corners. Below it, the eleven letters j k l m n q t u v w x are each followed by the piece they stand for. When the set is not supported, the frame shows as plain letters such as lqqqk and x.

## The original

![Drawing boxes with the line-drawing characters as the original showed it](exemplar.png)

Captured on **Genuine VT100 firmware (emulated)** <sub>`terminal-simulator-vt100 0-unstable-2024-03-03` · run `2026-11-15T203321Z-9f27`, 2026-11-15T20:33:21Z, test `dec-vt100/charset/special-graphics-draws-lines#demo`</sub>

*Caveat:* Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T203641Z.lisp.card.md#dec-vt100-charset-special-graphics-draws-lines) | DEC VT100 (strict; AVO optional) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T203641Z.lisp.evidence/dec-vt100/charset/special-graphics-draws-lines--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T203641Z.lisp.evidence/dec-vt100/charset/special-graphics-draws-lines--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T210007Z.lisp.card.md#dec-vt100-charset-special-graphics-draws-lines) | DEC VT102 (DEC Level 1) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T210007Z.lisp.evidence/dec-vt100/charset/special-graphics-draws-lines--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T210007Z.lisp.evidence/dec-vt100/charset/special-graphics-draws-lines--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.card.md#dec-vt100-charset-special-graphics-draws-lines) | DEC VT220 (DEC Level 2) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.evidence/dec-vt100/charset/special-graphics-draws-lines--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.evidence/dec-vt100/charset/special-graphics-draws-lines--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.card.md#dec-vt100-charset-special-graphics-draws-lines) | DEC VT320 (DEC Level 3) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.evidence/dec-vt100/charset/special-graphics-draws-lines--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.evidence/dec-vt100/charset/special-graphics-draws-lines--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.card.md#dec-vt100-charset-special-graphics-draws-lines) | DEC VT420 (DEC Level 4) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.evidence/dec-vt100/charset/special-graphics-draws-lines--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.evidence/dec-vt100/charset/special-graphics-draws-lines--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.card.md#dec-vt100-charset-special-graphics-draws-lines) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.evidence/dec-vt100/charset/special-graphics-draws-lines--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.evidence/dec-vt100/charset/special-graphics-draws-lines--demo.txt) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-2026-11-15T203316Z.lisp.card.md#dec-vt100-charset-special-graphics-draws-lines) | DEC VT100 (strict; AVO optional) | ❔ unobservable | [screenshot demo](../../../../results/terminal-simulator-vt100/run-2026-11-15T203316Z.lisp.evidence/dec-vt100/charset/special-graphics-draws-lines--demo.png) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T205513Z.lisp.card.md#dec-vt100-charset-special-graphics-draws-lines) | DEC VT102 (DEC Level 1) | ❔ unobservable | [screenshot demo](../../../../results/xterm-102/run-2026-11-15T205513Z.lisp.evidence/dec-vt100/charset/special-graphics-draws-lines--demo.png) |
| [xterm acting as a VT220](../../../../results/xterm-220/v4-mode-observer.lisp.card.md#dec-vt100-charset-special-graphics-draws-lines) | DEC VT220 (DEC Level 2) | ❔ unobservable | [screenshot demo](../../../../results/xterm-220/v4-mode-observer.lisp.evidence/dec-vt100/charset/special-graphics-draws-lines--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-15T205547Z.lisp.card.md#dec-vt100-charset-special-graphics-draws-lines) | DEC VT320 (DEC Level 3) | ❔ unobservable | [screenshot demo](../../../../results/xterm-320/run-2026-11-15T205547Z.lisp.evidence/dec-vt100/charset/special-graphics-draws-lines--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T205054Z.lisp.card.md#dec-vt100-charset-special-graphics-draws-lines) | DEC VT100 (strict; AVO optional) | ❔ unobservable | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T205054Z.lisp.evidence/dec-vt100/charset/special-graphics-draws-lines--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/v4-vt220-checksum.lisp.card.md#dec-vt100-charset-special-graphics-draws-lines) | DEC VT220 (DEC Level 2) | ❔ unobservable | [screenshot demo](../../../../results/xterm-420/v4-vt220-checksum.lisp.evidence/dec-vt100/charset/special-graphics-draws-lines--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T195621Z.lisp.card.md#dec-vt100-charset-special-graphics-draws-lines) | DEC VT420 (DEC Level 4) | ❔ unobservable | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T195621Z.lisp.evidence/dec-vt100/charset/special-graphics-draws-lines--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-15T205632Z.lisp.card.md#dec-vt100-charset-special-graphics-draws-lines) | DEC VT520 / VT525 (DEC Level 5) | ❔ unobservable | [screenshot demo](../../../../results/xterm-520/run-2026-11-15T205632Z.lisp.evidence/dec-vt100/charset/special-graphics-draws-lines--demo.png) |

## Sources

- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — Chapter 3, 3.1, Table 3-9 Special Graphics Characters
- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — Chapter 3, 3.3.3, SCS (ESC ( 0: Special Graphics)
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Appendix A, VT52 Emulation, Table 2 Special Character and Line Drawing Set

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt100/charset/special-graphics-draws-lines` · status verified-provisional · origin dec-vt100 · home `dec-vt100` · sequences `ESC (0NAMESCS`</sub>
