# VT100 (emulated) · alt screen

**0 of 13 applicable tests passed.** [Compare terminals on alt screen](../xterm-alt-screen.md#results) · [All targets](../../../README.md) · [Behaviour scorecard](../../../results/terminal-simulator-vt100/xterm-alt-screen.card.md)

[10 failed](#tests-failed) · [1 inconclusive](#tests-inconclusive) · [2 blocked](#tests-blocked)

Select a test to compare it across terminals. *Recorded for* links to the source scorecard when it includes that run.

<a id="tests-failed"></a>

## Failed (10)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-501afe289b18"></a>[Coming back from a full-screen program with the cursor where it was](../../xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor/README.md) | [`cursor-returns`](_tests-1.md#c-501afe289b18) | Failed · expected the terminal to report the cursor at row 5, column 10; it reported row 20, column 30 | [alt screen](../../../results/terminal-simulator-vt100/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor) |
| <a id="t-4a708356f29b"></a>[Coming back from a full-screen program with the cursor where it was](../../xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor/README.md) | [`demo`](_tests-1.md#c-4a708356f29b) | Failed · expected the terminal to report the cursor at row 8, column 49; it reported row 20, column 30 | [alt screen](../../../results/terminal-simulator-vt100/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor) |
| <a id="t-5115a0a764c2"></a>[A full-screen program starts on an empty second screen](../../xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry/README.md) | [`stale-text-cleared`](_tests-1.md#c-5115a0a764c2) | Failed · expected row 3 to read “”; row 3 read “stale alternate text”; expected row 4 to read “”; row 4 read “normal screen text” | [alt screen](../../../results/terminal-simulator-vt100/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry) |
| <a id="t-86db28b40be0"></a>[A full-screen program starts on an empty second screen](../../xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry/README.md) | [`demo`](_tests-1.md#c-86db28b40be0) | Failed · expected row 6 to read “”; row 6 read “If you can read this line, the second screen was not wiped.”; expected row 8 to read “”; row 8 read “If you can read this line, the terminal did not switch screens.” | [alt screen](../../../results/terminal-simulator-vt100/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry) |
| <a id="t-0efc5c1a993c"></a>[The shell's text comes back after a full-screen program exits](../../xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit/README.md) | [`contents-return`](_tests-1.md#c-0efc5c1a993c) | Failed · expected row 3 to read “alternate text”; row 3 read “alternate texttext” | [alt screen](../../../results/terminal-simulator-vt100/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) |
| <a id="t-40bd8c060e0a"></a>[The shell's text comes back after a full-screen program exits](../../xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit/README.md) | [`demo`](_tests-1.md#c-40bd8c060e0a) | Failed · expected row 6 to read “Normal screen text: this line must be back after the switch.”; row 6 read “SECOND SCREEN: if you can read this, the terminal did not switch back”; expected row 7 to read “”; row 7 read “SECOND SCREEN SECOND SCREEN SECOND SCREEN SECOND SCREEN” | [alt screen](../../../results/terminal-simulator-vt100/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) |
| <a id="t-f52f3a545061"></a>[Leaving the second screen wipes it behind you](../../xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit/README.md) | [`left-empty`](_tests-1.md#c-f52f3a545061) | Failed · expected row 4 to read “”; row 4 read “alternate text” | [alt screen](../../../results/terminal-simulator-vt100/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) |
| <a id="t-2674ab954afa"></a>[Leaving the second screen wipes it behind you](../../xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit/README.md) | [`demo`](_tests-1.md#c-2674ab954afa) | Failed · expected row 8 to read “”; row 8 read “If you can read this line, leaving the second screen did not wipe it.” | [alt screen](../../../results/terminal-simulator-vt100/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) |
| <a id="t-0257383d1303"></a>[Remembering the cursor position with the screen-switching codes](../../xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor/README.md) | [`cursor-returns`](_tests-1.md#c-0257383d1303) | Failed · expected the terminal to report the cursor at row 6, column 12; it reported row 1, column 1 | [alt screen](../../../results/terminal-simulator-vt100/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) |
| <a id="t-8278c357e307"></a>[Remembering the cursor position with the screen-switching codes](../../xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor/README.md) | [`demo`](_tests-1.md#c-8278c357e307) | Failed · expected the terminal to report the cursor at row 8, column 49; it reported row 20, column 30 | [alt screen](../../../results/terminal-simulator-vt100/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) |

<a id="tests-inconclusive"></a>

## Inconclusive (1)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-23c093222151"></a>[The shell's text comes back after a full-screen program exits](../../xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit/README.md) | [`mode-reported`](_tests-1.md#c-23c093222151) | Inconclusive · The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer. | [alt screen](../../../results/terminal-simulator-vt100/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) |

<a id="tests-blocked"></a>

## Blocked (2)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-33aabca0fcf8"></a>[Clearing scrollback without clearing the screen](../../xterm-alt-screen/alt-screen/ed-three-erases-saved-lines/README.md) | [`saved-line-cleared`](_tests-1.md#c-33aabca0fcf8) | Blocked · The VT100 simulator’s tested keyboard map has no corresponding key. | [alt screen](../../../results/terminal-simulator-vt100/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-ed-three-erases-saved-lines) |
| <a id="t-0d720b953dcc"></a>[Clearing scrollback without clearing the screen](../../xterm-alt-screen/alt-screen/ed-three-erases-saved-lines/README.md) | [`demo`](_tests-1.md#c-0d720b953dcc) | Blocked · The VT100 simulator’s tested keyboard map has no corresponding key. | [alt screen](../../../results/terminal-simulator-vt100/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-ed-three-erases-saved-lines) |

Behaviour scorecards group tests and apply separate rules for a conformance verdict. [How to read the results](../../../README.md#test-counts).
