# How kitty in an isolated X11 window did against XTerm alternate screen buffer (47, 1046-1049, ED 3)

kitty running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 6 behaviours: 3 pass, 3 fail.

<sub>Verification of the rules themselves: 5 awaiting re-verification; 1 draft.</sub>

<sub>ttest scorecard · terminal `kitty` 0.50.0 · standard `xterm-alt-screen`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 6 behaviours in [XTerm alternate screen buffer (47, 1046-1049, ED 3)](../../library/README.md#xterm-alt-screen).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Coming back from a full-screen program with the cursor where it was](#xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor) | Full-screen programs such as editors and pagers switch to a separate, second screen while they run and switch back when they exit. |
| ✅ pass | [A full-screen program starts on an empty second screen](#xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry) | When a full-screen program switches to the second screen, that screen is wiped first. |
| ✅ pass | [The shell's text comes back after a full-screen program exits](#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) | While a full-screen program such as an editor runs on the second screen, the shell's text is kept safe on the first. |
| ❌ fail | [Leaving the second screen wipes it behind you](#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) | One of the ways to switch to the second screen wipes it on the way out. |
| ❌ fail | [Remembering the cursor position with the screen-switching codes](#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) | Some terminal descriptions save and restore the cursor with the same family of codes that switch screens, but without switching. |
| ❌ fail | [Clearing scrollback without clearing the screen](#xterm-alt-screen-alt-screen-ed-three-erases-saved-lines) | One line scrolls off the top of the screen. |

<a id="xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor"></a>

## ✅ Coming back from a full-screen program with the cursor where it was

Full-screen programs such as editors and pagers switch to a separate, second screen while they run and switch back when they exit. The switch remembers where the cursor was, so after the program quits the cursor is back at the end of the shell's text, ready for the next command.

**What you should see:** The cursor was put between the brackets on row 8, then the terminal switched to the second screen, moved the cursor elsewhere and switched back. The cursor must be resting between the brackets again, and all the text must be on screen as it was drawn. A cursor somewhere else means the position was not remembered.

![Coming back from a full-screen program with the cursor where it was on kitty in an isolated X11 window (test demo)](../media/5d/5dc6d45082822776554ae1fd243ee4a7fe9fdecb3ab93d60f93214efbacc6947.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor/README.md)

<sub>`xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor` · status Awaiting re-verification (recorded: verified) · tests `xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor#cursor-returns` ✅, `xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111208Z-d31f`, single session with resets between cases, recorded 2026-12-19T11:12:08Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment a3db5cc9c365492ae13ca66f973f8a36040f794de7d3c02e8a3d708375f18713.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry"></a>

## ✅ A full-screen program starts on an empty second screen

When a full-screen program switches to the second screen, that screen is wiped first. The program starts from a blank page instead of seeing leftovers from the last program that used the second screen, and the shell's text stays safe on the first screen.

**What you should see:** The picture shows the second screen. Only the title and the explanation are on it; rows 6 and 8 are empty. Text there was written earlier on the second screen (row 6) and on the first screen (row 8) and says what went wrong if it is visible: row 6 means the second screen was not wiped, row 8 means the terminal did not switch screens at all.

![A full-screen program starts on an empty second screen on kitty in an isolated X11 window (test demo)](../media/5a/5a26906037ecbd5198dc3083810c3e0d6e8164a718f2d170b4c8e0f7b56ab410.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry/README.md)

<sub>`xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry` · status Awaiting re-verification (recorded: verified) · tests `xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry#stale-text-cleared` ✅, `xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T122627Z-6062`, single session with resets between cases, recorded 2026-12-19T12:26:27Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment b4a776176521a9d370b85ba9173b52b9ca04e3141f6d92d9ce90a83296c57393.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit"></a>

## ✅ The shell's text comes back after a full-screen program exits

While a full-screen program such as an editor runs on the second screen, the shell's text is kept safe on the first. When the program exits, the terminal switches back and the shell's earlier output reappears exactly as it was, instead of the editor's last screen.

**What you should see:** Row 6 reads "Normal screen text: this line must be back after the switch." The terminal switched to the second screen, filled rows 6 to 10 with a warning there, and switched back, so no warning about the second screen is visible. A visible warning means the terminal did not switch back, or never had a second screen and wrote over the first.

![The shell's text comes back after a full-screen program exits on kitty in an isolated X11 window (test demo)](../media/3d/3dbe44539b39172dd76c010814b9f8b23f7c2b2e19093f0b63cbee12e8887d9a.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit/README.md)

<sub>`xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit` · status Awaiting re-verification (recorded: verified) · tests `xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit#contents-return` ✅, `xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit#demo` ✅, `xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit#mode-reported` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T122627Z-6062`, single session with resets between cases, recorded 2026-12-19T12:26:27Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment b4a776176521a9d370b85ba9173b52b9ca04e3141f6d92d9ce90a83296c57393.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit"></a>

## ❌ Leaving the second screen wipes it behind you

One of the ways to switch to the second screen wipes it on the way out. Whatever a program left there is gone, so the next program that shows the second screen without wiping it first does not reveal the last program's text.

**What you should see:** The picture shows the second screen. A line was written on row 8 of the second screen and the terminal then left it with the wiping switch; now the second screen is shown again without wiping. Only the title and explanation should be visible: if row 8 says "If you can read this line, leaving the second screen did not wipe it", the wipe did not happen.

![Leaving the second screen wipes it behind you on kitty in an isolated X11 window (test demo)](../media/53/53f71c60a1d943f8789763b9eef3c267d300efbe5cc48fc3b3c88906a225945b.png)

**What went wrong**

- Test *left-empty*: expected row 4 to read “”; row 4 read “alternate text”
- Test *demo*: expected row 8 to read “”; row 8 read “If you can read this line, leaving the second screen did not wipe it.”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit/README.md)

<sub>`xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit` · status Awaiting re-verification (recorded: verified) · tests `xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit#left-empty` ❌, `xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T122627Z-6062`, single session with resets between cases, recorded 2026-12-19T12:26:27Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment b4a776176521a9d370b85ba9173b52b9ca04e3141f6d92d9ce90a83296c57393.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor"></a>

## ❌ Remembering the cursor position with the screen-switching codes

Some terminal descriptions save and restore the cursor with the same family of codes that switch screens, but without switching. The terminal remembers where the cursor was and puts it back when told, so a program can draw elsewhere and return.

**What you should see:** The cursor was put between the brackets on row 8 and its position remembered; it was then moved elsewhere and told to return. The cursor must be resting between the brackets. A cursor somewhere else means the position was not remembered or not restored.

![Remembering the cursor position with the screen-switching codes on kitty in an isolated X11 window (test demo)](../media/89/89d0022d41013eb32ca58f18cb672fd9972539f5fdffa7e53302051a88b49fe5.png)

**What went wrong**

- Test *cursor-returns*: expected the terminal to report the cursor at row 6, column 12; it reported row 1, column 1
- Test *demo*: expected the terminal to report the cursor at row 8, column 49; it reported row 20, column 30

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor/README.md)

<sub>`xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor` · status Awaiting re-verification (recorded: verified) · tests `xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor#cursor-returns` ❌, `xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111208Z-d31f`, single session with resets between cases, recorded 2026-12-19T11:12:08Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment a3db5cc9c365492ae13ca66f973f8a36040f794de7d3c02e8a3d708375f18713.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-alt-screen-alt-screen-ed-three-erases-saved-lines"></a>

## ❌ Clearing scrollback without clearing the screen

One line scrolls off the top of the screen. Before clearing scrollback, scrolling up shows it again. After clearing scrollback, the same scroll leaves the current page in place.

**What you should see:** LIVE and GUARD stay on the screen after the clear. The caption shows the text pasted from the first row after scrolling up: LIVE, not the OLD line that was there before the clear.

![Clearing scrollback without clearing the screen on kitty in an isolated X11 window (test saved-line-cleared)](../media/bd/bd093b28ac2cce140cdcdb286d7728b1eaf2f9b4a1281d67838579da97e5dc56.png)

![Clearing scrollback without clearing the screen on kitty in an isolated X11 window (test demo)](../media/44/4441a6becad622c100080e0034dcc92de22f6d7d8dfbd76de96d37ed2eff0f2e.png)

**What went wrong**

- Test *saved-line-cleared*: expected the terminal to send the text `OLD`; it sent `ESC [ 5 ; 2 ~ L I V`
- Test *demo*: expected the terminal to send the text `OLD`; it sent `ESC [ 5 ; 2 ~ L I V`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-alt-screen/alt-screen/ed-three-erases-saved-lines/README.md)

<sub>`xterm-alt-screen/alt-screen/ed-three-erases-saved-lines` · status draft · tests `xterm-alt-screen/alt-screen/ed-three-erases-saved-lines#saved-line-cleared` ❌, `xterm-alt-screen/alt-screen/ed-three-erases-saved-lines#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111208Z-d31f`, single session with resets between cases, recorded 2026-12-19T11:12:08Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment a3db5cc9c365492ae13ca66f973f8a36040f794de7d3c02e8a3d708375f18713.
- Exact check for test `xterm-alt-screen/alt-screen/ed-three-erases-saved-lines#saved-line-cleared`: expected `(:INPUT (:UTF8 "OLD"))`; input bytes `ESC [ 5 ; 2 ~ L I V (fail) [hex: 1B 5B 35 3B 32 7E 4C 49 56] (gui)`
- Exact check for test `xterm-alt-screen/alt-screen/ed-three-erases-saved-lines#demo`: expected `(:INPUT (:UTF8 "OLD"))`; input bytes `ESC [ 5 ; 2 ~ L I V (fail) [hex: 1B 5B 35 3B 32 7E 4C 49 56] (gui)`
- Picture check for snapshot viewport-after-clear: visual-unconfirmed (capture has no reviewed regression comparison).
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
| xterm-alt-screen | — (3/6, n<10) | 100% (6/6) | 6 | 3 | 3 | 0 | 0 | 0 | 0 | 0 |
| xterm-alt-screen (own) | — (3/6, n<10) | 100% (6/6) | 6 | 3 | 3 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-alt-screen | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-alt-screen (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-19T122627Z-6062`: single session with resets between cases · no level limit · 3 behaviours
- device attributes (DA1): `?62;52;c`
- secondary device attributes (DA2): `>1;4000;50c`
- version (XTVERSION): `kitty(0.50.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- terminal's own plain text copy: `:kitty`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- For text checks, ttest uses the terminal’s own get-text command on a private socket. It checks a fresh marker and the cleared screen before each test. The reader covers 24 rows and cannot verify cell attributes.
- Run `2026-12-19T111208Z-d31f`: single session with resets between cases · no level limit · 4 behaviours
- device attributes (DA1): `?62;52;c`
- secondary device attributes (DA2): `>1;4000;50c`
- version (XTVERSION): `kitty(0.50.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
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
