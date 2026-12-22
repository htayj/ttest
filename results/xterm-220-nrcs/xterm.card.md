# How xterm requesting an eight-bit German VT220 dialect did against XTerm extensions (xterm-originated control functions, modes and protocols)

xterm identifying as a VT220 with UTF-8 disabled and the German keyboard dialect requested. This is a diagnostic configuration for national alphabets, not proof that the dialect works or the correct letters are drawn. It is a modern stand-in, not DEC firmware.

The newest results recorded outcomes for 7 behaviours: 6 pass, 1 unsupported.

<sub>Verification of the rules themselves: 2 verified; 5 awaiting re-verification.</sub>

<sub>ttest scorecard · terminal `xterm-220-nrcs` 412 · standard `xterm`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 7 of the 71 behaviours in [XTerm extensions (xterm-originated control functions, modes and protocols)](../../library/README.md#xterm). The other 64 have not been run on xterm requesting an eight-bit German VT220 dialect for this card. The overview compares only this standard's own rules; this card covers all 7 of them.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Three numbers in xterm's model and version answer](#xterm-queries-da2-has-three-parameters) | A program can ask xterm which model it is imitating and which version it runs. |
| 🚫 unsupported | [xterm's unit number is eight zeros](#xterm-queries-da3-uses-zero-unit-id) | A physical terminal can have a factory identification number. |
| ✅ pass | [Saving terminal settings and putting them back later](#xterm-modes-xtsave-xtrestore-private-modes) | A program can save the current value of particular terminal settings, change them for its own needs, and put the saved values back when it is done, without knowing what they were. |
| ✅ pass | [Asking how many colours are available for pictures](#xterm-queries-xtsmgraphics-answers-in-same-form) | Terminals that can show pictures inside the text keep a set of colour slots for them. |
| ✅ pass | [Asking which risky features the user has allowed](#xterm-queries-xtqallowed-lists-allowed-features) | Some terminal features, such as reading the clipboard or the window title, can be misused, so users can switch them off. |
| ✅ pass | [Saving the text style and getting it back later](#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes) | A program can save the current text style, such as bold or underlined, change it to write something, and then return to exactly the style it had, without having to remember what that style was. |
| ✅ pass | [Backspacing from the start of a line into the line above](#xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line) | When a long command wraps onto a second line, deleting characters with backspace must be able to go back up into the first line. |

<a id="xterm-queries-da2-has-three-parameters"></a>

## ✅ Three numbers in xterm's model and version answer

A program can ask xterm which model it is imitating and which version it runs. xterm's answer contains three numbers. This checks the number of fields, not whether the model number proves that every feature of that model works.

**What you should see:** The page asks for model and version information. Expected shows ESC \[ &gt; followed by three numbers separated by semicolons and a final c. Observed shows the actual coded reply on row 7. The numbers may differ from the labels, but there must be exactly three.

![Three numbers in xterm's model and version answer on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/5a/5a369ddfdcaf2e76af3ef7e8fd8af70b04e51c418a2c15320656f415a7e3cd07.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm/queries/da2-has-three-parameters/README.md)

<sub>`xterm/queries/da2-has-three-parameters` · status verified · tests `xterm/queries/da2-has-three-parameters#omitted` ✅, `xterm/queries/da2-has-three-parameters#zero` ✅, `xterm/queries/da2-has-three-parameters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T115850Z-54dc`, single session with resets between cases, recorded 2026-12-19T11:58:50Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-queries-da3-uses-zero-unit-id"></a>

## 🚫 xterm's unit number is eight zeros

A physical terminal can have a factory identification number. xterm does not invent a unique serial number for this question: it answers with eight zeros. Programs must not use that answer to distinguish xterm windows.

**What you should see:** Expected shows ESC P ! | followed by eight zeros and ESC backslash. Observed on row 7 should show the same coded answer. A different unit number or no answer does not match xterm's documented policy.

![xterm's unit number is eight zeros on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/04/0464c4899e6cb94d399a8b0ddaf283947cbedec2dd4037bc040465cd589df566.png)

**What went wrong**

- Test *omitted*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *zero*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm/queries/da3-uses-zero-unit-id/README.md)

<sub>`xterm/queries/da3-uses-zero-unit-id` · status verified · tests `xterm/queries/da3-uses-zero-unit-id#omitted` 🚫, `xterm/queries/da3-uses-zero-unit-id#zero` 🚫, `xterm/queries/da3-uses-zero-unit-id#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T115850Z-54dc`, single session with resets between cases, recorded 2026-12-19T11:58:50Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Note from test `xterm/queries/da3-uses-zero-unit-id#omitted`: no reply before the sentinel
- Note from test `xterm/queries/da3-uses-zero-unit-id#zero`: no reply before the sentinel
- Note from test `xterm/queries/da3-uses-zero-unit-id#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-modes-xtsave-xtrestore-private-modes"></a>

## ✅ Saving terminal settings and putting them back later

A program can save the current value of particular terminal settings, change them for its own needs, and put the saved values back when it is done, without knowing what they were. For example, a program can save whether lines wrap at the right edge, switch wrapping off while it draws, and restore it afterwards.

**What you should see:** Wrapping at the right edge (setting 7) was on; it was saved, switched off and then restored. Asked afterwards, the terminal must answer "DECRQM says ?7 is set (1)" on the line "Terminal answered:", like the line "Correct answer:" above it. "reset (2)" means the saved value was not put back.

![Saving terminal settings and putting them back later on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/26/26aacf144651ff452e3dfec9157b4d63e14c786c073864cec642b7ea5287ca7e.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm/modes/xtsave-xtrestore-private-modes/README.md)

<sub>`xterm/modes/xtsave-xtrestore-private-modes` · status Awaiting re-verification (recorded: verified) · tests `xterm/modes/xtsave-xtrestore-private-modes#restores-set` ✅, `xterm/modes/xtsave-xtrestore-private-modes#restores-reset` ✅, `xterm/modes/xtsave-xtrestore-private-modes#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T115850Z-54dc`, single session with resets between cases, recorded 2026-12-19T11:58:50Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-queries-xtsmgraphics-answers-in-same-form"></a>

## ✅ Asking how many colours are available for pictures

Terminals that can show pictures inside the text keep a set of colour slots for them. A program that wants to draw a picture can ask how many slots there are, or whether pictures are available at all, and a terminal that supports this question answers either way. A terminal with picture support built in but switched off still answers that pictures are unavailable.

**What you should see:** The terminal was asked how many colour slots it has for pictures. The line "Terminal answered:" must have the form of the line "Correct answer:" above it: ESC \[ ? 1 ;, a status number, and possibly ; and the number of slots, then S. Status 0 means success; xterm set up as a VT420, which has no picture support, answers ESC \[ ? 1 ; 3 S, status 3 meaning "not available". "(no answer)" means the terminal ignored the question.

![Asking how many colours are available for pictures on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/33/3308ef4f202e85755e2bae751af9b3bb16b6a9597e6ec7e818cb8fb00b4fa9ea.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm/queries/xtsmgraphics-answers-in-same-form/README.md)

<sub>`xterm/queries/xtsmgraphics-answers-in-same-form` · status Awaiting re-verification (recorded: verified) · tests `xterm/queries/xtsmgraphics-answers-in-same-form#colour-registers` ✅, `xterm/queries/xtsmgraphics-answers-in-same-form#sixel-geometry` ✅, `xterm/queries/xtsmgraphics-answers-in-same-form#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T115850Z-54dc`, single session with resets between cases, recorded 2026-12-19T11:58:50Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-queries-xtqallowed-lists-allowed-features"></a>

## ✅ Asking which risky features the user has allowed

Some terminal features, such as reading the clipboard or the window title, can be misused, so users can switch them off. A program can ask which of these feature groups are allowed instead of trying each and waiting for answers that never come.

**What you should see:** The terminal was asked which feature groups are allowed. The line "Terminal answered:" (it may run over several lines) must start ESC \] 6 0 ; and continue with names separated by commas, such as a l l o w W i n d o w O p s, ending with ESC \\. xterm set up for ttest allows six groups. "(no answer)" means the terminal does not support the question.

![Asking which risky features the user has allowed on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/4f/4f1beb771af8e0fac32b7b47fd6a2ff54e50a7df0abfd1fadc3ebb95fceaad56.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm/queries/xtqallowed-lists-allowed-features/README.md)

<sub>`xterm/queries/xtqallowed-lists-allowed-features` · status Awaiting re-verification (recorded: verified) · tests `xterm/queries/xtqallowed-lists-allowed-features#allowed` ✅, `xterm/queries/xtqallowed-lists-allowed-features#disallowed` ✅, `xterm/queries/xtqallowed-lists-allowed-features#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T115850Z-54dc`, single session with resets between cases, recorded 2026-12-19T11:58:50Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes"></a>

## ✅ Saving the text style and getting it back later

A program can save the current text style, such as bold or underlined, change it to write something, and then return to exactly the style it had, without having to remember what that style was. This helps when one piece of a program writes inside text styled by another, such as a status line inside a coloured prompt.

**What you should see:** Row 6 shows three words written one after another: "bold" in bold letters, then "underlined-reverse" still bold but also underlined and in reverse colours, then "bold-again" in bold only, because the style was saved before the middle word and restored after it. If "bold-again" is underlined or reversed, the saved style was not restored. Below, the terminal was asked for its current style after the restore; the line "Terminal answered:" must match the line "Correct answer:" above it.

![Saving the text style and getting it back later on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/7c/7c997c9397a619e5e3297acc522e28d1d78ed8d2d3fd7e8a81d75195218ff4c4.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes/README.md)

<sub>`xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes` · status Awaiting re-verification (recorded: verified) · tests `xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes#push-all` ✅, `xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes#push-underline-only` ✅, `xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T115850Z-54dc`, single session with resets between cases, recorded 2026-12-19T11:58:50Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line"></a>

## ✅ Backspacing from the start of a line into the line above

When a long command wraps onto a second line, deleting characters with backspace must be able to go back up into the first line. With this setting on, backspacing from the first column moves the cursor to the end of the line above, so line editors in shells can erase across the wrap.

**What you should see:** Row 6 was filled with dots ending in a | in the last column, and an x after it wrapped to the start of row 7. Two backspaces were then sent and a # written. The # must have replaced the | at the end of row 6, with the cursor waiting there, and the x must still be at the start of row 7. If the # sits at the start of row 7 instead of the x, the backspace stopped at the edge.

![Backspacing from the start of a line into the line above on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/b3/b3c5ac1b9508674e1ea4148329565fcba1322e0bc2d167ebc0f5a91555383fda.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line/README.md)

<sub>`xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line` · status Awaiting re-verification (recorded: verified) · tests `xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line#back-across-wrap` ✅, `xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T115850Z-54dc`, single session with resets between cases, recorded 2026-12-19T11:58:50Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Note from test `xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line#demo`: Readback: printed screen contents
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
| xterm | — (6/7, n<10) | 100% (7/7) | 7 | 6 | 0 | 0 | 1 | 0 | 0 | 0 |
| xterm (own) | — (6/7, n<10) | 100% (7/7) | 7 | 6 | 0 | 0 | 1 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm | — (1/2, n<10) | 100% (2/2) | 2 | 1 | 0 | 0 | 1 | 0 | 0 | 0 |
| xterm (own) | — (1/2, n<10) | 100% (2/2) | 2 | 1 | 0 | 0 | 1 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-19T115850Z-54dc`: single session with resets between cases · no level limit · 7 behaviours
- device attributes (DA1): `?62;1;2;6;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :attributed :attributes (:bold :underline :blink :reverse :invisible) :rows 24 :dumps ("c4a77fe90b6d25f4046fd218778fa1d8069a699f717749cf6464c0230f2dbd2c" "12d4710156b73c1d7ca34bd4253663fcfe2e144d2bd0cc0a3f875e263fcaf02e"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints, with bold, underline, blink, reverse and invisible. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.

</details>
