# WezTerm (kitty keys) · alt screen

**10 of 13 applicable tests passed.** [Compare terminals on alt screen](../xterm-alt-screen.md#results) · [All targets](../../../README.md) · [Behaviour scorecard](../../../results/wezterm-kitty-keyboard/xterm-alt-screen.card.md)

[3 failed](#tests-failed) · [10 passed](#tests-passed)

Select a test to compare it across terminals. *Recorded for* links to the source scorecard when it includes that run.

<a id="tests-failed"></a>

## Failed (3)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-23c093222151"></a>[The shell's text comes back after a full-screen program exits](../../xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit/README.md) | [`mode-reported`](_tests-1.md#c-23c093222151) | Failed · expected the terminal to report mode `?1049` as set; it said it does not recognise that mode | [alt screen](../../../results/wezterm-kitty-keyboard/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) |
| <a id="t-33aabca0fcf8"></a>[Clearing scrollback without clearing the screen](../../xterm-alt-screen/alt-screen/ed-three-erases-saved-lines/README.md) | [`saved-line-cleared`](_tests-1.md#c-33aabca0fcf8) | Failed · expected the terminal to send the text `OLD`; it sent nothing | [alt screen](../../../results/wezterm-kitty-keyboard/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-ed-three-erases-saved-lines) |
| <a id="t-0d720b953dcc"></a>[Clearing scrollback without clearing the screen](../../xterm-alt-screen/alt-screen/ed-three-erases-saved-lines/README.md) | [`demo`](_tests-1.md#c-0d720b953dcc) | Failed · expected the terminal to send the text `OLD`; it sent `L D` | [alt screen](../../../results/wezterm-kitty-keyboard/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-ed-three-erases-saved-lines) |

<a id="tests-passed"></a>

## Passed (10)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-501afe289b18"></a>[Coming back from a full-screen program with the cursor where it was](../../xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor/README.md) | [`cursor-returns`](_tests-1.md#c-501afe289b18) | Passed | [alt screen](../../../results/wezterm-kitty-keyboard/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor) |
| <a id="t-4a708356f29b"></a>[Coming back from a full-screen program with the cursor where it was](../../xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor/README.md) | [`demo`](_tests-1.md#c-4a708356f29b) | Passed | [alt screen](../../../results/wezterm-kitty-keyboard/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor) |
| <a id="t-5115a0a764c2"></a>[A full-screen program starts on an empty second screen](../../xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry/README.md) | [`stale-text-cleared`](_tests-1.md#c-5115a0a764c2) | Passed | [alt screen](../../../results/wezterm-kitty-keyboard/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry) |
| <a id="t-86db28b40be0"></a>[A full-screen program starts on an empty second screen](../../xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry/README.md) | [`demo`](_tests-1.md#c-86db28b40be0) | Passed | [alt screen](../../../results/wezterm-kitty-keyboard/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry) |
| <a id="t-0efc5c1a993c"></a>[The shell's text comes back after a full-screen program exits](../../xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit/README.md) | [`contents-return`](_tests-1.md#c-0efc5c1a993c) | Passed | [alt screen](../../../results/wezterm-kitty-keyboard/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) |
| <a id="t-40bd8c060e0a"></a>[The shell's text comes back after a full-screen program exits](../../xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit/README.md) | [`demo`](_tests-1.md#c-40bd8c060e0a) | Passed | [alt screen](../../../results/wezterm-kitty-keyboard/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) |
| <a id="t-f52f3a545061"></a>[Leaving the second screen wipes it behind you](../../xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit/README.md) | [`left-empty`](_tests-1.md#c-f52f3a545061) | Passed | [alt screen](../../../results/wezterm-kitty-keyboard/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) |
| <a id="t-2674ab954afa"></a>[Leaving the second screen wipes it behind you](../../xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit/README.md) | [`demo`](_tests-1.md#c-2674ab954afa) | Passed | [alt screen](../../../results/wezterm-kitty-keyboard/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) |
| <a id="t-0257383d1303"></a>[Remembering the cursor position with the screen-switching codes](../../xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor/README.md) | [`cursor-returns`](_tests-1.md#c-0257383d1303) | Passed | [alt screen](../../../results/wezterm-kitty-keyboard/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) |
| <a id="t-8278c357e307"></a>[Remembering the cursor position with the screen-switching codes](../../xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor/README.md) | [`demo`](_tests-1.md#c-8278c357e307) | Passed | [alt screen](../../../results/wezterm-kitty-keyboard/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) |

Behaviour scorecards group tests and apply separate rules for a conformance verdict. [How to read the results](../../../README.md#test-counts).
