# How Genuine VT100 firmware (emulated) did against XTerm alternate screen buffer (47, 1046-1049, ED 3)

terminal-simulator running DEC's original VT100 firmware on an emulated VT100 board, a base VT100 without the Advanced Video Option. It is an emulator, not the physical terminal, and its picture comes through a CRT effect, so it is slightly curved and glows. ttest uses it only as the original to compare with, never scores it as a product.

The newest results recorded outcomes for 6 behaviours: 5 fail, 1 unobservable. Of the unobservable ones: 1 not checked yet.

<sub>Verification of the rules themselves: 5 awaiting re-verification; 1 draft.</sub>

<sub>ttest scorecard · terminal `terminal-simulator-vt100` 0-unstable-2024-03-03 · standard `xterm-alt-screen`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 6 behaviours in [XTerm alternate screen buffer (47, 1046-1049, ED 3)](../../library/README.md#xterm-alt-screen).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [Coming back from a full-screen program with the cursor where it was](#xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor) | Full-screen programs such as editors and pagers switch to a separate, second screen while they run and switch back when they exit. |
| ❌ fail | [A full-screen program starts on an empty second screen](#xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry) | When a full-screen program switches to the second screen, that screen is wiped first. |
| ❌ fail | [The shell's text comes back after a full-screen program exits](#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) | While a full-screen program such as an editor runs on the second screen, the shell's text is kept safe on the first. |
| ❌ fail | [Leaving the second screen wipes it behind you](#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) | One of the ways to switch to the second screen wipes it on the way out. |
| ❌ fail | [Remembering the cursor position with the screen-switching codes](#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) | Some terminal descriptions save and restore the cursor with the same family of codes that switch screens, but without switching. |
| ❔ not checked yet | [Clearing scrollback without clearing the screen](#xterm-alt-screen-alt-screen-ed-three-erases-saved-lines) | One line scrolls off the top of the screen.<br>*This could not be checked.* |

<a id="xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor"></a>

## ❌ Coming back from a full-screen program with the cursor where it was

Full-screen programs such as editors and pagers switch to a separate, second screen while they run and switch back when they exit. The switch remembers where the cursor was, so after the program quits the cursor is back at the end of the shell's text, ready for the next command.

**What you should see:** The cursor was put between the brackets on row 8, then the terminal switched to the second screen, moved the cursor elsewhere and switched back. The cursor must be resting between the brackets again, and all the text must be on screen as it was drawn. A cursor somewhere else means the position was not remembered.

![Coming back from a full-screen program with the cursor where it was on Genuine VT100 firmware (emulated) (test demo)](../media/f2/f2a5857b0603e2e171b34d86ee697421ccf2f7c010bddcc41afacb9e5d2a2f55.png)

**What went wrong**

- Test *cursor-returns*: expected the terminal to report the cursor at row 5, column 10; it reported row 20, column 30
- Test *demo*: expected the terminal to report the cursor at row 8, column 49; it reported row 20, column 30

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor/README.md)

<sub>`xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor` · status Awaiting re-verification (recorded: verified) · tests `xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor#cursor-returns` ❌, `xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T143815Z-b986`, single session with resets between cases, recorded 2026-12-19T14:38:15Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry"></a>

## ❌ A full-screen program starts on an empty second screen

When a full-screen program switches to the second screen, that screen is wiped first. The program starts from a blank page instead of seeing leftovers from the last program that used the second screen, and the shell's text stays safe on the first screen.

**What you should see:** The picture shows the second screen. Only the title and the explanation are on it; rows 6 and 8 are empty. Text there was written earlier on the second screen (row 6) and on the first screen (row 8) and says what went wrong if it is visible: row 6 means the second screen was not wiped, row 8 means the terminal did not switch screens at all.

![A full-screen program starts on an empty second screen on Genuine VT100 firmware (emulated) (test demo)](../media/b7/b7438bf57fa79b3016b99d9839fd5dca35b21002fcf1e1159887d764bb139551.png)

**What went wrong**

- Test *stale-text-cleared*: expected row 3 to read “”; row 3 read “stale alternate text”; expected row 4 to read “”; row 4 read “normal screen text”
- Test *demo*: expected row 6 to read “”; row 6 read “If you can read this line, the second screen was not wiped.”; expected row 8 to read “”; row 8 read “If you can read this line, the terminal did not switch screens.”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry/README.md)

<sub>`xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry` · status Awaiting re-verification (recorded: verified) · tests `xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry#stale-text-cleared` ❌, `xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T154008Z-8ffb`, single session with resets between cases, recorded 2026-12-19T15:40:08Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit"></a>

## ❌ The shell's text comes back after a full-screen program exits

While a full-screen program such as an editor runs on the second screen, the shell's text is kept safe on the first. When the program exits, the terminal switches back and the shell's earlier output reappears exactly as it was, instead of the editor's last screen.

**What you should see:** Row 6 reads "Normal screen text: this line must be back after the switch." The terminal switched to the second screen, filled rows 6 to 10 with a warning there, and switched back, so no warning about the second screen is visible. A visible warning means the terminal did not switch back, or never had a second screen and wrote over the first.

![The shell's text comes back after a full-screen program exits on Genuine VT100 firmware (emulated) (test demo)](../media/1b/1b0f37413b7aefb20264e775b274973f2f16578018f51401ae8a792e35d2d42a.png)

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *contents-return*: expected row 3 to read “alternate text”; row 3 read “alternate texttext”
- Test *demo*: expected row 6 to read “Normal screen text: this line must be back after the switch.”; row 6 read “SECOND SCREEN: if you can read this, the terminal did not switch back”; expected row 7 to read “”; row 7 read “SECOND SCREEN SECOND SCREEN SECOND SCREEN SECOND SCREEN”

**Why this could not be scored**

- Test *mode-reported*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit/README.md)

<sub>`xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit` · status Awaiting re-verification (recorded: verified) · tests `xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit#contents-return` ❌, `xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit#demo` ❌, `xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit#mode-reported` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T154008Z-8ffb`, single session with resets between cases, recorded 2026-12-19T15:40:08Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Note from test `xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit#mode-reported`: DECRQM not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit"></a>

## ❌ Leaving the second screen wipes it behind you

One of the ways to switch to the second screen wipes it on the way out. Whatever a program left there is gone, so the next program that shows the second screen without wiping it first does not reveal the last program's text.

**What you should see:** The picture shows the second screen. A line was written on row 8 of the second screen and the terminal then left it with the wiping switch; now the second screen is shown again without wiping. Only the title and explanation should be visible: if row 8 says "If you can read this line, leaving the second screen did not wipe it", the wipe did not happen.

![Leaving the second screen wipes it behind you on Genuine VT100 firmware (emulated) (test demo)](../media/ad/ad6b846fa522853f09e77c69b38f419bdbcab4a0e255a8f6e3184d4476608f27.png)

**What went wrong**

- Test *left-empty*: expected row 4 to read “”; row 4 read “alternate text”
- Test *demo*: expected row 8 to read “”; row 8 read “If you can read this line, leaving the second screen did not wipe it.”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit/README.md)

<sub>`xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit` · status Awaiting re-verification (recorded: verified) · tests `xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit#left-empty` ❌, `xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T154008Z-8ffb`, single session with resets between cases, recorded 2026-12-19T15:40:08Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor"></a>

## ❌ Remembering the cursor position with the screen-switching codes

Some terminal descriptions save and restore the cursor with the same family of codes that switch screens, but without switching. The terminal remembers where the cursor was and puts it back when told, so a program can draw elsewhere and return.

**What you should see:** The cursor was put between the brackets on row 8 and its position remembered; it was then moved elsewhere and told to return. The cursor must be resting between the brackets. A cursor somewhere else means the position was not remembered or not restored.

![Remembering the cursor position with the screen-switching codes on Genuine VT100 firmware (emulated) (test demo)](../media/0a/0a76108d089cfafd508a0881104c518aebf23ab7617e49722129d6dab212b8cc.png)

**What went wrong**

- Test *cursor-returns*: expected the terminal to report the cursor at row 6, column 12; it reported row 1, column 1
- Test *demo*: expected the terminal to report the cursor at row 8, column 49; it reported row 20, column 30

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor/README.md)

<sub>`xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor` · status Awaiting re-verification (recorded: verified) · tests `xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor#cursor-returns` ❌, `xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T143815Z-b986`, single session with resets between cases, recorded 2026-12-19T14:38:15Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-alt-screen-alt-screen-ed-three-erases-saved-lines"></a>

## ❔ Clearing scrollback without clearing the screen

One line scrolls off the top of the screen. Before clearing scrollback, scrolling up shows it again. After clearing scrollback, the same scroll leaves the current page in place.

**What you should see:** LIVE and GUARD stay on the screen after the clear. The caption shows the text pasted from the first row after scrolling up: LIVE, not the OLD line that was there before the clear.

![Clearing scrollback without clearing the screen on Genuine VT100 firmware (emulated) (test saved-line-cleared)](../media/dd/dd049e4b4ab10da4306f6032b871d831ec2c3087d714deed3e2d90943a9f7299.png)

![Clearing scrollback without clearing the screen on Genuine VT100 firmware (emulated) (test demo)](../media/54/54af3223f744e34bab1c93320558df8c7d992e053fc8f5ffa4e25670c6bfe492.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *saved-line-cleared*: this could not be checked
- Test *demo*: this could not be checked

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-alt-screen/alt-screen/ed-three-erases-saved-lines/README.md)

<sub>`xterm-alt-screen/alt-screen/ed-three-erases-saved-lines` · status draft · tests `xterm-alt-screen/alt-screen/ed-three-erases-saved-lines#saved-line-cleared` ❔, `xterm-alt-screen/alt-screen/ed-three-erases-saved-lines#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T154008Z-8ffb`, single session with resets between cases, recorded 2026-12-19T15:40:08Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Note from test `xterm-alt-screen/alt-screen/ed-three-erases-saved-lines#saved-line-cleared`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `xterm-alt-screen/alt-screen/ed-three-erases-saved-lines#demo`: No corresponding key on the admitted VT100 simulator keyboard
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
| xterm-alt-screen | — (0/5, n<10) | 83.3% (5/6) | 6 | 0 | 5 | 0 | 0 | 1 | 0 | 0 |
| xterm-alt-screen (own) | — (0/5, n<10) | 83.3% (5/6) | 6 | 0 | 5 | 0 | 0 | 1 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-alt-screen | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-alt-screen (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-19T154008Z-8ffb`: single session with resets between cases · no level limit · 4 behaviours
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
- Run `2026-12-19T143815Z-b986`: single session with resets between cases · no level limit · 3 behaviours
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
