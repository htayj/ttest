# xterm's unit number is eight zeros

A physical terminal can have a factory identification number. xterm does not invent a unique serial number for this question: it answers with eight zeros. Programs must not use that answer to distinguish xterm windows.

## What you should see

Expected shows ESC P ! | followed by eight zeros and ESC backslash. Observed on row 7 should show the same coded answer. A different unit number or no answer does not match xterm's documented policy.

## The original

![xterm's unit number is eight zeros as the original showed it](exemplar.png)

Captured on **Native xterm in an isolated X11 window**.

<details><summary>About this capture</summary>

- `xterm 412` · run `2026-11-16T171828Z-83ee`, 2026-11-16T17:18:28Z, test `xterm/queries/da3-uses-zero-unit-id#demo`
- Capture environment recorded; paired-acquisition metadata is retained when available.

</details>

*Caveat:* Native xterm configured by the adapter as a VT420 on an owned X display. This is xterm's documented identity policy, not a DEC hardware exemplar.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/xterm.card.md#xterm-queries-da3-uses-zero-unit-id)<br><sub>Earlier runs: [2026-11-16T172228Z-f5bf](../../../../results/ghostty-vt/references/2026-11-16T172228Z-f5bf/selected-library-xterm-queries-da3-uses-zero-unit-id-zero.lisp), [2026-11-16T172228Z-e000](../../../../results/ghostty-vt/references/2026-11-16T172228Z-e000/selected-library-xterm-queries-da3-uses-zero-unit-id-omitted.lisp), [2026-11-16T172228Z-c9fc](../../../../results/ghostty-vt/references/2026-11-16T172228Z-c9fc/selected-library-xterm-queries-da3-uses-zero-unit-id-demo.lisp)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/ghostty-vt/xterm.card.md#xterm-queries-da3-uses-zero-unit-id"><img src="../../../../results/ghostty-vt/references/2026-11-19T004352Z-717d/xterm.lisp.evidence/xterm/queries/da3-uses-zero-unit-id--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004352Z-717d/xterm.lisp.evidence/xterm/queries/da3-uses-zero-unit-id--demo.txt) |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm.card.md#xterm-queries-da3-uses-zero-unit-id)<br><sub>Earlier runs: [2026-11-20T225630Z-0b22](../../../../results/xterm/pairs/2026-11-20T225630Z-0b22/run.lisp.card.md), [2026-11-18T224619Z-d5a8](../../../../results/xterm/pairs/2026-11-18T224619Z-d5a8/run.lisp.card.md), [2026-11-16T232723Z-5bc6](../../../../results/xterm/pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared.lisp.card.md), [2026-11-16T171828Z-83ee](../../../../results/xterm/references/2026-11-16T171828Z-83ee/xterm-da3-uses-zero-unit-id-demo.lisp.card.md), [2026-11-16T171804Z-a924](../../../../results/xterm/references/2026-11-16T171804Z-a924/xterm-da3-uses-zero-unit-id-zero.lisp.card.md), [2026-11-16T171743Z-143f](../../../../results/xterm/references/2026-11-16T171743Z-143f/xterm-da3-uses-zero-unit-id-omitted.lisp.card.md)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm/xterm.card.md#xterm-queries-da3-uses-zero-unit-id"><img src="../../../../results/xterm/pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/6/captures/xterm-queries-da3-uses-zero-unit-id--demo.png" alt="screenshot demo" width="240"></a> |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-terminal.card.md#xterm-queries-da3-uses-zero-unit-id) | xterm, the terminal (default VT420 personality plus its own extensions) | ✅ pass | <a href="../../../../results/xterm/xterm-terminal.card.md#xterm-queries-da3-uses-zero-unit-id"><img src="../../../../results/xterm/pairs/2026-11-28T172124Z-0c4e/run.lisp.evidence/2026-11-28T172124Z-0c4e/1/17/captures/xterm-queries-da3-uses-zero-unit-id--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/xterm.card.md#xterm-queries-da3-uses-zero-unit-id)<br><sub>Earlier runs: [2026-11-21T131023Z-c017](../../../../results/xterm-420/pairs/2026-11-21T131023Z-c017/run.lisp.card.md), [2026-11-18T163436Z-e066](../../../../results/xterm-420/pairs/2026-11-18T163436Z-e066/run.lisp.card.md), [2026-11-18T163411Z-830a](../../../../results/xterm-420/pairs/2026-11-18T163411Z-830a/run.lisp.card.md), [2026-11-18T163348Z-8089](../../../../results/xterm-420/pairs/2026-11-18T163348Z-8089/run.lisp.card.md)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-420/xterm.card.md#xterm-queries-da3-uses-zero-unit-id"><img src="../../../../results/xterm-420/pairs/2026-11-21T131619Z-5e6f/run.lisp.evidence/2026-11-21T131619Z-5e6f/1/6/captures/xterm-queries-da3-uses-zero-unit-id--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/xterm.card.md#xterm-queries-da3-uses-zero-unit-id)<br><sub>Earlier runs: [2026-11-18T182856Z-4dd8](../../../../results/xterm-520/pairs/2026-11-18T182856Z-4dd8/run.lisp.card.md), [2026-11-18T182829Z-60e5](../../../../results/xterm-520/pairs/2026-11-18T182829Z-60e5/run.lisp.card.md)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-520/xterm.card.md#xterm-queries-da3-uses-zero-unit-id"><img src="../../../../results/xterm-520/pairs/2026-11-18T182922Z-9562/run.lisp.evidence/2026-11-18T182922Z-9562/1/1/captures/xterm-queries-da3-uses-zero-unit-id--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/xterm.card.md#xterm-queries-da3-uses-zero-unit-id)<br><sub>Earlier runs: [2026-11-18T203259Z-0b78](../../../../results/xterm-525/pairs/2026-11-18T203259Z-0b78/run.lisp.card.md), [2026-11-18T203234Z-a174](../../../../results/xterm-525/pairs/2026-11-18T203234Z-a174/run.lisp.card.md)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-525/xterm.card.md#xterm-queries-da3-uses-zero-unit-id"><img src="../../../../results/xterm-525/pairs/2026-11-18T203326Z-2c44/run.lisp.evidence/2026-11-18T203326Z-2c44/1/1/captures/xterm-queries-da3-uses-zero-unit-id--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm--xterm-terminal](../../../../results/matrix/xterm--xterm-terminal.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md), [xterm-520--xterm](../../../../results/matrix/xterm-520--xterm.md), [xterm-525--xterm](../../../../results/matrix/xterm-525--xterm.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Functions using CSI, CSI = Ps c, Send Device Attributes (Tertiary DA); xterm uses zeros for the site code and serial number in DECRPTUI

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`xterm/queries/da3-uses-zero-unit-id` · status verified · origin xterm · home `xterm` · sequences `DA3: CSI =0 c`</sub>
