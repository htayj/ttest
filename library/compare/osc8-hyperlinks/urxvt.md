# rxvt-unicode · hyperlinks

**2 of 10 applicable tests passed.** [Compare terminals on hyperlinks](../osc8-hyperlinks.md#results) · [All targets](../../../README.md) · [Behaviour scorecard](../../../results/urxvt/osc8-hyperlinks.card.md)

[8 unsupported](#tests-unsupported) · [2 passed](#tests-passed)

Select a test to compare it across terminals. *Recorded for* links to the source scorecard when it includes that run.

<a id="tests-unsupported"></a>

## Unsupported (8)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-7f91b9871d70"></a>[Closing a link twice leaves ordinary text](../../osc8-hyperlinks/cells/close-already-closed/README.md) | [`scored`](_tests-1.md#c-7f91b9871d70) | Unsupported · this version of the terminal has no code for hyperlinks, so it does not support this. ttest checked the terminal's source (rxvt-unicode 9.31, src/command.C:process\_xterm\_seq and src/rxvt.h have no OSC 8 selector) and saw the terminal answer a question sent straight after the link request, so the request did reach it | [hyperlinks](../../../results/urxvt/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-close-already-closed) |
| <a id="t-591422fec8c1"></a>[Closing a link twice leaves ordinary text](../../osc8-hyperlinks/cells/close-already-closed/README.md) | [`demo`](_tests-1.md#c-591422fec8c1) | Unsupported · this version of the terminal has no code for hyperlinks, so it does not support this. ttest checked the terminal's source (rxvt-unicode 9.31, src/command.C:process\_xterm\_seq and src/rxvt.h have no OSC 8 selector) and saw the terminal answer a question sent straight after the link request, so the request did reach it | [hyperlinks](../../../results/urxvt/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-close-already-closed) |
| <a id="t-4b36aa55f8de"></a>[Switching directly to a different link](../../osc8-hyperlinks/cells/direct-switch-changes-target/README.md) | [`scored`](_tests-1.md#c-4b36aa55f8de) | Unsupported · this version of the terminal has no code for hyperlinks, so it does not support this. ttest checked the terminal's source (rxvt-unicode 9.31, src/command.C:process\_xterm\_seq and src/rxvt.h have no OSC 8 selector) and saw the terminal answer a question sent straight after the link request, so the request did reach it | [hyperlinks](../../../results/urxvt/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-direct-switch-changes-target) |
| <a id="t-74b86fa49be1"></a>[Switching directly to a different link](../../osc8-hyperlinks/cells/direct-switch-changes-target/README.md) | [`demo`](_tests-1.md#c-74b86fa49be1) | Unsupported · this version of the terminal has no code for hyperlinks, so it does not support this. ttest checked the terminal's source (rxvt-unicode 9.31, src/command.C:process\_xterm\_seq and src/rxvt.h have no OSC 8 selector) and saw the terminal answer a question sent straight after the link request, so the request did reach it | [hyperlinks](../../../results/urxvt/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-direct-switch-changes-target) |
| <a id="t-e16fe92098bf"></a>[A link stops before the next letter](../../osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor/README.md) | [`scored`](_tests-1.md#c-e16fe92098bf) | Unsupported · this version of the terminal has no code for hyperlinks, so it does not support this. ttest checked the terminal's source (rxvt-unicode 9.31, src/command.C:process\_xterm\_seq and src/rxvt.h have no OSC 8 selector) and saw the terminal answer a question sent straight after the link request, so the request did reach it | [hyperlinks](../../../results/urxvt/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor) |
| <a id="t-913cc52fbd9a"></a>[A link stops before the next letter](../../osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor/README.md) | [`demo`](_tests-1.md#c-913cc52fbd9a) | Unsupported · this version of the terminal has no code for hyperlinks, so it does not support this. ttest checked the terminal's source (rxvt-unicode 9.31, src/command.C:process\_xterm\_seq and src/rxvt.h have no OSC 8 selector) and saw the terminal answer a question sent straight after the link request, so the request did reach it | [hyperlinks](../../../results/urxvt/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor) |
| <a id="t-851c58aa7883"></a>[Replacing a letter removes its old link](../../osc8-hyperlinks/cells/overwrite-clears-link/README.md) | [`scored`](_tests-1.md#c-851c58aa7883) | Unsupported · this version of the terminal has no code for hyperlinks, so it does not support this. ttest checked the terminal's source (rxvt-unicode 9.31, src/command.C:process\_xterm\_seq and src/rxvt.h have no OSC 8 selector) and saw the terminal answer a question sent straight after the link request, so the request did reach it | [hyperlinks](../../../results/urxvt/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-overwrite-clears-link) |
| <a id="t-8ee9c6703474"></a>[Replacing a letter removes its old link](../../osc8-hyperlinks/cells/overwrite-clears-link/README.md) | [`demo`](_tests-1.md#c-8ee9c6703474) | Unsupported · this version of the terminal has no code for hyperlinks, so it does not support this. ttest checked the terminal's source (rxvt-unicode 9.31, src/command.C:process\_xterm\_seq and src/rxvt.h have no OSC 8 selector) and saw the terminal answer a question sent straight after the link request, so the request did reach it | [hyperlinks](../../../results/urxvt/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-overwrite-clears-link) |

<a id="tests-passed"></a>

## Passed (2)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-e30352e2d932"></a>[Link instructions stay invisible](../../osc8-hyperlinks/parser/st-keeps-control-text-invisible/README.md) | [`scored`](_tests-1.md#c-e30352e2d932) | Passed | [hyperlinks](../../../results/urxvt/osc8-hyperlinks.card.md#osc8-hyperlinks-parser-st-keeps-control-text-invisible) |
| <a id="t-a0e424f9e93f"></a>[Link instructions stay invisible](../../osc8-hyperlinks/parser/st-keeps-control-text-invisible/README.md) | [`demo`](_tests-1.md#c-a0e424f9e93f) | Passed | [hyperlinks](../../../results/urxvt/osc8-hyperlinks.card.md#osc8-hyperlinks-parser-st-keeps-control-text-invisible) |

Behaviour scorecards group tests and apply separate rules for a conformance verdict. [How to read the results](../../../README.md#test-counts).
