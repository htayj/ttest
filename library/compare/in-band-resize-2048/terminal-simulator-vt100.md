# VT100 (emulated) · in-band resize

**0 of 10 applicable tests passed.** [Compare terminals on in-band resize](../in-band-resize-2048.md#results) · [All targets](../../../README.md) · [Behaviour scorecard](../../../results/terminal-simulator-vt100/in-band-resize-2048.card.md)

[4 failed](#tests-failed) · [6 inconclusive](#tests-inconclusive)

Select a test to compare it across terminals. *Recorded for* links to the source scorecard when it includes that run.

<a id="tests-failed"></a>

## Failed (4)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-9819ed07a87e"></a>[Turning size messages on sends the current size](../../in-band-resize-2048/reports/resize-enable-notifies/README.md) | [`notification`](_tests-1.md#c-9819ed07a87e) | Failed · expected the terminal to send a size report of 24 rows by 80 columns with the window's pixel size; it sent nothing | [in-band resize](../../../results/terminal-simulator-vt100/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-enable-notifies) |
| <a id="t-a69e43179763"></a>[Turning size messages on sends the current size](../../in-band-resize-2048/reports/resize-enable-notifies/README.md) | [`demo`](_tests-1.md#c-a69e43179763) | Failed · expected the terminal to send a size report of 24 rows by 80 columns with the window's pixel size; it sent nothing | [in-band resize](../../../results/terminal-simulator-vt100/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-enable-notifies) |
| <a id="t-c80d316763c7"></a>[Turning size messages on again sends another message](../../in-band-resize-2048/reports/resize-reenable-notifies/README.md) | [`notification`](_tests-1.md#c-c80d316763c7) | Failed · expected the terminal to send a size report of 24 rows by 80 columns with the window's pixel size; it sent nothing | [in-band resize](../../../results/terminal-simulator-vt100/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reenable-notifies) |
| <a id="t-0832a488fea9"></a>[Turning size messages on again sends another message](../../in-band-resize-2048/reports/resize-reenable-notifies/README.md) | [`demo`](_tests-1.md#c-0832a488fea9) | Failed · expected the terminal to send a size report of 24 rows by 80 columns with the window's pixel size; it sent nothing | [in-band resize](../../../results/terminal-simulator-vt100/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reenable-notifies) |

<a id="tests-inconclusive"></a>

## Inconclusive (6)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-7fcf64f7d52f"></a>[Remembering the resize-report switch](../../in-band-resize-2048/modes/resize-mode-is-stored/README.md) | [`stored`](_tests-1.md#c-7fcf64f7d52f) | Inconclusive · The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer. | [in-band resize](../../../results/terminal-simulator-vt100/in-band-resize-2048.card.md#in-band-resize-2048-modes-resize-mode-is-stored) |
| <a id="t-3b71b195693a"></a>[Remembering the resize-report switch](../../in-band-resize-2048/modes/resize-mode-is-stored/README.md) | [`demo`](_tests-1.md#c-3b71b195693a) | Inconclusive · The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer. | [in-band resize](../../../results/terminal-simulator-vt100/in-band-resize-2048.card.md#in-band-resize-2048-modes-resize-mode-is-stored) |
| <a id="t-afc8c79273d8"></a>[Resizing the window sends its completed new size](../../in-band-resize-2048/reports/resize-completion-notifies/README.md) | [`notification`](_tests-1.md#c-afc8c79273d8) | Inconclusive · The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer. | [in-band resize](../../../results/terminal-simulator-vt100/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-completion-notifies) |
| <a id="t-8d8f07b91be3"></a>[Resizing the window sends its completed new size](../../in-band-resize-2048/reports/resize-completion-notifies/README.md) | [`demo`](_tests-1.md#c-8d8f07b91be3) | Inconclusive · The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer. | [in-band resize](../../../results/terminal-simulator-vt100/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-completion-notifies) |
| <a id="t-d93e045252a8"></a>[Turning size messages off stops automatic updates](../../in-band-resize-2048/reports/resize-reset-suppresses/README.md) | [`notification`](_tests-1.md#c-d93e045252a8) | Inconclusive · The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer. | [in-band resize](../../../results/terminal-simulator-vt100/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reset-suppresses) |
| <a id="t-d9354e5e709d"></a>[Turning size messages off stops automatic updates](../../in-band-resize-2048/reports/resize-reset-suppresses/README.md) | [`demo`](_tests-1.md#c-d9354e5e709d) | Inconclusive · The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer. | [in-band resize](../../../results/terminal-simulator-vt100/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reset-suppresses) |

Behaviour scorecards group tests and apply separate rules for a conformance verdict. [How to read the results](../../../README.md#test-counts).
