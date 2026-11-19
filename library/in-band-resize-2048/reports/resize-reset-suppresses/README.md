# Turning size messages off stops automatic updates

Turning automatic messages off should stop size-change messages, not stop the terminal answering questions. This demo resizes the actual window with messages off, listens briefly for silence, then separately checks cursor reporting. The resized picture shows the larger window; the restored picture shows the original size again. Both retain the empty-input observation and the separate cursor answer.

## What you should see

Expected escaped bytes says empty; Observed escaped bytes should show an empty capture, not a size message. The separately labelled channel-health answer should report row 12, column 7.

## The original

No exemplar has been captured yet; it will come from **Ghostty GUI in an isolated X11 window**.

*Caveat:* Diagnostic cross-check only, not an originating implementation or original exemplar. Protocol origin is unverified; Ghostty and foot are cross-check candidates.

## How scored terminals did

No whole-standard score is shown for this behaviour.

Selected cold-run evidence: [alacritty--in-band-resize-2048](../../../../results/matrix/alacritty--in-band-resize-2048.md), [foot--in-band-resize-2048](../../../../results/matrix/foot--in-band-resize-2048.md), [ghostty--in-band-resize-2048](../../../../results/matrix/ghostty--in-band-resize-2048.md), [kitty--in-band-resize-2048](../../../../results/matrix/kitty--in-band-resize-2048.md), [st--in-band-resize-2048](../../../../results/matrix/st--in-band-resize-2048.md), [urxvt--in-band-resize-2048](../../../../results/matrix/urxvt--in-band-resize-2048.md), [wezterm--in-band-resize-2048](../../../../results/matrix/wezterm--in-band-resize-2048.md), [xterm--in-band-resize-2048](../../../../results/matrix/xterm--in-band-resize-2048.md), [xterm-102--in-band-resize-2048](../../../../results/matrix/xterm-102--in-band-resize-2048.md), [xterm-220--in-band-resize-2048](../../../../results/matrix/xterm-220--in-band-resize-2048.md), [xterm-220-8bit--in-band-resize-2048](../../../../results/matrix/xterm-220-8bit--in-band-resize-2048.md), [xterm-220-udk--in-band-resize-2048](../../../../results/matrix/xterm-220-udk--in-band-resize-2048.md), [xterm-320--in-band-resize-2048](../../../../results/matrix/xterm-320--in-band-resize-2048.md), [xterm-420--in-band-resize-2048](../../../../results/matrix/xterm-420--in-band-resize-2048.md), [xterm-520--in-band-resize-2048](../../../../results/matrix/xterm-520--in-band-resize-2048.md), [xterm-525--in-band-resize-2048](../../../../results/matrix/xterm-525--in-band-resize-2048.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [in-band-resize-notifications.md](https://gist.githubusercontent.com/rockorager/e695fb2924d36b2bcf1fff4a3704bd83/raw/abca37a71844627772fb0b9528588fb768c48726/in-band-resize-notifications.md), abca37a71844627772fb0b9528588fb768c48726; SHA256 30f0f454fb20bfc21b0d3ebeee989c02bffffcc9cf4cc19432ccefd2dfc7f1e8; normative detection includes $ omitted in final example; redistribution licence unconfirmed — Detection and Enabling, DECRST; Implementation Notes

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`in-band-resize-2048/reports/resize-reset-suppresses` · status draft · origin unverified · home `in-band-resize-2048` · sequences `?2048: CSI ?2048 h`</sub>
