# How libghostty-vt, Ghostty's terminal library (no window) did against XTerm keyboard encoding extensions (modifyOtherKeys, formatOtherKeys, PC-style keys)

The terminal-emulation library from the Ghostty project, driven directly by ttest with no window and no tty. It is not the Ghostty application, so these results say nothing about Ghostty itself. Its pictures are drawn by ttest from the library's screen contents, not screenshots.

The newest results recorded outcomes for 5 behaviours: 3 fail, 1 unsupported, 1 unobservable. Of the unobservable ones: 1 cannot be checked here.

<sub>Verification of the rules themselves: 3 verified; 2 awaiting re-verification.</sub>

<sub>ttest scorecard · terminal `ghostty-vt` 0.1.0-unstable-2026-08-06 · standard `xterm-modified-keys`</sub>

This card covers all 5 behaviours in [XTerm keyboard encoding extensions (modifyOtherKeys, formatOtherKeys, PC-style keys)](../../library/README.md#xterm-modified-keys).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [Spelling out Control-1](#xterm-modified-keys-encoding-modify-other-keys-level-one) | The program selects xterm keyboard level 1 and its usual report format. |
| ❌ fail | [Telling Control-Space apart from a zero byte](#xterm-modified-keys-encoding-modify-other-keys-level-two) | The program selects xterm keyboard level 2 and its usual report format. |
| ❌ fail | [Changing the spelling of Control-1](#xterm-modified-keys-encoding-format-other-keys-selects-csi-u) | The program selects xterm keyboard level 1 and its alternate report format. |
| 🚫 unsupported | [Asking the keyboard to report Ctrl and Alt combinations in full](#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) | Ordinarily a terminal cannot tell a program about some key combinations, such as Ctrl together with a digit or Ctrl+Shift+a letter. |
| – cannot be checked here | [Asking for the keyboard setting through the general settings report](#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) | Besides its own question for the extended keyboard setting, xterm also answers it through the general "report a setting" mechanism that DEC terminals use for their own settings.<br>*This version does not implement the xterm keyboard-setting selector. It answered the delivery check; this says nothing about other settings or keyboard input.* |

<a id="xterm-modified-keys-encoding-modify-other-keys-level-one"></a>

## ❌ Spelling out Control-1

The program selects xterm keyboard level 1 and its usual report format. Holding Control while tapping 1 sends a report containing 49 for the digit and 5 for Control. Holding Control while tapping Space still sends its familiar invisible zero byte, shown as 0x00. The two comparisons demonstrate which combinations level 1 changes. This is xterm modifyOtherKeys, not the kitty keyboard protocol.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Spelling out Control-1 on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T211230Z-57e5/run.lisp.evidence/xterm-modified-keys/encoding/modify-other-keys-level-one--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 62
+--------------------------------------------------------------------------------+
|Spelling out Control-1                                                          |
|                                                                                |
|Gesture: Tap Control-1                                                          |
|Expected escaped bytes: ESC [ 2 7 ; 5 ; 4 9 ~                                   |
|                                                                                |
|Observed escaped bytes: 1 (fail)                                                |
|                                                                                |
|                                                                                |
|Gesture: Tap Control-Space (familiar zero-byte alias)                           |
|Expected escaped bytes: 0x00                                                    |
|                                                                                |
|Observed escaped bytes: (not checked: an earlier step failed)                   |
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

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 2 7 ; 5 ; 4 9 ~`; it sent `1`
- Test *demo*: expected the terminal to send `ESC [ 2 7 ; 5 ; 4 9 ~`; it sent `1`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-modified-keys/encoding/modify-other-keys-level-one/README.md)

<sub>`xterm-modified-keys/encoding/modify-other-keys-level-one` · status verified · tests `xterm-modified-keys/encoding/modify-other-keys-level-one#scored` ❌, `xterm-modified-keys/encoding/modify-other-keys-level-one#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T211230Z-57e5`, reference run, recorded 2026-11-20T21:12:30Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Exact check for test `xterm-modified-keys/encoding/modify-other-keys-level-one#scored`: expected `(:INPUT (:BYTES 27 91 50 55 59 53 59 52 57 126))`; input bytes `1 (fail) [hex: 31] (gui)`
- Exact check for test `xterm-modified-keys/encoding/modify-other-keys-level-one#demo`: expected `(:INPUT (:BYTES 27 91 50 55 59 53 59 52 57 126))`; input bytes `1 (fail) [hex: 31] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-modified-keys-encoding-modify-other-keys-level-two"></a>

## ❌ Telling Control-Space apart from a zero byte

The program selects xterm keyboard level 2 and its usual report format. Holding Control while tapping Space now sends a report containing 32 for Space and 5 for Control, instead of its usual invisible zero byte. The screen compares that report with the bytes actually received. This is xterm modifyOtherKeys, not the kitty keyboard protocol.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Telling Control-Space apart from a zero byte on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T211230Z-57e5/run.lisp.evidence/xterm-modified-keys/encoding/modify-other-keys-level-two--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 6, column 36
+--------------------------------------------------------------------------------+
|Telling Control-Space apart from a zero byte                                    |
|                                                                                |
|Gesture: Tap Control-Space                                                      |
|Expected escaped bytes: ESC [ 2 7 ; 5 ; 3 2 ~                                   |
|                                                                                |
|Observed escaped bytes: 0x00 (fail)                                             |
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

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 2 7 ; 5 ; 3 2 ~`; it sent `0x00`
- Test *demo*: expected the terminal to send `ESC [ 2 7 ; 5 ; 3 2 ~`; it sent `0x00`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-modified-keys/encoding/modify-other-keys-level-two/README.md)

<sub>`xterm-modified-keys/encoding/modify-other-keys-level-two` · status verified · tests `xterm-modified-keys/encoding/modify-other-keys-level-two#scored` ❌, `xterm-modified-keys/encoding/modify-other-keys-level-two#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T211230Z-57e5`, reference run, recorded 2026-11-20T21:12:30Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Exact check for test `xterm-modified-keys/encoding/modify-other-keys-level-two#scored`: expected `(:INPUT (:BYTES 27 91 50 55 59 53 59 51 50 126))`; input bytes `0x00 (fail) [hex: 00] (gui)`
- Exact check for test `xterm-modified-keys/encoding/modify-other-keys-level-two#demo`: expected `(:INPUT (:BYTES 27 91 50 55 59 53 59 51 50 126))`; input bytes `0x00 (fail) [hex: 00] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-modified-keys-encoding-format-other-keys-selects-csi-u"></a>

## ❌ Changing the spelling of Control-1

The program selects xterm keyboard level 1 and its alternate report format. Holding Control while tapping 1 sends a report containing 49 for the digit, then 5 for Control, ending in lowercase u. The screen compares that spelling with the bytes actually received. This is xterm formatOtherKeys, not the kitty keyboard protocol.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Changing the spelling of Control-1 on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T211230Z-57e5/run.lisp.evidence/xterm-modified-keys/encoding/format-other-keys-selects-csi-u--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 6, column 33
+--------------------------------------------------------------------------------+
|Changing the spelling of Control-1                                              |
|                                                                                |
|Gesture: Tap Control-1                                                          |
|Expected escaped bytes: ESC [ 4 9 ; 5 u                                         |
|                                                                                |
|Observed escaped bytes: 1 (fail)                                                |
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

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 4 9 ; 5 u`; it sent `1`
- Test *demo*: expected the terminal to send `ESC [ 4 9 ; 5 u`; it sent `1`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-modified-keys/encoding/format-other-keys-selects-csi-u/README.md)

<sub>`xterm-modified-keys/encoding/format-other-keys-selects-csi-u` · status verified · tests `xterm-modified-keys/encoding/format-other-keys-selects-csi-u#scored` ❌, `xterm-modified-keys/encoding/format-other-keys-selects-csi-u#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T211230Z-57e5`, reference run, recorded 2026-11-20T21:12:30Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Exact check for test `xterm-modified-keys/encoding/format-other-keys-selects-csi-u#scored`: expected `(:INPUT (:BYTES 27 91 52 57 59 53 117))`; input bytes `1 (fail) [hex: 31] (gui)`
- Exact check for test `xterm-modified-keys/encoding/format-other-keys-selects-csi-u#demo`: expected `(:INPUT (:BYTES 27 91 52 57 59 53 117))`; input bytes `1 (fail) [hex: 31] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys"></a>

## 🚫 Asking the keyboard to report Ctrl and Alt combinations in full

Ordinarily a terminal cannot tell a program about some key combinations, such as Ctrl together with a digit or Ctrl+Shift+a letter. A program like an editor can switch on an extended keyboard setting that spells such combinations out, ask the terminal whether the setting is on, and switch it back to the default when it exits.

**What you should see:** The extended keyboard setting (number 4) was set to level 2 and the terminal was asked for it: the first "Terminal answered:" line must read ESC \[ &gt; 4 ; 2 m. Then the setting was returned to its default and asked for again: the second line must read ESC \[ &gt; 4 ; 0 m. Each must match the "Correct answer:" line above it. A 0 in the first answer means the setting was ignored; "(no answer)" means the terminal cannot report it.

![Asking the keyboard to report Ctrl and Alt combinations in full on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T211230Z-57e5/run.lisp.evidence/xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 9, column 59
+--------------------------------------------------------------------------------+
|Asking the keyboard to report Ctrl and Alt combinations in full                 |
|                                                                                |
|The extended keyboard setting (number 4) was set to level 2. Asked for it:      |
|Correct answer:      ESC [ > 4 ; 2 m                                            |
|Terminal answered:   (no answer)                                                |
|                                                                                |
|Then it was returned to its default (level 0). Asked for it again:              |
|Correct answer:      ESC [ > 4 ; 0 m                                            |
|Terminal answered:   (not checked: an earlier step failed)                      |
|                                                                                |
|Each pair of lines should match.                                                |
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

**What went wrong**

- Test *set-and-query*: the terminal did not answer at all, so it does not support this
- Test *reset-to-initial*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys/README.md)

<sub>`xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys` · status Awaiting re-verification (recorded: verified) · tests `xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys#set-and-query` 🚫, `xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys#reset-to-initial` 🚫, `xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T211230Z-57e5`, reference run, recorded 2026-11-20T21:12:30Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Note from test `xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys#set-and-query`: no reply before the sentinel
- Note from test `xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys#reset-to-initial`: no reply before the sentinel
- Note from test `xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss"></a>

## – Asking for the keyboard setting through the general settings report

Besides its own question for the extended keyboard setting, xterm also answers it through the general "report a setting" mechanism that DEC terminals use for their own settings. Programs that already use that mechanism can read the keyboard setting the same way.

**What you should see:** The extended keyboard setting (number 4) was set to level 2, then requested through the general settings report. The line "Terminal answered:" must read DECRQSS "&gt;4m" answered "&gt;4;2m" (flag 1), like the line "Correct answer:" above it. "answered nothing" means the terminal does not know this setting; "(no answer)" means it does not answer settings reports at all.

![Asking for the keyboard setting through the general settings report on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T211230Z-57e5/run.lisp.evidence/xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 33
+--------------------------------------------------------------------------------+
|Asking for the keyboard setting through the general settings report             |
|                                                                                |
|The extended keyboard setting (number 4) was set to level 2 and then            |
|requested through the general settings report.                                  |
|                                                                                |
|Correct answer:      DECRQSS ">4m" answered ">4;2m" (flag 1)                    |
|Terminal answered:   (no answer)                                                |
|                                                                                |
|"answered nothing" means the terminal does not know this setting.               |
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

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *reported*: This version does not implement the xterm keyboard-setting selector. It answered the delivery check; this says nothing about other settings or keyboard input.
- Test *demo*: This version does not implement the xterm keyboard-setting selector. It answered the delivery check; this says nothing about other settings or keyboard input.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss/README.md)

<sub>`xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss` · status Awaiting re-verification (recorded: verified) · tests `xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss#reported` –, `xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss#demo` –</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T211230Z-57e5`, reference run, recorded 2026-11-20T21:12:30Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Note from test `xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss#reported`: DECRQSS not answered
- Note from test `xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss#demo`: DECRQSS not answered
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
| xterm-modified-keys | — (0/4, n<10) | 80% (4/5) | 5 | 0 | 3 | 0 | 1 | 1 | 0 | 0 |
| xterm-modified-keys (own) | — (0/4, n<10) | 80% (4/5) | 5 | 0 | 3 | 0 | 1 | 1 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-modified-keys | — (0/3, n<10) | 100% (3/3) | 3 | 0 | 3 | 0 | 0 | 0 | 0 | 0 |
| xterm-modified-keys (own) | — (0/3, n<10) | 100% (3/3) | 3 | 0 | 3 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-11-20T211230Z-57e5`: reference run · no level limit · 5 behaviours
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
