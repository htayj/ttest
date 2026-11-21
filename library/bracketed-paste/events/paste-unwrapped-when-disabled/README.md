# Leaving pasted text unmarked

A real clipboard paste inserts two leading spaces, paste me, and two trailing spaces. With paste mode off, only that exact interior is sent, without markers.

## What you should see

Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

## The original

![Leaving pasted text unmarked as the original showed it](exemplar.png)

Capture environment recorded; paired-acquisition metadata is retained when available.

Captured on **Native xterm in an isolated X11 window** <sub>`xterm 412` · run `2026-11-16T173224Z-6ff3`, 2026-11-16T17:32:24Z, test `bracketed-paste/events/paste-unwrapped-when-disabled#demo`</sub>

*Caveat:* Owned xterm on a virtual X display with pinned US layout; GUI input, not physical hardware.

## How scored terminals did

No whole-standard score is shown for this behaviour.

Selected cold-run evidence: [alacritty--bracketed-paste](../../../../results/matrix/alacritty--bracketed-paste.md), [foot--bracketed-paste](../../../../results/matrix/foot--bracketed-paste.md), [ghostty--bracketed-paste](../../../../results/matrix/ghostty--bracketed-paste.md), [kitty--bracketed-paste](../../../../results/matrix/kitty--bracketed-paste.md), [st--bracketed-paste](../../../../results/matrix/st--bracketed-paste.md), [urxvt--bracketed-paste](../../../../results/matrix/urxvt--bracketed-paste.md), [wezterm--bracketed-paste](../../../../results/matrix/wezterm--bracketed-paste.md), [xterm--bracketed-paste](../../../../results/matrix/xterm--bracketed-paste.md), [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm-102--bracketed-paste](../../../../results/matrix/xterm-102--bracketed-paste.md), [xterm-220--bracketed-paste](../../../../results/matrix/xterm-220--bracketed-paste.md), [xterm-220-8bit--bracketed-paste](../../../../results/matrix/xterm-220-8bit--bracketed-paste.md), [xterm-220-udk--bracketed-paste](../../../../results/matrix/xterm-220-udk--bracketed-paste.md), [xterm-320--bracketed-paste](../../../../results/matrix/xterm-320--bracketed-paste.md), [xterm-420--bracketed-paste](../../../../results/matrix/xterm-420--bracketed-paste.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md), [xterm-520--xterm](../../../../results/matrix/xterm-520--xterm.md), [xterm-525--xterm](../../../../results/matrix/xterm-525--xterm.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Bracketed Paste Mode

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`bracketed-paste/events/paste-unwrapped-when-disabled` · status verified · origin xterm · home `bracketed-paste` · sequences `?2004: CSI ?2004 h`</sub>
