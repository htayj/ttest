# Typing with the keypad in legacy mode

In legacy mode, keypad 4 with Num Lock on should type the same character as the 4 on the top row. With Num Lock off it acts like the left arrow instead.

## What you should see

The demo names the Num Lock-on gesture, shows 4 on the reference line, then shows what the terminal actually sent on the captured line.

## The original

No exemplar has been captured yet; it will come from **kitty in an isolated X11 window**.

*Caveat:* Kitty runs on an owned virtual display with a US keyboard layout, not physical hardware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [Alacritty in an isolated X11 window](../../../../results/alacritty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence)<br><sub>Earlier runs: [2026-11-27T144816Z-bb05](../../../../results/alacritty/pairs/2026-11-27T144816Z-bb05.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail | <a href="../../../../results/alacritty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence"><img src="../../../../results/media/b4/b477c3cab589de4c768ab6365b9bb2575795db79c61a36c5ccc919c2481e5e82.png" alt="screenshot demo" width="240"></a> |
| [Contour in an isolated X11 window](../../../../results/contour/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence)<br><sub>Earlier runs: [2026-11-27T050623Z-1138](../../../../results/contour/pairs/2026-11-27T050623Z-1138.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail |  |
| [foot on an isolated Wayland display](../../../../results/foot/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence)<br><sub>Earlier runs: [2026-11-27T142701Z-135a](../../../../results/foot/pairs/2026-11-27T142701Z-135a.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | <a href="../../../../results/foot/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence"><img src="../../../../results/media/73/73689db96dd01216be0143ff3af06f6a91b7f26888513ea704312d92974d774c.png" alt="screenshot demo" width="240"></a> |
| [kitty in an isolated X11 window](../../../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence) | kitty, the terminal | ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | <a href="../../../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence"><img src="../../../../results/media/98/981a8cf6e7f5ffa556af3b447ad12bc702af8e574d38b0942cb8163307c2d75d.png" alt="screenshot demo" width="240"></a> |
| [kitty in an isolated X11 window](../../../../results/kitty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence)<br><sub>Earlier runs: [2026-11-27T140505Z-a293](../../../../results/kitty/pairs/2026-11-27T140505Z-a293.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | <a href="../../../../results/kitty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence"><img src="../../../../results/media/98/981a8cf6e7f5ffa556af3b447ad12bc702af8e574d38b0942cb8163307c2d75d.png" alt="screenshot demo" width="240"></a> |
| [Rio in an isolated X11 window](../../../../results/rio/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence)<br><sub>Earlier runs: [2026-11-27T034757Z-cd49](../../../../results/rio/pairs/2026-11-27T034757Z-cd49.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail |  |
| [WezTerm with the kitty keyboard protocol turned on](../../../../results/wezterm-kitty-keyboard/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence)<br><sub>Earlier runs: [2026-11-27T151323Z-cb92](../../../../results/wezterm-kitty-keyboard/pairs/2026-11-27T151323Z-cb92.tar.zst)</sub> | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❌ fail |  |

Selected cold-run evidence: [alacritty--kitty-keyboard-protocol](../../../../results/matrix/alacritty--kitty-keyboard-protocol.md), [contour--kitty-keyboard-protocol](../../../../results/matrix/contour--kitty-keyboard-protocol.md), [foot--kitty-keyboard-protocol](../../../../results/matrix/foot--kitty-keyboard-protocol.md), [kitty--kitty-keyboard-protocol](../../../../results/matrix/kitty--kitty-keyboard-protocol.md), [kitty--kitty-terminal](../../../../results/matrix/kitty--kitty-terminal.md), [rio--kitty-keyboard-protocol](../../../../results/matrix/rio--kitty-keyboard-protocol.md), [wezterm-kitty-keyboard--kitty-keyboard-protocol](../../../../results/matrix/wezterm-kitty-keyboard--kitty-keyboard-protocol.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

**Why this rule is still a draft:** The keyboard map could not produce every required keypad key. A matching subset cannot establish the missing key.

## How we know

Documented: a cited passage states the rule.

- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Legacy functional keys, lines 542–543: “Without disambiguation a keypad key reports like its non-keypad counterpart. It need not match another terminal’s encoding.”

<sub>Audited 2026-11-27</sub>

## Sources

- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Legacy functional keys

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence` · status draft · origin kitty · home `kitty-keyboard-protocol` · sequences `KITTY-KEYBOARD-FLAGS: CSI =flags;mode u`</sub>
