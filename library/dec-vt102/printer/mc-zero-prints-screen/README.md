# Printing the displayed page

The program writes SCREEN at the top of an otherwise blank 24-row page and requests a screen print. The printer sink should receive the displayed text and line endings.

## What you should see

SCREEN stays at the top of the page. Below the explanation, Observed escaped bytes shows SCREEN followed by 24 line feeds from the xterm sink. Those line feeds are distinct from the raw carriage-return/line-feed pair in printer-controller mode.

## The original

No exemplar has been captured yet; it will come from **xterm acting as a VT102**.

*Caveat:* Xterm stand-in on an owned display, not DEC firmware. Diagnostic evidence does not establish hardware conformance.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/references/2026-11-19T004310Z-7532/dec-vt102.lisp.card.md)<br><sub>Earlier runs: [2026-11-16T173259Z-49bf](../../../../results/ghostty-vt/references/2026-11-16T173259Z-49bf/v7-ghostty-vt102.lisp)</sub> | DEC VT102 (DEC Level 1) | ❔ unobservable | <a href="../../../../results/ghostty-vt/references/2026-11-19T004310Z-7532/dec-vt102.lisp.evidence/dec-vt102/printer/mc-zero-prints-screen--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004310Z-7532/dec-vt102.lisp.evidence/dec-vt102/printer/mc-zero-prints-screen--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004310Z-7532/dec-vt102.lisp.evidence/dec-vt102/printer/mc-zero-prints-screen--demo.txt) |
| [xterm acting as a VT102](../../../../results/xterm-102/pairs/2026-11-16T200617Z-85b0/run.lisp.card.md)<br><sub>Earlier runs: [2026-11-16T200531Z-03cd](../../../../results/xterm-102/pairs/2026-11-16T200531Z-03cd/run.lisp.card.md), [2026-11-16T200412Z-1526](../../../../results/xterm-102/pairs/2026-11-16T200412Z-1526/run.lisp.card.md), [2026-11-16T200302Z-3900](../../../../results/xterm-102/pairs/2026-11-16T200302Z-3900/run.lisp.card.md)</sub> | DEC VT102 (DEC Level 1) | ✅ pass | <a href="../../../../results/xterm-102/pairs/2026-11-16T200617Z-85b0/run.lisp.evidence/2026-11-16T200617Z-85b0/1/1/captures/dec-vt102-printer-mc-zero-prints-screen--demo.png"><img src="../../../../results/xterm-102/pairs/2026-11-16T200617Z-85b0/run.lisp.evidence/2026-11-16T200617Z-85b0/1/1/captures/dec-vt102-printer-mc-zero-prints-screen--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [st--st](../../../../results/matrix/st--st.md), [urxvt--rxvt-unicode](../../../../results/matrix/urxvt--rxvt-unicode.md), [xterm-102--dec-vt102](../../../../results/matrix/xterm-102--dec-vt102.md), [xterm-220--dec-vt220](../../../../results/matrix/xterm-220--dec-vt220.md), [xterm-220-8bit--dec-vt220](../../../../results/matrix/xterm-220-8bit--dec-vt220.md), [xterm-220-udk--dec-vt220](../../../../results/matrix/xterm-220-udk--dec-vt220.md), [xterm-320--dec-vt320](../../../../results/matrix/xterm-320--dec-vt320.md), [xterm-420--dec-vt102](../../../../results/matrix/xterm-420--dec-vt102.md), [xterm-420--dec-vt220](../../../../results/matrix/xterm-420--dec-vt220.md), [xterm-420--dec-vt420](../../../../results/matrix/xterm-420--dec-vt420.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [VT102 Video Terminal User Guide](https://vt100.net/docs/vt102-ug/), EK-VT102-UG-003 — Chapter 5, §§5.5.2.23 Printing, 5.5.2.24 Printer Extent, 5.5.2.25 Print Termination Character
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 7, DECPEX p. 7-38; DECPFF p. 7-37
- [xterm(1) manual page](https://invisible-island.net/xterm/manpage/xterm.html), XTerm Patch #412 source snapshot (2026-10-11) — VT100 Widget Resources: printAttributes, printerExtent, printerFormFeed and printerNewLine

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt102/printer/mc-zero-prints-screen` · status draft · origin dec-vt102 · home `dec-vt102` · sequences `MC: CSI 0 i`</sub>
