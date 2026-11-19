# Link instructions stay invisible

The demo writes A, asks for a link on B, then closes the link setting and writes C. The address and the invisible instructions must not appear as extra text, even if the terminal ignores the link request.

## What you should see

Row 6 must start with ABC followed by blank space. The expected line below also says ABC. This picture checks visible text only; it cannot show whether B has a stored link.

## The original

No exemplar has been captured yet; it will come from **libghostty-vt, Ghostty's terminal library (no window)**.

*Caveat:* Diagnostic cross-check only: libghostty-vt is not the VTE/iTerm2 origin and its synthetic pictures are not GUI screenshots. The originating reference is unavailable; no original exemplar is asserted.

## How scored terminals did

No whole-standard score is shown for this behaviour.

Selected cold-run evidence: [alacritty--osc8-hyperlinks](../../../../results/matrix/alacritty--osc8-hyperlinks.md), [foot--osc8-hyperlinks](../../../../results/matrix/foot--osc8-hyperlinks.md), [ghostty--osc8-hyperlinks](../../../../results/matrix/ghostty--osc8-hyperlinks.md), [kitty--osc8-hyperlinks](../../../../results/matrix/kitty--osc8-hyperlinks.md), [st--osc8-hyperlinks](../../../../results/matrix/st--osc8-hyperlinks.md), [urxvt--osc8-hyperlinks](../../../../results/matrix/urxvt--osc8-hyperlinks.md), [wezterm--osc8-hyperlinks](../../../../results/matrix/wezterm--osc8-hyperlinks.md), [xterm--osc8-hyperlinks](../../../../results/matrix/xterm--osc8-hyperlinks.md), [xterm-102--osc8-hyperlinks](../../../../results/matrix/xterm-102--osc8-hyperlinks.md), [xterm-220--osc8-hyperlinks](../../../../results/matrix/xterm-220--osc8-hyperlinks.md), [xterm-220-8bit--osc8-hyperlinks](../../../../results/matrix/xterm-220-8bit--osc8-hyperlinks.md), [xterm-220-udk--osc8-hyperlinks](../../../../results/matrix/xterm-220-udk--osc8-hyperlinks.md), [xterm-320--osc8-hyperlinks](../../../../results/matrix/xterm-320--osc8-hyperlinks.md), [xterm-420--osc8-hyperlinks](../../../../results/matrix/xterm-420--osc8-hyperlinks.md), [xterm-520--osc8-hyperlinks](../../../../results/matrix/xterm-520--osc8-hyperlinks.md), [xterm-525--osc8-hyperlinks](../../../../results/matrix/xterm-525--osc8-hyperlinks.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [Hyperlinks (a.k.a. HTML-like anchors) in terminal emulators](https://gist.githubusercontent.com/egmontkob/eb114294efbcd5adb1944c9f3cb5feda/raw/f3a87fa140772f2686f06d17f32cee383bcc3e50/Hyperlinks_in_Terminal_Emulators.md), f3a87fa140772f2686f06d17f32cee383bcc3e50; redistribution licence unconfirmed — The escape sequence, syntax and ST termination
- [Hyperlinks (a.k.a. HTML-like anchors) in terminal emulators](https://gist.githubusercontent.com/egmontkob/eb114294efbcd5adb1944c9f3cb5feda/raw/f3a87fa140772f2686f06d17f32cee383bcc3e50/Hyperlinks_in_Terminal_Emulators.md), f3a87fa140772f2686f06d17f32cee383bcc3e50; redistribution licence unconfirmed — Backward compatibility
- [ECMA-48 Control Functions for Coded Character Sets](https://ecma-international.org/wp-content/uploads/ECMA-48_5th_edition_june_1991.pdf), 5th edition, June 1991 — 8.3.89 OSC; 8.3.143 ST

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`osc8-hyperlinks/parser/st-keeps-control-text-invisible` · status draft · origin disputed between vte, iterm2 · home `osc8-hyperlinks` · sequences `OSC 8;;URI ST`</sub>
