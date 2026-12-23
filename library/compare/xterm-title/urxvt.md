# rxvt-unicode · titles

**0 of 10 applicable tests passed.** [Compare terminals on titles](../xterm-title.md#results) · [All targets](../../../README.md) · [Behaviour scorecard](../../../results/urxvt/xterm-title.card.md)

[9 failed](#tests-failed) · [1 inconclusive](#tests-inconclusive)

Select a test to compare it across terminals. *Recorded for* links to the source scorecard when it includes that run.

<a id="tests-failed"></a>

## Failed (9)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-778b83bda229"></a>[Setting the window title](../../xterm-title/title/osc-two-sets-window-title/README.md) | [`reported`](_tests-1.md#c-778b83bda229) | Failed · expected an answer like `ESC ] l t t e s t SP w i n d o w SP t i t l e ESC \ (ST terminator)`; it answered `ESC ] l ESC \` | [titles](../../../results/urxvt/xterm-title.card.md#xterm-title-title-osc-two-sets-window-title) |
| <a id="t-446f01b719ad"></a>[Setting the window title](../../xterm-title/title/osc-two-sets-window-title/README.md) | [`demo`](_tests-1.md#c-446f01b719ad) | Failed · expected an answer like `ESC ] l t t e s t - t i t l e ESC \ (ST terminator)`; it answered `ESC ] l ESC \` | [titles](../../../results/urxvt/xterm-title.card.md#xterm-title-title-osc-two-sets-window-title) |
| <a id="t-a50e85da9922"></a>[Setting the window title and the icon name together](../../xterm-title/title/osc-zero-sets-title-and-icon-label/README.md) | [`icon-label`](_tests-1.md#c-a50e85da9922) | Failed · expected an answer like `ESC ] L t t e s t SP b o t h SP n a m e s ESC \ (ST terminator)`; it answered `ESC ] L ESC \` | [titles](../../../results/urxvt/xterm-title.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label) |
| <a id="t-160c27d8bb73"></a>[Setting the window title and the icon name together](../../xterm-title/title/osc-zero-sets-title-and-icon-label/README.md) | [`window-title`](_tests-1.md#c-160c27d8bb73) | Failed · expected an answer like `ESC ] l t t e s t SP b o t h SP n a m e s ESC \ (ST terminator)`; it answered `ESC ] l ESC \` | [titles](../../../results/urxvt/xterm-title.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label) |
| <a id="t-dd3f01ce46cc"></a>[Setting the window title and the icon name together](../../xterm-title/title/osc-zero-sets-title-and-icon-label/README.md) | [`demo`](_tests-1.md#c-dd3f01ce46cc) | Failed · expected an answer like `ESC ] L t t e s t - b o t h ESC \ (ST terminator)`; it answered `ESC ] L ESC \` | [titles](../../../results/urxvt/xterm-title.card.md#xterm-title-title-osc-zero-sets-title-and-icon-label) |
| <a id="t-0ce528239757"></a>[Saving the window title and putting it back later](../../xterm-title/title/title-stack-push-and-pop/README.md) | [`pop-restores`](_tests-1.md#c-0ce528239757) | Failed · expected an answer like `ESC ] l t t e s t SP s e c o n d ESC \ (ST terminator)`; it answered `ESC ] l ESC \` | [titles](../../../results/urxvt/xterm-title.card.md#xterm-title-title-title-stack-push-and-pop) |
| <a id="t-9a0f4b0fdab4"></a>[Saving the window title and putting it back later](../../xterm-title/title/title-stack-push-and-pop/README.md) | [`demo`](_tests-1.md#c-9a0f4b0fdab4) | Failed · expected an answer like `ESC ] l t t e s t - s e c o n d ESC \ (ST terminator)`; it answered `ESC ] l ESC \` | [titles](../../../results/urxvt/xterm-title.card.md#xterm-title-title-title-stack-push-and-pop) |
| <a id="t-33b8306fe3d9"></a>[Getting the window title back as hexadecimal digits](../../xterm-title/title/xtsmtitle-reports-title-in-hexadecimal/README.md) | [`hex-report`](_tests-1.md#c-33b8306fe3d9) | Failed · expected an answer like `ESC ] l 6 1 6 2 6 3 ESC \ (ST terminator)`; it answered `ESC ] l ESC \` | [titles](../../../results/urxvt/xterm-title.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) |
| <a id="t-25fe7ebf8d61"></a>[Getting the window title back as hexadecimal digits](../../xterm-title/title/xtsmtitle-reports-title-in-hexadecimal/README.md) | [`demo`](_tests-1.md#c-25fe7ebf8d61) | Failed · expected an answer like `ESC ] l 6 1 6 2 6 3 ESC \ (ST terminator)`; it answered `ESC ] l ESC \` | [titles](../../../results/urxvt/xterm-title.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) |

<a id="tests-inconclusive"></a>

## Inconclusive (1)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-595ba50bad76"></a>[Getting the window title back as hexadecimal digits](../../xterm-title/title/xtsmtitle-reports-title-in-hexadecimal/README.md) | [`status-report`](_tests-1.md#c-595ba50bad76) | Inconclusive · The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer. | [titles](../../../results/urxvt/xterm-title.card.md#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) |

Behaviour scorecards group tests and apply separate rules for a conformance verdict. [How to read the results](../../../README.md#test-counts).
