# How WezTerm with the kitty keyboard protocol turned on did against In-band window resize notifications (DEC 2048)

The same WezTerm program as the default WezTerm subject, on a private display with a fixed font and a fresh configuration, except that its configuration turns on enable\_kitty\_keyboard. WezTerm leaves that protocol off unless asked, so this subject shows what WezTerm does when it is enabled. Results here are never merged with the default WezTerm subject.

The newest results recorded outcomes for 5 behaviours: 5 fail.

<sub>Verification of the rules themselves: 5 draft.</sub>

<sub>ttest scorecard · terminal `wezterm-kitty-keyboard` 0-unstable-2026-11-08 · standard `in-band-resize-2048`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 5 behaviours in [In-band window resize notifications (DEC 2048)](../../library/README.md#in-band-resize-2048).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [Remembering the resize-report switch](#in-band-resize-2048-modes-resize-mode-is-stored) | Programs can ask for automatic messages whenever the window size changes. |
| ❌ fail | [Turning size messages on sends the current size](#in-band-resize-2048-reports-resize-enable-notifies) | A program should learn the current window size as soon as it requests automatic size messages. |
| ❌ fail | [Turning size messages on again sends another message](#in-band-resize-2048-reports-resize-reenable-notifies) | Asking again for size messages should send the current size again, even though the switch is already on. |
| ❌ fail | [Resizing the window sends its completed new size](#in-band-resize-2048-reports-resize-completion-notifies) | When a window is resized from outside, the program should receive its new usable size after the terminal has applied the change. |
| ❌ fail | [Turning size messages off stops automatic updates](#in-band-resize-2048-reports-resize-reset-suppresses) | Turning automatic messages off should stop size-change messages, not stop the terminal answering questions. |

<a id="in-band-resize-2048-modes-resize-mode-is-stored"></a>

## ❌ Remembering the resize-report switch

Programs can ask for automatic messages whenever the window size changes. This example turns that switch on and off and displays the reported off state.

**What you should see:** Terminal answered should say reset (2), matching Correct answer. The initial size message is collected separately before the switch is queried.

![Remembering the resize-report switch on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/d3/d3c03437165278114a007e8d02890ffb328e85b35acc031dcfdcc4275e1c360f.png)

**What went wrong**

- Test *stored*: expected the terminal to report mode `?2048` as set; it said it does not recognise that mode
- Test *demo*: expected the terminal to report mode `?2048` as set; it said it does not recognise that mode

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/in-band-resize-2048/modes/resize-mode-is-stored/README.md)

<sub>`in-band-resize-2048/modes/resize-mode-is-stored` · status draft · tests `in-band-resize-2048/modes/resize-mode-is-stored#stored` ❌, `in-band-resize-2048/modes/resize-mode-is-stored#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T114129Z-ecd9`, single session with resets between cases, recorded 2026-12-19T11:41:29Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d418dc50cccc8580fbd64c5b48696edd669256f8865641088ec19ce16487d340.
- Exact check for test `in-band-resize-2048/modes/resize-mode-is-stored#stored`: expected `(:MODE (:DEC 2048) :SET)`; observed `(:MODE (:DEC 2048) :NOT-RECOGNISED 0)`
- Exact check for test `in-band-resize-2048/modes/resize-mode-is-stored#demo`: expected `(:MODE (:DEC 2048) :SET)`; observed `(:MODE (:DEC 2048) :NOT-RECOGNISED 0)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="in-band-resize-2048-reports-resize-enable-notifies"></a>

## ❌ Turning size messages on sends the current size

A program should learn the current window size as soon as it requests automatic size messages. This demo enables messages in a 24-row, 80-column window.

**What you should see:** The fixed Gesture label names the action. Expected escaped bytes describes the size message; H and W mean independently measured text height and width in pixels, not the window padding. Observed escaped bytes should show the actual message, with escape written visibly.

![Turning size messages on sends the current size on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/5c/5c19a9f224a80126a95bf4b24c1c01b8eef709cf35cec21718ae08380eaed60a.png)

**What went wrong**

- Test *notification*: expected the terminal to send a size report of 24 rows by 80 columns with the window's pixel size; it sent nothing
- Test *demo*: expected the terminal to send a size report of 24 rows by 80 columns with the window's pixel size; it sent nothing

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/in-band-resize-2048/reports/resize-enable-notifies/README.md)

<sub>`in-band-resize-2048/reports/resize-enable-notifies` · status draft · tests `in-band-resize-2048/reports/resize-enable-notifies#notification` ❌, `in-band-resize-2048/reports/resize-enable-notifies#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T114129Z-ecd9`, single session with resets between cases, recorded 2026-12-19T11:41:29Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d418dc50cccc8580fbd64c5b48696edd669256f8865641088ec19ce16487d340.
- Exact check for test `in-band-resize-2048/reports/resize-enable-notifies#notification`: expected `(:INPUT (:RESIZE-REPORT 24 80 :PIXELS :MEASURED))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `in-band-resize-2048/reports/resize-enable-notifies#demo`: expected `(:INPUT (:RESIZE-REPORT 24 80 :PIXELS :MEASURED))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="in-band-resize-2048-reports-resize-reenable-notifies"></a>

## ❌ Turning size messages on again sends another message

Asking again for size messages should send the current size again, even though the switch is already on. This demo enables the switch, requests it again, and displays the second request's captured input. An absent first message is checked by a separate rule.

**What you should see:** The fixed Gesture label names the action. Expected escaped bytes describes the size message; H and W mean independently measured text height and width in pixels, not the window padding. Observed escaped bytes should show the actual message, with escape written visibly.

![Turning size messages on again sends another message on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/4d/4d6782a15738fe88b079b3f8386a5d2ae14de4fb7ae56da8f3813b0b41d144e3.png)

**What went wrong**

- Test *notification*: expected the terminal to send a size report of 24 rows by 80 columns with the window's pixel size; it sent nothing
- Test *demo*: expected the terminal to send a size report of 24 rows by 80 columns with the window's pixel size; it sent nothing

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/in-band-resize-2048/reports/resize-reenable-notifies/README.md)

<sub>`in-band-resize-2048/reports/resize-reenable-notifies` · status draft · tests `in-band-resize-2048/reports/resize-reenable-notifies#notification` ❌, `in-band-resize-2048/reports/resize-reenable-notifies#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T114129Z-ecd9`, single session with resets between cases, recorded 2026-12-19T11:41:29Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d418dc50cccc8580fbd64c5b48696edd669256f8865641088ec19ce16487d340.
- Exact check for test `in-band-resize-2048/reports/resize-reenable-notifies#notification`: expected `(:INPUT (:RESIZE-REPORT 24 80 :PIXELS :MEASURED))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `in-band-resize-2048/reports/resize-reenable-notifies#demo`: expected `(:INPUT (:RESIZE-REPORT 24 80 :PIXELS :MEASURED))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="in-band-resize-2048-reports-resize-completion-notifies"></a>

## ❌ Resizing the window sends its completed new size

When a window is resized from outside, the program should receive its new usable size after the terminal has applied the change. This demo changes the actual window from 24 by 80 to 30 by 100, records that size, and takes a resized picture. A second picture shows the original window size restored, with the captured message still visible.

**What you should see:** The fixed Gesture label names the action. Expected escaped bytes describes the size message; H and W mean independently measured text height and width in pixels, not the window padding. Observed escaped bytes should show the actual message, with escape written visibly.

![Resizing the window sends its completed new size on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/47/47b797298bf00c8a346515eab09aad36fa36aa2d948ca7247de721f5fda4e891.png)

![Resizing the window sends its completed new size on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/47/47b797298bf00c8a346515eab09aad36fa36aa2d948ca7247de721f5fda4e891.png)

**What went wrong**

- Test *notification*: expected the terminal to report mode `?2048` as set; it said it does not recognise that mode
- Test *demo*: expected the terminal to report mode `?2048` as set; it said it does not recognise that mode

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/in-band-resize-2048/reports/resize-completion-notifies/README.md)

<sub>`in-band-resize-2048/reports/resize-completion-notifies` · status draft · tests `in-band-resize-2048/reports/resize-completion-notifies#notification` ❌, `in-band-resize-2048/reports/resize-completion-notifies#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T214307Z-d409`, single cold capture, recorded 2026-12-19T21:43:07Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 9862686082766d2dd3cd50944b1d30f713c4200bb27bd2d41a73d12f70bc3c1c.
- Exact check for test `in-band-resize-2048/reports/resize-completion-notifies#notification`: expected `(:MODE (:DEC 2048) :SET)`; observed `(:MODE (:DEC 2048) :NOT-RECOGNISED 0)`
- Exact check for test `in-band-resize-2048/reports/resize-completion-notifies#demo`: expected `(:MODE (:DEC 2048) :SET)`; observed `(:MODE (:DEC 2048) :NOT-RECOGNISED 0)`
- Picture check for snapshot resized: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot restored: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="in-band-resize-2048-reports-resize-reset-suppresses"></a>

## ❌ Turning size messages off stops automatic updates

Turning automatic messages off should stop size-change messages, not stop the terminal answering questions. This demo resizes the actual window with messages off, listens briefly for silence, then separately checks cursor reporting. The resized picture shows the larger window; the restored picture shows the original size again. Both retain the empty-input observation and the separate cursor answer.

**What you should see:** Expected escaped bytes says empty; Observed escaped bytes should show an empty capture, not a size message. The separately labelled channel-health answer should report row 12, column 7.

![Turning size messages off stops automatic updates on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/c4/c46fbf89c6e9e15d889955a85e3a0a97648fbe07304c405a1bbb835c0bd71f2f.png)

![Turning size messages off stops automatic updates on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/c4/c46fbf89c6e9e15d889955a85e3a0a97648fbe07304c405a1bbb835c0bd71f2f.png)

**What went wrong**

- Test *notification*: expected the terminal to report mode `?2048` as set; it said it does not recognise that mode
- Test *demo*: expected the terminal to report mode `?2048` as set; it said it does not recognise that mode

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/in-band-resize-2048/reports/resize-reset-suppresses/README.md)

<sub>`in-band-resize-2048/reports/resize-reset-suppresses` · status draft · tests `in-band-resize-2048/reports/resize-reset-suppresses#notification` ❌, `in-band-resize-2048/reports/resize-reset-suppresses#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T214307Z-d409`, single cold capture, recorded 2026-12-19T21:43:07Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 9862686082766d2dd3cd50944b1d30f713c4200bb27bd2d41a73d12f70bc3c1c.
- Exact check for test `in-band-resize-2048/reports/resize-reset-suppresses#notification`: expected `(:MODE (:DEC 2048) :SET)`; observed `(:MODE (:DEC 2048) :NOT-RECOGNISED 0)`
- Exact check for test `in-band-resize-2048/reports/resize-reset-suppresses#demo`: expected `(:MODE (:DEC 2048) :SET)`; observed `(:MODE (:DEC 2048) :NOT-RECOGNISED 0)`
- Picture check for snapshot resized: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot restored: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

## The numbers

**Det-score** is the share of behaviours with a definite answer that passed: passes divided by passes, failures, documented deviations and missing required features. It shows as — when fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead.

**Coverage** is the share of the behaviours that apply to this terminal whose outcome could be determined at all; the rest could not be observed or the test hit an error.

The **measured set** counts every behaviour whose rule can be scored: verified rules, rules still being verified, rules awaiting re-verification and drafts. A measurement records what the terminal did, not how recently the rule was checked. Results for a rule that is disputed or unsettled are shown but never scored. The **verified-only set** counts only the behaviours whose rule is verified today.

Each table has one row for the whole standard and one row per standard its behaviours come from; *(own)* marks the behaviours that standard defines itself or changes for this one, and another standard appears only when it contributes behaviours to that set. The columns count behaviours: *n* in the set, then *pass*, *fail*, *dev* (deviates in a documented way), *unsup* (a required feature is missing), *unobs* (could not be observed), *n/a* (does not apply to this terminal) and *err* (the test could not run).

The **probe** records what the terminal said about itself when asked (its device attributes, version and screen size); it is reported, never scored.

### Measured set

Statuses counted: verified, verified-provisional, awaiting-reverification, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| in-band-resize-2048 | — (0/5, n<10) | 100% (5/5) | 5 | 0 | 5 | 0 | 0 | 0 | 0 | 0 |
| in-band-resize-2048 (own) | — (0/5, n<10) | 100% (5/5) | 5 | 0 | 5 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| in-band-resize-2048 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| in-band-resize-2048 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-19T214307Z-d409`: single cold capture · no level limit · 2 behaviours
- device attributes (DA1): `?65;4;6;18;22;52c`
- secondary device attributes (DA2): `>1;277;0c`
- version (XTVERSION): `WezTerm 0-unstable-2026-11-08`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-19T114129Z-ecd9`: single session with resets between cases · no level limit · 3 behaviours
- device attributes (DA1): `?65;4;6;18;22;52c`
- secondary device attributes (DA2): `>1;277;0c`
- version (XTVERSION): `WezTerm 0-unstable-2026-11-08`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.

</details>
