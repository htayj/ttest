# VT100 (emulated) · kitty graphics

**0 of 16 applicable tests passed.** [Compare terminals on kitty graphics](../kitty-graphics-protocol.md) · [All targets](../../../README.md) · [Behaviour scorecard](../../../results/terminal-simulator-vt100/kitty-graphics-protocol.card.md)

[14 unsupported](#tests-unsupported) · [2 inconclusive](#tests-inconclusive)

Select a test to compare it across terminals. *Recorded for* links to the source scorecard when it includes that run.

<a id="tests-unsupported"></a>

## Unsupported (14)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-04963d68f4ee"></a>[Trying a tiny picture without keeping it](../../kitty-graphics-protocol/graphics/query-rgb-replies/README.md) | [`scored`](_tests-1.md#c-04963d68f4ee) | Unsupported · the terminal did not answer at all, so it does not support this | [kitty graphics](../../../results/terminal-simulator-vt100/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-rgb-replies) |
| <a id="t-3044731a2d2b"></a>[Trying a tiny picture without keeping it](../../kitty-graphics-protocol/graphics/query-rgb-replies/README.md) | [`demo`](_tests-1.md#c-3044731a2d2b) | Unsupported · the terminal did not answer at all, so it does not support this | [kitty graphics](../../../results/terminal-simulator-vt100/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-rgb-replies) |
| <a id="t-5bb32351f9d7"></a>[Rejecting two conflicting picture identifiers](../../kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix/README.md) | [`scored`](_tests-1.md#c-5bb32351f9d7) | Unsupported · the terminal did not answer at all, so it does not support this | [kitty graphics](../../../results/terminal-simulator-vt100/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) |
| <a id="t-8cafa0638b06"></a>[Rejecting two conflicting picture identifiers](../../kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix/README.md) | [`demo`](_tests-1.md#c-8cafa0638b06) | Unsupported · the terminal did not answer at all, so it does not support this | [kitty graphics](../../../results/terminal-simulator-vt100/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) |
| <a id="t-c7996172f037"></a>[A trial picture is not saved for later display](../../kitty-graphics-protocol/graphics/query-does-not-store/README.md) | [`scored`](_tests-1.md#c-c7996172f037) | Unsupported · the terminal did not answer at all, so it does not support this | [kitty graphics](../../../results/terminal-simulator-vt100/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-does-not-store) |
| <a id="t-507a8870fa45"></a>[A trial picture is not saved for later display](../../kitty-graphics-protocol/graphics/query-does-not-store/README.md) | [`demo`](_tests-1.md#c-507a8870fa45) | Unsupported · the terminal did not answer at all, so it does not support this | [kitty graphics](../../../results/terminal-simulator-vt100/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-does-not-store) |
| <a id="t-6b3d5c90b553"></a>[Saving a picture without asking to show it](../../kitty-graphics-protocol/graphics/transmission-acknowledged/README.md) | [`scored`](_tests-1.md#c-6b3d5c90b553) | Unsupported · the terminal did not answer at all, so it does not support this | [kitty graphics](../../../results/terminal-simulator-vt100/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-transmission-acknowledged) |
| <a id="t-908251b2fd47"></a>[Saving a picture without asking to show it](../../kitty-graphics-protocol/graphics/transmission-acknowledged/README.md) | [`demo`](_tests-1.md#c-908251b2fd47) | Unsupported · the terminal did not answer at all, so it does not support this | [kitty graphics](../../../results/terminal-simulator-vt100/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-transmission-acknowledged) |
| <a id="t-ff725e9d47af"></a>[Acknowledging a request to show a saved red square](../../kitty-graphics-protocol/graphics/placement-acknowledged/README.md) | [`scored`](_tests-1.md#c-ff725e9d47af) | Unsupported · the terminal did not answer at all, so it does not support this | [kitty graphics](../../../results/terminal-simulator-vt100/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-placement-acknowledged) |
| <a id="t-84870fef9fd6"></a>[Acknowledging a request to show a saved red square](../../kitty-graphics-protocol/graphics/placement-acknowledged/README.md) | [`demo`](_tests-1.md#c-84870fef9fd6) | Unsupported · the terminal did not answer at all, so it does not support this | [kitty graphics](../../../results/terminal-simulator-vt100/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-placement-acknowledged) |
| <a id="t-e6fb0c0f2aac"></a>[Asking for a picture that was never saved](../../kitty-graphics-protocol/graphics/missing-image-enoent/README.md) | [`scored`](_tests-1.md#c-e6fb0c0f2aac) | Unsupported · the terminal did not answer at all, so it does not support this | [kitty graphics](../../../results/terminal-simulator-vt100/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-missing-image-enoent) |
| <a id="t-795a691b9314"></a>[Asking for a picture that was never saved](../../kitty-graphics-protocol/graphics/missing-image-enoent/README.md) | [`demo`](_tests-1.md#c-795a691b9314) | Unsupported · the terminal did not answer at all, so it does not support this | [kitty graphics](../../../results/terminal-simulator-vt100/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-missing-image-enoent) |
| <a id="t-77b7ecc4fafc"></a>[Removing a saved picture so it cannot be shown again](../../kitty-graphics-protocol/graphics/delete-frees-image/README.md) | [`scored`](_tests-1.md#c-77b7ecc4fafc) | Unsupported · the terminal did not answer at all, so it does not support this | [kitty graphics](../../../results/terminal-simulator-vt100/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-delete-frees-image) |
| <a id="t-cdbb228b376e"></a>[Removing a saved picture so it cannot be shown again](../../kitty-graphics-protocol/graphics/delete-frees-image/README.md) | [`demo`](_tests-1.md#c-cdbb228b376e) | Unsupported · the terminal did not answer at all, so it does not support this | [kitty graphics](../../../results/terminal-simulator-vt100/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-delete-frees-image) |

<a id="tests-inconclusive"></a>

## Inconclusive (2)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-8e0cc3f3e0e5"></a>[Red, green and blue squares on an otherwise blank screen](../../kitty-graphics-protocol/graphics/opaque-rgb-placement/README.md) | [`scored`](_tests-1.md#c-8e0cc3f3e0e5) | Inconclusive · the test could not take trustworthy pictures of the screen before and after the squares were drawn, so their colours were not checked | [kitty graphics](../../../results/terminal-simulator-vt100/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-opaque-rgb-placement) |
| <a id="t-1191b75e1381"></a>[Red, green and blue squares on an otherwise blank screen](../../kitty-graphics-protocol/graphics/opaque-rgb-placement/README.md) | [`demo`](_tests-1.md#c-1191b75e1381) | Inconclusive · the test could not take trustworthy pictures of the screen before and after the squares were drawn, so their colours were not checked | [kitty graphics](../../../results/terminal-simulator-vt100/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-opaque-rgb-placement) |

Behaviour scorecards group tests and apply separate rules for a conformance verdict. [How to read the results](../../../README.md#test-counts).
