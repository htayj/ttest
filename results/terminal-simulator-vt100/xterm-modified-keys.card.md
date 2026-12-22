# How Genuine VT100 firmware (emulated) did against XTerm keyboard encoding extensions (modifyOtherKeys, formatOtherKeys, PC-style keys)

terminal-simulator running DEC's original VT100 firmware on an emulated VT100 board, a base VT100 without the Advanced Video Option. It is an emulator, not the physical terminal, and its picture comes through a CRT effect, so it is slightly curved and glows. ttest uses it only as the original to compare with, never scores it as a product.

The newest results recorded outcomes for 5 behaviours: 3 fail, 1 unsupported, 1 unobservable. Of the unobservable ones: 1 not checked yet.

<sub>Verification of the rules themselves: 3 verified; 2 awaiting re-verification.</sub>

<sub>ttest scorecard · terminal `terminal-simulator-vt100` 0-unstable-2024-03-03 · standard `xterm-modified-keys`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 5 behaviours in [XTerm keyboard encoding extensions (modifyOtherKeys, formatOtherKeys, PC-style keys)](../../library/README.md#xterm-modified-keys).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [Spelling out Control-1](#xterm-modified-keys-encoding-modify-other-keys-level-one) | The program selects xterm keyboard level 1 and its usual report format. |
| ❌ fail | [Telling Control-Space apart from a zero byte](#xterm-modified-keys-encoding-modify-other-keys-level-two) | The program selects xterm keyboard level 2 and its usual report format. |
| ❌ fail | [Changing the spelling of Control-1](#xterm-modified-keys-encoding-format-other-keys-selects-csi-u) | The program selects xterm keyboard level 1 and its alternate report format. |
| 🚫 unsupported | [Asking the keyboard to report Ctrl and Alt combinations in full](#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) | Ordinarily a terminal cannot tell a program about some key combinations, such as Ctrl together with a digit or Ctrl+Shift+a letter. |
| ❔ not checked yet | [Asking for the keyboard setting through the general settings report](#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) | Besides its own question for the extended keyboard setting, xterm also answers it through the general "report a setting" mechanism that DEC terminals use for their own settings.<br>*The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.* |

<a id="xterm-modified-keys-encoding-modify-other-keys-level-one"></a>

## ❌ Spelling out Control-1

The program selects xterm keyboard level 1 and its usual report format. Holding Control while tapping 1 sends a report containing 49 for the digit and 5 for Control. Holding Control while tapping Space still sends its familiar invisible zero byte, shown as 0x00. The two comparisons demonstrate which combinations level 1 changes. This is xterm modifyOtherKeys, not the kitty keyboard protocol.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Spelling out Control-1 on Genuine VT100 firmware (emulated) (test demo)](../media/66/66b3b79f2ca30d3673106de1e02effd7a8670ab3a4d2d334f9039b6bccc576e9.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 2 7 ; 5 ; 4 9 ~`; it sent nothing
- Test *demo*: expected the terminal to send `ESC [ 2 7 ; 5 ; 4 9 ~`; it sent nothing

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-modified-keys/encoding/modify-other-keys-level-one/README.md)

<sub>`xterm-modified-keys/encoding/modify-other-keys-level-one` · status verified · tests `xterm-modified-keys/encoding/modify-other-keys-level-one#scored` ❌, `xterm-modified-keys/encoding/modify-other-keys-level-one#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T143640Z-8c29`, single session with resets between cases, recorded 2026-12-19T14:36:40Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Exact check for test `xterm-modified-keys/encoding/modify-other-keys-level-one#scored`: expected `(:INPUT (:BYTES 27 91 50 55 59 53 59 52 57 126))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `xterm-modified-keys/encoding/modify-other-keys-level-one#demo`: expected `(:INPUT (:BYTES 27 91 50 55 59 53 59 52 57 126))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-modified-keys-encoding-modify-other-keys-level-two"></a>

## ❌ Telling Control-Space apart from a zero byte

The program selects xterm keyboard level 2 and its usual report format. Holding Control while tapping Space now sends a report containing 32 for Space and 5 for Control, instead of its usual invisible zero byte. The screen compares that report with the bytes actually received. This is xterm modifyOtherKeys, not the kitty keyboard protocol.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Telling Control-Space apart from a zero byte on Genuine VT100 firmware (emulated) (test demo)](../media/8d/8dd6e6d88237eb3d02974011fbe5082c7a0f0ee441cadd8e4a81d784d05e0c64.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 2 7 ; 5 ; 3 2 ~`; it sent `0x00`
- Test *demo*: expected the terminal to send `ESC [ 2 7 ; 5 ; 3 2 ~`; it sent `0x00`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-modified-keys/encoding/modify-other-keys-level-two/README.md)

<sub>`xterm-modified-keys/encoding/modify-other-keys-level-two` · status verified · tests `xterm-modified-keys/encoding/modify-other-keys-level-two#scored` ❌, `xterm-modified-keys/encoding/modify-other-keys-level-two#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T143640Z-8c29`, single session with resets between cases, recorded 2026-12-19T14:36:40Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Exact check for test `xterm-modified-keys/encoding/modify-other-keys-level-two#scored`: expected `(:INPUT (:BYTES 27 91 50 55 59 53 59 51 50 126))`; input bytes `0x00 (fail) [hex: 00] (gui)`
- Exact check for test `xterm-modified-keys/encoding/modify-other-keys-level-two#demo`: expected `(:INPUT (:BYTES 27 91 50 55 59 53 59 51 50 126))`; input bytes `0x00 (fail) [hex: 00] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-modified-keys-encoding-format-other-keys-selects-csi-u"></a>

## ❌ Changing the spelling of Control-1

The program selects xterm keyboard level 1 and its alternate report format. Holding Control while tapping 1 sends a report containing 49 for the digit, then 5 for Control, ending in lowercase u. The screen compares that spelling with the bytes actually received. This is xterm formatOtherKeys, not the kitty keyboard protocol.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Changing the spelling of Control-1 on Genuine VT100 firmware (emulated) (test demo)](../media/96/967da2469c2c2c0072d29fac96d06cc03daa8d58b60af777faa61861fa1e29b5.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 4 9 ; 5 u`; it sent nothing
- Test *demo*: expected the terminal to send `ESC [ 4 9 ; 5 u`; it sent nothing

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-modified-keys/encoding/format-other-keys-selects-csi-u/README.md)

<sub>`xterm-modified-keys/encoding/format-other-keys-selects-csi-u` · status verified · tests `xterm-modified-keys/encoding/format-other-keys-selects-csi-u#scored` ❌, `xterm-modified-keys/encoding/format-other-keys-selects-csi-u#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T143640Z-8c29`, single session with resets between cases, recorded 2026-12-19T14:36:40Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Exact check for test `xterm-modified-keys/encoding/format-other-keys-selects-csi-u#scored`: expected `(:INPUT (:BYTES 27 91 52 57 59 53 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `xterm-modified-keys/encoding/format-other-keys-selects-csi-u#demo`: expected `(:INPUT (:BYTES 27 91 52 57 59 53 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys"></a>

## 🚫 Asking the keyboard to report Ctrl and Alt combinations in full

Ordinarily a terminal cannot tell a program about some key combinations, such as Ctrl together with a digit or Ctrl+Shift+a letter. A program like an editor can switch on an extended keyboard setting that spells such combinations out, ask the terminal whether the setting is on, and switch it back to the default when it exits.

**What you should see:** The extended keyboard setting (number 4) was set to level 2 and the terminal was asked for it: the first "Terminal answered:" line must read ESC \[ &gt; 4 ; 2 m. Then the setting was returned to its default and asked for again: the second line must read ESC \[ &gt; 4 ; 0 m. Each must match the "Correct answer:" line above it. A 0 in the first answer means the setting was ignored; "(no answer)" means the terminal cannot report it.

![Asking the keyboard to report Ctrl and Alt combinations in full on Genuine VT100 firmware (emulated) (test demo)](../media/ee/eefc560def15e06490be8d6b2ca3ce118a2d21f32ca561b8c1ed9abdff4c8476.png)

**What went wrong**

- Test *set-and-query*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *reset-to-initial*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys/README.md)

<sub>`xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys` · status Awaiting re-verification (recorded: verified) · tests `xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys#set-and-query` 🚫, `xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys#reset-to-initial` 🚫, `xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T002422Z-98b8`, single cold capture, recorded 2026-12-20T00:24:22Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.
- Note from test `xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys#set-and-query`: no reply before the sentinel
- Note from test `xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys#reset-to-initial`: no reply before the sentinel
- Note from test `xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss"></a>

## ❔ Asking for the keyboard setting through the general settings report

Besides its own question for the extended keyboard setting, xterm also answers it through the general "report a setting" mechanism that DEC terminals use for their own settings. Programs that already use that mechanism can read the keyboard setting the same way.

**What you should see:** The extended keyboard setting (number 4) was set to level 2, then requested through the general settings report. The line "Terminal answered:" must read DECRQSS "&gt;4m" answered "&gt;4;2m" (flag 1), like the line "Correct answer:" above it. "answered nothing" means the terminal does not know this setting; "(no answer)" means it does not answer settings reports at all.

![Asking for the keyboard setting through the general settings report on Genuine VT100 firmware (emulated) (test demo)](../media/de/de15cba408ce64c3fc76206a64e2adc163159ad825b0d5fd6485f5572058f60e.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *reported*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.
- Test *demo*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss/README.md)

<sub>`xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss` · status Awaiting re-verification (recorded: verified) · tests `xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss#reported` ❔, `xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T191225Z-d6f2`, single cold capture, recorded 2026-12-19T19:12:25Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 6060471867d4b06b65b8725d434b01316f24b9305c0bbd2ec7f812847f75f86f.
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

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-20T002422Z-98b8`: single cold capture · no level limit · 1 behaviour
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
- Run `2026-12-19T191225Z-d6f2`: single cold capture · no level limit · 1 behaviour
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
- Run `2026-12-19T143640Z-8c29`: single session with resets between cases · no level limit · 3 behaviours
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
