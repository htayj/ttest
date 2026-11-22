# Leaving pasted text unmarked

A real clipboard paste inserts two leading spaces, paste me, and two trailing spaces. With paste mode off, only that exact interior is sent, without markers.

## What you should see

Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

## The original

![Leaving pasted text unmarked as the original showed it](exemplar.png)

Captured on **Native xterm in an isolated X11 window**.

<details><summary>About this capture</summary>

- `xterm 412` · run `2026-11-16T173224Z-6ff3`, 2026-11-16T17:32:24Z, test `bracketed-paste/events/paste-unwrapped-when-disabled#demo`
- Capture environment recorded; paired-acquisition metadata is retained when available.

</details>

*Caveat:* Owned xterm on a virtual X display with pinned US layout; GUI input, not physical hardware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [foot on an isolated Wayland display](../../../../results/foot/bracketed-paste.card.md#bracketed-paste-events-paste-unwrapped-when-disabled)<br><sub>Earlier runs: [2026-11-16T174040Z-fb7f](../../../../results/foot/references/2026-11-16T174040Z-fb7f/foot-paste-serial.lisp.card.md)</sub> | Bracketed paste (DECSET 2004) and xterm readline paste modes | ✅ pass | <a href="../../../../results/foot/pairs/2026-11-20T185753Z-5c52/run.lisp.evidence/2026-11-20T185753Z-5c52/1/4/captures/bracketed-paste-events-paste-unwrapped-when-disabled--demo.png"><img src="../../../../results/foot/pairs/2026-11-20T185753Z-5c52/run.lisp.evidence/2026-11-20T185753Z-5c52/1/4/captures/bracketed-paste-events-paste-unwrapped-when-disabled--demo.png" alt="screenshot demo" width="240"></a> |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T194444Z.lisp.card.md#bracketed-paste-events-paste-unwrapped-when-disabled)<br><sub>Earlier runs: [2026-11-16T171916Z-d5d0](../../../../results/ghostty-vt/references/2026-11-16T171916Z-d5d0/bracketed-paste-events-paste-unwrapped-when-disabled-demo.lisp), [2026-11-16T171915Z-13ca](../../../../results/ghostty-vt/references/2026-11-16T171915Z-13ca/bracketed-paste-events-paste-unwrapped-when-disabled-scored.lisp)</sub> | Bracketed paste (DECSET 2004) and xterm readline paste modes | ✅ pass | <a href="../../../../results/ghostty-vt/references/2026-11-20T192352Z-5fc5/run.lisp.evidence/bracketed-paste/events/paste-unwrapped-when-disabled--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-20T192352Z-5fc5/run.lisp.evidence/bracketed-paste/events/paste-unwrapped-when-disabled--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-20T192352Z-5fc5/run.lisp.evidence/bracketed-paste/events/paste-unwrapped-when-disabled--demo.txt) |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm.card.md#bracketed-paste-events-paste-unwrapped-when-disabled)<br><sub>Earlier runs: [2026-11-20T225630Z-0b22](../../../../results/xterm/pairs/2026-11-20T225630Z-0b22/run.lisp.card.md), [2026-11-17T003617Z-ac90](../../../../results/xterm/pairs/2026-11-17T003617Z-ac90/xterm-lowmem-ratchet.lisp.card.md), [2026-11-16T232723Z-5bc6](../../../../results/xterm/pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared.lisp.card.md)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm/pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/65/captures/bracketed-paste-events-paste-unwrapped-when-disabled--demo.png"><img src="../../../../results/xterm/pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/65/captures/bracketed-paste-events-paste-unwrapped-when-disabled--demo.png" alt="screenshot demo" width="240"></a> |
| [Native xterm in an isolated X11 window](../../../../results/xterm/bracketed-paste.card.md#bracketed-paste-events-paste-unwrapped-when-disabled)<br><sub>Earlier runs: [2026-11-16T232426Z-08f7](../../../../results/xterm/pairs/2026-11-16T232426Z-08f7/xterm-lowmem-bracketed-paste.lisp.card.md), [2026-11-16T173224Z-6ff3](../../../../results/xterm/references/2026-11-16T173224Z-6ff3/xterm-bracketed-paste-serial.lisp.card.md)</sub> | Bracketed paste (DECSET 2004) and xterm readline paste modes | ✅ pass | <a href="../../../../results/xterm/pairs/2026-11-20T224205Z-5093/run.lisp.evidence/2026-11-20T224205Z-5093/1/4/captures/bracketed-paste-events-paste-unwrapped-when-disabled--demo.png"><img src="../../../../results/xterm/pairs/2026-11-20T224205Z-5093/run.lisp.evidence/2026-11-20T224205Z-5093/1/4/captures/bracketed-paste-events-paste-unwrapped-when-disabled--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.card.md#bracketed-paste-events-paste-unwrapped-when-disabled)<br><sub>Earlier runs: [2026-11-18T164657Z-968f](../../../../results/xterm-420/pairs/2026-11-18T164657Z-968f/run.lisp.card.md), [2026-11-18T164632Z-b299](../../../../results/xterm-420/pairs/2026-11-18T164632Z-b299/run.lisp.card.md)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-420/pairs/2026-11-21T130222Z-dc73/run.lisp.evidence/2026-11-21T130222Z-dc73/1/18/captures/bracketed-paste-events-paste-unwrapped-when-disabled--demo.png"><img src="../../../../results/xterm-420/pairs/2026-11-21T130222Z-dc73/run.lisp.evidence/2026-11-21T130222Z-dc73/1/18/captures/bracketed-paste-events-paste-unwrapped-when-disabled--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [alacritty--bracketed-paste](../../../../results/matrix/alacritty--bracketed-paste.md), [foot--bracketed-paste](../../../../results/matrix/foot--bracketed-paste.md), [ghostty--bracketed-paste](../../../../results/matrix/ghostty--bracketed-paste.md), [kitty--bracketed-paste](../../../../results/matrix/kitty--bracketed-paste.md), [st--bracketed-paste](../../../../results/matrix/st--bracketed-paste.md), [urxvt--bracketed-paste](../../../../results/matrix/urxvt--bracketed-paste.md), [wezterm--bracketed-paste](../../../../results/matrix/wezterm--bracketed-paste.md), [xterm--bracketed-paste](../../../../results/matrix/xterm--bracketed-paste.md), [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm-102--bracketed-paste](../../../../results/matrix/xterm-102--bracketed-paste.md), [xterm-220--bracketed-paste](../../../../results/matrix/xterm-220--bracketed-paste.md), [xterm-220-8bit--bracketed-paste](../../../../results/matrix/xterm-220-8bit--bracketed-paste.md), [xterm-220-udk--bracketed-paste](../../../../results/matrix/xterm-220-udk--bracketed-paste.md), [xterm-320--bracketed-paste](../../../../results/matrix/xterm-320--bracketed-paste.md), [xterm-420--bracketed-paste](../../../../results/matrix/xterm-420--bracketed-paste.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md), [xterm-520--xterm](../../../../results/matrix/xterm-520--xterm.md), [xterm-525--xterm](../../../../results/matrix/xterm-525--xterm.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Bracketed Paste Mode

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`bracketed-paste/events/paste-unwrapped-when-disabled` · status verified · origin xterm · home `bracketed-paste` · sequences `?2004: CSI ?2004 h`</sub>
