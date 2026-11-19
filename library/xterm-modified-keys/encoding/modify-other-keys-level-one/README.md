# Spelling out Control-1

The program selects xterm keyboard level 1 and its usual report format. Holding Control while tapping 1 sends a report containing 49 for the digit and 5 for Control. Holding Control while tapping Space still sends its familiar invisible zero byte, shown as 0x00. The two comparisons demonstrate which combinations level 1 changes. This is xterm modifyOtherKeys, not the kitty keyboard protocol.

## What you should see

Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

## The original

![Spelling out Control-1 as the original showed it](exemplar.png)

Capture environment recorded; paired-acquisition metadata is retained when available.

Captured on **Native xterm in an isolated X11 window** <sub>`xterm 412` · run `2026-11-16T173417Z-ceea`, 2026-11-16T17:34:17Z, test `xterm-modified-keys/encoding/modify-other-keys-level-one#demo`</sub>

*Caveat:* Owned xterm on a virtual X display with pinned US layout; GUI input, not physical hardware.

## How scored terminals did

No whole-standard score is shown for this behaviour.

Selected cold-run evidence: [alacritty--xterm-modified-keys](../../../../results/matrix/alacritty--xterm-modified-keys.md), [foot--xterm-modified-keys](../../../../results/matrix/foot--xterm-modified-keys.md), [ghostty--xterm-modified-keys](../../../../results/matrix/ghostty--xterm-modified-keys.md), [kitty--xterm-modified-keys](../../../../results/matrix/kitty--xterm-modified-keys.md), [st--xterm-modified-keys](../../../../results/matrix/st--xterm-modified-keys.md), [urxvt--xterm-modified-keys](../../../../results/matrix/urxvt--xterm-modified-keys.md), [wezterm--xterm-modified-keys](../../../../results/matrix/wezterm--xterm-modified-keys.md), [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm--xterm-modified-keys](../../../../results/matrix/xterm--xterm-modified-keys.md), [xterm-102--xterm-modified-keys](../../../../results/matrix/xterm-102--xterm-modified-keys.md), [xterm-220--xterm-modified-keys](../../../../results/matrix/xterm-220--xterm-modified-keys.md), [xterm-220-8bit--xterm-modified-keys](../../../../results/matrix/xterm-220-8bit--xterm-modified-keys.md), [xterm-220-udk--xterm-modified-keys](../../../../results/matrix/xterm-220-udk--xterm-modified-keys.md), [xterm-320--xterm-modified-keys](../../../../results/matrix/xterm-320--xterm-modified-keys.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md), [xterm-520--xterm](../../../../results/matrix/xterm-520--xterm.md), [xterm-525--xterm](../../../../results/matrix/xterm-525--xterm.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Alt and Meta Keys, modifyOtherKeys levels 1 and 2 and formatOtherKeys
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI &gt; Pp ; Pv f, XTFMTKEYS
- [xterm(1) manual page](https://invisible-island.net/xterm/manpage/xterm.html), XTerm Patch #412 source snapshot (2026-10-11) — VT100 Widget Resources, modifyOtherKeys levels 1/2 and formatOtherKeys values 0/1

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`xterm-modified-keys/encoding/modify-other-keys-level-one` · status Awaiting re-verification (recorded: verified) · origin xterm · home `xterm-modified-keys` · sequences `XTMODKEYS: CSI >4;1 m`, `XTFMTKEYS: CSI >4;0 f`</sub>
