# VT100 (emulated) · bracketed paste

**0 of 6 applicable tests passed.** [Compare terminals on bracketed paste](../bracketed-paste.md#results) · [All targets](../../../README.md) · [Behaviour scorecard](../../../results/terminal-simulator-vt100/bracketed-paste.card.md)

[2 inconclusive](#tests-inconclusive) · [4 blocked](#tests-blocked)

Select a test to compare it across terminals. *Recorded for* links to the source scorecard when it includes that run.

<a id="tests-inconclusive"></a>

## Inconclusive (2)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-52efe8c9ab01"></a>[Asking to have pasted text marked as pasted](../../bracketed-paste/modes/bracketed-paste-mode-is-stored/README.md) | [`stored`](_tests-1.md#c-52efe8c9ab01) | Inconclusive · The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer. | [bracketed paste](../../../results/terminal-simulator-vt100/bracketed-paste.card.md#bracketed-paste-modes-bracketed-paste-mode-is-stored) |
| <a id="t-2cec59b64846"></a>[Asking to have pasted text marked as pasted](../../bracketed-paste/modes/bracketed-paste-mode-is-stored/README.md) | [`demo`](_tests-1.md#c-2cec59b64846) | Inconclusive · The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer. | [bracketed paste](../../../results/terminal-simulator-vt100/bracketed-paste.card.md#bracketed-paste-modes-bracketed-paste-mode-is-stored) |

<a id="tests-blocked"></a>

## Blocked (4)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-ae8da054fb5d"></a>[Marking pasted text](../../bracketed-paste/events/paste-wraps-when-enabled/README.md) | [`scored`](_tests-1.md#c-ae8da054fb5d) | Blocked · The controller cannot paste the primary selection into this terminal. | [bracketed paste](../../../results/terminal-simulator-vt100/bracketed-paste.card.md#bracketed-paste-events-paste-wraps-when-enabled) |
| <a id="t-f89949ce9dd7"></a>[Marking pasted text](../../bracketed-paste/events/paste-wraps-when-enabled/README.md) | [`demo`](_tests-1.md#c-f89949ce9dd7) | Blocked · The controller cannot paste the primary selection into this terminal. | [bracketed paste](../../../results/terminal-simulator-vt100/bracketed-paste.card.md#bracketed-paste-events-paste-wraps-when-enabled) |
| <a id="t-26a4d639235b"></a>[Leaving pasted text unmarked](../../bracketed-paste/events/paste-unwrapped-when-disabled/README.md) | [`scored`](_tests-1.md#c-26a4d639235b) | Blocked · The controller cannot paste the primary selection into this terminal. | [bracketed paste](../../../results/terminal-simulator-vt100/bracketed-paste.card.md#bracketed-paste-events-paste-unwrapped-when-disabled) |
| <a id="t-a86758a303d2"></a>[Leaving pasted text unmarked](../../bracketed-paste/events/paste-unwrapped-when-disabled/README.md) | [`demo`](_tests-1.md#c-a86758a303d2) | Blocked · The controller cannot paste the primary selection into this terminal. | [bracketed paste](../../../results/terminal-simulator-vt100/bracketed-paste.card.md#bracketed-paste-events-paste-unwrapped-when-disabled) |

Behaviour scorecards group tests and apply separate rules for a conformance verdict. [How to read the results](../../../README.md#test-counts).
