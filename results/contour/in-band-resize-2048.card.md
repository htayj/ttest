# How Contour in an isolated X11 window did against In-band window resize notifications (DEC 2048)

Contour running on a private display with a fixed font and a fresh configuration, with its tab bar, status line, scrollbar and animations turned off. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 5 behaviours: 3 pass, 2 fail.

<sub>Verification of the rules themselves: 5 draft.</sub>

<sub>ttest scorecard · terminal `contour` 0.8.0.9335 · standard `in-band-resize-2048`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 5 behaviours in [In-band window resize notifications (DEC 2048)](../../library/README.md#in-band-resize-2048).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Remembering the resize-report switch](#in-band-resize-2048-modes-resize-mode-is-stored) | Programs can ask for automatic messages whenever the window size changes. |
| ✅ pass | [Turning size messages on sends the current size](#in-band-resize-2048-reports-resize-enable-notifies) | A program should learn the current window size as soon as it requests automatic size messages. |
| ❌ fail | [Turning size messages on again sends another message](#in-band-resize-2048-reports-resize-reenable-notifies) | Asking again for size messages should send the current size again, even though the switch is already on. |
| ❌ fail | [Resizing the window sends its completed new size](#in-band-resize-2048-reports-resize-completion-notifies) | When a window is resized from outside, the program should receive its new usable size after the terminal has applied the change. |
| ✅ pass | [Turning size messages off stops automatic updates](#in-band-resize-2048-reports-resize-reset-suppresses) | Turning automatic messages off should stop size-change messages, not stop the terminal answering questions. |

<a id="in-band-resize-2048-modes-resize-mode-is-stored"></a>

## ✅ Remembering the resize-report switch

Programs can ask for automatic messages whenever the window size changes. This example turns that switch on and off and displays the reported off state.

**What you should see:** Terminal answered should say reset (2), matching Correct answer. The initial size message is collected separately before the switch is queried.

![Remembering the resize-report switch on Contour in an isolated X11 window (test demo)](../media/5f/5f113349741f8a7d65479a3b20885446d90bae9f2f03848bb388b78c4101903b.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/in-band-resize-2048/modes/resize-mode-is-stored/README.md)

<sub>`in-band-resize-2048/modes/resize-mode-is-stored` · status draft · tests `in-band-resize-2048/modes/resize-mode-is-stored#stored` ✅, `in-band-resize-2048/modes/resize-mode-is-stored#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110041Z-3bda`, single session with resets between cases, recorded 2026-12-19T11:00:41Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment d2f7568341ede6131c3b19b8041085f5ff4c989871a7ea96c1538fd94b2a3cbf.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="in-band-resize-2048-reports-resize-enable-notifies"></a>

## ✅ Turning size messages on sends the current size

A program should learn the current window size as soon as it requests automatic size messages. This demo enables messages in a 24-row, 80-column window.

**What you should see:** The fixed Gesture label names the action. Expected escaped bytes describes the size message; H and W mean independently measured text height and width in pixels, not the window padding. Observed escaped bytes should show the actual message, with escape written visibly.

![Turning size messages on sends the current size on Contour in an isolated X11 window (test demo)](../media/d4/d42585cb63cfe0ae33d98e098d9c78a5f8ab9118298fc86025797ad12e83c0ba.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/in-band-resize-2048/reports/resize-enable-notifies/README.md)

<sub>`in-band-resize-2048/reports/resize-enable-notifies` · status draft · tests `in-band-resize-2048/reports/resize-enable-notifies#notification` ✅, `in-band-resize-2048/reports/resize-enable-notifies#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110041Z-3bda`, single session with resets between cases, recorded 2026-12-19T11:00:41Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment d2f7568341ede6131c3b19b8041085f5ff4c989871a7ea96c1538fd94b2a3cbf.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="in-band-resize-2048-reports-resize-reenable-notifies"></a>

## ❌ Turning size messages on again sends another message

Asking again for size messages should send the current size again, even though the switch is already on. This demo enables the switch, requests it again, and displays the second request's captured input. An absent first message is checked by a separate rule.

**What you should see:** The fixed Gesture label names the action. Expected escaped bytes describes the size message; H and W mean independently measured text height and width in pixels, not the window padding. Observed escaped bytes should show the actual message, with escape written visibly.

![Turning size messages on again sends another message on Contour in an isolated X11 window (test demo)](../media/33/332b2fec614f8069668801c4e1f1d3c596be855cf7556b449783f592d672f812.png)

**What went wrong**

- Test *notification*: expected the terminal to send a size report of 24 rows by 80 columns with the window's pixel size; it sent nothing
- Test *demo*: expected the terminal to send a size report of 24 rows by 80 columns with the window's pixel size; it sent nothing

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/in-band-resize-2048/reports/resize-reenable-notifies/README.md)

<sub>`in-band-resize-2048/reports/resize-reenable-notifies` · status draft · tests `in-band-resize-2048/reports/resize-reenable-notifies#notification` ❌, `in-band-resize-2048/reports/resize-reenable-notifies#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110041Z-3bda`, single session with resets between cases, recorded 2026-12-19T11:00:41Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment d2f7568341ede6131c3b19b8041085f5ff4c989871a7ea96c1538fd94b2a3cbf.
- Exact check for test `in-band-resize-2048/reports/resize-reenable-notifies#notification`: expected `(:INPUT (:RESIZE-REPORT 24 80 :PIXELS :MEASURED))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `in-band-resize-2048/reports/resize-reenable-notifies#demo`: expected `(:INPUT (:RESIZE-REPORT 24 80 :PIXELS :MEASURED))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="in-band-resize-2048-reports-resize-completion-notifies"></a>

## ❌ Resizing the window sends its completed new size

When a window is resized from outside, the program should receive its new usable size after the terminal has applied the change. This demo changes the actual window from 24 by 80 to 30 by 100, records that size, and takes a resized picture. A second picture shows the original window size restored, with the captured message still visible.

**What you should see:** The fixed Gesture label names the action. Expected escaped bytes describes the size message; H and W mean independently measured text height and width in pixels, not the window padding. Observed escaped bytes should show the actual message, with escape written visibly.

![Resizing the window sends its completed new size on Contour in an isolated X11 window (test demo)](../media/4f/4f7029f0188ed8da14ed8e27a6174cd32686a28e0320c2bcc8300c1c10a28eef.png)

![Resizing the window sends its completed new size on Contour in an isolated X11 window (test demo)](../media/4f/4f7029f0188ed8da14ed8e27a6174cd32686a28e0320c2bcc8300c1c10a28eef.png)

**What went wrong**

- Test *notification*: expected the terminal to send a size report of 30 rows by 100 columns with the window's pixel size; it sent `\x1b[48;24;100;456;1000t + \x1b[48;30;100;570;1000t`
- Test *demo*: expected the terminal to send a size report of 30 rows by 100 columns with the window's pixel size; it sent `\x1b[48;24;100;456;1000t + \x1b[48;30;100;570;1000t`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/in-band-resize-2048/reports/resize-completion-notifies/README.md)

<sub>`in-band-resize-2048/reports/resize-completion-notifies` · status draft · tests `in-band-resize-2048/reports/resize-completion-notifies#notification` ❌, `in-band-resize-2048/reports/resize-completion-notifies#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T194335Z-f676`, single cold capture, recorded 2026-12-19T19:43:35Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment f064f5ec66057c9cff6cfbb7d8eee164c4e96a67868cc8f5a19686db49150811.
- Exact check for test `in-band-resize-2048/reports/resize-completion-notifies#notification`: expected `(:INPUT (:RESIZE-REPORT 30 100 :PIXELS :MEASURED))`; input bytes `\x1b[48;24;100;456;1000t + \x1b[48;30;100;570;1000t (fail) [hex: 1B 5B 34 38 3B 32 34 3B 31 30 30 3B 34 35 36 3B 31 30 30 30 74 1B 5B 34 38 3B 33 30 3B 31 30 30 3B 35 37 30 3B 31 30 30 30 74] (gui)`
- Exact check for test `in-band-resize-2048/reports/resize-completion-notifies#demo`: expected `(:INPUT (:RESIZE-REPORT 30 100 :PIXELS :MEASURED))`; input bytes `\x1b[48;24;100;456;1000t + \x1b[48;30;100;570;1000t (fail) [hex: 1B 5B 34 38 3B 32 34 3B 31 30 30 3B 34 35 36 3B 31 30 30 30 74 1B 5B 34 38 3B 33 30 3B 31 30 30 3B 35 37 30 3B 31 30 30 30 74] (gui)`
- Picture check for snapshot resized: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot restored: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="in-band-resize-2048-reports-resize-reset-suppresses"></a>

## ✅ Turning size messages off stops automatic updates

Turning automatic messages off should stop size-change messages, not stop the terminal answering questions. This demo resizes the actual window with messages off, listens briefly for silence, then separately checks cursor reporting. The resized picture shows the larger window; the restored picture shows the original size again. Both retain the empty-input observation and the separate cursor answer.

**What you should see:** Expected escaped bytes says empty; Observed escaped bytes should show an empty capture, not a size message. The separately labelled channel-health answer should report row 12, column 7.

![Turning size messages off stops automatic updates on Contour in an isolated X11 window (test demo)](../media/4f/4f99341dd7b7654bed719f390712679c8c46ea32681b4a6ec9eea48fe71da8e9.png)

![Turning size messages off stops automatic updates on Contour in an isolated X11 window (test demo)](../media/2e/2e8aa25c1727155f3a68f6bbeda60abfa3f42205b5baed648828e25f009898f7.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/in-band-resize-2048/reports/resize-reset-suppresses/README.md)

<sub>`in-band-resize-2048/reports/resize-reset-suppresses` · status draft · tests `in-band-resize-2048/reports/resize-reset-suppresses#notification` ✅, `in-band-resize-2048/reports/resize-reset-suppresses#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T194335Z-f676`, single cold capture, recorded 2026-12-19T19:43:35Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment f064f5ec66057c9cff6cfbb7d8eee164c4e96a67868cc8f5a19686db49150811.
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
| in-band-resize-2048 | — (3/5, n<10) | 100% (5/5) | 5 | 3 | 2 | 0 | 0 | 0 | 0 | 0 |
| in-band-resize-2048 (own) | — (3/5, n<10) | 100% (5/5) | 5 | 3 | 2 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| in-band-resize-2048 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| in-band-resize-2048 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-19T194335Z-f676`: single cold capture · no level limit · 2 behaviours
- device attributes (DA1): `?65;1;3;4;7;9;18;21;22;29;52;314c`
- secondary device attributes (DA2): `>65;800;0c`
- version (XTVERSION): `contour 0.8.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("1200;DejaVu Sans Mono;auto;auto;auto;emoji"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-12-19T110041Z-3bda`: single session with resets between cases · no level limit · 3 behaviours
- device attributes (DA1): `?65;1;3;4;7;9;18;21;22;29;52;314c`
- secondary device attributes (DA2): `>65;800;0c`
- version (XTVERSION): `contour 0.8.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("1200;DejaVu Sans Mono;auto;auto;auto;emoji"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.

</details>
