# Switching the whole screen to dark-on-light

A DEC terminal can turn its whole screen to dark letters on a light background and back. Programs use it as a visual bell, flashing the screen instead of beeping. This checks that the terminal keeps track of the setting; how the screen actually looks is checked from the pictures.

## What you should see

The whole screen is light with dark letters, and the text says so. When the screen stays dark with light letters, the setting was ignored.

## The original

![Switching the whole screen to dark-on-light as the original showed it](exemplar.png)

Captured on **Genuine VT100 firmware (emulated)** <sub>`terminal-simulator-vt100 0-unstable-2024-03-03` · run `2026-11-15T221032Z-3803`, 2026-11-15T22:10:32Z, test `dec-vt100/modes/decscnm-is-a-mode#demo`</sub>

*Caveat:* Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T011123Z.lisp.card.md#dec-vt100-modes-decscnm-is-a-mode) | DEC VT100 (strict; AVO optional) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T011123Z.lisp.evidence/dec-vt100/modes/decscnm-is-a-mode--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T011123Z.lisp.evidence/dec-vt100/modes/decscnm-is-a-mode--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-m2c5-dec-vt102.lisp.card.md#dec-vt100-modes-decscnm-is-a-mode) | DEC VT102 (DEC Level 1) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-m2c5-dec-vt102.lisp.evidence/dec-vt100/modes/decscnm-is-a-mode--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-m2c5-dec-vt102.lisp.evidence/dec-vt100/modes/decscnm-is-a-mode--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.card.md#dec-vt100-modes-decscnm-is-a-mode) | DEC VT220 (DEC Level 2) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.evidence/dec-vt100/modes/decscnm-is-a-mode--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.evidence/dec-vt100/modes/decscnm-is-a-mode--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt100-modes-decscnm-is-a-mode) | DEC VT320 (DEC Level 3) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt100/modes/decscnm-is-a-mode--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt100/modes/decscnm-is-a-mode--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt100-modes-decscnm-is-a-mode) | DEC VT420 (DEC Level 4) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt100/modes/decscnm-is-a-mode--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt100/modes/decscnm-is-a-mode--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt100-modes-decscnm-is-a-mode) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt100/modes/decscnm-is-a-mode--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt100/modes/decscnm-is-a-mode--demo.txt) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-2026-11-16T010750Z.lisp.card.md#dec-vt100-modes-decscnm-is-a-mode) | DEC VT100 (strict; AVO optional) | ❔ unobservable | [screenshot demo](../../../../results/terminal-simulator-vt100/run-2026-11-16T010750Z.lisp.evidence/dec-vt100/modes/decscnm-is-a-mode--demo.png) |
| [tmux inside xterm](../../../../results/tmux-in-xterm/run-2026-11-16T010844Z.lisp.card.md#dec-vt100-modes-decscnm-is-a-mode) | DEC VT102 (DEC Level 1) | ❌ fail | [screenshot demo](../../../../results/tmux-in-xterm/run-2026-11-16T010844Z.lisp.evidence/dec-vt100/modes/decscnm-is-a-mode--demo.png) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T235306Z.lisp.card.md#dec-vt100-modes-decscnm-is-a-mode) | DEC VT100 (strict; AVO optional) | ✅ pass | [screenshot demo](../../../../results/xterm-102/run-2026-11-15T235306Z.lisp.evidence/dec-vt100/modes/decscnm-is-a-mode--demo.png) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-16T010513Z.lisp.card.md#dec-vt100-modes-decscnm-is-a-mode) | DEC VT102 (DEC Level 1) | ✅ pass | [screenshot demo](../../../../results/xterm-102/run-2026-11-16T010513Z.lisp.evidence/dec-vt100/modes/decscnm-is-a-mode--demo.png) |
| [xterm acting as a VT220](../../../../results/xterm-220/run-2026-11-16T010951Z.lisp.card.md#dec-vt100-modes-decscnm-is-a-mode) | DEC VT102 (DEC Level 1) | ✅ pass | [screenshot demo](../../../../results/xterm-220/run-2026-11-16T010951Z.lisp.evidence/dec-vt100/modes/decscnm-is-a-mode--demo.png) |
| [xterm acting as a VT220](../../../../results/xterm-220/run-2026-11-16T010752Z.lisp.card.md#dec-vt100-modes-decscnm-is-a-mode) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-220/run-2026-11-16T010752Z.lisp.evidence/dec-vt100/modes/decscnm-is-a-mode--demo.png) |
| [xterm acting as an eight-bit VT220](../../../../results/xterm-220-8bit/run-2026-11-16T011852Z.lisp.card.md#dec-vt100-modes-decscnm-is-a-mode) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-220-8bit/run-2026-11-16T011852Z.lisp.evidence/dec-vt100/modes/decscnm-is-a-mode--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-16T013236Z.lisp.card.md#dec-vt100-modes-decscnm-is-a-mode) | DEC VT102 (DEC Level 1) | ✅ pass | [screenshot demo](../../../../results/xterm-320/run-2026-11-16T013236Z.lisp.evidence/dec-vt100/modes/decscnm-is-a-mode--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-16T013044Z.lisp.card.md#dec-vt100-modes-decscnm-is-a-mode) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-320/run-2026-11-16T013044Z.lisp.evidence/dec-vt100/modes/decscnm-is-a-mode--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-16T012843Z.lisp.card.md#dec-vt100-modes-decscnm-is-a-mode) | DEC VT320 (DEC Level 3) | ✅ pass | [screenshot demo](../../../../results/xterm-320/run-2026-11-16T012843Z.lisp.evidence/dec-vt100/modes/decscnm-is-a-mode--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T011128Z.lisp.card.md#dec-vt100-modes-decscnm-is-a-mode) | DEC VT100 (strict; AVO optional) | ❔ unobservable | [screenshot demo](../../../../results/xterm-420/run-2026-11-16T011128Z.lisp.evidence/dec-vt100/modes/decscnm-is-a-mode--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T011154Z.lisp.card.md#dec-vt100-modes-decscnm-is-a-mode) | DEC VT102 (DEC Level 1) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-16T011154Z.lisp.evidence/dec-vt100/modes/decscnm-is-a-mode--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010955Z.lisp.card.md#dec-vt100-modes-decscnm-is-a-mode) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-16T010955Z.lisp.evidence/dec-vt100/modes/decscnm-is-a-mode--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010753Z.lisp.card.md#dec-vt100-modes-decscnm-is-a-mode) | DEC VT320 (DEC Level 3) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-16T010753Z.lisp.evidence/dec-vt100/modes/decscnm-is-a-mode--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.card.md#dec-vt100-modes-decscnm-is-a-mode) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.evidence/dec-vt100/modes/decscnm-is-a-mode--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011525Z.lisp.card.md#dec-vt100-modes-decscnm-is-a-mode) | DEC VT102 (DEC Level 1) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T011525Z.lisp.evidence/dec-vt100/modes/decscnm-is-a-mode--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011330Z.lisp.card.md#dec-vt100-modes-decscnm-is-a-mode) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T011330Z.lisp.evidence/dec-vt100/modes/decscnm-is-a-mode--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011131Z.lisp.card.md#dec-vt100-modes-decscnm-is-a-mode) | DEC VT320 (DEC Level 3) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T011131Z.lisp.evidence/dec-vt100/modes/decscnm-is-a-mode--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.card.md#dec-vt100-modes-decscnm-is-a-mode) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.evidence/dec-vt100/modes/decscnm-is-a-mode--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt100-modes-decscnm-is-a-mode) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.evidence/dec-vt100/modes/decscnm-is-a-mode--demo.png) |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt100-modes-decscnm-is-a-mode) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt100/modes/decscnm-is-a-mode--demo.png) |

## Sources

- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — Chapter 3, 3.3.3, DECSCNM
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, DECSCNM

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt100/modes/decscnm-is-a-mode` · status verified-provisional · origin dec-vt100 · home `dec-vt100` · sequences `DECSCNM: CSI ?5 h`</sub>
