# Stepping right, or scrolling sideways at the right margin

This request moves the cursor one column to the right; when the cursor is already at the right margin, the text inside the margins slides one column to the left instead, so a program can scroll a wide document sideways through a window.

## What you should see

Three rows of a frame, with arrows outside the bars on both sides. Inside the frame the text slid three columns to the left: it starts with 3 instead of 0, and three blank columns stand before the right bar. The arrows and bars did not move. If the text inside is still 0123456789ABCDEFGHIJK, the sideways scroll did not happen; if the arrows moved, it ignored the margins.

## The original

No exemplar has been captured yet; it will come from **xterm acting as a VT420**.

*Caveat:* Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.card.md#dec-vt420-scroll-decfi-scrolls-left-at-right-margin) | DEC VT420 (DEC Level 4) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.evidence/dec-vt420/scroll/decfi-scrolls-left-at-right-margin--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.evidence/dec-vt420/scroll/decfi-scrolls-left-at-right-margin--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.card.md#dec-vt420-scroll-decfi-scrolls-left-at-right-margin) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.evidence/dec-vt420/scroll/decfi-scrolls-left-at-right-margin--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.evidence/dec-vt420/scroll/decfi-scrolls-left-at-right-margin--demo.txt) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T195621Z.lisp.card.md#dec-vt420-scroll-decfi-scrolls-left-at-right-margin) | DEC VT420 (DEC Level 4) | ❌ fail | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T195621Z.lisp.evidence/dec-vt420/scroll/decfi-scrolls-left-at-right-margin--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-15T205632Z.lisp.card.md#dec-vt420-scroll-decfi-scrolls-left-at-right-margin) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | [screenshot demo](../../../../results/xterm-520/run-2026-11-15T205632Z.lisp.evidence/dec-vt420/scroll/decfi-scrolls-left-at-right-margin--demo.png) |

## Sources

- [VT420 Programmer Reference Manual EK-VT420-RM.002](https://vt100.net/mirror/mds-199909/cd3/term/vt420rm2.pdf), EK-VT420-RM.002, second edition, February 1992 — Chapter 10, Forward Index (DECFI), p. 177 to 178
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, 5.4.3, FORWARD INDEX DECFI, p. 5-37 to 5-38
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECFI—Forward Index

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt420/scroll/decfi-scrolls-left-at-right-margin` · status draft · origin dec-vt420 · home `dec-vt420` · sequences `ESC 9NAMEDECFI`, `DECSLRM: CSI Pl;Pr s`</sub>
