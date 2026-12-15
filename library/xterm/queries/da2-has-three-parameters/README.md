# Three numbers in xterm's model and version answer

A program can ask xterm which model it is imitating and which version it runs. xterm's answer contains three numbers. This checks the number of fields, not whether the model number proves that every feature of that model works.

## What you should see

The page asks for model and version information. Expected shows ESC \[ &gt; followed by three numbers separated by semicolons and a final c. Observed shows the actual coded reply on row 7. The numbers may differ from the labels, but there must be exactly three.

## The original

![Three numbers in xterm's model and version answer as the original showed it](exemplar.png)

Captured on **Native xterm in an isolated X11 window**.

<details><summary>About this capture</summary>

- `xterm 412` · run `2026-11-16T171710Z-30b4`, 2026-11-16T17:17:10Z, test `xterm/queries/da2-has-three-parameters#demo`
- Capture environment recorded; paired-acquisition metadata is retained when available.

</details>

*Caveat:* Native xterm on an owned X display, not DEC firmware. The adapter currently configures decTerminalID 420; the assertion does not depend on that model or a fixed xterm patch number.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/xterm.card.md#xterm-queries-da2-has-three-parameters)<br><sub>Earlier runs: [2026-11-16T172228Z-a9d5](../../../../results/ghostty-vt/references/2026-11-16T172228Z-a9d5.tar.zst), [2026-11-16T172228Z-026f](../../../../results/ghostty-vt/references/2026-11-16T172228Z-026f.tar.zst), [2026-11-16T172227Z-869d](../../../../results/ghostty-vt/references/2026-11-16T172227Z-869d.tar.zst)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/ghostty-vt/xterm.card.md#xterm-queries-da2-has-three-parameters"><img src="../../../../results/media/fd/fd6bc543fce4190123ba431e3ab496c2ba0d6172b480e48ec6ec2933d18abe8d.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/5e/5e1411ab2387da7d70fd9ab619958f7538676f241c555857d36b97b0bcb39d17.txt) |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm.card.md#xterm-queries-da2-has-three-parameters)<br><sub>Earlier runs: [2026-11-20T225630Z-0b22](../../../../results/xterm/pairs/2026-11-20T225630Z-0b22.tar.zst), [2026-11-18T224619Z-d5a8](../../../../results/xterm/pairs/2026-11-18T224619Z-d5a8.tar.zst), [2026-11-16T232723Z-5bc6](../../../../results/xterm/pairs/2026-11-16T232723Z-5bc6.tar.zst), [2026-11-16T171710Z-30b4](../../../../results/xterm/references/2026-11-16T171710Z-30b4.tar.zst), [2026-11-16T171647Z-f240](../../../../results/xterm/references/2026-11-16T171647Z-f240.tar.zst), [2026-11-16T171627Z-2129](../../../../results/xterm/references/2026-11-16T171627Z-2129.tar.zst)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm/xterm.card.md#xterm-queries-da2-has-three-parameters"><img src="../../../../results/media/9d/9d3f1de25583e427505b144a4a4521c96b4ed9bdf940182ebeaad27c982e9722.png" alt="screenshot demo" width="240"></a> |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-terminal.card.md#xterm-queries-da2-has-three-parameters) | xterm, the terminal (default VT420 personality plus its own extensions) | ✅ pass | <a href="../../../../results/xterm/xterm-terminal.card.md#xterm-queries-da2-has-three-parameters"><img src="../../../../results/media/9d/9d3f1de25583e427505b144a4a4521c96b4ed9bdf940182ebeaad27c982e9722.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/xterm.card.md#xterm-queries-da2-has-three-parameters)<br><sub>Earlier runs: [2026-11-21T131023Z-c017](../../../../results/xterm-420/pairs/2026-11-21T131023Z-c017.tar.zst), [2026-11-18T163323Z-20b8](../../../../results/xterm-420/pairs/2026-11-18T163323Z-20b8.tar.zst), [2026-11-18T163300Z-df45](../../../../results/xterm-420/pairs/2026-11-18T163300Z-df45.tar.zst), [2026-11-18T163237Z-b3ae](../../../../results/xterm-420/pairs/2026-11-18T163237Z-b3ae.tar.zst)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-420/xterm.card.md#xterm-queries-da2-has-three-parameters"><img src="../../../../results/media/9d/9d3f1de25583e427505b144a4a4521c96b4ed9bdf940182ebeaad27c982e9722.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/xterm.card.md#xterm-queries-da2-has-three-parameters)<br><sub>Earlier runs: [2026-11-18T182735Z-7aca](../../../../results/xterm-520/pairs/2026-11-18T182735Z-7aca.tar.zst), [2026-11-18T182709Z-d567](../../../../results/xterm-520/pairs/2026-11-18T182709Z-d567.tar.zst)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-520/xterm.card.md#xterm-queries-da2-has-three-parameters"><img src="../../../../results/media/0b/0b2a91920966fb7612f0136bb677e2bb71389af77f7b43746797eb681e2c379c.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/xterm.card.md#xterm-queries-da2-has-three-parameters)<br><sub>Earlier runs: [2026-11-18T203142Z-9a6b](../../../../results/xterm-525/pairs/2026-11-18T203142Z-9a6b.tar.zst), [2026-11-18T203117Z-e0be](../../../../results/xterm-525/pairs/2026-11-18T203117Z-e0be.tar.zst)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-525/xterm.card.md#xterm-queries-da2-has-three-parameters"><img src="../../../../results/media/ac/acc0c991380ef6d710ecfb930b57786df207f5b133aff2d8a3436015e6cfb38f.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm--xterm-terminal](../../../../results/matrix/xterm--xterm-terminal.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md), [xterm-520--xterm](../../../../results/matrix/xterm-520--xterm.md), [xterm-525--xterm](../../../../results/matrix/xterm-525--xterm.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Functions using CSI, CSI &gt; Ps c, Send Device Attributes (Secondary DA); response CSI &gt; Pp ; Pv ; Pc c

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`xterm/queries/da2-has-three-parameters` · status verified · origin xterm · home `xterm` · sequences `DA2: CSI >0 c`</sub>
