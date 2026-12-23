# common-term (cross-check) · xterm extensions

**6 of 20 applicable tests passed.** [Compare terminals on xterm extensions](../xterm.md#results) · [All targets](../../../README.md) · [Behaviour scorecard](../../../results/common-term/xterm.card.md)

[8 failed](#tests-failed) · [6 unsupported](#tests-unsupported) · [6 passed](#tests-passed)

Select a test to compare it across terminals. *Recorded for* links to the source scorecard when it includes that run.

<a id="tests-failed"></a>

## Failed (8)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-445fb669db53"></a>[Saving terminal settings and putting them back later](../../xterm/modes/xtsave-xtrestore-private-modes/README.md) | [`restores-set`](_tests-1.md#c-445fb669db53) | Failed · expected the terminal to report mode `?7` as set; it said the mode is reset | [xterm extensions](../../../results/common-term/xterm.card.md#xterm-modes-xtsave-xtrestore-private-modes) |
| <a id="t-a925e7300e90"></a>[Saving terminal settings and putting them back later](../../xterm/modes/xtsave-xtrestore-private-modes/README.md) | [`restores-reset`](_tests-1.md#c-a925e7300e90) | Failed · expected the terminal to report mode `?2004` as reset; it said the mode is set | [xterm extensions](../../../results/common-term/xterm.card.md#xterm-modes-xtsave-xtrestore-private-modes) |
| <a id="t-62a5e993e2e6"></a>[Saving terminal settings and putting them back later](../../xterm/modes/xtsave-xtrestore-private-modes/README.md) | [`demo`](_tests-1.md#c-62a5e993e2e6) | Failed · expected the terminal to report mode `?7` as set; it said the mode is reset | [xterm extensions](../../../results/common-term/xterm.card.md#xterm-modes-xtsave-xtrestore-private-modes) |
| <a id="t-4c4db92e608d"></a>[Saving the text style and getting it back later](../../xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes/README.md) | [`push-all`](_tests-1.md#c-4c4db92e608d) | Failed · expected the terminal to report its `m` setting as `ESC [ 1 m, in any order`; it reported `ESC [ 0 ; 1 ; 4 ; 7 m` | [xterm extensions](../../../results/common-term/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes) |
| <a id="t-aabd01996278"></a>[Saving the text style and getting it back later](../../xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes/README.md) | [`push-underline-only`](_tests-1.md#c-aabd01996278) | Failed · expected the terminal to report its `m` setting as `ESC [ 4 m, in any order`; it reported `ESC [ 0 m` | [xterm extensions](../../../results/common-term/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes) |
| <a id="t-de58d3980fb2"></a>[Saving the text style and getting it back later](../../xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes/README.md) | [`demo`](_tests-1.md#c-de58d3980fb2) | Failed · expected the terminal to report its `m` setting as `ESC [ 1 m, in any order`; it reported `ESC [ 0 ; 1 ; 4 ; 7 m` | [xterm extensions](../../../results/common-term/xterm.card.md#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes) |
| <a id="t-27dc024affc0"></a>[Backspacing from the start of a line into the line above](../../xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line/README.md) | [`back-across-wrap`](_tests-1.md#c-27dc024affc0) | Failed · expected the terminal to report the cursor at row 4, column 80; it reported row 5, column 1 | [xterm extensions](../../../results/common-term/xterm.card.md#xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line) |
| <a id="t-b87608343bde"></a>[Backspacing from the start of a line into the line above](../../xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line/README.md) | [`demo`](_tests-1.md#c-b87608343bde) | Failed · expected the terminal to report the cursor at row 6, column 80; it reported row 7, column 1 | [xterm extensions](../../../results/common-term/xterm.card.md#xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line) |

<a id="tests-unsupported"></a>

## Unsupported (6)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-24274fcf74df"></a>[Asking how many colours are available for pictures](../../xterm/queries/xtsmgraphics-answers-in-same-form/README.md) | [`colour-registers`](_tests-1.md#c-24274fcf74df) | Unsupported · The terminal answered the delivery check. No matching reply to the test request arrived before it. | [xterm extensions](../../../results/common-term/xterm.card.md#xterm-queries-xtsmgraphics-answers-in-same-form) |
| <a id="t-39a3bc6a01f6"></a>[Asking how many colours are available for pictures](../../xterm/queries/xtsmgraphics-answers-in-same-form/README.md) | [`sixel-geometry`](_tests-1.md#c-39a3bc6a01f6) | Unsupported · The terminal answered the delivery check. No matching reply to the test request arrived before it. | [xterm extensions](../../../results/common-term/xterm.card.md#xterm-queries-xtsmgraphics-answers-in-same-form) |
| <a id="t-f14dceeec58e"></a>[Asking how many colours are available for pictures](../../xterm/queries/xtsmgraphics-answers-in-same-form/README.md) | [`demo`](_tests-1.md#c-f14dceeec58e) | Unsupported · The terminal answered the delivery check. No matching reply to the test request arrived before it. | [xterm extensions](../../../results/common-term/xterm.card.md#xterm-queries-xtsmgraphics-answers-in-same-form) |
| <a id="t-e1adaf4b5be4"></a>[Asking which risky features the user has allowed](../../xterm/queries/xtqallowed-lists-allowed-features/README.md) | [`allowed`](_tests-1.md#c-e1adaf4b5be4) | Unsupported · The terminal answered the delivery check. No matching reply to the test request arrived before it. | [xterm extensions](../../../results/common-term/xterm.card.md#xterm-queries-xtqallowed-lists-allowed-features) |
| <a id="t-1767e38c9860"></a>[Asking which risky features the user has allowed](../../xterm/queries/xtqallowed-lists-allowed-features/README.md) | [`disallowed`](_tests-1.md#c-1767e38c9860) | Unsupported · The terminal answered the delivery check. No matching reply to the test request arrived before it. | [xterm extensions](../../../results/common-term/xterm.card.md#xterm-queries-xtqallowed-lists-allowed-features) |
| <a id="t-a128f5c10e29"></a>[Asking which risky features the user has allowed](../../xterm/queries/xtqallowed-lists-allowed-features/README.md) | [`demo`](_tests-1.md#c-a128f5c10e29) | Unsupported · The terminal answered the delivery check. No matching reply to the test request arrived before it. | [xterm extensions](../../../results/common-term/xterm.card.md#xterm-queries-xtqallowed-lists-allowed-features) |

<a id="tests-passed"></a>

## Passed (6)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-b1a9e53034aa"></a>[Three numbers in xterm's model and version answer](../../xterm/queries/da2-has-three-parameters/README.md) | [`omitted`](_tests-1.md#c-b1a9e53034aa) | Passed | [xterm extensions](../../../results/common-term/xterm.card.md#xterm-queries-da2-has-three-parameters) |
| <a id="t-e8926c709302"></a>[Three numbers in xterm's model and version answer](../../xterm/queries/da2-has-three-parameters/README.md) | [`zero`](_tests-1.md#c-e8926c709302) | Passed | [xterm extensions](../../../results/common-term/xterm.card.md#xterm-queries-da2-has-three-parameters) |
| <a id="t-f7252852abcc"></a>[Three numbers in xterm's model and version answer](../../xterm/queries/da2-has-three-parameters/README.md) | [`demo`](_tests-1.md#c-f7252852abcc) | Passed | [xterm extensions](../../../results/common-term/xterm.card.md#xterm-queries-da2-has-three-parameters) |
| <a id="t-99423c8c96d3"></a>[xterm's unit number is eight zeros](../../xterm/queries/da3-uses-zero-unit-id/README.md) | [`omitted`](_tests-1.md#c-99423c8c96d3) | Passed | [xterm extensions](../../../results/common-term/xterm.card.md#xterm-queries-da3-uses-zero-unit-id) |
| <a id="t-e7cddc0c09ee"></a>[xterm's unit number is eight zeros](../../xterm/queries/da3-uses-zero-unit-id/README.md) | [`zero`](_tests-1.md#c-e7cddc0c09ee) | Passed | [xterm extensions](../../../results/common-term/xterm.card.md#xterm-queries-da3-uses-zero-unit-id) |
| <a id="t-3db60a3005e9"></a>[xterm's unit number is eight zeros](../../xterm/queries/da3-uses-zero-unit-id/README.md) | [`demo`](_tests-1.md#c-3db60a3005e9) | Passed | [xterm extensions](../../../results/common-term/xterm.card.md#xterm-queries-da3-uses-zero-unit-id) |

Behaviour scorecards group tests and apply separate rules for a conformance verdict. [How to read the results](../../../README.md#test-counts).
