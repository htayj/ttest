# xterm's unit number is eight zeros

A physical terminal can have a factory identification number. xterm does not invent a unique serial number for this question: it answers with eight zeros. Programs must not use that answer to distinguish xterm windows.

## What you should see

Expected shows ESC P ! | followed by eight zeros and ESC backslash. Observed on row 7 should show the same coded answer. A different unit number or no answer does not match xterm's documented policy.

## The original

![xterm's unit number is eight zeros as the original showed it](exemplar.png)

Capture environment recorded; paired-acquisition metadata is retained when available.

Captured on **Native xterm in an isolated X11 window** <sub>`xterm 412` · run `2026-11-16T171828Z-83ee`, 2026-11-16T17:18:28Z, test `xterm/queries/da3-uses-zero-unit-id#demo`</sub>

*Caveat:* Native xterm configured by the adapter as a VT420 on an owned X display. This is xterm's documented identity policy, not a DEC hardware exemplar.

## How scored terminals did

No whole-standard score is shown for this behaviour.

Selected cold-run evidence: [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md), [xterm-520--xterm](../../../../results/matrix/xterm-520--xterm.md), [xterm-525--xterm](../../../../results/matrix/xterm-525--xterm.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Functions using CSI, CSI = Ps c, Send Device Attributes (Tertiary DA); xterm uses zeros for the site code and serial number in DECRPTUI

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`xterm/queries/da3-uses-zero-unit-id` · status Awaiting re-verification (recorded: verified) · origin xterm · home `xterm` · sequences `DA3: CSI =0 c`</sub>
