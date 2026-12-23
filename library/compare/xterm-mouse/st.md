# st · xterm mouse

**10 of 30 applicable tests passed.** [Compare terminals on xterm mouse](../xterm-mouse.md#results) · [All targets](../../../README.md) · [Behaviour scorecard](../../../results/st/xterm-mouse.card.md)

[8 failed](#tests-failed) · [12 inconclusive](#tests-inconclusive) · [10 passed](#tests-passed)

Select a test to compare it across terminals. *Recorded for* links to the source scorecard when it includes that run.

<a id="tests-failed"></a>

## Failed (8)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-1cfb175c31e8"></a>[Finishing a mouse selection handshake](../../xterm-mouse/events/highlight-handshake-completes/README.md) | [`scored`](_tests-1.md#c-1cfb175c31e8) | Failed · expected the terminal to send `ESC [ M 0x20 $ "`; it sent nothing | [xterm mouse](../../../results/st/xterm-mouse.card.md#xterm-mouse-events-highlight-handshake-completes) |
| <a id="t-91b71136b649"></a>[Finishing a mouse selection handshake](../../xterm-mouse/events/highlight-handshake-completes/README.md) | [`demo`](_tests-1.md#c-91b71136b649) | Failed · expected the terminal to send `ESC [ M 0x20 $ "`; it sent nothing | [xterm mouse](../../../results/st/xterm-mouse.card.md#xterm-mouse-events-highlight-handshake-completes) |
| <a id="t-b8aaf36247b2"></a>[Encoding a distant mouse column as UTF-8](../../xterm-mouse/events/utf8-encodes-coordinates/README.md) | [`scored`](_tests-1.md#c-b8aaf36247b2) | Failed · expected the terminal to send `ESC [ M 0x20 0xC2 0x84 " + ESC [ M # 0xC2 0x84 "`; it sent `ESC [ M 0x20 0x84 " + ESC [ M # 0x84 "` | [xterm mouse](../../../results/st/xterm-mouse.card.md#xterm-mouse-events-utf8-encodes-coordinates) |
| <a id="t-f6b52d37538b"></a>[Encoding a distant mouse column as UTF-8](../../xterm-mouse/events/utf8-encodes-coordinates/README.md) | [`demo`](_tests-1.md#c-f6b52d37538b) | Failed · expected the terminal to send `ESC [ M 0x20 0xC2 0x84 " + ESC [ M # 0xC2 0x84 "`; it sent `ESC [ M 0x20 0x84 " + ESC [ M # 0x84 "` | [xterm mouse](../../../results/st/xterm-mouse.card.md#xterm-mouse-events-utf8-encodes-coordinates) |
| <a id="t-a2f42c957123"></a>[Writing mouse coordinates as decimal numbers](../../xterm-mouse/events/urxvt-encodes-coordinates/README.md) | [`scored`](_tests-1.md#c-a2f42c957123) | Failed · expected the terminal to send `ESC [ 3 2 ; 4 ; 2 M + ESC [ 3 5 ; 4 ; 2 M`; it sent `ESC [ M 0x20 $ " + ESC [ M # $ "` | [xterm mouse](../../../results/st/xterm-mouse.card.md#xterm-mouse-events-urxvt-encodes-coordinates) |
| <a id="t-3a6239f9d152"></a>[Writing mouse coordinates as decimal numbers](../../xterm-mouse/events/urxvt-encodes-coordinates/README.md) | [`demo`](_tests-1.md#c-3a6239f9d152) | Failed · expected the terminal to send `ESC [ 3 2 ; 4 ; 2 M + ESC [ 3 5 ; 4 ; 2 M`; it sent `ESC [ M 0x20 $ " + ESC [ M # $ "` | [xterm mouse](../../../results/st/xterm-mouse.card.md#xterm-mouse-events-urxvt-encodes-coordinates) |
| <a id="t-91e0a3b53bb5"></a>[Reporting mouse position in pixels](../../xterm-mouse/events/sgr-pixel-uses-text-pixels/README.md) | [`scored`](_tests-1.md#c-91e0a3b53bb5) | Failed · expected the terminal to send `ESC [ < 0 ; 2 1 ; 1 3 M + ESC [ < 0 ; 2 1 ; 1 3 m`; it sent `ESC [ M 0x20 # ! + ESC [ M # # !` | [xterm mouse](../../../results/st/xterm-mouse.card.md#xterm-mouse-events-sgr-pixel-uses-text-pixels) |
| <a id="t-0ca6ece5e86e"></a>[Reporting mouse position in pixels](../../xterm-mouse/events/sgr-pixel-uses-text-pixels/README.md) | [`demo`](_tests-1.md#c-0ca6ece5e86e) | Failed · expected the terminal to send `ESC [ < 0 ; 2 1 ; 1 3 M + ESC [ < 0 ; 2 1 ; 1 3 m`; it sent `ESC [ M 0x20 # ! + ESC [ M # # !` | [xterm mouse](../../../results/st/xterm-mouse.card.md#xterm-mouse-events-sgr-pixel-uses-text-pixels) |

<a id="tests-inconclusive"></a>

## Inconclusive (12)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-3d8b0a0d4629"></a>[Turning mouse reporting on and off](../../xterm-mouse/modes/mouse-tracking-modes-are-stored/README.md) | [`button-tracking`](_tests-1.md#c-3d8b0a0d4629) | Inconclusive · The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer. | [xterm mouse](../../../results/st/xterm-mouse.card.md#xterm-mouse-modes-mouse-tracking-modes-are-stored) |
| <a id="t-db9acccc56db"></a>[Turning mouse reporting on and off](../../xterm-mouse/modes/mouse-tracking-modes-are-stored/README.md) | [`button-motion`](_tests-1.md#c-db9acccc56db) | Inconclusive · The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer. | [xterm mouse](../../../results/st/xterm-mouse.card.md#xterm-mouse-modes-mouse-tracking-modes-are-stored) |
| <a id="t-bd67fe23e14c"></a>[Turning mouse reporting on and off](../../xterm-mouse/modes/mouse-tracking-modes-are-stored/README.md) | [`any-motion`](_tests-1.md#c-bd67fe23e14c) | Inconclusive · The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer. | [xterm mouse](../../../results/st/xterm-mouse.card.md#xterm-mouse-modes-mouse-tracking-modes-are-stored) |
| <a id="t-f8c53681d351"></a>[Turning mouse reporting on and off](../../xterm-mouse/modes/mouse-tracking-modes-are-stored/README.md) | [`demo`](_tests-1.md#c-f8c53681d351) | Inconclusive · The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer. | [xterm mouse](../../../results/st/xterm-mouse.card.md#xterm-mouse-modes-mouse-tracking-modes-are-stored) |
| <a id="t-e63451cd65b5"></a>[Only one kind of mouse reporting at a time](../../xterm-mouse/modes/mouse-protocols-are-mutually-exclusive/README.md) | [`button-then-motion`](_tests-1.md#c-e63451cd65b5) | Inconclusive · The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer. | [xterm mouse](../../../results/st/xterm-mouse.card.md#xterm-mouse-modes-mouse-protocols-are-mutually-exclusive) |
| <a id="t-b69319f5ec40"></a>[Only one kind of mouse reporting at a time](../../xterm-mouse/modes/mouse-protocols-are-mutually-exclusive/README.md) | [`motion-then-any`](_tests-1.md#c-b69319f5ec40) | Inconclusive · The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer. | [xterm mouse](../../../results/st/xterm-mouse.card.md#xterm-mouse-modes-mouse-protocols-are-mutually-exclusive) |
| <a id="t-d7706ca8a473"></a>[Only one kind of mouse reporting at a time](../../xterm-mouse/modes/mouse-protocols-are-mutually-exclusive/README.md) | [`demo`](_tests-1.md#c-d7706ca8a473) | Inconclusive · The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer. | [xterm mouse](../../../results/st/xterm-mouse.card.md#xterm-mouse-modes-mouse-protocols-are-mutually-exclusive) |
| <a id="t-f7f7b9b1305a"></a>[Choosing how mouse reports are spelled](../../xterm-mouse/modes/mouse-encodings-are-mutually-exclusive/README.md) | [`sgr-stored`](_tests-1.md#c-f7f7b9b1305a) | Inconclusive · The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer. | [xterm mouse](../../../results/st/xterm-mouse.card.md#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) |
| <a id="t-9b8dbd29b78e"></a>[Choosing how mouse reports are spelled](../../xterm-mouse/modes/mouse-encodings-are-mutually-exclusive/README.md) | [`urxvt-replaces-sgr`](_tests-1.md#c-9b8dbd29b78e) | Inconclusive · The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer. | [xterm mouse](../../../results/st/xterm-mouse.card.md#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) |
| <a id="t-f9aeeb331611"></a>[Choosing how mouse reports are spelled](../../xterm-mouse/modes/mouse-encodings-are-mutually-exclusive/README.md) | [`demo`](_tests-1.md#c-f9aeeb331611) | Inconclusive · The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer. | [xterm mouse](../../../results/st/xterm-mouse.card.md#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) |
| <a id="t-a853e8521c2f"></a>[Asking to be told when the window gains or loses focus](../../xterm-mouse/modes/focus-event-mode-is-stored/README.md) | [`stored`](_tests-1.md#c-a853e8521c2f) | Inconclusive · The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer. | [xterm mouse](../../../results/st/xterm-mouse.card.md#xterm-mouse-modes-focus-event-mode-is-stored) |
| <a id="t-a365827e7e20"></a>[Asking to be told when the window gains or loses focus](../../xterm-mouse/modes/focus-event-mode-is-stored/README.md) | [`demo`](_tests-1.md#c-a365827e7e20) | Inconclusive · The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer. | [xterm mouse](../../../results/st/xterm-mouse.card.md#xterm-mouse-modes-focus-event-mode-is-stored) |

<a id="tests-passed"></a>

## Passed (10)

| Behaviour | Test | Result | Recorded for |
|---|---|---|---|
| <a id="t-069eafb398d2"></a>[Reporting a mouse press and release](../../xterm-mouse/events/normal-reports-press-release/README.md) | [`scored`](_tests-1.md#c-069eafb398d2) | Passed | [xterm mouse](../../../results/st/xterm-mouse.card.md#xterm-mouse-events-normal-reports-press-release) |
| <a id="t-e6fbc12b435b"></a>[Reporting a mouse press and release](../../xterm-mouse/events/normal-reports-press-release/README.md) | [`demo`](_tests-1.md#c-e6fbc12b435b) | Passed | [xterm mouse](../../../results/st/xterm-mouse.card.md#xterm-mouse-events-normal-reports-press-release) |
| <a id="t-f23c73406aa0"></a>[Reporting motion only while a button is held](../../xterm-mouse/events/button-motion-requires-button/README.md) | [`scored`](_tests-1.md#c-f23c73406aa0) | Passed | [xterm mouse](../../../results/st/xterm-mouse.card.md#xterm-mouse-events-button-motion-requires-button) |
| <a id="t-b129f5091421"></a>[Reporting motion only while a button is held](../../xterm-mouse/events/button-motion-requires-button/README.md) | [`demo`](_tests-1.md#c-b129f5091421) | Passed | [xterm mouse](../../../results/st/xterm-mouse.card.md#xterm-mouse-events-button-motion-requires-button) |
| <a id="t-e860ba89861a"></a>[Reporting motion without a held button](../../xterm-mouse/events/any-motion-reports-movement/README.md) | [`scored`](_tests-1.md#c-e860ba89861a) | Passed | [xterm mouse](../../../results/st/xterm-mouse.card.md#xterm-mouse-events-any-motion-reports-movement) |
| <a id="t-3b699cdf3d24"></a>[Reporting motion without a held button](../../xterm-mouse/events/any-motion-reports-movement/README.md) | [`demo`](_tests-1.md#c-3b699cdf3d24) | Passed | [xterm mouse](../../../results/st/xterm-mouse.card.md#xterm-mouse-events-any-motion-reports-movement) |
| <a id="t-323246bdd91a"></a>[Distinguishing mouse press from release](../../xterm-mouse/events/sgr-encodes-press-release/README.md) | [`scored`](_tests-1.md#c-323246bdd91a) | Passed | [xterm mouse](../../../results/st/xterm-mouse.card.md#xterm-mouse-events-sgr-encodes-press-release) |
| <a id="t-f4324cd09420"></a>[Distinguishing mouse press from release](../../xterm-mouse/events/sgr-encodes-press-release/README.md) | [`demo`](_tests-1.md#c-f4324cd09420) | Passed | [xterm mouse](../../../results/st/xterm-mouse.card.md#xterm-mouse-events-sgr-encodes-press-release) |
| <a id="t-7dc3871e9066"></a>[Reporting when the window loses and regains focus](../../xterm-mouse/events/focus-reports-transitions/README.md) | [`scored`](_tests-1.md#c-7dc3871e9066) | Passed | [xterm mouse](../../../results/st/xterm-mouse.card.md#xterm-mouse-events-focus-reports-transitions) |
| <a id="t-4b897ff3b86d"></a>[Reporting when the window loses and regains focus](../../xterm-mouse/events/focus-reports-transitions/README.md) | [`demo`](_tests-1.md#c-4b897ff3b86d) | Passed | [xterm mouse](../../../results/st/xterm-mouse.card.md#xterm-mouse-events-focus-reports-transitions) |

Behaviour scorecards group tests and apply separate rules for a conformance verdict. [How to read the results](../../../README.md#test-counts).
