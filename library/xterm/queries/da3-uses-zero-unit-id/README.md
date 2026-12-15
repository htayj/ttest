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
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/xterm.card.md#xterm-queries-da3-uses-zero-unit-id)<br><sub>Earlier runs: [2026-11-16T172228Z-f5bf](../../../../results/ghostty-vt/references/2026-11-16T172228Z-f5bf.tar.zst), [2026-11-16T172228Z-e000](../../../../results/ghostty-vt/references/2026-11-16T172228Z-e000.tar.zst), [2026-11-16T172228Z-c9fc](../../../../results/ghostty-vt/references/2026-11-16T172228Z-c9fc.tar.zst)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/ghostty-vt/xterm.card.md#xterm-queries-da3-uses-zero-unit-id"><img src="../../../../results/media/21/21b9d8fb736538751940a05108ca8853c8b33d612699ce0b1b855f593305ddd0.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/8e/8e88c398c598a67fce98ed6c6fbdd14ac7e1a056f3d820975301ef3a243d65c1.txt) |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm.card.md#xterm-queries-da3-uses-zero-unit-id)<br><sub>Earlier runs: [2026-11-20T225630Z-0b22](../../../../results/xterm/pairs/2026-11-20T225630Z-0b22.tar.zst), [2026-11-18T224619Z-d5a8](../../../../results/xterm/pairs/2026-11-18T224619Z-d5a8.tar.zst), [2026-11-16T232723Z-5bc6](../../../../results/xterm/pairs/2026-11-16T232723Z-5bc6.tar.zst), [2026-11-16T171828Z-83ee](../../../../results/xterm/references/2026-11-16T171828Z-83ee.tar.zst), [2026-11-16T171804Z-a924](../../../../results/xterm/references/2026-11-16T171804Z-a924.tar.zst), [2026-11-16T171743Z-143f](../../../../results/xterm/references/2026-11-16T171743Z-143f.tar.zst)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm/xterm.card.md#xterm-queries-da3-uses-zero-unit-id"><img src="../../../../results/media/d6/d6cb7d9ae221be912f8ece4df37fdfc8cae1540fe44bce7fbe7f9c4277876d5e.png" alt="screenshot demo" width="240"></a> |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-terminal.card.md#xterm-queries-da3-uses-zero-unit-id) | xterm, the terminal (default VT420 personality plus its own extensions) | ✅ pass | <a href="../../../../results/xterm/xterm-terminal.card.md#xterm-queries-da3-uses-zero-unit-id"><img src="../../../../results/media/d6/d6cb7d9ae221be912f8ece4df37fdfc8cae1540fe44bce7fbe7f9c4277876d5e.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/xterm.card.md#xterm-queries-da3-uses-zero-unit-id)<br><sub>Earlier runs: [2026-11-21T131023Z-c017](../../../../results/xterm-420/pairs/2026-11-21T131023Z-c017.tar.zst), [2026-11-18T163436Z-e066](../../../../results/xterm-420/pairs/2026-11-18T163436Z-e066.tar.zst), [2026-11-18T163411Z-830a](../../../../results/xterm-420/pairs/2026-11-18T163411Z-830a.tar.zst), [2026-11-18T163348Z-8089](../../../../results/xterm-420/pairs/2026-11-18T163348Z-8089.tar.zst)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-420/xterm.card.md#xterm-queries-da3-uses-zero-unit-id"><img src="../../../../results/media/d6/d6cb7d9ae221be912f8ece4df37fdfc8cae1540fe44bce7fbe7f9c4277876d5e.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/xterm.card.md#xterm-queries-da3-uses-zero-unit-id)<br><sub>Earlier runs: [2026-11-18T182856Z-4dd8](../../../../results/xterm-520/pairs/2026-11-18T182856Z-4dd8.tar.zst), [2026-11-18T182829Z-60e5](../../../../results/xterm-520/pairs/2026-11-18T182829Z-60e5.tar.zst)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-520/xterm.card.md#xterm-queries-da3-uses-zero-unit-id"><img src="../../../../results/media/45/45128e15301c52fbf6e477715f2394c0f8ab094d89027868f773782b3f87ab64.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/xterm.card.md#xterm-queries-da3-uses-zero-unit-id)<br><sub>Earlier runs: [2026-11-18T203259Z-0b78](../../../../results/xterm-525/pairs/2026-11-18T203259Z-0b78.tar.zst), [2026-11-18T203234Z-a174](../../../../results/xterm-525/pairs/2026-11-18T203234Z-a174.tar.zst)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-525/xterm.card.md#xterm-queries-da3-uses-zero-unit-id"><img src="../../../../results/media/45/45128e15301c52fbf6e477715f2394c0f8ab094d89027868f773782b3f87ab64.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm--xterm-terminal](../../../../results/matrix/xterm--xterm-terminal.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md), [xterm-520--xterm](../../../../results/matrix/xterm-520--xterm.md), [xterm-525--xterm](../../../../results/matrix/xterm-525--xterm.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Functions using CSI, CSI = Ps c, Send Device Attributes (Tertiary DA); xterm uses zeros for the site code and serial number in DECRPTUI

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`xterm/queries/da3-uses-zero-unit-id` · status verified · origin xterm · home `xterm` · sequences `DA3: CSI =0 c`</sub>
