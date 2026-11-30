# Asking which text styles a stretch of the screen has

A program can ask the terminal which styles, such as bold or underline, are used by the text in a given rectangle of the screen. The answer lists only the styles that every character in the rectangle has in common. Test programs use it to check that text was drawn in the right style without looking at the screen.

## What you should see

Row 5 holds AB in bold underlined letters followed by a plain C. The terminal was asked twice which styles the characters share. For A and B together the line "Terminal answered:" must read ESC \[ 0 ; 1 ; 4 m (bold is 1, underline is 4). For A, B and C together it must read ESC \[ 0 m, because the plain C shares no style with them. Each answer sits under its "Correct answer:" line; a different reply means the terminal reports styles the letters do not share, or misses ones they do.

## The original

![Asking which text styles a stretch of the screen has as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T222059Z-6ba1`, 2026-11-15T22:20:59Z, test `xterm-queries/queries/xtreportsgr-reports-common-attributes#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where this feature comes from, so it is the reference itself, not a stand-in; the picture is xterm's own window.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/xterm.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes)<br><sub>Earlier runs: [2026-11-15T222055Z-ee70](../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes), [2026-11-15T200418Z-1f4e](../../../../results/ghostty-vt/run-2026-11-15T200417Z.lisp.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | 🚫 unsupported | <a href="../../../../results/ghostty-vt/xterm.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes"><img src="../../../../results/ghostty-vt/references/2026-11-19T004352Z-717d/xterm.lisp.evidence/xterm-queries/queries/xtreportsgr-reports-common-attributes--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004352Z-717d/xterm.lisp.evidence/xterm-queries/queries/xtreportsgr-reports-common-attributes--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/xterm-queries.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes)<br><sub>Earlier runs: [2026-11-20T212655Z-e987](../../../../results/ghostty-vt/references/2026-11-20T212655Z-e987/run.lisp.card.md), [2026-11-15T222101Z-de55](../../../../results/ghostty-vt/run-2026-11-15T222101Z.lisp.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes)</sub> | XTerm identification and state queries (XTGETTCAP, XTVERSION, XTREPORTSGR, XTCHECKSUM) | 🚫 unsupported | <a href="../../../../results/ghostty-vt/xterm-queries.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes"><img src="../../../../results/ghostty-vt/references/2026-11-20T212707Z-ad6c/run.lisp.evidence/xterm-queries/queries/xtreportsgr-reports-common-attributes--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-20T212707Z-ad6c/run.lisp.evidence/xterm-queries/queries/xtreportsgr-reports-common-attributes--demo.txt) |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes)<br><sub>Earlier runs: [2026-11-20T225630Z-0b22](../../../../results/xterm/pairs/2026-11-20T225630Z-0b22/run.lisp.card.md), [2026-11-18T224619Z-d5a8](../../../../results/xterm/pairs/2026-11-18T224619Z-d5a8/run.lisp.card.md), [2026-11-17T003617Z-ac90](../../../../results/xterm/pairs/2026-11-17T003617Z-ac90/xterm-lowmem-ratchet.lisp.card.md), [2026-11-16T232723Z-5bc6](../../../../results/xterm/pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared.lisp.card.md)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm/xterm.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes"><img src="../../../../results/xterm/pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/124/captures/xterm-queries-queries-xtreportsgr-reports-common-attributes--demo.png" alt="screenshot demo" width="240"></a> |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-terminal.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes) | xterm, the terminal (default VT420 personality plus its own extensions) | ✅ pass | <a href="../../../../results/xterm/xterm-terminal.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes"><img src="../../../../results/xterm/pairs/2026-11-28T180857Z-63c4/run.lisp.evidence/2026-11-28T180857Z-63c4/1/5/captures/xterm-queries-queries-xtreportsgr-reports-common-attributes--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/xterm.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes)<br><sub>Earlier runs: [2026-11-16T011432Z-47b7](../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes), [2026-11-15T222042Z-aef4](../../../../results/xterm-420/run-2026-11-15T222042Z.lisp.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes), [2026-11-15T200405Z-a330](../../../../results/xterm-420/run-2026-11-15T200405Z.lisp.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-420/xterm.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes"><img src="../../../../results/xterm-420/pairs/2026-11-21T131619Z-5e6f/run.lisp.evidence/2026-11-21T131619Z-5e6f/1/124/captures/xterm-queries-queries-xtreportsgr-reports-common-attributes--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/xterm-queries.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes)<br><sub>Earlier runs: [2026-11-15T222059Z-6ba1](../../../../results/xterm-420/run-2026-11-15T222059Z.lisp.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes)</sub> | XTerm identification and state queries (XTGETTCAP, XTVERSION, XTREPORTSGR, XTCHECKSUM) | ✅ pass | <a href="../../../../results/xterm-420/xterm-queries.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes"><img src="../../../../results/xterm-420/pairs/2026-11-21T135653Z-63eb/run.lisp.evidence/2026-11-21T135653Z-63eb/1/13/captures/xterm-queries-queries-xtreportsgr-reports-common-attributes--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/xterm.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes) | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-520/xterm.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes"><img src="../../../../results/xterm-520/run-2026-11-16T011758Z.lisp.evidence/xterm-queries/queries/xtreportsgr-reports-common-attributes--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm--xterm-terminal](../../../../results/matrix/xterm--xterm-terminal.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md), [xterm-420--xterm-queries](../../../../results/matrix/xterm-420--xterm-queries.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Functions using CSI, CSI Pt ; Pl ; Pb ; Pr # |, Report selected graphic rendition (XTREPORTSGR)

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`xterm-queries/queries/xtreportsgr-reports-common-attributes` · status Awaiting re-verification (recorded: verified) · origin xterm · home `xterm-queries` · sequences `XTREPORTSGR: CSI Pt;Pl;Pb;Pr# |`</sub>
