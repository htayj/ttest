# Resizing the window sends its completed new size

When a window is resized from outside, the program should receive its new usable size after the terminal has applied the change. This demo changes the actual window from 24 by 80 to 30 by 100, records that size, and takes a resized picture. A second picture shows the original window size restored, with the captured message still visible.

## What you should see

The fixed Gesture label names the action. Expected escaped bytes describes the size message; H and W mean independently measured text height and width in pixels, not the window padding. Observed escaped bytes should show the actual message, with escape written visibly.

## The original

No exemplar has been captured yet; it will come from **Ghostty GUI in an isolated X11 window**.

*Caveat:* Diagnostic cross-check only, not an originating implementation or original exemplar. Protocol origin is unverified; Ghostty and foot are cross-check candidates.

## How scored terminals did

No whole-standard score is shown for this behaviour.

Selected cold-run evidence: [alacritty--in-band-resize-2048](../../../../results/matrix/alacritty--in-band-resize-2048.md), [foot--in-band-resize-2048](../../../../results/matrix/foot--in-band-resize-2048.md), [ghostty--in-band-resize-2048](../../../../results/matrix/ghostty--in-band-resize-2048.md), [kitty--in-band-resize-2048](../../../../results/matrix/kitty--in-band-resize-2048.md), [st--in-band-resize-2048](../../../../results/matrix/st--in-band-resize-2048.md), [urxvt--in-band-resize-2048](../../../../results/matrix/urxvt--in-band-resize-2048.md), [wezterm--in-band-resize-2048](../../../../results/matrix/wezterm--in-band-resize-2048.md), [xterm--in-band-resize-2048](../../../../results/matrix/xterm--in-band-resize-2048.md), [xterm-102--in-band-resize-2048](../../../../results/matrix/xterm-102--in-band-resize-2048.md), [xterm-220--in-band-resize-2048](../../../../results/matrix/xterm-220--in-band-resize-2048.md), [xterm-220-8bit--in-band-resize-2048](../../../../results/matrix/xterm-220-8bit--in-band-resize-2048.md), [xterm-220-udk--in-band-resize-2048](../../../../results/matrix/xterm-220-udk--in-band-resize-2048.md), [xterm-320--in-band-resize-2048](../../../../results/matrix/xterm-320--in-band-resize-2048.md), [xterm-420--in-band-resize-2048](../../../../results/matrix/xterm-420--in-band-resize-2048.md), [xterm-520--in-band-resize-2048](../../../../results/matrix/xterm-520--in-band-resize-2048.md), [xterm-525--in-band-resize-2048](../../../../results/matrix/xterm-525--in-band-resize-2048.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [in-band-resize-notifications.md](https://gist.githubusercontent.com/rockorager/e695fb2924d36b2bcf1fff4a3704bd83/raw/abca37a71844627772fb0b9528588fb768c48726/in-band-resize-notifications.md), abca37a71844627772fb0b9528588fb768c48726; SHA256 30f0f454fb20bfc21b0d3ebeee989c02bffffcc9cf4cc19432ccefd2dfc7f1e8; normative detection includes $ omitted in final example; redistribution licence unconfirmed — Implementation Notes, internal resize completion; Reports, text-area sizes and colon subparameters

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`in-band-resize-2048/reports/resize-completion-notifies` · status draft · origin unverified · home `in-band-resize-2048` · sequences `?2048: CSI ?2048 h`</sub>
