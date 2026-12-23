# VT100 (emulated) · xterm keys

**0 of 11 applicable tests passed.** [Compare terminals on xterm keys](../xterm-modified-keys.md#results) · [All targets](../../../README.md) · [Behaviour scorecard](../../../results/terminal-simulator-vt100/xterm-modified-keys.card.md)

[6 failed](#tests-failed) · [3 unsupported](#tests-unsupported) · [2 inconclusive](#tests-inconclusive)

Select a test to compare it across terminals. *Recorded for* links to the source scorecard when it includes that run.

<a id="tests-failed"></a>

## Failed (6)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-b789cc24dce2"></a>[Spelling out Control-1](../../xterm-modified-keys/encoding/modify-other-keys-level-one/README.md) | [`scored`](_tests-1.md#c-b789cc24dce2) | Failed · expected the terminal to send `ESC [ 2 7 ; 5 ; 4 9 ~`; it sent nothing | [xterm keys](../../../results/terminal-simulator-vt100/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-one) |
| <a id="t-4176fef1b3a4"></a>[Spelling out Control-1](../../xterm-modified-keys/encoding/modify-other-keys-level-one/README.md) | [`demo`](_tests-1.md#c-4176fef1b3a4) | Failed · expected the terminal to send `ESC [ 2 7 ; 5 ; 4 9 ~`; it sent nothing | [xterm keys](../../../results/terminal-simulator-vt100/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-one) |
| <a id="t-c941b40ce4d8"></a>[Telling Control-Space apart from a zero byte](../../xterm-modified-keys/encoding/modify-other-keys-level-two/README.md) | [`scored`](_tests-1.md#c-c941b40ce4d8) | Failed · expected the terminal to send `ESC [ 2 7 ; 5 ; 3 2 ~`; it sent `0x00` | [xterm keys](../../../results/terminal-simulator-vt100/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-two) |
| <a id="t-456224950093"></a>[Telling Control-Space apart from a zero byte](../../xterm-modified-keys/encoding/modify-other-keys-level-two/README.md) | [`demo`](_tests-1.md#c-456224950093) | Failed · expected the terminal to send `ESC [ 2 7 ; 5 ; 3 2 ~`; it sent `0x00` | [xterm keys](../../../results/terminal-simulator-vt100/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-two) |
| <a id="t-f3651a1e8f1d"></a>[Changing the spelling of Control-1](../../xterm-modified-keys/encoding/format-other-keys-selects-csi-u/README.md) | [`scored`](_tests-1.md#c-f3651a1e8f1d) | Failed · expected the terminal to send `ESC [ 4 9 ; 5 u`; it sent nothing | [xterm keys](../../../results/terminal-simulator-vt100/xterm-modified-keys.card.md#xterm-modified-keys-encoding-format-other-keys-selects-csi-u) |
| <a id="t-8b72c497983a"></a>[Changing the spelling of Control-1](../../xterm-modified-keys/encoding/format-other-keys-selects-csi-u/README.md) | [`demo`](_tests-1.md#c-8b72c497983a) | Failed · expected the terminal to send `ESC [ 4 9 ; 5 u`; it sent nothing | [xterm keys](../../../results/terminal-simulator-vt100/xterm-modified-keys.card.md#xterm-modified-keys-encoding-format-other-keys-selects-csi-u) |

<a id="tests-unsupported"></a>

## Unsupported (3)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-732ea40aeec9"></a>[Asking the keyboard to report Ctrl and Alt combinations in full](../../xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys/README.md) | [`set-and-query`](_tests-1.md#c-732ea40aeec9) | Unsupported · The terminal answered the delivery check. No matching reply to the test request arrived before it. | [xterm keys](../../../results/terminal-simulator-vt100/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) |
| <a id="t-8f6d8c93a10f"></a>[Asking the keyboard to report Ctrl and Alt combinations in full](../../xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys/README.md) | [`reset-to-initial`](_tests-1.md#c-8f6d8c93a10f) | Unsupported · The terminal answered the delivery check. No matching reply to the test request arrived before it. | [xterm keys](../../../results/terminal-simulator-vt100/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) |
| <a id="t-020de8d1107d"></a>[Asking the keyboard to report Ctrl and Alt combinations in full](../../xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys/README.md) | [`demo`](_tests-1.md#c-020de8d1107d) | Unsupported · The terminal answered the delivery check. No matching reply to the test request arrived before it. | [xterm keys](../../../results/terminal-simulator-vt100/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) |

<a id="tests-inconclusive"></a>

## Inconclusive (2)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-538360a2d351"></a>[Asking for the keyboard setting through the general settings report](../../xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss/README.md) | [`reported`](_tests-1.md#c-538360a2d351) | Inconclusive · The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer. | [xterm keys](../../../results/terminal-simulator-vt100/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) |
| <a id="t-02c4bf3dfd14"></a>[Asking for the keyboard setting through the general settings report](../../xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss/README.md) | [`demo`](_tests-1.md#c-02c4bf3dfd14) | Inconclusive · The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer. | [xterm keys](../../../results/terminal-simulator-vt100/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) |

Behaviour scorecards group tests and apply separate rules for a conformance verdict. [How to read the results](../../../README.md#test-counts).
