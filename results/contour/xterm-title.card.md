# How Contour in an isolated X11 window did against XTerm window and icon titles (OSC 0/1/2, title stack, title modes)

Contour running on a private display with a fixed font and a fresh configuration, with its tab bar, status line, scrollbar and animations turned off. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 4 behaviours: 3 pass, 1 unobservable. Of the unobservable ones: 1 not checked yet.

<sub>Verification of the rules themselves: 4 awaiting re-verification.</sub>

<sub>ttest scorecard · terminal `contour` 0.8.0.9335 · standard `xterm-title`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 4 behaviours in [XTerm window and icon titles (OSC 0/1/2, title stack, title modes)](../../library/README.md#xterm-title).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Setting the window title](#xterm-title-title-osc-two-sets-window-title) | A program can give the terminal window a title, the text the desktop shows in the window's title bar and task list. |
| ✅ pass | [Setting the window title and the icon name together](#xterm-title-title-osc-zero-sets-title-and-icon-label) | Besides the window title, a terminal keeps a second, shorter name for when the window is shown as an icon or in a task list. |
| ✅ pass | [Saving the window title and putting it back later](#xterm-title-title-title-stack-push-and-pop) | A program that changes the window title, such as an editor showing the file name, can first save the title the shell had set and put it back when it exits. |
| ❔ not checked yet | [Getting the window title back as hexadecimal digits](#xterm-title-title-xtsmtitle-reports-title-in-hexadecimal) | A window title can contain characters that would confuse a program reading the terminal's reply, or that a shell script cannot handle.<br>*The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.* |

<a id="xterm-title-title-osc-two-sets-window-title"></a>

## ✅ Setting the window title

A program can give the terminal window a title, the text the desktop shows in the window's title bar and task list. Shells put the current directory or command there and editors the name of the file being edited. The terminal can also be asked what the title is, which is how ttest checks that the title was set.

**What you should see:** The window title was set to ttest-title and the terminal was then asked what its title is. The line "Terminal answered:" must read ESC \] l t t e s t - t i t l e ESC \\, like the line "Correct answer:" above it: the small letter l marks a window title. Another title means it was not set; "(no answer)" means the terminal does not report its title, so the setting could not be checked.

![Setting the window title on Contour in an isolated X11 window (test demo)](../media/c4/c49051ef642b5341db5c47e61ff00f739893ea33a245b6bae7f5ecc5f5621e1b.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-title/title/osc-two-sets-window-title/README.md)

<sub>`xterm-title/title/osc-two-sets-window-title` · status Awaiting re-verification (recorded: verified-provisional) · tests `xterm-title/title/osc-two-sets-window-title#reported` ✅, `xterm-title/title/osc-two-sets-window-title#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110001Z-22f0`, single session with resets between cases, recorded 2026-12-19T11:00:01Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment d2f7568341ede6131c3b19b8041085f5ff4c989871a7ea96c1538fd94b2a3cbf.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-title-title-osc-zero-sets-title-and-icon-label"></a>

## ✅ Setting the window title and the icon name together

Besides the window title, a terminal keeps a second, shorter name for when the window is shown as an icon or in a task list. The most common way programs set a title sets both names at once, and shells use it on every prompt, so a terminal that sets only one of them shows stale text in the other place.

**What you should see:** Both names were set to ttest-both in one go, then the terminal was asked for each. For the icon name the line "Terminal answered:" must read ESC \] L t t e s t - b o t h ESC \\ (capital L), and for the window title ESC \] l t t e s t - b o t h ESC \\ (small l), each matching the "Correct answer:" line above it. A different name on either line means only one of the two was set; "(no answer)" means the terminal does not report the name.

![Setting the window title and the icon name together on Contour in an isolated X11 window (test demo)](../media/a3/a31dc9b88c548f6f9b0b0d7ea7636c810989d947ee85ef7b44a765b087cac38a.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-title/title/osc-zero-sets-title-and-icon-label/README.md)

<sub>`xterm-title/title/osc-zero-sets-title-and-icon-label` · status Awaiting re-verification (recorded: verified-provisional) · tests `xterm-title/title/osc-zero-sets-title-and-icon-label#icon-label` ✅, `xterm-title/title/osc-zero-sets-title-and-icon-label#window-title` ✅, `xterm-title/title/osc-zero-sets-title-and-icon-label#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110001Z-22f0`, single session with resets between cases, recorded 2026-12-19T11:00:01Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment d2f7568341ede6131c3b19b8041085f5ff4c989871a7ea96c1538fd94b2a3cbf.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-title-title-title-stack-push-and-pop"></a>

## ✅ Saving the window title and putting it back later

A program that changes the window title, such as an editor showing the file name, can first save the title the shell had set and put it back when it exits. Without this the window keeps showing the editor's title after the editor has gone.

**What you should see:** The title was set to ttest-first and saved, then changed to ttest-second, then the saved one was put back. Asked in between, the terminal must answer ESC \] l t t e s t - s e c o n d ESC \\; asked at the end, ESC \] l t t e s t - f i r s t ESC \\. Each "Terminal answered:" line must match the "Correct answer:" line above it. If the last answer still says ttest-second, the saved title was not put back; "(no answer)" means the terminal does not report its title.

![Saving the window title and putting it back later on Contour in an isolated X11 window (test demo)](../media/99/996cbb9fe6e7cbcbf50ec7404f32082464148d681069b07d1539dbfc83a1b5c6.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-title/title/title-stack-push-and-pop/README.md)

<sub>`xterm-title/title/title-stack-push-and-pop` · status Awaiting re-verification (recorded: verified) · tests `xterm-title/title/title-stack-push-and-pop#pop-restores` ✅, `xterm-title/title/title-stack-push-and-pop#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110001Z-22f0`, single session with resets between cases, recorded 2026-12-19T11:00:01Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment d2f7568341ede6131c3b19b8041085f5ff4c989871a7ea96c1538fd94b2a3cbf.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-title-title-xtsmtitle-reports-title-in-hexadecimal"></a>

## ❔ Getting the window title back as hexadecimal digits

A window title can contain characters that would confuse a program reading the terminal's reply, or that a shell script cannot handle. A program can therefore ask the terminal to spell the title as hexadecimal digits when it reports it, and switch that off again afterwards.

**What you should see:** The title was set to abc. With the hexadecimal setting on, asking for the title must give ESC \] l 6 1 6 2 6 3 ESC \\ (61, 62 and 63 are the codes of a, b and c); with it off again, ESC \] l a b c ESC \\. Each "Terminal answered:" line must match the "Correct answer:" line above it. Plain abc in the first answer means the setting was ignored; "(no answer)" means the terminal does not report its title.

![Getting the window title back as hexadecimal digits on Contour in an isolated X11 window (test demo)](../media/9b/9bb1ed8cb21faf4b797a45f9e55cec7bcec39cbe83fdc1f5c45eb40fd000f734.png)

**Why this could not be scored**

- Test *status-report*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-title/title/xtsmtitle-reports-title-in-hexadecimal/README.md)

<sub>`xterm-title/title/xtsmtitle-reports-title-in-hexadecimal` · status Awaiting re-verification (recorded: verified) · tests `xterm-title/title/xtsmtitle-reports-title-in-hexadecimal#hex-report` ✅, `xterm-title/title/xtsmtitle-reports-title-in-hexadecimal#status-report` ❔, `xterm-title/title/xtsmtitle-reports-title-in-hexadecimal#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110001Z-22f0`, single session with resets between cases, recorded 2026-12-19T11:00:01Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment d2f7568341ede6131c3b19b8041085f5ff4c989871a7ea96c1538fd94b2a3cbf.
- Note from test `xterm-title/title/xtsmtitle-reports-title-in-hexadecimal#status-report`: DECRQSS not answered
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
| xterm-title | — (3/3, n<10) | 75% (3/4) | 4 | 3 | 0 | 0 | 0 | 1 | 0 | 0 |
| xterm-title (own) | — (3/3, n<10) | 75% (3/4) | 4 | 3 | 0 | 0 | 0 | 1 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-title | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-title (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-19T110001Z-22f0`: single session with resets between cases · no level limit · 4 behaviours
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
