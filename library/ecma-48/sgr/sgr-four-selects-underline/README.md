# Underlined text

A program can switch on underlining for whatever it writes next, until it switches it off again. Programs use it to mark links, file names and the current choice in a menu.

## What you should see

The word UNDERLINED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal UNDERLINED has a line under it, while the surrounding words look ordinary. When the terminal does not support this style, UNDERLINED looks exactly like the words around it.

## The original

![Underlined text as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420 (stand-in)** <sub>`xterm-420 412` · run `2026-11-15T211221Z-3b91`, 2026-11-15T21:12:21Z, test `ecma-48/sgr/sgr-four-selects-underline#demo`</sub>

*Caveat:* The VT100 is the first main implementer of these renditions, but the emulated VT100 has no Advanced Video Option and can show only one kind of highlighting, so xterm set up to identify as a VT420 stands in: a modern reimplementation, not DEC firmware. Neither terminal is the standard itself.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T211216Z.lisp.card.md#ecma-48-sgr-sgr-four-selects-underline) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T211216Z.lisp.evidence/ecma-48/sgr/sgr-four-selects-underline--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T211216Z.lisp.evidence/ecma-48/sgr/sgr-four-selects-underline--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T203641Z.lisp.card.md#ecma-48-sgr-sgr-four-selects-underline) | DEC VT100 (strict; AVO optional) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T203641Z.lisp.evidence/ecma-48/sgr/sgr-four-selects-underline--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T203641Z.lisp.evidence/ecma-48/sgr/sgr-four-selects-underline--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T210007Z.lisp.card.md#ecma-48-sgr-sgr-four-selects-underline) | DEC VT102 (DEC Level 1) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T210007Z.lisp.evidence/ecma-48/sgr/sgr-four-selects-underline--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T210007Z.lisp.evidence/ecma-48/sgr/sgr-four-selects-underline--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.card.md#ecma-48-sgr-sgr-four-selects-underline) | DEC VT220 (DEC Level 2) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.evidence/ecma-48/sgr/sgr-four-selects-underline--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.evidence/ecma-48/sgr/sgr-four-selects-underline--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.card.md#ecma-48-sgr-sgr-four-selects-underline) | DEC VT320 (DEC Level 3) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.evidence/ecma-48/sgr/sgr-four-selects-underline--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.evidence/ecma-48/sgr/sgr-four-selects-underline--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.card.md#ecma-48-sgr-sgr-four-selects-underline) | DEC VT420 (DEC Level 4) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.evidence/ecma-48/sgr/sgr-four-selects-underline--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.evidence/ecma-48/sgr/sgr-four-selects-underline--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.card.md#ecma-48-sgr-sgr-four-selects-underline) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.evidence/ecma-48/sgr/sgr-four-selects-underline--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.evidence/ecma-48/sgr/sgr-four-selects-underline--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T200417Z.lisp.card.md#ecma-48-sgr-sgr-four-selects-underline) | XTerm extensions (xterm-originated control functions, modes and protocols) | ❔ unobservable | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T200417Z.lisp.evidence/ecma-48/sgr/sgr-four-selects-underline--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T200417Z.lisp.evidence/ecma-48/sgr/sgr-four-selects-underline--demo.txt) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-2026-11-15T211059Z.lisp.card.md#ecma-48-sgr-sgr-four-selects-underline) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ❔ unobservable | [screenshot demo](../../../../results/terminal-simulator-vt100/run-2026-11-15T211059Z.lisp.evidence/ecma-48/sgr/sgr-four-selects-underline--demo.png) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-2026-11-15T203316Z.lisp.card.md#ecma-48-sgr-sgr-four-selects-underline) | DEC VT100 (strict; AVO optional) | ❔ unobservable | [screenshot demo](../../../../results/terminal-simulator-vt100/run-2026-11-15T203316Z.lisp.evidence/ecma-48/sgr/sgr-four-selects-underline--demo.png) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T205513Z.lisp.card.md#ecma-48-sgr-sgr-four-selects-underline) | DEC VT102 (DEC Level 1) | ❔ unobservable | [screenshot demo](../../../../results/xterm-102/run-2026-11-15T205513Z.lisp.evidence/ecma-48/sgr/sgr-four-selects-underline--demo.png) |
| [xterm acting as a VT220](../../../../results/xterm-220/v4-mode-observer.lisp.card.md#ecma-48-sgr-sgr-four-selects-underline) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-220/v4-mode-observer.lisp.evidence/ecma-48/sgr/sgr-four-selects-underline--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-15T205547Z.lisp.card.md#ecma-48-sgr-sgr-four-selects-underline) | DEC VT320 (DEC Level 3) | ✅ pass | [screenshot demo](../../../../results/xterm-320/run-2026-11-15T205547Z.lisp.evidence/ecma-48/sgr/sgr-four-selects-underline--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T211220Z.lisp.card.md#ecma-48-sgr-sgr-four-selects-underline) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T211220Z.lisp.evidence/ecma-48/sgr/sgr-four-selects-underline--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T205054Z.lisp.card.md#ecma-48-sgr-sgr-four-selects-underline) | DEC VT100 (strict; AVO optional) | ❔ unobservable | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T205054Z.lisp.evidence/ecma-48/sgr/sgr-four-selects-underline--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/v4-vt220-checksum.lisp.card.md#ecma-48-sgr-sgr-four-selects-underline) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-420/v4-vt220-checksum.lisp.evidence/ecma-48/sgr/sgr-four-selects-underline--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T195621Z.lisp.card.md#ecma-48-sgr-sgr-four-selects-underline) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T195621Z.lisp.evidence/ecma-48/sgr/sgr-four-selects-underline--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T200405Z.lisp.card.md#ecma-48-sgr-sgr-four-selects-underline) | XTerm extensions (xterm-originated control functions, modes and protocols) | ❔ unobservable | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T200405Z.lisp.evidence/ecma-48/sgr/sgr-four-selects-underline--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-15T205632Z.lisp.card.md#ecma-48-sgr-sgr-four-selects-underline) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-15T205632Z.lisp.evidence/ecma-48/sgr/sgr-four-selects-underline--demo.png) |

## Sources

- [ECMA-48 Control Functions for Coded Character Sets](https://ecma-international.org/wp-content/uploads/ECMA-48_5th_edition_june_1991.pdf), 5th edition, June 1991 — 8.3.117 SGR, p. 61
- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — Chapter 3, 3.3.3, SGR – Select Graphic Rendition
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — SGR—Select Graphic Rendition

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`ecma-48/sgr/sgr-four-selects-underline` · status verified-provisional · origin ecma-48 · home `ecma-48` · sequences `SGR: CSI Pm m`</sub>
