# How st in an isolated X11 window did against XTerm window and icon titles (OSC 0/1/2, title stack, title modes)

st running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 4 behaviours: 4 unsupported.

<sub>Verification of the rules themselves: 4 awaiting re-verification.</sub>

<sub>ttest scorecard · terminal `st` 0.9.3 · standard `xterm-title`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 4 behaviours in [XTerm window and icon titles (OSC 0/1/2, title stack, title modes)](../../library/README.md#xterm-title).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| 🚫 unsupported | [Setting the window title](#xterm-title-title-osc-two-sets-window-title) | A program can give the terminal window a title, the text the desktop shows in the window's title bar and task list. |
| 🚫 unsupported | [Setting the window title and the icon name together](#xterm-title-title-osc-zero-sets-title-and-icon-label) | Besides the window title, a terminal keeps a second, shorter name for when the window is shown as an icon or in a task list. |
| 🚫 unsupported | [Saving the window title and putting it back later](#xterm-title-title-title-stack-push-and-pop) | A program that changes the window title, such as an editor showing the file name, can first save the title the shell had set and put it back when it exits. |
| 🚫 unsupported | [Getting the window title back as hexadecimal digits](#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) | A window title can contain characters that would confuse a program reading the terminal's reply, or that a shell script cannot handle. |

<a id="xterm-title-title-osc-two-sets-window-title"></a>

## 🚫 Setting the window title

A program can give the terminal window a title, the text the desktop shows in the window's title bar and task list. Shells put the current directory or command there and editors the name of the file being edited. The terminal can also be asked what the title is, which is how ttest checks that the title was set.

**What you should see:** The window title was set to ttest-title and the terminal was then asked what its title is. The line "Terminal answered:" must read ESC \] l t t e s t - t i t l e ESC \\, like the line "Correct answer:" above it: the small letter l marks a window title. Another title means it was not set; "(no answer)" means the terminal does not report its title, so the setting could not be checked.

![Setting the window title on st in an isolated X11 window (test demo)](../media/e1/e1058c27b3ac910d7e0b8fe3687518aca509948a67cfa07f510c5b41a37a2c20.png)

**What went wrong**

- Test *reported*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-title/title/osc-two-sets-window-title/README.md)

<sub>`xterm-title/title/osc-two-sets-window-title` · status Awaiting re-verification (recorded: verified-provisional) · tests `xterm-title/title/osc-two-sets-window-title#reported` 🚫, `xterm-title/title/osc-two-sets-window-title#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111826Z-a5d4`, single session with resets between cases, recorded 2026-12-19T11:18:26Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Note from test `xterm-title/title/osc-two-sets-window-title#reported`: no reply before the sentinel
- Note from test `xterm-title/title/osc-two-sets-window-title#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-title-title-osc-zero-sets-title-and-icon-label"></a>

## 🚫 Setting the window title and the icon name together

Besides the window title, a terminal keeps a second, shorter name for when the window is shown as an icon or in a task list. The most common way programs set a title sets both names at once, and shells use it on every prompt, so a terminal that sets only one of them shows stale text in the other place.

**What you should see:** Both names were set to ttest-both in one go, then the terminal was asked for each. For the icon name the line "Terminal answered:" must read ESC \] L t t e s t - b o t h ESC \\ (capital L), and for the window title ESC \] l t t e s t - b o t h ESC \\ (small l), each matching the "Correct answer:" line above it. A different name on either line means only one of the two was set; "(no answer)" means the terminal does not report the name.

![Setting the window title and the icon name together on st in an isolated X11 window (test demo)](../media/25/2521fc6e49789580720c729433be3e3f9ab3ee7e2332830cd0730ae3c2fd1828.png)

**What went wrong**

- Test *icon-label*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *window-title*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-title/title/osc-zero-sets-title-and-icon-label/README.md)

<sub>`xterm-title/title/osc-zero-sets-title-and-icon-label` · status Awaiting re-verification (recorded: verified-provisional) · tests `xterm-title/title/osc-zero-sets-title-and-icon-label#icon-label` 🚫, `xterm-title/title/osc-zero-sets-title-and-icon-label#window-title` 🚫, `xterm-title/title/osc-zero-sets-title-and-icon-label#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111826Z-a5d4`, single session with resets between cases, recorded 2026-12-19T11:18:26Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Note from test `xterm-title/title/osc-zero-sets-title-and-icon-label#icon-label`: no reply before the sentinel
- Note from test `xterm-title/title/osc-zero-sets-title-and-icon-label#window-title`: no reply before the sentinel
- Note from test `xterm-title/title/osc-zero-sets-title-and-icon-label#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-title-title-title-stack-push-and-pop"></a>

## 🚫 Saving the window title and putting it back later

A program that changes the window title, such as an editor showing the file name, can first save the title the shell had set and put it back when it exits. Without this the window keeps showing the editor's title after the editor has gone.

**What you should see:** The title was set to ttest-first and saved, then changed to ttest-second, then the saved one was put back. Asked in between, the terminal must answer ESC \] l t t e s t - s e c o n d ESC \\; asked at the end, ESC \] l t t e s t - f i r s t ESC \\. Each "Terminal answered:" line must match the "Correct answer:" line above it. If the last answer still says ttest-second, the saved title was not put back; "(no answer)" means the terminal does not report its title.

![Saving the window title and putting it back later on st in an isolated X11 window (test demo)](../media/63/63c37099c11b6850529813a1805e8794fda5fed7b13cc4a4e40a22b4e3d9a31f.png)

**What went wrong**

- Test *pop-restores*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-title/title/title-stack-push-and-pop/README.md)

<sub>`xterm-title/title/title-stack-push-and-pop` · status Awaiting re-verification (recorded: verified) · tests `xterm-title/title/title-stack-push-and-pop#pop-restores` 🚫, `xterm-title/title/title-stack-push-and-pop#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111826Z-a5d4`, single session with resets between cases, recorded 2026-12-19T11:18:26Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Note from test `xterm-title/title/title-stack-push-and-pop#pop-restores`: no reply before the sentinel
- Note from test `xterm-title/title/title-stack-push-and-pop#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-title-title-xtsmtitle-reports-title-in-hexadecimal"></a>

## 🚫 Getting the window title back as hexadecimal digits

A window title can contain characters that would confuse a program reading the terminal's reply, or that a shell script cannot handle. A program can therefore ask the terminal to spell the title as hexadecimal digits when it reports it, and switch that off again afterwards.

**What you should see:** The title was set to abc. With the hexadecimal setting on, asking for the title must give ESC \] l 6 1 6 2 6 3 ESC \\ (61, 62 and 63 are the codes of a, b and c); with it off again, ESC \] l a b c ESC \\. Each "Terminal answered:" line must match the "Correct answer:" line above it. Plain abc in the first answer means the setting was ignored; "(no answer)" means the terminal does not report its title.

*No screenshot was captured for this behaviour in this run.*

![Getting the window title back as hexadecimal digits on st in an isolated X11 window (test demo)](../media/ff/ff93ceca44ba09b88724e0407d6961d345e63668fa91253fe55ed19464e941cd.png)

**What went wrong**

- Test *hex-report*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

**Why this could not be scored**

- Test *status-report*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-title/title/xtsmtitle-reports-title-in-hexadecimal/README.md)

<sub>`xterm-title/title/xtsmtitle-reports-title-in-hexadecimal` · status Awaiting re-verification (recorded: verified) · tests `xterm-title/title/xtsmtitle-reports-title-in-hexadecimal#status-report` ❔, `xterm-title/title/xtsmtitle-reports-title-in-hexadecimal#hex-report` 🚫, `xterm-title/title/xtsmtitle-reports-title-in-hexadecimal#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145938Z-b4f7`, single session with resets between cases, recorded 2026-12-19T14:59:38Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6859dd05d6fea24ca987dc1e7da47a19f0b5a49b9375fc9f23ee5167bc799eb1.
- Note from test `xterm-title/title/xtsmtitle-reports-title-in-hexadecimal#status-report`: DECRQSS not answered
- Note from test `xterm-title/title/xtsmtitle-reports-title-in-hexadecimal#hex-report`: no reply before the sentinel
- Note from test `xterm-title/title/xtsmtitle-reports-title-in-hexadecimal#demo`: no reply before the sentinel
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
| xterm-title | — (0/4, n<10) | 100% (4/4) | 4 | 0 | 0 | 0 | 4 | 0 | 0 | 0 |
| xterm-title (own) | — (0/4, n<10) | 100% (4/4) | 4 | 0 | 0 | 0 | 4 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-title | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-title (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-19T145938Z-b4f7`: single session with resets between cases · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :text :attributes nil :rows 24 :dumps ("c573d73f0c30b96dba7a825b403265d7ffb2aeff68b365e47bd53aba10c8a8f7" "d6b1220615917165143db37782fc203ba60bc2c376d685b5f0be615f2bed0e02"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- Run `2026-12-19T111826Z-a5d4`: single session with resets between cases · no level limit · 4 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :text :attributes nil :rows 24 :dumps ("c573d73f0c30b96dba7a825b403265d7ffb2aeff68b365e47bd53aba10c8a8f7" "d6b1220615917165143db37782fc203ba60bc2c376d685b5f0be615f2bed0e02"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.

</details>
