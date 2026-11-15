# A scrolling region must be at least two rows

The smallest scrolling region a DEC terminal accepts is two rows. A request for a one-row region, or one whose bottom is above its top, is ignored completely: the old region stays and the cursor stays where it was.

## What you should see

Two bars of = mark a region, rows 5 to 10. The letter A covers the dot on row 7, where the cursor was when a one-row region (row 8 only) was requested: the request did nothing. B covers the dot on row 10: it was written after moving the cursor down 20 rows from A, which stops at the old region's last row. When the bad request is obeyed, A lands in the top-left corner, and B lands below the bars.

## The original

![A scrolling region must be at least two rows as the original showed it](exemplar.png)

Captured on **Genuine VT100 firmware (emulated)** <sub>`terminal-simulator-vt100 0-unstable-2024-03-03` · run `2026-11-15T203321Z-9f27`, 2026-11-15T20:33:21Z, test `dec-vt100/scroll/decstbm-rejects-single-line-region#demo`</sub>

*Caveat:* Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T203641Z.lisp.card.md#dec-vt100-scroll-decstbm-rejects-single-line-region) | DEC VT100 (strict; AVO optional) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T203641Z.lisp.evidence/dec-vt100/scroll/decstbm-rejects-single-line-region--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T203641Z.lisp.evidence/dec-vt100/scroll/decstbm-rejects-single-line-region--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T210007Z.lisp.card.md#dec-vt100-scroll-decstbm-rejects-single-line-region) | DEC VT102 (DEC Level 1) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T210007Z.lisp.evidence/dec-vt100/scroll/decstbm-rejects-single-line-region--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T210007Z.lisp.evidence/dec-vt100/scroll/decstbm-rejects-single-line-region--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.card.md#dec-vt100-scroll-decstbm-rejects-single-line-region) | DEC VT220 (DEC Level 2) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.evidence/dec-vt100/scroll/decstbm-rejects-single-line-region--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.evidence/dec-vt100/scroll/decstbm-rejects-single-line-region--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.card.md#dec-vt100-scroll-decstbm-rejects-single-line-region) | DEC VT320 (DEC Level 3) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.evidence/dec-vt100/scroll/decstbm-rejects-single-line-region--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.evidence/dec-vt100/scroll/decstbm-rejects-single-line-region--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.card.md#dec-vt100-scroll-decstbm-rejects-single-line-region) | DEC VT420 (DEC Level 4) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.evidence/dec-vt100/scroll/decstbm-rejects-single-line-region--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.evidence/dec-vt100/scroll/decstbm-rejects-single-line-region--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.card.md#dec-vt100-scroll-decstbm-rejects-single-line-region) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.evidence/dec-vt100/scroll/decstbm-rejects-single-line-region--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.evidence/dec-vt100/scroll/decstbm-rejects-single-line-region--demo.txt) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-2026-11-15T203316Z.lisp.card.md#dec-vt100-scroll-decstbm-rejects-single-line-region) | DEC VT100 (strict; AVO optional) | ✅ pass | [screenshot demo](../../../../results/terminal-simulator-vt100/run-2026-11-15T203316Z.lisp.evidence/dec-vt100/scroll/decstbm-rejects-single-line-region--demo.png) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T205513Z.lisp.card.md#dec-vt100-scroll-decstbm-rejects-single-line-region) | DEC VT102 (DEC Level 1) | ✅ pass | [screenshot demo](../../../../results/xterm-102/run-2026-11-15T205513Z.lisp.evidence/dec-vt100/scroll/decstbm-rejects-single-line-region--demo.png) |
| [xterm acting as a VT220](../../../../results/xterm-220/v4-mode-observer.lisp.card.md#dec-vt100-scroll-decstbm-rejects-single-line-region) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-220/v4-mode-observer.lisp.evidence/dec-vt100/scroll/decstbm-rejects-single-line-region--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-15T205547Z.lisp.card.md#dec-vt100-scroll-decstbm-rejects-single-line-region) | DEC VT320 (DEC Level 3) | ✅ pass | [screenshot demo](../../../../results/xterm-320/run-2026-11-15T205547Z.lisp.evidence/dec-vt100/scroll/decstbm-rejects-single-line-region--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T205054Z.lisp.card.md#dec-vt100-scroll-decstbm-rejects-single-line-region) | DEC VT100 (strict; AVO optional) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T205054Z.lisp.evidence/dec-vt100/scroll/decstbm-rejects-single-line-region--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/v4-vt220-checksum.lisp.card.md#dec-vt100-scroll-decstbm-rejects-single-line-region) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-420/v4-vt220-checksum.lisp.evidence/dec-vt100/scroll/decstbm-rejects-single-line-region--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T195621Z.lisp.card.md#dec-vt100-scroll-decstbm-rejects-single-line-region) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T195621Z.lisp.evidence/dec-vt100/scroll/decstbm-rejects-single-line-region--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-15T205632Z.lisp.card.md#dec-vt100-scroll-decstbm-rejects-single-line-region) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-15T205632Z.lisp.evidence/dec-vt100/scroll/decstbm-rejects-single-line-region--demo.png) |

## Sources

- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — Chapter 3, 3.3.3, DECSTBM (the minimum region is two lines; the top margin must be less than the bottom margin)
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, SET TOP AND BOTTOM MARGINS (DECSTBM), note 2 (ignored, not executed)

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt100/scroll/decstbm-rejects-single-line-region` · status verified · origin dec-vt100 · home `dec-vt100` · sequences `DECSTBM: CSI Pt;Pb r`</sub>
