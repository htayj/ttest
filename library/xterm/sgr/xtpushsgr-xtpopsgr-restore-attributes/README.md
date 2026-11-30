# Saving the text style and getting it back later

A program can save the current text style, such as bold or underlined, change it to write something, and then return to exactly the style it had, without having to remember what that style was. This helps when one piece of a program writes inside text styled by another, such as a status line inside a coloured prompt.

## What you should see

Row 6 shows three words written one after another: "bold" in bold letters, then "underlined-reverse" still bold but also underlined and in reverse colours, then "bold-again" in bold only, because the style was saved before the middle word and restored after it. If "bold-again" is underlined or reversed, the saved style was not restored. Below, the terminal was asked for its current style after the restore; the line "Terminal answered:" must match the line "Correct answer:" above it.

## The original

![Saving the text style and getting it back later as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T222042Z-aef4`, 2026-11-15T22:20:42Z, test `xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where XTPUSHSGR comes from, so it is the reference itself; the picture is xterm's own window.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes)<br><sub>Earlier runs: [2026-11-15T222055Z-ee70](../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes), [2026-11-15T200418Z-1f4e](../../../../results/ghostty-vt/run-2026-11-15T200417Z.lisp.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ❌ fail | <a href="../../../../results/ghostty-vt/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes"><img src="../../../../results/ghostty-vt/references/2026-11-19T004352Z-717d/xterm.lisp.evidence/xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004352Z-717d/xterm.lisp.evidence/xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes--demo.txt) |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes)<br><sub>Earlier runs: [2026-11-20T225630Z-0b22](../../../../results/xterm/pairs/2026-11-20T225630Z-0b22/run.lisp.card.md), [2026-11-18T224619Z-d5a8](../../../../results/xterm/pairs/2026-11-18T224619Z-d5a8/run.lisp.card.md), [2026-11-17T003617Z-ac90](../../../../results/xterm/pairs/2026-11-17T003617Z-ac90/xterm-lowmem-ratchet.lisp.card.md), [2026-11-16T232723Z-5bc6](../../../../results/xterm/pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared.lisp.card.md)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes"><img src="../../../../results/xterm/pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/18/captures/xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes--demo.png" alt="screenshot demo" width="240"></a> |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-terminal.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes) | xterm, the terminal (default VT420 personality plus its own extensions) | ✅ pass | <a href="../../../../results/xterm/xterm-terminal.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes"><img src="../../../../results/xterm/pairs/2026-11-28T172124Z-0c4e/run.lisp.evidence/2026-11-28T172124Z-0c4e/1/29/captures/xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes)<br><sub>Earlier runs: [2026-11-16T011432Z-47b7](../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes), [2026-11-15T222042Z-aef4](../../../../results/xterm-420/run-2026-11-15T222042Z.lisp.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes), [2026-11-15T200405Z-a330](../../../../results/xterm-420/run-2026-11-15T200405Z.lisp.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-420/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes"><img src="../../../../results/xterm-420/pairs/2026-11-21T131619Z-5e6f/run.lisp.evidence/2026-11-21T131619Z-5e6f/1/18/captures/xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes) | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-520/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes"><img src="../../../../results/xterm-520/run-2026-11-16T011758Z.lisp.evidence/xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm--xterm-terminal](../../../../results/matrix/xterm--xterm-terminal.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Functions using CSI, CSI # { / CSI Pm # {, Push video attributes onto stack (XTPUSHSGR)
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Functions using CSI, CSI # }, Pop video attributes from stack (XTPOPSGR)

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes` · status Awaiting re-verification (recorded: verified) · origin xterm · home `xterm` · sequences `XTPUSHSGR: CSI Pm# {`, `XTPOPSGR: CSI # }`</sub>
