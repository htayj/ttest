# Setting a scrolling region with origin mode on sends the cursor to the top of the region

Origin mode makes the screen act as if it started at the top of the scrolling region. Setting the region while it is on puts the cursor at the top-left of the region, and the terminal's cursor report then counts rows from the top of the region, so the cursor reads as row 1, column 1 even though it sits on a lower row of the screen.

## What you should see

Two bars of = mark a region, rows 5 to 10. The letter O covers the dot at the start of row 5, the first row of the region: it was written right after the region was set with origin mode on while the cursor was near the bottom-right corner. When setting a region leaves the cursor where it was, or homes it to the top of the screen, O appears elsewhere and the dot stays visible.

## The original

No exemplar has been captured yet; it will come from **Genuine VT100 firmware (emulated)**.

*Caveat:* Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt100.card.md#dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode) | DEC VT100 (strict; AVO optional) | ✅ pass | <a href="../../../../results/ghostty-vt/dec-vt100.card.md#dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode"><img src="../../../../results/ghostty-vt/pairs/2026-12-01T054527Z-93f2/run.lisp.evidence/instances/1/17/run.lisp.evidence/dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/pairs/2026-12-01T054527Z-93f2/run.lisp.evidence/instances/1/17/run.lisp.evidence/dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt102.card.md#dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode) | DEC VT102 (DEC Level 1) | ✅ pass | <a href="../../../../results/ghostty-vt/dec-vt102.card.md#dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode"><img src="../../../../results/ghostty-vt/pairs/2026-12-01T055221Z-53f7/run.lisp.evidence/instances/1/14/run.lisp.evidence/dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/pairs/2026-12-01T055221Z-53f7/run.lisp.evidence/instances/1/14/run.lisp.evidence/dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode) | DEC VT220 (DEC Level 2) | ✅ pass | <a href="../../../../results/ghostty-vt/dec-vt220.card.md#dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode"><img src="../../../../results/ghostty-vt/pairs/2026-12-01T055420Z-8aaf/run.lisp.evidence/instances/1/34/run.lisp.evidence/dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/pairs/2026-12-01T055420Z-8aaf/run.lisp.evidence/instances/1/34/run.lisp.evidence/dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt320.card.md#dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode) | DEC VT320 (DEC Level 3) | ✅ pass | <a href="../../../../results/ghostty-vt/dec-vt320.card.md#dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode"><img src="../../../../results/ghostty-vt/pairs/2026-12-01T055909Z-07fa/run.lisp.evidence/instances/1/34/run.lisp.evidence/dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/pairs/2026-12-01T055909Z-07fa/run.lisp.evidence/instances/1/34/run.lisp.evidence/dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt420.card.md#dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode) | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/ghostty-vt/dec-vt420.card.md#dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode"><img src="../../../../results/ghostty-vt/pairs/2026-12-01T060347Z-aa68/run.lisp.evidence/instances/1/52/run.lisp.evidence/dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/pairs/2026-12-01T060347Z-aa68/run.lisp.evidence/instances/1/52/run.lisp.evidence/dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode"><img src="../../../../results/ghostty-vt/pairs/2026-12-01T061159Z-6058/run.lisp.evidence/instances/1/52/run.lisp.evidence/dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/pairs/2026-12-01T061159Z-6058/run.lisp.evidence/instances/1/52/run.lisp.evidence/dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode--demo.txt) |
| [st in an isolated X11 window](../../../../results/st/st.card.md#dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode) | st (suckless simple terminal) | ❔ unobservable |  |
| [rxvt-unicode in an isolated X11 window](../../../../results/urxvt/rxvt-unicode.card.md#dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode) | rxvt-unicode (urxvt) own extensions | ❔ unobservable |  |
| [xterm acting as a VT420](../../../../results/xterm-420/dec-vt100.card.md#dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode) | DEC VT100 (strict; AVO optional) | ✅ pass | <a href="../../../../results/xterm-420/dec-vt100.card.md#dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode"><img src="../../../../results/xterm-420/pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/33/captures/dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [ghostty-vt--dec-vt100](../../../../results/matrix/ghostty-vt--dec-vt100.md), [ghostty-vt--dec-vt102](../../../../results/matrix/ghostty-vt--dec-vt102.md), [ghostty-vt--dec-vt220](../../../../results/matrix/ghostty-vt--dec-vt220.md), [ghostty-vt--dec-vt320](../../../../results/matrix/ghostty-vt--dec-vt320.md), [ghostty-vt--dec-vt420](../../../../results/matrix/ghostty-vt--dec-vt420.md), [ghostty-vt--dec-vt520](../../../../results/matrix/ghostty-vt--dec-vt520.md), [st--st](../../../../results/matrix/st--st.md), [urxvt--rxvt-unicode](../../../../results/matrix/urxvt--rxvt-unicode.md), [xterm-420--dec-vt100](../../../../results/matrix/xterm-420--dec-vt100.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — Chapter 3, 3.3.3, DECSTBM (the cursor is placed in the home position)
- [VT102 Video Terminal User Guide](https://vt100.net/docs/vt102-ug/), EK-VT102-UG-003 — Chapter 5, 5.5.2.4 Scrolling Region
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, SET TOP AND BOTTOM MARGINS (DECSTBM), note 1

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode` · status draft · origin dec-vt100 · home `dec-vt100` · sequences `DECSTBM: CSI Pt;Pb r`, `DECOM: CSI ?6 h`</sub>
