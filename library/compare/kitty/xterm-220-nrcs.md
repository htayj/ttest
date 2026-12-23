# xterm VT220 (German) · kitty extensions

**0 of 4 applicable tests passed.** [Compare terminals on kitty extensions](../kitty.md#results) · [All targets](../../../README.md) · [Behaviour scorecard](../../../results/xterm-220-nrcs/kitty.card.md)

[4 failed](#tests-failed)

Select a test to compare it across terminals. *Recorded for* links to the source scorecard when it includes that run.

<a id="tests-failed"></a>

## Failed (4)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-a3e32b61d19e"></a>[Turning off bold without turning off faint](../../kitty/sgr/sgr-221-resets-only-bold/README.md) | [`scored`](_tests-1.md#c-a3e32b61d19e) | Failed · expected an answer like `ESC P … ESC \`; it answered `ESC P 1 $ r 0 ; 1 ; 2 m ESC \` | [kitty extensions](../../../results/xterm-220-nrcs/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) |
| <a id="t-50bf96d24ab0"></a>[Turning off bold without turning off faint](../../kitty/sgr/sgr-221-resets-only-bold/README.md) | [`demo`](_tests-1.md#c-50bf96d24ab0) | Failed · expected an answer like `ESC P … ESC \`; it answered `ESC P 1 $ r 0 ; 1 ; 2 m ESC \` | [kitty extensions](../../../results/xterm-220-nrcs/kitty.card.md#kitty-sgr-sgr-221-resets-only-bold) |
| <a id="t-2b1c4c0ab042"></a>[Turning off faint without turning off bold](../../kitty/sgr/sgr-222-resets-only-faint/README.md) | [`scored`](_tests-1.md#c-2b1c4c0ab042) | Failed · expected an answer like `ESC P … ESC \`; it answered `ESC P 1 $ r 0 ; 1 ; 2 m ESC \` | [kitty extensions](../../../results/xterm-220-nrcs/kitty.card.md#kitty-sgr-sgr-222-resets-only-faint) |
| <a id="t-9f5db11971a3"></a>[Turning off faint without turning off bold](../../kitty/sgr/sgr-222-resets-only-faint/README.md) | [`demo`](_tests-1.md#c-9f5db11971a3) | Failed · expected an answer like `ESC P … ESC \`; it answered `ESC P 1 $ r 0 ; 1 ; 2 m ESC \` | [kitty extensions](../../../results/xterm-220-nrcs/kitty.card.md#kitty-sgr-sgr-222-resets-only-faint) |

Behaviour scorecards group tests and apply separate rules for a conformance verdict. [How to read the results](../../../README.md#test-counts).
