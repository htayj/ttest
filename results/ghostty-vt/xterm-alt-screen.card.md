# How libghostty-vt, Ghostty's terminal library (no window) did against XTerm alternate screen buffer (47, 1046-1049, ED 3)

The terminal-emulation library from the Ghostty project, driven directly by ttest with no window and no tty. It is not the Ghostty application, so these results say nothing about Ghostty itself. Its pictures are drawn by ttest from the library's screen contents, not screenshots.

The newest results recorded outcomes for 5 behaviours: 5 pass.

<sub>Verification of the rules themselves: 5 awaiting re-verification.</sub>

<sub>ttest scorecard · terminal `ghostty-vt` 0.1.0-unstable-2026-08-06 · standard `xterm-alt-screen`</sub>

This card covers 5 of the 6 behaviours in [XTerm alternate screen buffer (47, 1046-1049, ED 3)](../../library/README.md#xterm-alt-screen). The other one has not been run on libghostty-vt, Ghostty's terminal library (no window) for this card.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Coming back from a full-screen program with the cursor where it was](#xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor) | Full-screen programs such as editors and pagers switch to a separate, second screen while they run and switch back when they exit. |
| ✅ pass | [A full-screen program starts on an empty second screen](#xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry) | When a full-screen program switches to the second screen, that screen is wiped first. |
| ✅ pass | [The shell's text comes back after a full-screen program exits](#xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit) | While a full-screen program such as an editor runs on the second screen, the shell's text is kept safe on the first. |
| ✅ pass | [Leaving the second screen wipes it behind you](#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) | One of the ways to switch to the second screen wipes it on the way out. |
| ✅ pass | [Remembering the cursor position with the screen-switching codes](#xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor) | Some terminal descriptions save and restore the cursor with the same family of codes that switch screens, but without switching. |

<a id="xterm-alt-screen-alt-screen-1049-saves-and-restores-cursor"></a>

## ✅ Coming back from a full-screen program with the cursor where it was

Full-screen programs such as editors and pagers switch to a separate, second screen while they run and switch back when they exit. The switch remembers where the cursor was, so after the program quits the cursor is back at the end of the shell's text, ready for the next command.

**What you should see:** The cursor was put between the brackets on row 8, then the terminal switched to the second screen, moved the cursor elsewhere and switched back. The cursor must be resting between the brackets again, and all the text must be on screen as it was drawn. A cursor somewhere else means the position was not remembered.

![Coming back from a full-screen program with the cursor where it was on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T210218Z-0ea0/run.lisp.evidence/xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 8, column 49
+--------------------------------------------------------------------------------+
|Coming back from a full-screen program with the cursor where it was             |
|                                                                                |
|The cursor was put between the brackets below, then the terminal switched       |
|to its second screen, moved the cursor away there, and switched back.           |
|                                                                                |
|If the position was remembered the cursor rests in the brackets again.          |
|                                                                                |
|The cursor should rest between these brackets: [ ]                              |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor/README.md)

<sub>`xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor` · status Awaiting re-verification (recorded: verified) · tests `xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor#cursor-returns` ✅, `xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T210218Z-0ea0`, reference run, recorded 2026-11-20T21:02:18Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-alt-screen-alt-screen-1049-clears-alternate-screen-on-entry"></a>

## ✅ A full-screen program starts on an empty second screen

When a full-screen program switches to the second screen, that screen is wiped first. The program starts from a blank page instead of seeing leftovers from the last program that used the second screen, and the shell's text stays safe on the first screen.

**What you should see:** The picture shows the second screen. Only the title and the explanation are on it; rows 6 and 8 are empty. Text there was written earlier on the second screen (row 6) and on the first screen (row 8) and says what went wrong if it is visible: row 6 means the second screen was not wiped, row 8 means the terminal did not switch screens at all.

![A full-screen program starts on an empty second screen on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T210218Z-0ea0/run.lisp.evidence/xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 4, column 39
+--------------------------------------------------------------------------------+
|A full-screen program starts on an empty second screen                          |
|                                                                                |
|This is the second screen. It was wiped when the terminal switched to it,       |
|so rows 6 and 8 below should be empty.                                          |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry/README.md)

<sub>`xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry` · status Awaiting re-verification (recorded: verified) · tests `xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry#stale-text-cleared` ✅, `xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T210218Z-0ea0`, reference run, recorded 2026-11-20T21:02:18Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-alt-screen-alt-screen-1049-restores-normal-screen-on-exit"></a>

## ✅ The shell's text comes back after a full-screen program exits

While a full-screen program such as an editor runs on the second screen, the shell's text is kept safe on the first. When the program exits, the terminal switches back and the shell's earlier output reappears exactly as it was, instead of the editor's last screen.

**What you should see:** Row 6 reads "Normal screen text: this line must be back after the switch." The terminal switched to the second screen, filled rows 6 to 10 with a warning there, and switched back, so no warning about the second screen is visible. A visible warning means the terminal did not switch back, or never had a second screen and wrote over the first.

![The shell's text comes back after a full-screen program exits on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T210218Z-0ea0/run.lisp.evidence/xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 1
+--------------------------------------------------------------------------------+
|The shell's text comes back after a full-screen program exits                   |
|                                                                                |
|The terminal switched to its second screen, wrote a warning over rows 6 to 10   |
|there, and switched back. No warning should be visible.                         |
|                                                                                |
|Normal screen text: this line must be back after the switch.                    |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit/README.md)

<sub>`xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit` · status Awaiting re-verification (recorded: verified) · tests `xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit#contents-return` ✅, `xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit#mode-reported` ✅, `xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T210218Z-0ea0`, reference run, recorded 2026-11-20T21:02:18Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit"></a>

## ✅ Leaving the second screen wipes it behind you

One of the ways to switch to the second screen wipes it on the way out. Whatever a program left there is gone, so the next program that shows the second screen without wiping it first does not reveal the last program's text.

**What you should see:** The picture shows the second screen. A line was written on row 8 of the second screen and the terminal then left it with the wiping switch; now the second screen is shown again without wiping. Only the title and explanation should be visible: if row 8 says "If you can read this line, leaving the second screen did not wipe it", the wipe did not happen.

![Leaving the second screen wipes it behind you on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T210218Z-0ea0/run.lisp.evidence/xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 5, column 48
+--------------------------------------------------------------------------------+
|Leaving the second screen wipes it behind you                                   |
|                                                                                |
|This is the second screen, shown again without wiping it. A line was            |
|written on row 8 before the terminal left it the last time, and leaving         |
|should have wiped it, so row 8 should be empty.                                 |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit/README.md)

<sub>`xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit` · status Awaiting re-verification (recorded: verified) · tests `xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit#left-empty` ✅, `xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T210218Z-0ea0`, reference run, recorded 2026-11-20T21:02:18Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-alt-screen-alt-screen-1048-saves-and-restores-cursor"></a>

## ✅ Remembering the cursor position with the screen-switching codes

Some terminal descriptions save and restore the cursor with the same family of codes that switch screens, but without switching. The terminal remembers where the cursor was and puts it back when told, so a program can draw elsewhere and return.

**What you should see:** The cursor was put between the brackets on row 8 and its position remembered; it was then moved elsewhere and told to return. The cursor must be resting between the brackets. A cursor somewhere else means the position was not remembered or not restored.

![Remembering the cursor position with the screen-switching codes on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T210218Z-0ea0/run.lisp.evidence/xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 8, column 49
+--------------------------------------------------------------------------------+
|Remembering the cursor position with the screen-switching codes                 |
|                                                                                |
|The cursor was put between the brackets below and its position saved,           |
|then it was moved away and told to return.                                      |
|                                                                                |
|If the position was remembered the cursor rests in the brackets again.          |
|                                                                                |
|The cursor should rest between these brackets: [ ]                              |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor/README.md)

<sub>`xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor` · status Awaiting re-verification (recorded: verified) · tests `xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor#cursor-returns` ✅, `xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T210218Z-0ea0`, reference run, recorded 2026-11-20T21:02:18Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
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
| xterm-alt-screen | — (5/5, n<10) | 100% (5/5) | 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-alt-screen (own) | — (5/5, n<10) | 100% (5/5) | 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-alt-screen | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-alt-screen (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-11-20T210218Z-0ea0`: reference run · no level limit · 5 behaviours
- device attributes (DA1): `?62;22c`
- secondary device attributes (DA2): `>1;0;0c`
- version (XTVERSION): `libghostty`
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- ttest reads the screen contents straight from the terminal library, so screen-content checks need no report from the terminal.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.

</details>
