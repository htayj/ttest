# WezTerm (kitty keys) · xterm colours

**9 of 10 applicable tests passed.** [Compare terminals on xterm colours](../xterm-color-control.md#results) · [All targets](../../../README.md) · [Behaviour scorecard](../../../results/wezterm-kitty-keyboard/xterm-color-control.card.md)

[1 failed](#tests-failed) · [9 passed](#tests-passed)

Select a test to compare it across terminals. *Recorded for* links to the source scorecard when it includes that run.

<a id="tests-failed"></a>

## Failed (1)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-ac70c504f359"></a>[Asking what colour a palette entry really is](../../xterm-color-control/colour/osc-four-reports-palette-colour/README.md) | [`bel-terminator`](_tests-1.md#c-ac70c504f359) | Failed · expected an answer like `ESC ] 4 ; 1 ; r g b : … ESC \ (BEL terminator)`; it answered `ESC ] 4 ; 1 ; r g b : c d c d / 0 0 0 0 / 0 0 0 0 ESC \` | [xterm colours](../../../results/wezterm-kitty-keyboard/xterm-color-control.card.md#xterm-color-control-colour-osc-four-reports-palette-colour) |

<a id="tests-passed"></a>

## Passed (9)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-8034dd784a65"></a>[Asking what colour a palette entry really is](../../xterm-color-control/colour/osc-four-reports-palette-colour/README.md) | [`colour-one`](_tests-1.md#c-8034dd784a65) | Passed | [xterm colours](../../../results/wezterm-kitty-keyboard/xterm-color-control.card.md#xterm-color-control-colour-osc-four-reports-palette-colour) |
| <a id="t-0effe1855d7d"></a>[Asking what colour a palette entry really is](../../xterm-color-control/colour/osc-four-reports-palette-colour/README.md) | [`colour-two-hundred`](_tests-1.md#c-0effe1855d7d) | Passed | [xterm colours](../../../results/wezterm-kitty-keyboard/xterm-color-control.card.md#xterm-color-control-colour-osc-four-reports-palette-colour) |
| <a id="t-da06fa2b86a1"></a>[Asking what colour a palette entry really is](../../xterm-color-control/colour/osc-four-reports-palette-colour/README.md) | [`demo`](_tests-1.md#c-da06fa2b86a1) | Passed | [xterm colours](../../../results/wezterm-kitty-keyboard/xterm-color-control.card.md#xterm-color-control-colour-osc-four-reports-palette-colour) |
| <a id="t-9694fbb59d32"></a>[Changing a colour of the terminal's palette](../../xterm-color-control/colour/osc-four-sets-palette-colour/README.md) | [`hash-form`](_tests-1.md#c-9694fbb59d32) | Passed | [xterm colours](../../../results/wezterm-kitty-keyboard/xterm-color-control.card.md#xterm-color-control-colour-osc-four-sets-palette-colour) |
| <a id="t-838be554661e"></a>[Changing a colour of the terminal's palette](../../xterm-color-control/colour/osc-four-sets-palette-colour/README.md) | [`rgb-form`](_tests-1.md#c-838be554661e) | Passed | [xterm colours](../../../results/wezterm-kitty-keyboard/xterm-color-control.card.md#xterm-color-control-colour-osc-four-sets-palette-colour) |
| <a id="t-fc0bd3d13245"></a>[Changing a colour of the terminal's palette](../../xterm-color-control/colour/osc-four-sets-palette-colour/README.md) | [`demo`](_tests-1.md#c-fc0bd3d13245) | Passed | [xterm colours](../../../results/wezterm-kitty-keyboard/xterm-color-control.card.md#xterm-color-control-colour-osc-four-sets-palette-colour) |
| <a id="t-1fd1305a24ae"></a>[Changing the terminal's own text and background colours](../../xterm-color-control/colour/osc-ten-eleven-set-default-colours/README.md) | [`foreground`](_tests-1.md#c-1fd1305a24ae) | Passed | [xterm colours](../../../results/wezterm-kitty-keyboard/xterm-color-control.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours) |
| <a id="t-b6560a1dd43d"></a>[Changing the terminal's own text and background colours](../../xterm-color-control/colour/osc-ten-eleven-set-default-colours/README.md) | [`background`](_tests-1.md#c-b6560a1dd43d) | Passed | [xterm colours](../../../results/wezterm-kitty-keyboard/xterm-color-control.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours) |
| <a id="t-2e6c2163bb91"></a>[Changing the terminal's own text and background colours](../../xterm-color-control/colour/osc-ten-eleven-set-default-colours/README.md) | [`demo`](_tests-1.md#c-2e6c2163bb91) | Passed | [xterm colours](../../../results/wezterm-kitty-keyboard/xterm-color-control.card.md#xterm-color-control-colour-osc-ten-eleven-set-default-colours) |

Behaviour scorecards group tests and apply separate rules for a conformance verdict. [How to read the results](../../../README.md#test-counts).
