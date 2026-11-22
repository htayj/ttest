# Turning size messages on again sends another message

Asking again for size messages should send the current size again, even though the switch is already on. This demo enables the switch, requests it again, and displays the second request's captured input. An absent first message is checked by a separate rule.

## What you should see

The fixed Gesture label names the action. Expected escaped bytes describes the size message; H and W mean independently measured text height and width in pixels, not the window padding. Observed escaped bytes should show the actual message, with escape written visibly.

## The original

No exemplar has been captured yet; it will come from **Ghostty GUI in an isolated X11 window**.

*Caveat:* Diagnostic cross-check only, not an originating implementation or original exemplar. Protocol origin is unverified; Ghostty and foot are cross-check candidates.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [foot on an isolated Wayland display](../../../../results/foot/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reenable-notifies) | In-band window resize notifications (DEC 2048) | ✅ pass | <a href="../../../../results/foot/references/2026-11-16T155303Z-11c4/foot-2048-final.lisp.evidence/2026-11-16T155303Z-11c4/1/6/captures/in-band-resize-2048-reports-resize-reenable-notifies--demo.png"><img src="../../../../results/foot/references/2026-11-16T155303Z-11c4/foot-2048-final.lisp.evidence/2026-11-16T155303Z-11c4/1/6/captures/in-band-resize-2048-reports-resize-reenable-notifies--demo.png" alt="screenshot demo" width="240"></a> |
| [Ghostty GUI in an isolated X11 window](../../../../results/ghostty/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reenable-notifies) | In-band window resize notifications (DEC 2048) | ✅ pass | <a href="../../../../results/ghostty/references/2026-11-16T155500Z-acb9/ghostty-2048-final.lisp.evidence/2026-11-16T155500Z-acb9/1/6/captures/in-band-resize-2048-reports-resize-reenable-notifies--demo.png"><img src="../../../../results/ghostty/references/2026-11-16T155500Z-acb9/ghostty-2048-final.lisp.evidence/2026-11-16T155500Z-acb9/1/6/captures/in-band-resize-2048-reports-resize-reenable-notifies--demo.png" alt="screenshot demo" width="240"></a> |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reenable-notifies)<br><sub>Earlier runs: [2026-11-16T155528Z-9134](../../../../results/ghostty-vt/references/2026-11-16T155528Z-9134/library-final-in-band-resize-2048.lisp)</sub> | In-band window resize notifications (DEC 2048) | ❌ fail | <a href="../../../../results/ghostty-vt/references/2026-11-20T202458Z-b8ae/run.lisp.evidence/in-band-resize-2048/reports/resize-reenable-notifies--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-20T202458Z-b8ae/run.lisp.evidence/in-band-resize-2048/reports/resize-reenable-notifies--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-20T202458Z-b8ae/run.lisp.evidence/in-band-resize-2048/reports/resize-reenable-notifies--demo.txt) |

Selected cold-run evidence: [alacritty--in-band-resize-2048](../../../../results/matrix/alacritty--in-band-resize-2048.md), [foot--in-band-resize-2048](../../../../results/matrix/foot--in-band-resize-2048.md), [ghostty--in-band-resize-2048](../../../../results/matrix/ghostty--in-band-resize-2048.md), [kitty--in-band-resize-2048](../../../../results/matrix/kitty--in-band-resize-2048.md), [st--in-band-resize-2048](../../../../results/matrix/st--in-band-resize-2048.md), [urxvt--in-band-resize-2048](../../../../results/matrix/urxvt--in-band-resize-2048.md), [wezterm--in-band-resize-2048](../../../../results/matrix/wezterm--in-band-resize-2048.md), [xterm--in-band-resize-2048](../../../../results/matrix/xterm--in-band-resize-2048.md), [xterm-102--in-band-resize-2048](../../../../results/matrix/xterm-102--in-band-resize-2048.md), [xterm-220--in-band-resize-2048](../../../../results/matrix/xterm-220--in-band-resize-2048.md), [xterm-220-8bit--in-band-resize-2048](../../../../results/matrix/xterm-220-8bit--in-band-resize-2048.md), [xterm-220-udk--in-band-resize-2048](../../../../results/matrix/xterm-220-udk--in-band-resize-2048.md), [xterm-320--in-band-resize-2048](../../../../results/matrix/xterm-320--in-band-resize-2048.md), [xterm-420--in-band-resize-2048](../../../../results/matrix/xterm-420--in-band-resize-2048.md), [xterm-520--in-band-resize-2048](../../../../results/matrix/xterm-520--in-band-resize-2048.md), [xterm-525--in-band-resize-2048](../../../../results/matrix/xterm-525--in-band-resize-2048.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [in-band-resize-notifications.md](https://gist.githubusercontent.com/rockorager/e695fb2924d36b2bcf1fff4a3704bd83/raw/abca37a71844627772fb0b9528588fb768c48726/in-band-resize-notifications.md), abca37a71844627772fb0b9528588fb768c48726; SHA256 30f0f454fb20bfc21b0d3ebeee989c02bffffcc9cf4cc19432ccefd2dfc7f1e8; normative detection includes $ omitted in final example; redistribution licence unconfirmed — Implementation Notes, repeated enable; Reports

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`in-band-resize-2048/reports/resize-reenable-notifies` · status draft · origin unverified · home `in-band-resize-2048` · sequences `?2048: CSI ?2048 h`</sub>
