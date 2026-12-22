# How Alacritty in an isolated X11 window did against XTWINOPS window manipulation (CSI Ps;Ps;Ps t)

Alacritty running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 4 behaviours: 1 pass, 3 unsupported.

<sub>Verification of the rules themselves: 4 awaiting re-verification.</sub>

<sub>ttest scorecard · terminal `alacritty` 0.17.0 · standard `xterm-winops`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 4 behaviours in [XTWINOPS window manipulation (CSI Ps;Ps;Ps t)](../../library/README.md#xterm-winops).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Asking how many rows and columns the screen has](#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters) | A program can ask the terminal how many rows and columns of text fit on the screen, and the terminal answers with the two numbers. |
| 🚫 unsupported | [Asking how much text would fit on the whole display](#xterm-winops-winops-xtwinops-19-reports-screen-in-characters) | A program can ask how many rows and columns of text would fit if the terminal window filled the whole display. |
| 🚫 unsupported | [Asking how big the text area and one character are in pixels](#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes) | A program can ask how many pixels high and wide the text area is, and how big one character cell is. |
| 🚫 unsupported | [Asking whether the terminal window is open or minimised](#xterm-winops-winops-xtwinops-11-reports-window-state) | A program can ask whether the terminal's window is open on the screen or shrunk to an icon. |

<a id="xterm-winops-winops-xtwinops-18-reports-text-area-in-characters"></a>

## ✅ Asking how many rows and columns the screen has

A program can ask the terminal how many rows and columns of text fit on the screen, and the terminal answers with the two numbers. Full-screen programs need the size to lay out their display, and this question works even where the operating system cannot tell them, for example over a serial line.

**What you should see:** The terminal, whose screen is 24 rows by 80 columns, was asked for its size. The line "Terminal answered:" must read ESC \[ 8 ; 2 4 ; 8 0 t, like the line "Correct answer:" above it: 8 marks the kind of answer, then 24 rows and 80 columns. Other numbers mean the terminal reported the wrong size; "(no answer)" means it does not answer the question.

![Asking how many rows and columns the screen has on Alacritty in an isolated X11 window (test demo)](../media/78/78e702a4de0cfd994a05c97e288bfe9ab79855297b90fc8778492e137836b661.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-winops/winops/xtwinops-18-reports-text-area-in-characters/README.md)

<sub>`xterm-winops/winops/xtwinops-18-reports-text-area-in-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `xterm-winops/winops/xtwinops-18-reports-text-area-in-characters#size` ✅, `xterm-winops/winops/xtwinops-18-reports-text-area-in-characters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T105601Z-126b`, single session with resets between cases, recorded 2026-12-19T10:56:01Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d8faa2ec41aff6c169c1a6c379429b3ccf2bd48ad0a6c6f2e95bedf35444c207.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-winops-winops-xtwinops-19-reports-screen-in-characters"></a>

## 🚫 Asking how much text would fit on the whole display

A program can ask how many rows and columns of text would fit if the terminal window filled the whole display. Programs use it to decide how far they may grow the window, or to pick a layout before resizing.

**What you should see:** The terminal was asked how much text would fit on its whole display. The line "Terminal answered:" must have the shape of the line "Correct answer:" above it: ESC \[ 9 ;, a number of rows, ;, a number of columns, and t. The numbers depend on the display and font (for example, xterm on a 1280 by 1024 display answers 78 rows and 213 columns) and describe the display, not the window; a window can extend beyond the display. A reply that does not start with 9, or "(no answer)", is a failure.

![Asking how much text would fit on the whole display on Alacritty in an isolated X11 window (test demo)](../media/c6/c69187e8c7cbd2e1f5f30838695618c6189d8eec96f4ea572b6cff81ae7178a8.png)

**What went wrong**

- Test *reply-form*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-winops/winops/xtwinops-19-reports-screen-in-characters/README.md)

<sub>`xterm-winops/winops/xtwinops-19-reports-screen-in-characters` · status Awaiting re-verification (recorded: verified) · tests `xterm-winops/winops/xtwinops-19-reports-screen-in-characters#reply-form` 🚫, `xterm-winops/winops/xtwinops-19-reports-screen-in-characters#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T105601Z-126b`, single session with resets between cases, recorded 2026-12-19T10:56:01Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d8faa2ec41aff6c169c1a6c379429b3ccf2bd48ad0a6c6f2e95bedf35444c207.
- Note from test `xterm-winops/winops/xtwinops-19-reports-screen-in-characters#reply-form`: no reply before the sentinel
- Note from test `xterm-winops/winops/xtwinops-19-reports-screen-in-characters#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-winops-winops-xtwinops-14-16-report-pixel-sizes"></a>

## 🚫 Asking how big the text area and one character are in pixels

A program can ask how many pixels high and wide the text area is, and how big one character cell is. Programs that draw pictures in the terminal need these numbers to make an image line up with the text around it.

**What you should see:** The terminal was asked two questions. For the size of the text area the line "Terminal answered:" must have the shape ESC \[ 4 ; height ; width t, and for the size of one character ESC \[ 6 ; height ; width t, as on the "Correct answer:" lines. The numbers depend on the font; for a 6 by 13 pixel font, such as xterm's fixed font, they are 312 by 480 and 13 by 6, and the text area is 24 rows times the character height and 80 columns times its width. A reply starting with another number, or "(no answer)", is a failure.

![Asking how big the text area and one character are in pixels on Alacritty in an isolated X11 window (test demo)](../media/91/91d5877383052795bff811870db10f994b36a8c29b98714bee2fdb32e1fb3778.png)

**What went wrong**

- Test *character-cell*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-winops/winops/xtwinops-14-16-report-pixel-sizes/README.md)

<sub>`xterm-winops/winops/xtwinops-14-16-report-pixel-sizes` · status Awaiting re-verification (recorded: verified-provisional) · tests `xterm-winops/winops/xtwinops-14-16-report-pixel-sizes#text-area` ✅, `xterm-winops/winops/xtwinops-14-16-report-pixel-sizes#character-cell` 🚫, `xterm-winops/winops/xtwinops-14-16-report-pixel-sizes#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T105601Z-126b`, single session with resets between cases, recorded 2026-12-19T10:56:01Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d8faa2ec41aff6c169c1a6c379429b3ccf2bd48ad0a6c6f2e95bedf35444c207.
- Note from test `xterm-winops/winops/xtwinops-14-16-report-pixel-sizes#character-cell`: no reply before the sentinel
- Note from test `xterm-winops/winops/xtwinops-14-16-report-pixel-sizes#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-winops-winops-xtwinops-11-reports-window-state"></a>

## 🚫 Asking whether the terminal window is open or minimised

A program can ask whether the terminal's window is open on the screen or shrunk to an icon. A program can use the answer to avoid redrawing, or to stop showing animations, while nobody can see the window.

**What you should see:** The terminal, whose window is open on the screen, was asked whether it is open or minimised. The line "Terminal answered:" must read ESC \[ 1 t, like the line "Correct answer:" above it; 1 means open. ESC \[ 2 t would claim the window is minimised, and "(no answer)" means the terminal does not answer the question.

![Asking whether the terminal window is open or minimised on Alacritty in an isolated X11 window (test demo)](../media/1e/1e44d45d2cbce85ff9892c09bd8305bbfa3579a07b7c7191216d6412b9334c20.png)

**What went wrong**

- Test *open-window*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-winops/winops/xtwinops-11-reports-window-state/README.md)

<sub>`xterm-winops/winops/xtwinops-11-reports-window-state` · status Awaiting re-verification (recorded: verified-provisional) · tests `xterm-winops/winops/xtwinops-11-reports-window-state#open-window` 🚫, `xterm-winops/winops/xtwinops-11-reports-window-state#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T105601Z-126b`, single session with resets between cases, recorded 2026-12-19T10:56:01Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d8faa2ec41aff6c169c1a6c379429b3ccf2bd48ad0a6c6f2e95bedf35444c207.
- Note from test `xterm-winops/winops/xtwinops-11-reports-window-state#open-window`: no reply before the sentinel
- Note from test `xterm-winops/winops/xtwinops-11-reports-window-state#demo`: no reply before the sentinel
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
| xterm-winops | — (1/4, n<10) | 100% (4/4) | 4 | 1 | 0 | 0 | 3 | 0 | 0 | 0 |
| xterm-winops (own) | — (1/4, n<10) | 100% (4/4) | 4 | 1 | 0 | 0 | 3 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-winops | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-winops (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-19T105601Z-126b`: single session with resets between cases · no level limit · 4 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.

</details>
