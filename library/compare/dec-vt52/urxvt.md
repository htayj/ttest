# rxvt-unicode · VT52

**27 of 30 applicable tests passed.** [Compare terminals on VT52](../dec-vt52.md#results) · [All targets](../../../README.md) · [Behaviour scorecard](../../../results/urxvt/dec-vt52.card.md)

[3 failed](#tests-failed) · [27 passed](#tests-passed)

Select a test to compare it across terminals. *Recorded for* links to the source scorecard when it includes that run.

<a id="tests-failed"></a>

## Failed (3)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-5d2d4b0b398c"></a>[A VT52 jump past the edge keeps that coordinate](../../dec-vt52/cursor/esc-y-ignores-out-of-range-values/README.md) | [`line-out-of-range`](_tests-1.md#c-5d2d4b0b398c) | Failed · expected the terminal to report the cursor at row 6, column 30; it reported row 24, column 30 | [VT52](../../../results/urxvt/dec-vt52.card.md#dec-vt52-cursor-esc-y-ignores-out-of-range-values) |
| <a id="t-0e77c0ab293e"></a>[A VT52 jump past the edge keeps that coordinate](../../dec-vt52/cursor/esc-y-ignores-out-of-range-values/README.md) | [`column-out-of-range`](_tests-1.md#c-0e77c0ab293e) | Failed · expected the terminal to report the cursor at row 9, column 10; it reported row 9, column 80 | [VT52](../../../results/urxvt/dec-vt52.card.md#dec-vt52-cursor-esc-y-ignores-out-of-range-values) |
| <a id="t-ca547e9bb29b"></a>[A VT52 jump past the edge keeps that coordinate](../../dec-vt52/cursor/esc-y-ignores-out-of-range-values/README.md) | [`demo`](_tests-1.md#c-ca547e9bb29b) | Failed · expected the terminal to report the cursor at row 6, column 30; it reported row 24, column 30 | [VT52](../../../results/urxvt/dec-vt52.card.md#dec-vt52-cursor-esc-y-ignores-out-of-range-values) |

<a id="tests-passed"></a>

## Passed (27)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-f0fbc161aa78"></a>[VT52 arrow commands move one step and stop at the edge](../../dec-vt52/cursor/cursor-moves-stop-at-edges/README.md) | [`up`](_tests-1.md#c-f0fbc161aa78) | Passed | [VT52](../../../results/urxvt/dec-vt52.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) |
| <a id="t-42d1dba01da8"></a>[VT52 arrow commands move one step and stop at the edge](../../dec-vt52/cursor/cursor-moves-stop-at-edges/README.md) | [`down`](_tests-1.md#c-42d1dba01da8) | Passed | [VT52](../../../results/urxvt/dec-vt52.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) |
| <a id="t-8e6fa6aaafe9"></a>[VT52 arrow commands move one step and stop at the edge](../../dec-vt52/cursor/cursor-moves-stop-at-edges/README.md) | [`right`](_tests-1.md#c-8e6fa6aaafe9) | Passed | [VT52](../../../results/urxvt/dec-vt52.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) |
| <a id="t-b091a6b3e2c6"></a>[VT52 arrow commands move one step and stop at the edge](../../dec-vt52/cursor/cursor-moves-stop-at-edges/README.md) | [`left`](_tests-1.md#c-b091a6b3e2c6) | Passed | [VT52](../../../results/urxvt/dec-vt52.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) |
| <a id="t-5686820180be"></a>[VT52 arrow commands move one step and stop at the edge](../../dec-vt52/cursor/cursor-moves-stop-at-edges/README.md) | [`top-left-edge`](_tests-1.md#c-5686820180be) | Passed | [VT52](../../../results/urxvt/dec-vt52.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) |
| <a id="t-f108a660b570"></a>[VT52 arrow commands move one step and stop at the edge](../../dec-vt52/cursor/cursor-moves-stop-at-edges/README.md) | [`bottom-right-edge`](_tests-1.md#c-f108a660b570) | Passed | [VT52](../../../results/urxvt/dec-vt52.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) |
| <a id="t-944ccf90807c"></a>[VT52 arrow commands move one step and stop at the edge](../../dec-vt52/cursor/cursor-moves-stop-at-edges/README.md) | [`demo`](_tests-1.md#c-944ccf90807c) | Passed | [VT52](../../../results/urxvt/dec-vt52.card.md#dec-vt52-cursor-cursor-moves-stop-at-edges) |
| <a id="t-55b9eea68d6c"></a>[The VT52 home command](../../dec-vt52/cursor/esc-h-homes-cursor/README.md) | [`from-middle`](_tests-1.md#c-55b9eea68d6c) | Passed | [VT52](../../../results/urxvt/dec-vt52.card.md#dec-vt52-cursor-esc-h-homes-cursor) |
| <a id="t-c476d509a6b6"></a>[The VT52 home command](../../dec-vt52/cursor/esc-h-homes-cursor/README.md) | [`demo`](_tests-1.md#c-c476d509a6b6) | Passed | [VT52](../../../results/urxvt/dec-vt52.card.md#dec-vt52-cursor-esc-h-homes-cursor) |
| <a id="t-37ced52ccb1d"></a>[The VT52 jump to a row and column](../../dec-vt52/cursor/esc-y-addresses-line-and-column/README.md) | [`middle`](_tests-1.md#c-37ced52ccb1d) | Passed | [VT52](../../../results/urxvt/dec-vt52.card.md#dec-vt52-cursor-esc-y-addresses-line-and-column) |
| <a id="t-69998ebd4a95"></a>[The VT52 jump to a row and column](../../dec-vt52/cursor/esc-y-addresses-line-and-column/README.md) | [`home-with-spaces`](_tests-1.md#c-69998ebd4a95) | Passed | [VT52](../../../results/urxvt/dec-vt52.card.md#dec-vt52-cursor-esc-y-addresses-line-and-column) |
| <a id="t-5819baf1a556"></a>[The VT52 jump to a row and column](../../dec-vt52/cursor/esc-y-addresses-line-and-column/README.md) | [`bottom-right`](_tests-1.md#c-5819baf1a556) | Passed | [VT52](../../../results/urxvt/dec-vt52.card.md#dec-vt52-cursor-esc-y-addresses-line-and-column) |
| <a id="t-f5871c40ef45"></a>[The VT52 jump to a row and column](../../dec-vt52/cursor/esc-y-addresses-line-and-column/README.md) | [`demo`](_tests-1.md#c-f5871c40ef45) | Passed | [VT52](../../../results/urxvt/dec-vt52.card.md#dec-vt52-cursor-esc-y-addresses-line-and-column) |
| <a id="t-4df53e8119f6"></a>[The VT52 reverse line feed moves up a row](../../dec-vt52/cursor/esc-i-moves-cursor-up/README.md) | [`one-line`](_tests-1.md#c-4df53e8119f6) | Passed | [VT52](../../../results/urxvt/dec-vt52.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) |
| <a id="t-ba6f83f8a85e"></a>[The VT52 reverse line feed moves up a row](../../dec-vt52/cursor/esc-i-moves-cursor-up/README.md) | [`demo`](_tests-1.md#c-ba6f83f8a85e) | Passed | [VT52](../../../results/urxvt/dec-vt52.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) |
| <a id="t-fb1e47ece3e7"></a>[The VT52 erase to the end of the screen](../../dec-vt52/erase/esc-j-erases-to-end-of-screen/README.md) | [`cursor-stays`](_tests-1.md#c-fb1e47ece3e7) | Passed | [VT52](../../../results/urxvt/dec-vt52.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) |
| <a id="t-11e1f8fcbf17"></a>[The VT52 erase to the end of the screen](../../dec-vt52/erase/esc-j-erases-to-end-of-screen/README.md) | [`erases`](_tests-1.md#c-11e1f8fcbf17) | Passed | [VT52](../../../results/urxvt/dec-vt52.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) |
| <a id="t-dbf3df31d93e"></a>[The VT52 erase to the end of the screen](../../dec-vt52/erase/esc-j-erases-to-end-of-screen/README.md) | [`demo`](_tests-1.md#c-dbf3df31d93e) | Passed | [VT52](../../../results/urxvt/dec-vt52.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) |
| <a id="t-bf94d2d27e37"></a>[The VT52 erase to the end of the line](../../dec-vt52/erase/esc-k-erases-to-end-of-line/README.md) | [`cursor-stays`](_tests-1.md#c-bf94d2d27e37) | Passed | [VT52](../../../results/urxvt/dec-vt52.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) |
| <a id="t-cc9cc74fc247"></a>[The VT52 erase to the end of the line](../../dec-vt52/erase/esc-k-erases-to-end-of-line/README.md) | [`erases`](_tests-1.md#c-cc9cc74fc247) | Passed | [VT52](../../../results/urxvt/dec-vt52.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) |
| <a id="t-ada22069736c"></a>[The VT52 erase to the end of the line](../../dec-vt52/erase/esc-k-erases-to-end-of-line/README.md) | [`demo`](_tests-1.md#c-ada22069736c) | Passed | [VT52](../../../results/urxvt/dec-vt52.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) |
| <a id="t-cb7f8a220015"></a>[Leaving VT52 mode](../../dec-vt52/modes/esc-less-than-returns-to-ansi-mode/README.md) | [`ansi-cuf-works`](_tests-1.md#c-cb7f8a220015) | Passed | [VT52](../../../results/urxvt/dec-vt52.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) |
| <a id="t-5acb6e73c4bf"></a>[Leaving VT52 mode](../../dec-vt52/modes/esc-less-than-returns-to-ansi-mode/README.md) | [`demo`](_tests-1.md#c-5acb6e73c4bf) | Passed | [VT52](../../../results/urxvt/dec-vt52.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) |
| <a id="t-9f8625bac3e8"></a>[Identifying VT52 compatibility mode](../../dec-vt52/reports/esc-z-identifies-as-vt52/README.md) | [`answered`](_tests-1.md#c-9f8625bac3e8) | Passed | [VT52](../../../results/urxvt/dec-vt52.card.md#dec-vt52-reports-esc-z-identifies-as-vt52) |
| <a id="t-43210a7b0230"></a>[Identifying VT52 compatibility mode](../../dec-vt52/reports/esc-z-identifies-as-vt52/README.md) | [`demo`](_tests-1.md#c-43210a7b0230) | Passed | [VT52](../../../results/urxvt/dec-vt52.card.md#dec-vt52-reports-esc-z-identifies-as-vt52) |
| <a id="t-3869253581d9"></a>[The VT52 reverse line feed scrolls back at the top](../../dec-vt52/scroll/esc-i-at-top-scrolls-down/README.md) | [`scrolls`](_tests-1.md#c-3869253581d9) | Passed | [VT52](../../../results/urxvt/dec-vt52.card.md#dec-vt52-scroll-esc-i-at-top-scrolls-down) |
| <a id="t-0e92d79f4807"></a>[The VT52 reverse line feed scrolls back at the top](../../dec-vt52/scroll/esc-i-at-top-scrolls-down/README.md) | [`demo`](_tests-1.md#c-0e92d79f4807) | Passed | [VT52](../../../results/urxvt/dec-vt52.card.md#dec-vt52-scroll-esc-i-at-top-scrolls-down) |

Behaviour scorecards group tests and apply separate rules for a conformance verdict. [How to read the results](../../../README.md#test-counts).
