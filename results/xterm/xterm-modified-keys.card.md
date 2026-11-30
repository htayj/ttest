# How Native xterm in an isolated X11 window did against XTerm keyboard encoding extensions (modifyOtherKeys, formatOtherKeys, PC-style keys)

Native xterm running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 5 behaviours: 5 pass.

<sub>Verification of the rules themselves: 3 verified; 2 awaiting re-verification.</sub>

<sub>ttest scorecard · terminal `xterm` 412 · standard `xterm-modified-keys`</sub>

Scope: declared claim.

This card covers all 5 behaviours in [XTerm keyboard encoding extensions (modifyOtherKeys, formatOtherKeys, PC-style keys)](../../library/README.md#xterm-modified-keys).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Spelling out Control-1](#xterm-modified-keys-encoding-modify-other-keys-level-one) | The program selects xterm keyboard level 1 and its usual report format. |
| ✅ pass | [Telling Control-Space apart from a zero byte](#xterm-modified-keys-encoding-modify-other-keys-level-two) | The program selects xterm keyboard level 2 and its usual report format. |
| ✅ pass | [Changing the spelling of Control-1](#xterm-modified-keys-encoding-format-other-keys-selects-csi-u) | The program selects xterm keyboard level 1 and its alternate report format. |
| ✅ pass | [Asking the keyboard to report Ctrl and Alt combinations in full](#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) | Ordinarily a terminal cannot tell a program about some key combinations, such as Ctrl together with a digit or Ctrl+Shift+a letter. |
| ✅ pass | [Asking for the keyboard setting through the general settings report](#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) | Besides its own question for the extended keyboard setting, xterm also answers it through the general "report a setting" mechanism that DEC terminals use for their own settings. |

<a id="xterm-modified-keys-encoding-modify-other-keys-level-one"></a>

## ✅ Spelling out Control-1

The program selects xterm keyboard level 1 and its usual report format. Holding Control while tapping 1 sends a report containing 49 for the digit and 5 for Control. Holding Control while tapping Space still sends its familiar invisible zero byte, shown as 0x00. The two comparisons demonstrate which combinations level 1 changes. This is xterm modifyOtherKeys, not the kitty keyboard protocol.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Spelling out Control-1 on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T235942Z-40cc/run.lisp.evidence/2026-11-20T235942Z-40cc/1/2/captures/xterm-modified-keys-encoding-modify-other-keys-level-one--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-modified-keys/encoding/modify-other-keys-level-one/README.md)

<sub>`xterm-modified-keys/encoding/modify-other-keys-level-one` · status verified · tests `xterm-modified-keys/encoding/modify-other-keys-level-one#scored` ✅, `xterm-modified-keys/encoding/modify-other-keys-level-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T235942Z-40cc`, primary cold run of a paired acquisition, recorded 2026-11-20T23:59:42Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-modified-keys-encoding-modify-other-keys-level-two"></a>

## ✅ Telling Control-Space apart from a zero byte

The program selects xterm keyboard level 2 and its usual report format. Holding Control while tapping Space now sends a report containing 32 for Space and 5 for Control, instead of its usual invisible zero byte. The screen compares that report with the bytes actually received. This is xterm modifyOtherKeys, not the kitty keyboard protocol.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Telling Control-Space apart from a zero byte on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T235942Z-40cc/run.lisp.evidence/2026-11-20T235942Z-40cc/1/4/captures/xterm-modified-keys-encoding-modify-other-keys-level-two--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-modified-keys/encoding/modify-other-keys-level-two/README.md)

<sub>`xterm-modified-keys/encoding/modify-other-keys-level-two` · status verified · tests `xterm-modified-keys/encoding/modify-other-keys-level-two#scored` ✅, `xterm-modified-keys/encoding/modify-other-keys-level-two#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T235942Z-40cc`, primary cold run of a paired acquisition, recorded 2026-11-20T23:59:42Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-modified-keys-encoding-format-other-keys-selects-csi-u"></a>

## ✅ Changing the spelling of Control-1

The program selects xterm keyboard level 1 and its alternate report format. Holding Control while tapping 1 sends a report containing 49 for the digit, then 5 for Control, ending in lowercase u. The screen compares that spelling with the bytes actually received. This is xterm formatOtherKeys, not the kitty keyboard protocol.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Changing the spelling of Control-1 on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T235942Z-40cc/run.lisp.evidence/2026-11-20T235942Z-40cc/1/6/captures/xterm-modified-keys-encoding-format-other-keys-selects-csi-u--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-modified-keys/encoding/format-other-keys-selects-csi-u/README.md)

<sub>`xterm-modified-keys/encoding/format-other-keys-selects-csi-u` · status verified · tests `xterm-modified-keys/encoding/format-other-keys-selects-csi-u#scored` ✅, `xterm-modified-keys/encoding/format-other-keys-selects-csi-u#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T235942Z-40cc`, primary cold run of a paired acquisition, recorded 2026-11-20T23:59:42Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys"></a>

## ✅ Asking the keyboard to report Ctrl and Alt combinations in full

Ordinarily a terminal cannot tell a program about some key combinations, such as Ctrl together with a digit or Ctrl+Shift+a letter. A program like an editor can switch on an extended keyboard setting that spells such combinations out, ask the terminal whether the setting is on, and switch it back to the default when it exits.

**What you should see:** The extended keyboard setting (number 4) was set to level 2 and the terminal was asked for it: the first "Terminal answered:" line must read ESC \[ &gt; 4 ; 2 m. Then the setting was returned to its default and asked for again: the second line must read ESC \[ &gt; 4 ; 0 m. Each must match the "Correct answer:" line above it. A 0 in the first answer means the setting was ignored; "(no answer)" means the terminal cannot report it.

![Asking the keyboard to report Ctrl and Alt combinations in full on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T235942Z-40cc/run.lisp.evidence/2026-11-20T235942Z-40cc/1/9/captures/xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys/README.md)

<sub>`xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys` · status Awaiting re-verification (recorded: verified) · tests `xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys#set-and-query` ✅, `xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys#reset-to-initial` ✅, `xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T235942Z-40cc`, primary cold run of a paired acquisition, recorded 2026-11-20T23:59:42Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss"></a>

## ✅ Asking for the keyboard setting through the general settings report

Besides its own question for the extended keyboard setting, xterm also answers it through the general "report a setting" mechanism that DEC terminals use for their own settings. Programs that already use that mechanism can read the keyboard setting the same way.

**What you should see:** The extended keyboard setting (number 4) was set to level 2, then requested through the general settings report. The line "Terminal answered:" must read DECRQSS "&gt;4m" answered "&gt;4;2m" (flag 1), like the line "Correct answer:" above it. "answered nothing" means the terminal does not know this setting; "(no answer)" means it does not answer settings reports at all.

![Asking for the keyboard setting through the general settings report on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T235942Z-40cc/run.lisp.evidence/2026-11-20T235942Z-40cc/1/11/captures/xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss/README.md)

<sub>`xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss` · status Awaiting re-verification (recorded: verified) · tests `xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss#reported` ✅, `xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T235942Z-40cc`, primary cold run of a paired acquisition, recorded 2026-11-20T23:59:42Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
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
| xterm-modified-keys | — (5/5, n<10) | 100% (5/5) | 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-modified-keys (own) | — (5/5, n<10) | 100% (5/5) | 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-modified-keys | — (3/3, n<10) | 100% (3/3) | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-modified-keys (own) | — (3/3, n<10) | 100% (3/3) | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-11-20T235942Z-40cc`: primary cold run of a paired acquisition · no level limit · 5 behaviours
- device attributes (DA1): `?64;1;2;6;9;15;16;17;18;21;22;28;29c`
- secondary device attributes (DA2): `>41;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 4
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.

</details>
