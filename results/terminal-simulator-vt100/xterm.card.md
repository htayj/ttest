# How Genuine VT100 firmware (emulated) did against XTerm extensions (xterm-originated control functions, modes and protocols)

terminal-simulator running DEC's original VT100 firmware on an emulated VT100 board, a base VT100 without the Advanced Video Option. It is an emulator, not the physical terminal, and its picture comes through a CRT effect, so it is slightly curved and glows. ttest uses it only as the original to compare with, never scores it as a product.

The newest results recorded outcomes for 7 behaviours: 3 fail, 2 unsupported, 2 unobservable. Of the unobservable ones: 2 not checked yet.

<sub>Verification of the rules themselves: 2 verified; 5 awaiting re-verification.</sub>

<sub>ttest scorecard · terminal `terminal-simulator-vt100` 0-unstable-2024-03-03 · standard `xterm`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 7 of the 71 behaviours in [XTerm extensions (xterm-originated control functions, modes and protocols)](../../library/README.md#xterm). The other 64 have not been run on Genuine VT100 firmware (emulated) for this card. The overview compares only this standard's own rules; this card covers all 7 of them.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [Three numbers in xterm's model and version answer](#xterm-queries-da2-has-three-parameters) | A program can ask xterm which model it is imitating and which version it runs. |
| ❌ fail | [xterm's unit number is eight zeros](#xterm-queries-da3-uses-zero-unit-id) | A physical terminal can have a factory identification number. |
| ❔ not checked yet | [Saving terminal settings and putting them back later](#xterm-modes-xtsave-xtrestore-private-modes) | A program can save the current value of particular terminal settings, change them for its own needs, and put the saved values back when it is done, without knowing what they were.<br>*The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.* |
| 🚫 unsupported | [Asking how many colours are available for pictures](#xterm-queries-xtsmgraphics-answers-in-same-form) | Terminals that can show pictures inside the text keep a set of colour slots for them. |
| 🚫 unsupported | [Asking which risky features the user has allowed](#xterm-queries-xtqallowed-lists-allowed-features) | Some terminal features, such as reading the clipboard or the window title, can be misused, so users can switch them off. |
| ❔ not checked yet | [Saving the text style and getting it back later](#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes) | A program can save the current text style, such as bold or underlined, change it to write something, and then return to exactly the style it had, without having to remember what that style was.<br>*The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.* |
| ❌ fail | [Backspacing from the start of a line into the line above](#xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line) | When a long command wraps onto a second line, deleting characters with backspace must be able to go back up into the first line. |

<a id="xterm-queries-da2-has-three-parameters"></a>

## ❌ Three numbers in xterm's model and version answer

A program can ask xterm which model it is imitating and which version it runs. xterm's answer contains three numbers. This checks the number of fields, not whether the model number proves that every feature of that model works.

**What you should see:** The page asks for model and version information. Expected shows ESC \[ &gt; followed by three numbers separated by semicolons and a final c. Observed shows the actual coded reply on row 7. The numbers may differ from the labels, but there must be exactly three.

![Three numbers in xterm's model and version answer on Genuine VT100 firmware (emulated) (test demo)](../media/6a/6a0d8317339db7dac1a1248c7698f26cbc5ea338a4fdcf5e1883f3676f863d1d.png)

**What went wrong**

- Test *omitted*: expected an answer like `ESC [ > n ; n ; n c`; it answered `ESC [ ? 1 ; 0 c`
- Test *zero*: expected an answer like `ESC [ > n ; n ; n c`; it answered `ESC [ ? 1 ; 0 c`
- Test *demo*: expected an answer like `ESC [ > n ; n ; n c`; it answered `ESC [ ? 1 ; 0 c`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm/queries/da2-has-three-parameters/README.md)

<sub>`xterm/queries/da2-has-three-parameters` · status verified · tests `xterm/queries/da2-has-three-parameters#omitted` ❌, `xterm/queries/da2-has-three-parameters#zero` ❌, `xterm/queries/da2-has-three-parameters#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T143549Z-69f7`, single session with resets between cases, recorded 2026-12-19T14:35:49Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-queries-da3-uses-zero-unit-id"></a>

## ❌ xterm's unit number is eight zeros

A physical terminal can have a factory identification number. xterm does not invent a unique serial number for this question: it answers with eight zeros. Programs must not use that answer to distinguish xterm windows.

**What you should see:** Expected shows ESC P ! | followed by eight zeros and ESC backslash. Observed on row 7 should show the same coded answer. A different unit number or no answer does not match xterm's documented policy.

![xterm's unit number is eight zeros on Genuine VT100 firmware (emulated) (test demo)](../media/ab/ab6796a4e2d7631f25b297b3be8946943525aa5b310b0139071afcf9b4d3db8c.png)

**What went wrong**

- Test *omitted*: expected an answer like `ESC P 0 0 0 0 0 0 0 0 ESC \ (ST terminator)`; it answered `ESC [ ? 1 ; 0 c`
- Test *zero*: expected an answer like `ESC P 0 0 0 0 0 0 0 0 ESC \ (ST terminator)`; it answered `ESC [ ? 1 ; 0 c`
- Test *demo*: expected an answer like `ESC P 0 0 0 0 0 0 0 0 ESC \ (ST terminator)`; it answered `ESC [ ? 1 ; 0 c`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm/queries/da3-uses-zero-unit-id/README.md)

<sub>`xterm/queries/da3-uses-zero-unit-id` · status verified · tests `xterm/queries/da3-uses-zero-unit-id#omitted` ❌, `xterm/queries/da3-uses-zero-unit-id#zero` ❌, `xterm/queries/da3-uses-zero-unit-id#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T143549Z-69f7`, single session with resets between cases, recorded 2026-12-19T14:35:49Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-modes-xtsave-xtrestore-private-modes"></a>

## ❔ Saving terminal settings and putting them back later

A program can save the current value of particular terminal settings, change them for its own needs, and put the saved values back when it is done, without knowing what they were. For example, a program can save whether lines wrap at the right edge, switch wrapping off while it draws, and restore it afterwards.

**What you should see:** Wrapping at the right edge (setting 7) was on; it was saved, switched off and then restored. Asked afterwards, the terminal must answer "DECRQM says ?7 is set (1)" on the line "Terminal answered:", like the line "Correct answer:" above it. "reset (2)" means the saved value was not put back.

![Saving terminal settings and putting them back later on Genuine VT100 firmware (emulated) (test demo)](../media/70/704fc2c49c1787645d3a6ac9ff373d56d378a1aaa5cdad00df5afa76da3484b3.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *restores-set*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.
- Test *restores-reset*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.
- Test *demo*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm/modes/xtsave-xtrestore-private-modes/README.md)

<sub>`xterm/modes/xtsave-xtrestore-private-modes` · status Awaiting re-verification (recorded: verified) · tests `xterm/modes/xtsave-xtrestore-private-modes#restores-set` ❔, `xterm/modes/xtsave-xtrestore-private-modes#restores-reset` ❔, `xterm/modes/xtsave-xtrestore-private-modes#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T143549Z-69f7`, single session with resets between cases, recorded 2026-12-19T14:35:49Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `xterm/modes/xtsave-xtrestore-private-modes#restores-set`: DECRQM not answered
- Note from test `xterm/modes/xtsave-xtrestore-private-modes#restores-reset`: DECRQM not answered
- Note from test `xterm/modes/xtsave-xtrestore-private-modes#demo`: DECRQM not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-queries-xtsmgraphics-answers-in-same-form"></a>

## 🚫 Asking how many colours are available for pictures

Terminals that can show pictures inside the text keep a set of colour slots for them. A program that wants to draw a picture can ask how many slots there are, or whether pictures are available at all, and a terminal that supports this question answers either way. A terminal with picture support built in but switched off still answers that pictures are unavailable.

**What you should see:** The terminal was asked how many colour slots it has for pictures. The line "Terminal answered:" must have the form of the line "Correct answer:" above it: ESC \[ ? 1 ;, a status number, and possibly ; and the number of slots, then S. Status 0 means success; xterm set up as a VT420, which has no picture support, answers ESC \[ ? 1 ; 3 S, status 3 meaning "not available". "(no answer)" means the terminal ignored the question.

![Asking how many colours are available for pictures on Genuine VT100 firmware (emulated) (test demo)](../media/c4/c4d841cd1a16b079284c83c27ea8ffd17ca1a5194428da3c477e8e117c23df5d.png)

**What went wrong**

- Test *colour-registers*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *sixel-geometry*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm/queries/xtsmgraphics-answers-in-same-form/README.md)

<sub>`xterm/queries/xtsmgraphics-answers-in-same-form` · status Awaiting re-verification (recorded: verified) · tests `xterm/queries/xtsmgraphics-answers-in-same-form#colour-registers` 🚫, `xterm/queries/xtsmgraphics-answers-in-same-form#sixel-geometry` 🚫, `xterm/queries/xtsmgraphics-answers-in-same-form#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T143549Z-69f7`, single session with resets between cases, recorded 2026-12-19T14:35:49Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `xterm/queries/xtsmgraphics-answers-in-same-form#colour-registers`: no reply before the sentinel
- Note from test `xterm/queries/xtsmgraphics-answers-in-same-form#sixel-geometry`: no reply before the sentinel
- Note from test `xterm/queries/xtsmgraphics-answers-in-same-form#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-queries-xtqallowed-lists-allowed-features"></a>

## 🚫 Asking which risky features the user has allowed

Some terminal features, such as reading the clipboard or the window title, can be misused, so users can switch them off. A program can ask which of these feature groups are allowed instead of trying each and waiting for answers that never come.

**What you should see:** The terminal was asked which feature groups are allowed. The line "Terminal answered:" (it may run over several lines) must start ESC \] 6 0 ; and continue with names separated by commas, such as a l l o w W i n d o w O p s, ending with ESC \\. xterm set up for ttest allows six groups. "(no answer)" means the terminal does not support the question.

![Asking which risky features the user has allowed on Genuine VT100 firmware (emulated) (test demo)](../media/8a/8abdb3fb6ba5c4eec120f141e40c5ebb7b29fec17311e7a9e0640ed583ea1b4b.png)

**What went wrong**

- Test *allowed*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *disallowed*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm/queries/xtqallowed-lists-allowed-features/README.md)

<sub>`xterm/queries/xtqallowed-lists-allowed-features` · status Awaiting re-verification (recorded: verified) · tests `xterm/queries/xtqallowed-lists-allowed-features#allowed` 🚫, `xterm/queries/xtqallowed-lists-allowed-features#disallowed` 🚫, `xterm/queries/xtqallowed-lists-allowed-features#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T143549Z-69f7`, single session with resets between cases, recorded 2026-12-19T14:35:49Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `xterm/queries/xtqallowed-lists-allowed-features#allowed`: no reply before the sentinel
- Note from test `xterm/queries/xtqallowed-lists-allowed-features#disallowed`: no reply before the sentinel
- Note from test `xterm/queries/xtqallowed-lists-allowed-features#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes"></a>

## ❔ Saving the text style and getting it back later

A program can save the current text style, such as bold or underlined, change it to write something, and then return to exactly the style it had, without having to remember what that style was. This helps when one piece of a program writes inside text styled by another, such as a status line inside a coloured prompt.

**What you should see:** Row 6 shows three words written one after another: "bold" in bold letters, then "underlined-reverse" still bold but also underlined and in reverse colours, then "bold-again" in bold only, because the style was saved before the middle word and restored after it. If "bold-again" is underlined or reversed, the saved style was not restored. Below, the terminal was asked for its current style after the restore; the line "Terminal answered:" must match the line "Correct answer:" above it.

![Saving the text style and getting it back later on Genuine VT100 firmware (emulated) (test demo)](../media/d5/d54e9bad5c007212a7daac0127261cb77faa067fdcf1f4bce36fb80cab6ba2d9.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *push-all*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.
- Test *push-underline-only*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.
- Test *demo*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes/README.md)

<sub>`xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes` · status Awaiting re-verification (recorded: verified) · tests `xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes#push-all` ❔, `xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes#push-underline-only` ❔, `xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T190929Z-0606`, single cold capture, recorded 2026-12-19T19:09:29Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 6060471867d4b06b65b8725d434b01316f24b9305c0bbd2ec7f812847f75f86f.
- Note from test `xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes#push-all`: DECRQSS not answered
- Note from test `xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes#push-underline-only`: DECRQSS not answered
- Note from test `xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes#demo`: DECRQSS not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line"></a>

## ❌ Backspacing from the start of a line into the line above

When a long command wraps onto a second line, deleting characters with backspace must be able to go back up into the first line. With this setting on, backspacing from the first column moves the cursor to the end of the line above, so line editors in shells can erase across the wrap.

**What you should see:** Row 6 was filled with dots ending in a | in the last column, and an x after it wrapped to the start of row 7. Two backspaces were then sent and a # written. The # must have replaced the | at the end of row 6, with the cursor waiting there, and the x must still be at the start of row 7. If the # sits at the start of row 7 instead of the x, the backspace stopped at the edge.

![Backspacing from the start of a line into the line above on Genuine VT100 firmware (emulated) (test demo)](../media/de/de070040ac4cbf5063e0763673105ffeaf21809041c3d98009c80936b7afff91.png)

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *demo*: expected the terminal to report the cursor at row 6, column 80; it reported row 7, column 1
- Test *back-across-wrap*: expected the terminal to report the cursor at row 4, column 80; it reported row 5, column 1

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line/README.md)

<sub>`xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line` · status Awaiting re-verification (recorded: verified) · tests `xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line#demo` ❌, `xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line#back-across-wrap` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153952Z-5df8`, single session with resets between cases, recorded 2026-12-19T15:39:52Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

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
| xterm | — (0/5, n<10) | 71.4% (5/7) | 7 | 0 | 3 | 0 | 2 | 2 | 0 | 0 |
| xterm (own) | — (0/5, n<10) | 71.4% (5/7) | 7 | 0 | 3 | 0 | 2 | 2 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm | — (0/2, n<10) | 100% (2/2) | 2 | 0 | 2 | 0 | 0 | 0 | 0 | 0 |
| xterm (own) | — (0/2, n<10) | 100% (2/2) | 2 | 0 | 2 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-19T190929Z-0606`: single cold capture · no level limit · 1 behaviour
- device attributes (DA1): `?1;0c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-19T153952Z-5df8`: single session with resets between cases · no level limit · 1 behaviour
- device attributes (DA1): `?1;0c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- terminal's own plain text copy: `:vt100`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- For plain text checks, the VT100 simulator copies the character rows sent to its video renderer. Before each test ttest checks a fresh marker, the right edge and the cleared screen. Each read requires two identical refreshes of 24 rows of printable ASCII. This reader cannot verify cell attributes or double-size lines.
- Run `2026-12-19T143549Z-69f7`: single session with resets between cases · no level limit · 6 behaviours
- device attributes (DA1): `?1;0c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.

</details>
