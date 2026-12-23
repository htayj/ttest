# VT100 (emulated) · ECMA-35

**12 of 20 applicable tests passed.** [Compare terminals on ECMA-35](../ecma-35.md#results) · [All targets](../../../README.md) · [Behaviour scorecard](../../../results/terminal-simulator-vt100/ecma-35.card.md)

[8 failed](#tests-failed) · [12 passed](#tests-passed)

Select a test to compare it across terminals. *Recorded for* links to the source scorecard when it includes that run.

<a id="tests-failed"></a>

## Failed (8)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-065f05b8decc"></a>[Using character slot G2 until switching back](../../ecma-35/invocation/ls2-invokes-g2-until-shift-in/README.md) | [`scored`](_tests-1.md#c-065f05b8decc) | Failed · The cells show the same picture this terminal draws for qqq, where ──q was expected. The pinned font agrees. | [ECMA-35](../../../results/terminal-simulator-vt100/ecma-35.card.md#ecma-35-invocation-ls2-invokes-g2-until-shift-in) |
| <a id="t-ec436125beca"></a>[Using character slot G2 until switching back](../../ecma-35/invocation/ls2-invokes-g2-until-shift-in/README.md) | [`demo`](_tests-1.md#c-ec436125beca) | Failed · The cells show the same picture this terminal draws for qqq, where ──q was expected. The pinned font agrees. | [ECMA-35](../../../results/terminal-simulator-vt100/ecma-35.card.md#ecma-35-invocation-ls2-invokes-g2-until-shift-in) |
| <a id="t-0df31221b3aa"></a>[Using character slot G2 for just one character](../../ecma-35/invocation/ss2-invokes-g2-for-one-character/README.md) | [`scored`](_tests-1.md#c-0df31221b3aa) | Failed · The cells show the same picture this terminal draws for qqq, where ─qq was expected. The pinned font agrees. | [ECMA-35](../../../results/terminal-simulator-vt100/ecma-35.card.md#ecma-35-invocation-ss2-invokes-g2-for-one-character) |
| <a id="t-9cc5d4a41c52"></a>[Using character slot G2 for just one character](../../ecma-35/invocation/ss2-invokes-g2-for-one-character/README.md) | [`demo`](_tests-1.md#c-9cc5d4a41c52) | Failed · The cells show the same picture this terminal draws for qqq, where ─qq was expected. The pinned font agrees. | [ECMA-35](../../../results/terminal-simulator-vt100/ecma-35.card.md#ecma-35-invocation-ss2-invokes-g2-for-one-character) |
| <a id="t-4aa269e54b14"></a>[Using character slot G3 until switching back](../../ecma-35/invocation/ls3-invokes-g3-until-shift-in/README.md) | [`scored`](_tests-1.md#c-4aa269e54b14) | Failed · The cells show the same picture this terminal draws for qqq, where ──q was expected. The pinned font agrees. | [ECMA-35](../../../results/terminal-simulator-vt100/ecma-35.card.md#ecma-35-invocation-ls3-invokes-g3-until-shift-in) |
| <a id="t-cb7070e5e235"></a>[Using character slot G3 until switching back](../../ecma-35/invocation/ls3-invokes-g3-until-shift-in/README.md) | [`demo`](_tests-1.md#c-cb7070e5e235) | Failed · The cells show the same picture this terminal draws for qqq, where ──q was expected. The pinned font agrees. | [ECMA-35](../../../results/terminal-simulator-vt100/ecma-35.card.md#ecma-35-invocation-ls3-invokes-g3-until-shift-in) |
| <a id="t-586597420c0b"></a>[Using character slot G3 for just one character](../../ecma-35/invocation/ss3-invokes-g3-for-one-character/README.md) | [`scored`](_tests-1.md#c-586597420c0b) | Failed · The cells show the same picture this terminal draws for qqq, where ─qq was expected. The pinned font agrees. | [ECMA-35](../../../results/terminal-simulator-vt100/ecma-35.card.md#ecma-35-invocation-ss3-invokes-g3-for-one-character) |
| <a id="t-befdaeccf789"></a>[Using character slot G3 for just one character](../../ecma-35/invocation/ss3-invokes-g3-for-one-character/README.md) | [`demo`](_tests-1.md#c-befdaeccf789) | Failed · The cells show the same picture this terminal draws for qqq, where ─qq was expected. The pinned font agrees. | [ECMA-35](../../../results/terminal-simulator-vt100/ecma-35.card.md#ecma-35-invocation-ss3-invokes-g3-for-one-character) |

<a id="tests-passed"></a>

## Passed (12)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-ff75b1102146"></a>[Switching the main character set](../../ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md) | [`designate-special-graphics`](_tests-1.md#c-ff75b1102146) | Passed | [ECMA-35](../../../results/terminal-simulator-vt100/ecma-35.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) |
| <a id="t-a8b302a46258"></a>[Switching the main character set](../../ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md) | [`designate-ascii-again`](_tests-1.md#c-a8b302a46258) | Passed | [ECMA-35](../../../results/terminal-simulator-vt100/ecma-35.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) |
| <a id="t-4c49b0298dc4"></a>[Switching the main character set](../../ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md) | [`demo`](_tests-1.md#c-4c49b0298dc4) | Passed | [ECMA-35](../../../results/terminal-simulator-vt100/ecma-35.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) |
| <a id="t-01872c2c9c20"></a>[Loading the second character set does not switch to it](../../ecma-35/designation/scs-into-g1-waits-for-shift-out/README.md) | [`no-effect-before-so`](_tests-1.md#c-01872c2c9c20) | Passed | [ECMA-35](../../../results/terminal-simulator-vt100/ecma-35.card.md#ecma-35-designation-scs-into-g1-waits-for-shift-out) |
| <a id="t-8c4da7c37476"></a>[Loading the second character set does not switch to it](../../ecma-35/designation/scs-into-g1-waits-for-shift-out/README.md) | [`effect-after-so`](_tests-1.md#c-8c4da7c37476) | Passed | [ECMA-35](../../../results/terminal-simulator-vt100/ecma-35.card.md#ecma-35-designation-scs-into-g1-waits-for-shift-out) |
| <a id="t-3e1117ec1cc8"></a>[Loading the second character set does not switch to it](../../ecma-35/designation/scs-into-g1-waits-for-shift-out/README.md) | [`demo`](_tests-1.md#c-3e1117ec1cc8) | Passed | [ECMA-35](../../../results/terminal-simulator-vt100/ecma-35.card.md#ecma-35-designation-scs-into-g1-waits-for-shift-out) |
| <a id="t-54472988558f"></a>[Flipping between the two character sets](../../ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md) | [`so-then-si`](_tests-1.md#c-54472988558f) | Passed | [ECMA-35](../../../results/terminal-simulator-vt100/ecma-35.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) |
| <a id="t-9c1437ed4d96"></a>[Flipping between the two character sets](../../ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md) | [`shift-lasts`](_tests-1.md#c-9c1437ed4d96) | Passed | [ECMA-35](../../../results/terminal-simulator-vt100/ecma-35.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) |
| <a id="t-0c0d7e7e8794"></a>[Flipping between the two character sets](../../ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md) | [`demo`](_tests-1.md#c-0c0d7e7e8794) | Passed | [ECMA-35](../../../results/terminal-simulator-vt100/ecma-35.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) |
| <a id="t-78b367af22ef"></a>[Switching sets does not forget what was loaded](../../ecma-35/designation/designation-survives-locking-shifts/README.md) | [`after-several-shifts`](_tests-1.md#c-78b367af22ef) | Passed | [ECMA-35](../../../results/terminal-simulator-vt100/ecma-35.card.md#ecma-35-designation-designation-survives-locking-shifts) |
| <a id="t-5b333834bc08"></a>[Switching sets does not forget what was loaded](../../ecma-35/designation/designation-survives-locking-shifts/README.md) | [`until-redesignated`](_tests-1.md#c-5b333834bc08) | Passed | [ECMA-35](../../../results/terminal-simulator-vt100/ecma-35.card.md#ecma-35-designation-designation-survives-locking-shifts) |
| <a id="t-4bccaf532471"></a>[Switching sets does not forget what was loaded](../../ecma-35/designation/designation-survives-locking-shifts/README.md) | [`demo`](_tests-1.md#c-4bccaf532471) | Passed | [ECMA-35](../../../results/terminal-simulator-vt100/ecma-35.card.md#ecma-35-designation-designation-survives-locking-shifts) |

Behaviour scorecards group tests and apply separate rules for a conformance verdict. [How to read the results](../../../README.md#test-counts).
