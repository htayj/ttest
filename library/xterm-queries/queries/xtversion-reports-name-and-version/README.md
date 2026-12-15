# Asking the terminal for its name and version

A program can ask the terminal which program it is and which version it runs, and the terminal answers with a short coded reply that spells out its name, for example XTerm(412). Editors and terminal libraries use the answer to switch features on or to work around a bug in one particular version, which the older device-identification replies cannot tell apart.

## What you should see

The terminal was asked for its name and version. The line "Terminal answered:" shows the reply character by character: it starts with ESC P &gt; |, then comes the terminal's name and version, and it ends with ESC \\. xterm 412 answers ESC P &gt; | X T e r m ( 4 1 2 ) ESC \\, the same as the line "Correct answer:" above it. Another terminal names itself instead, but the reply must still start with ESC P &gt; | and end with ESC \\. "(no answer)" means the terminal does not support the question.

## The original

![Asking the terminal for its name and version as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T222059Z-6ba1`, 2026-11-15T22:20:59Z, test `xterm-queries/queries/xtversion-reports-name-and-version#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where this feature comes from, so it is the reference itself, not a stand-in; the picture is xterm's own window.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/xterm.card.md#xterm-queries-queries-xtversion-reports-name-and-version)<br><sub>Earlier runs: [2026-11-15T222055Z-ee70](../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.card.md#xterm-queries-queries-xtversion-reports-name-and-version), [2026-11-15T200418Z-1f4e](../../../../results/ghostty-vt/run-2026-11-15T200417Z.lisp.card.md#xterm-queries-queries-xtversion-reports-name-and-version)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/ghostty-vt/xterm.card.md#xterm-queries-queries-xtversion-reports-name-and-version"><img src="../../../../results/media/df/dfcee60153683fd4c9ddae63579f08a0735c33970d8ac073e86f03ee42a276c5.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/74/747c23a6b098a922e3cebea057a3facf90590767842145a5b73a2a5f8926c4cc.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/xterm-queries.card.md#xterm-queries-queries-xtversion-reports-name-and-version)<br><sub>Earlier runs: [2026-11-20T212655Z-e987](../../../../results/ghostty-vt/references/2026-11-20T212655Z-e987.tar.zst), [2026-11-15T222101Z-de55](../../../../results/ghostty-vt/run-2026-11-15T222101Z.lisp.card.md#xterm-queries-queries-xtversion-reports-name-and-version)</sub> | XTerm identification and state queries (XTGETTCAP, XTVERSION, XTREPORTSGR, XTCHECKSUM) | ✅ pass | <a href="../../../../results/ghostty-vt/xterm-queries.card.md#xterm-queries-queries-xtversion-reports-name-and-version"><img src="../../../../results/media/df/dfcee60153683fd4c9ddae63579f08a0735c33970d8ac073e86f03ee42a276c5.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/74/747c23a6b098a922e3cebea057a3facf90590767842145a5b73a2a5f8926c4cc.txt) |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm.card.md#xterm-queries-queries-xtversion-reports-name-and-version)<br><sub>Earlier runs: [2026-11-20T225630Z-0b22](../../../../results/xterm/pairs/2026-11-20T225630Z-0b22.tar.zst), [2026-11-18T224619Z-d5a8](../../../../results/xterm/pairs/2026-11-18T224619Z-d5a8.tar.zst), [2026-11-17T003617Z-ac90](../../../../results/xterm/pairs/2026-11-17T003617Z-ac90.tar.zst), [2026-11-16T232723Z-5bc6](../../../../results/xterm/pairs/2026-11-16T232723Z-5bc6.tar.zst)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm/xterm.card.md#xterm-queries-queries-xtversion-reports-name-and-version"><img src="../../../../results/media/5d/5dcca2dfdfb769c828df050752c81a8b7898cead091178ab86e7147ae30db76d.png" alt="screenshot demo" width="240"></a> |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-terminal.card.md#xterm-queries-queries-xtversion-reports-name-and-version) | xterm, the terminal (default VT420 personality plus its own extensions) | ✅ pass | <a href="../../../../results/xterm/xterm-terminal.card.md#xterm-queries-queries-xtversion-reports-name-and-version"><img src="../../../../results/media/5d/5dcca2dfdfb769c828df050752c81a8b7898cead091178ab86e7147ae30db76d.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/xterm.card.md#xterm-queries-queries-xtversion-reports-name-and-version)<br><sub>Earlier runs: [2026-11-16T011432Z-47b7](../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.card.md#xterm-queries-queries-xtversion-reports-name-and-version), [2026-11-15T222042Z-aef4](../../../../results/xterm-420/run-2026-11-15T222042Z.lisp.card.md#xterm-queries-queries-xtversion-reports-name-and-version), [2026-11-15T200405Z-a330](../../../../results/xterm-420/run-2026-11-15T200405Z.lisp.card.md#xterm-queries-queries-xtversion-reports-name-and-version)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-420/xterm.card.md#xterm-queries-queries-xtversion-reports-name-and-version"><img src="../../../../results/media/5d/5dcca2dfdfb769c828df050752c81a8b7898cead091178ab86e7147ae30db76d.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/xterm-queries.card.md#xterm-queries-queries-xtversion-reports-name-and-version)<br><sub>Earlier runs: [2026-11-15T222059Z-6ba1](../../../../results/xterm-420/run-2026-11-15T222059Z.lisp.card.md#xterm-queries-queries-xtversion-reports-name-and-version)</sub> | XTerm identification and state queries (XTGETTCAP, XTVERSION, XTREPORTSGR, XTCHECKSUM) | ✅ pass | <a href="../../../../results/xterm-420/xterm-queries.card.md#xterm-queries-queries-xtversion-reports-name-and-version"><img src="../../../../results/media/5d/5dcca2dfdfb769c828df050752c81a8b7898cead091178ab86e7147ae30db76d.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/xterm.card.md#xterm-queries-queries-xtversion-reports-name-and-version) | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-520/xterm.card.md#xterm-queries-queries-xtversion-reports-name-and-version"><img src="../../../../results/media/64/64fee7630ae70b54e91e8d93d7c60d7a9289564e655bf81f03a073c7cae49533.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm--xterm-terminal](../../../../results/matrix/xterm--xterm-terminal.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md), [xterm-420--xterm-queries](../../../../results/matrix/xterm-420--xterm-queries.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Functions using CSI, CSI &gt; Ps q, Ps = 0, Report xterm name and version (XTVERSION)

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`xterm-queries/queries/xtversion-reports-name-and-version` · status Awaiting re-verification (recorded: verified) · origin xterm · home `xterm-queries` · sequences `XTVERSION: CSI >0 q`</sub>
