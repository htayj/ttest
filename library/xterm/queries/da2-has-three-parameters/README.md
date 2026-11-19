# Three numbers in xterm's model and version answer

A program can ask xterm which model it is imitating and which version it runs. xterm's answer contains three numbers. This checks the number of fields, not whether the model number proves that every feature of that model works.

## What you should see

The page asks for model and version information. Expected shows ESC \[ &gt; followed by three numbers separated by semicolons and a final c. Observed shows the actual coded reply on row 7. The numbers may differ from the labels, but there must be exactly three.

## The original

![Three numbers in xterm's model and version answer as the original showed it](exemplar.png)

Capture environment recorded; paired-acquisition metadata is retained when available.

Captured on **Native xterm in an isolated X11 window** <sub>`xterm 412` · run `2026-11-16T171710Z-30b4`, 2026-11-16T17:17:10Z, test `xterm/queries/da2-has-three-parameters#demo`</sub>

*Caveat:* Native xterm on an owned X display, not DEC firmware. The adapter currently configures decTerminalID 420; the assertion does not depend on that model or a fixed xterm patch number.

## How scored terminals did

No whole-standard score is shown for this behaviour.

Selected cold-run evidence: [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md), [xterm-520--xterm](../../../../results/matrix/xterm-520--xterm.md), [xterm-525--xterm](../../../../results/matrix/xterm-525--xterm.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Functions using CSI, CSI &gt; Ps c, Send Device Attributes (Secondary DA); response CSI &gt; Pp ; Pv ; Pc c

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`xterm/queries/da2-has-three-parameters` · status Awaiting re-verification (recorded: verified) · origin xterm · home `xterm` · sequences `DA2: CSI >0 c`</sub>
