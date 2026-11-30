# Picking colours with the standard colon spelling

The international standard that defines the extended colour codes separates their numbers with colons rather than semicolons, so that a terminal can never mistake a colour amount for a separate style code. Newer programs send this spelling, and a terminal that does not understand it shows their text in the wrong colours or with stray styles.

## What you should see

Three blocks are painted with colours given in the colon spelling: orange from the palette (colour 208) on row 5, sky blue by red, green and blue amounts on row 6, and the same sky blue with the optional colour-space number on row 7. A missing, grey or wrongly coloured block means that spelling was not understood. Below, the terminal was asked for its current text colour after choosing palette colour 100 in the colon spelling; the line "Terminal answered:" must match the line "Correct answer:" above it.

## The original

![Picking colours with the standard colon spelling as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T222116Z-2429`, 2026-11-15T22:21:16Z, test `xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. The colon spelling is defined by ITU-T T.416 / ISO 8613-6, which no terminal emulates as such; xterm implements it and is the reference here, and the picture is xterm's own window.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/xterm.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours)<br><sub>Earlier runs: [2026-11-15T222055Z-ee70](../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours), [2026-11-15T200418Z-1f4e](../../../../results/ghostty-vt/run-2026-11-15T200417Z.lisp.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/ghostty-vt/xterm.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours"><img src="../../../../results/ghostty-vt/references/2026-11-19T004352Z-717d/xterm.lisp.evidence/xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004352Z-717d/xterm.lisp.evidence/xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours)<br><sub>Earlier runs: [2026-11-15T222118Z-cab0](../../../../results/ghostty-vt/run-2026-11-15T222118Z.lisp.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours)</sub> | Indexed (88/256) and direct-colour SGR 38/48 | ✅ pass | <a href="../../../../results/ghostty-vt/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours"><img src="../../../../results/ghostty-vt/references/2026-11-19T004402Z-a361/xterm-extended-sgr-color.lisp.evidence/xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004402Z-a361/xterm-extended-sgr-color.lisp.evidence/xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours--demo.txt) |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours)<br><sub>Earlier runs: [2026-11-20T225630Z-0b22](../../../../results/xterm/pairs/2026-11-20T225630Z-0b22/run.lisp.card.md), [2026-11-18T224619Z-d5a8](../../../../results/xterm/pairs/2026-11-18T224619Z-d5a8/run.lisp.card.md), [2026-11-17T003617Z-ac90](../../../../results/xterm/pairs/2026-11-17T003617Z-ac90/xterm-lowmem-ratchet.lisp.card.md), [2026-11-16T232723Z-5bc6](../../../../results/xterm/pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared.lisp.card.md)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm/xterm.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours"><img src="../../../../results/xterm/pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/90/captures/xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours--demo.png" alt="screenshot demo" width="240"></a> |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-terminal.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours) | xterm, the terminal (default VT420 personality plus its own extensions) | ✅ pass | <a href="../../../../results/xterm/xterm-terminal.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours"><img src="../../../../results/xterm/pairs/2026-11-28T173431Z-7f5b/run.lisp.evidence/2026-11-28T173431Z-7f5b/1/10/captures/xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/xterm.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours)<br><sub>Earlier runs: [2026-11-16T011432Z-47b7](../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours), [2026-11-15T222042Z-aef4](../../../../results/xterm-420/run-2026-11-15T222042Z.lisp.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours), [2026-11-15T200405Z-a330](../../../../results/xterm-420/run-2026-11-15T200405Z.lisp.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-420/xterm.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours"><img src="../../../../results/xterm-420/pairs/2026-11-21T131619Z-5e6f/run.lisp.evidence/2026-11-21T131619Z-5e6f/1/90/captures/xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours)<br><sub>Earlier runs: [2026-11-15T222116Z-2429](../../../../results/xterm-420/run-2026-11-15T222116Z.lisp.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours)</sub> | Indexed (88/256) and direct-colour SGR 38/48 | ✅ pass | <a href="../../../../results/xterm-420/xterm-extended-sgr-color.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours"><img src="../../../../results/xterm-420/pairs/2026-11-21T134645Z-51a2/run.lisp.evidence/2026-11-21T134645Z-51a2/1/10/captures/xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/xterm.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours) | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-520/xterm.card.md#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours"><img src="../../../../results/xterm-520/run-2026-11-16T011758Z.lisp.evidence/xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm--xterm-terminal](../../../../results/matrix/xterm--xterm-terminal.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md), [xterm-420--xterm-extended-sgr-color](../../../../results/matrix/xterm-420--xterm-extended-sgr-color.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Functions using CSI, CSI Pm m, Character Attributes (SGR), "These ISO-8613-6 controls ... are supported by xterm", Ps = 3 8 : 2 : Pi : Pr : Pg : Pb, Ps = 3 8 : 5 : Ps, Ps = 4 8 : 2 : Pi : Pr : Pg : Pb, Ps = 4 8 : 5 : Ps
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Device-Control functions, DCS $ q Pt ST, Request Status String (DECRQSS), m -&gt; SGR

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours` · status Awaiting re-verification (recorded: verified) · origin itu-t416-sgr-color · home `xterm-extended-sgr-color` · sequences `SGR: CSI 38:5:Ps m`, `SGR: CSI 38:2:Pi:Pr:Pg:Pb m`, `SGR: CSI 48:2:Pi:Pr:Pg:Pb m`</sub>
