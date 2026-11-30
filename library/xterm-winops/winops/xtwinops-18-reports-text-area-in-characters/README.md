# Asking how many rows and columns the screen has

A program can ask the terminal how many rows and columns of text fit on the screen, and the terminal answers with the two numbers. Full-screen programs need the size to lay out their display, and this question works even where the operating system cannot tell them, for example over a serial line.

## What you should see

The terminal, whose screen is 24 rows by 80 columns, was asked for its size. The line "Terminal answered:" must read ESC \[ 8 ; 2 4 ; 8 0 t, like the line "Correct answer:" above it: 8 marks the kind of answer, then 24 rows and 80 columns. Other numbers mean the terminal reported the wrong size; "(no answer)" means it does not answer the question.

## The original

![Asking how many rows and columns the screen has as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T222042Z-aef4`, 2026-11-15T22:20:42Z, test `xterm-winops/winops/xtwinops-18-reports-text-area-in-characters#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. The window operations began in Sun's SunView shelltool and were extended by dtterm and xterm; xterm is the reference implementation here and the picture is xterm's own window.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/xterm.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters)<br><sub>Earlier runs: [2026-11-15T222055Z-ee70](../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters), [2026-11-15T200418Z-1f4e](../../../../results/ghostty-vt/run-2026-11-15T200417Z.lisp.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | 🚫 unsupported | <a href="../../../../results/ghostty-vt/xterm.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters"><img src="../../../../results/ghostty-vt/references/2026-11-19T004352Z-717d/xterm.lisp.evidence/xterm-winops/winops/xtwinops-18-reports-text-area-in-characters--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004352Z-717d/xterm.lisp.evidence/xterm-winops/winops/xtwinops-18-reports-text-area-in-characters--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/xterm-winops.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters) | XTWINOPS window manipulation (CSI Ps;Ps;Ps t) | 🚫 unsupported | <a href="../../../../results/ghostty-vt/xterm-winops.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters"><img src="../../../../results/ghostty-vt/run-2026-11-15T194420Z.lisp.evidence/xterm-winops/winops/xtwinops-18-reports-text-area-in-characters--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T194420Z.lisp.evidence/xterm-winops/winops/xtwinops-18-reports-text-area-in-characters--demo.txt) |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters)<br><sub>Earlier runs: [2026-11-20T225630Z-0b22](../../../../results/xterm/pairs/2026-11-20T225630Z-0b22/run.lisp.card.md), [2026-11-18T224619Z-d5a8](../../../../results/xterm/pairs/2026-11-18T224619Z-d5a8/run.lisp.card.md), [2026-11-17T003617Z-ac90](../../../../results/xterm/pairs/2026-11-17T003617Z-ac90/xterm-lowmem-ratchet.lisp.card.md), [2026-11-16T232723Z-5bc6](../../../../results/xterm/pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared.lisp.card.md)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm/xterm.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters"><img src="../../../../results/xterm/pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/126/captures/xterm-winops-winops-xtwinops-18-reports-text-area-in-characters--demo.png" alt="screenshot demo" width="240"></a> |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-terminal.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters) | xterm, the terminal (default VT420 personality plus its own extensions) | ✅ pass | <a href="../../../../results/xterm/xterm-terminal.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters"><img src="../../../../results/xterm/pairs/2026-11-28T180857Z-63c4/run.lisp.evidence/2026-11-28T180857Z-63c4/1/7/captures/xterm-winops-winops-xtwinops-18-reports-text-area-in-characters--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/xterm.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters)<br><sub>Earlier runs: [2026-11-16T011432Z-47b7](../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters), [2026-11-15T222042Z-aef4](../../../../results/xterm-420/run-2026-11-15T222042Z.lisp.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters), [2026-11-15T200405Z-a330](../../../../results/xterm-420/run-2026-11-15T200405Z.lisp.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-420/xterm.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters"><img src="../../../../results/xterm-420/pairs/2026-11-21T131619Z-5e6f/run.lisp.evidence/2026-11-21T131619Z-5e6f/1/126/captures/xterm-winops-winops-xtwinops-18-reports-text-area-in-characters--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/xterm-winops.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters) | XTWINOPS window manipulation (CSI Ps;Ps;Ps t) | ✅ pass | <a href="../../../../results/xterm-420/xterm-winops.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters"><img src="../../../../results/xterm-420/run-2026-11-15T194419Z.lisp.evidence/xterm-winops/winops/xtwinops-18-reports-text-area-in-characters--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/xterm.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters) | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-520/xterm.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters"><img src="../../../../results/xterm-520/run-2026-11-16T011758Z.lisp.evidence/xterm-winops/winops/xtwinops-18-reports-text-area-in-characters--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm--xterm-terminal](../../../../results/matrix/xterm--xterm-terminal.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Functions using CSI, CSI Ps ; Ps ; Ps t, Window manipulation (XTWINOPS), Ps = 1 8, Report the size of the text area in characters
- [xterm(1) manual page](https://invisible-island.net/xterm/manpage/xterm.html), XTerm Patch #412 source snapshot (2026-10-11) — RESOURCES, VT100 Widget Resources, allowWindowOps

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`xterm-winops/winops/xtwinops-18-reports-text-area-in-characters` · status Awaiting re-verification (recorded: verified-provisional) · origin sunview-shelltool · home `xterm-winops` · sequences `XTWINOPS: CSI 18 t`</sub>
