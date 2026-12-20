# How foot on an isolated Wayland display did against XTerm alternate screen buffer (47, 1046-1049, ED 3)

foot running in a private headless sway display, with an 80-column, 24-row text area and fixed DejaVu Sans Mono fonts. Keys and primary-selection paste are delivered through Wayland; screenshots show the text area without window borders.

The newest results recorded outcomes for 6 behaviours: 6 pass.

<sub>Verification of the rules themselves: 5 awaiting re-verification; 1 draft.</sub>

<sub>ttest scorecard · terminal `foot` 1.28.0 · standard `xterm-alt-screen`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 6 behaviours in [XTerm alternate screen buffer (47, 1046-1049, ED 3)](../../library/README.md#xterm-alt-screen).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Coming back from a full-screen program with the cursor where it was](#xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor) | Full-screen programs such as editors and pagers switch to a separate, second screen while they run and switch back when they exit. |
| ✅ pass | [A full-screen program starts on an empty second screen](#xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry) | When a full-screen program switches to the second screen, that screen is wiped first. |
| ✅ pass | [The shell's text comes back after a full-screen program exits](#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) | While a full-screen program such as an editor runs on the second screen, the shell's text is kept safe on the first. |
| ✅ pass | [Leaving the second screen wipes it behind you](#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) | One of the ways to switch to the second screen wipes it on the way out. |
| ✅ pass | [Remembering the cursor position with the screen-switching codes](#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) | Some terminal descriptions save and restore the cursor with the same family of codes that switch screens, but without switching. |
| ✅ pass | [Clearing scrollback without clearing the screen](#xterm-alt-screen-alt-screen-ed-three-erases-saved-lines) | One line scrolls off the top of the screen. |

<a id="xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor"></a>

## ✅ Coming back from a full-screen program with the cursor where it was

Full-screen programs such as editors and pagers switch to a separate, second screen while they run and switch back when they exit. The switch remembers where the cursor was, so after the program quits the cursor is back at the end of the shell's text, ready for the next command.

**What you should see:** The cursor was put between the brackets on row 8, then the terminal switched to the second screen, moved the cursor elsewhere and switched back. The cursor must be resting between the brackets again, and all the text must be on screen as it was drawn. A cursor somewhere else means the position was not remembered.

![Coming back from a full-screen program with the cursor where it was on foot on an isolated Wayland display (test demo)](../media/7c/7cce9ce232bf51c09d11035d2e7c42494564a2f9db55188b7543a91fd70008f7.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor/README.md)

<sub>`xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor` · status Awaiting re-verification (recorded: verified) · tests `xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor#cursor-returns` ✅, `xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110344Z-c033`, single session with resets between cases, recorded 2026-12-19T11:03:44Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment cc8427e49ac9a924c1938f898eba4b2bc82837b891f3a45ee71159a35ca30b69.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry"></a>

## ✅ A full-screen program starts on an empty second screen

When a full-screen program switches to the second screen, that screen is wiped first. The program starts from a blank page instead of seeing leftovers from the last program that used the second screen, and the shell's text stays safe on the first screen.

**What you should see:** The picture shows the second screen. Only the title and the explanation are on it; rows 6 and 8 are empty. Text there was written earlier on the second screen (row 6) and on the first screen (row 8) and says what went wrong if it is visible: row 6 means the second screen was not wiped, row 8 means the terminal did not switch screens at all.

![A full-screen program starts on an empty second screen on foot on an isolated Wayland display (test demo)](../media/7e/7e4c0c82f4ddcac7c5be3457054bfa8f821957239683c066ad18d2b865d553e5.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry/README.md)

<sub>`xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry` · status Awaiting re-verification (recorded: verified) · tests `xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry#stale-text-cleared` ✅, `xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T123708Z-f463`, single session with resets between cases, recorded 2026-12-19T12:37:08Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment ebd87224ef2d4f3bbb482ce0bd836d867c569db7a1f215953c64bd19de84c5cb.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit"></a>

## ✅ The shell's text comes back after a full-screen program exits

While a full-screen program such as an editor runs on the second screen, the shell's text is kept safe on the first. When the program exits, the terminal switches back and the shell's earlier output reappears exactly as it was, instead of the editor's last screen.

**What you should see:** Row 6 reads "Normal screen text: this line must be back after the switch." The terminal switched to the second screen, filled rows 6 to 10 with a warning there, and switched back, so no warning about the second screen is visible. A visible warning means the terminal did not switch back, or never had a second screen and wrote over the first.

![The shell's text comes back after a full-screen program exits on foot on an isolated Wayland display (test demo)](../media/2f/2f7db0dca8683c1bcc3138905642173426e9fb798c302a7ca377e6e25ba55153.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit/README.md)

<sub>`xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit` · status Awaiting re-verification (recorded: verified) · tests `xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit#contents-return` ✅, `xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit#demo` ✅, `xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit#mode-reported` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T123708Z-f463`, single session with resets between cases, recorded 2026-12-19T12:37:08Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment ebd87224ef2d4f3bbb482ce0bd836d867c569db7a1f215953c64bd19de84c5cb.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit"></a>

## ✅ Leaving the second screen wipes it behind you

One of the ways to switch to the second screen wipes it on the way out. Whatever a program left there is gone, so the next program that shows the second screen without wiping it first does not reveal the last program's text.

**What you should see:** The picture shows the second screen. A line was written on row 8 of the second screen and the terminal then left it with the wiping switch; now the second screen is shown again without wiping. Only the title and explanation should be visible: if row 8 says "If you can read this line, leaving the second screen did not wipe it", the wipe did not happen.

![Leaving the second screen wipes it behind you on foot on an isolated Wayland display (test demo)](../media/c6/c685b2ac40dc2e0e107768a8414dffe41fc31bd75c0d37ba270085ea40986930.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit/README.md)

<sub>`xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit` · status Awaiting re-verification (recorded: verified) · tests `xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit#left-empty` ✅, `xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T123708Z-f463`, single session with resets between cases, recorded 2026-12-19T12:37:08Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment ebd87224ef2d4f3bbb482ce0bd836d867c569db7a1f215953c64bd19de84c5cb.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor"></a>

## ✅ Remembering the cursor position with the screen-switching codes

Some terminal descriptions save and restore the cursor with the same family of codes that switch screens, but without switching. The terminal remembers where the cursor was and puts it back when told, so a program can draw elsewhere and return.

**What you should see:** The cursor was put between the brackets on row 8 and its position remembered; it was then moved elsewhere and told to return. The cursor must be resting between the brackets. A cursor somewhere else means the position was not remembered or not restored.

![Remembering the cursor position with the screen-switching codes on foot on an isolated Wayland display (test demo)](../media/98/9825d38ab248b6e5341596103b015503c50c2578c85ca36f6f57fbdad2022a34.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor/README.md)

<sub>`xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor` · status Awaiting re-verification (recorded: verified) · tests `xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor#cursor-returns` ✅, `xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110344Z-c033`, single session with resets between cases, recorded 2026-12-19T11:03:44Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment cc8427e49ac9a924c1938f898eba4b2bc82837b891f3a45ee71159a35ca30b69.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-alt-screen-alt-screen-ed-three-erases-saved-lines"></a>

## ✅ Clearing scrollback without clearing the screen

One line scrolls off the top of the screen. Before clearing scrollback, scrolling up shows it again. After clearing scrollback, the same scroll leaves the current page in place.

**What you should see:** LIVE and GUARD stay on the screen after the clear. The caption shows the text pasted from the first row after scrolling up: LIVE, not the OLD line that was there before the clear.

![Clearing scrollback without clearing the screen on foot on an isolated Wayland display (test saved-line-cleared)](../media/e5/e5e4bd02f53be58941b69b89c537b5ab7c6b0b25c70ccd0607db0fc8b539664b.png)

![Clearing scrollback without clearing the screen on foot on an isolated Wayland display (test demo)](../media/b8/b8f3ac957611b9b3c7be41be9094a336fe118072d63ee3faf4bd51886f73456c.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-alt-screen/alt-screen/ed-three-erases-saved-lines/README.md)

<sub>`xterm-alt-screen/alt-screen/ed-three-erases-saved-lines` · status draft · tests `xterm-alt-screen/alt-screen/ed-three-erases-saved-lines#saved-line-cleared` ✅, `xterm-alt-screen/alt-screen/ed-three-erases-saved-lines#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110344Z-c033`, single session with resets between cases, recorded 2026-12-19T11:03:44Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment cc8427e49ac9a924c1938f898eba4b2bc82837b891f3a45ee71159a35ca30b69.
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
| xterm-alt-screen | — (6/6, n<10) | 100% (6/6) | 6 | 6 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-alt-screen (own) | — (6/6, n<10) | 100% (6/6) | 6 | 6 | 0 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-alt-screen | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-alt-screen (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-19T123708Z-f463`: single session with resets between cases · no level limit · 3 behaviours
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- terminal's own plain text copy: `:foot`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- For text checks, Foot sends the visible screen through pipe-visible to a private file. Before each test ttest checks a fresh marker, the right edge and the cleared screen. This reader covers 24 rows and cannot verify cell attributes.
- Run `2026-12-19T110344Z-c033`: single session with resets between cases · no level limit · 4 behaviours
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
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
