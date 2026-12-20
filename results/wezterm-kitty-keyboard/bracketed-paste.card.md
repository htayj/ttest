# How WezTerm with the kitty keyboard protocol turned on did against Bracketed paste (DECSET 2004) and xterm readline paste modes

The same WezTerm program as the default WezTerm subject, on a private display with a fixed font and a fresh configuration, except that its configuration turns on enable\_kitty\_keyboard. WezTerm leaves that protocol off unless asked, so this subject shows what WezTerm does when it is enabled. Results here are never merged with the default WezTerm subject.

The newest results recorded outcomes for 3 behaviours: 3 pass.

<sub>Verification of the rules themselves: 2 verified; 1 awaiting re-verification.</sub>

<sub>ttest scorecard · terminal `wezterm-kitty-keyboard` 0-unstable-2026-11-08 · standard `bracketed-paste`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 3 behaviours in [Bracketed paste (DECSET 2004) and xterm readline paste modes](../../library/README.md#bracketed-paste).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Marking pasted text](#bracketed-paste-events-paste-wraps-when-enabled) | A real clipboard paste inserts two leading spaces, paste me, and two trailing spaces. |
| ✅ pass | [Leaving pasted text unmarked](#bracketed-paste-events-paste-unwrapped-when-disabled) | A real clipboard paste inserts two leading spaces, paste me, and two trailing spaces. |
| ✅ pass | [Asking to have pasted text marked as pasted](#bracketed-paste-modes-bracketed-paste-mode-is-stored) | Shells and editors can ask the terminal to mark text that is pasted, as opposed to typed, with an invisible code before and after it. |

<a id="bracketed-paste-events-paste-wraps-when-enabled"></a>

## ✅ Marking pasted text

A real clipboard paste inserts two leading spaces, paste me, and two trailing spaces. Paste mode adds an opening and closing marker around that exact interior.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Marking pasted text on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/54/542430e8f7003ec1ebe21e259fc70cb2039aaf758d3ff35dbde5e887c6d6711f.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/bracketed-paste/events/paste-wraps-when-enabled/README.md)

<sub>`bracketed-paste/events/paste-wraps-when-enabled` · status verified · tests `bracketed-paste/events/paste-wraps-when-enabled#scored` ✅, `bracketed-paste/events/paste-wraps-when-enabled#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T113846Z-a5c7`, single session with resets between cases, recorded 2026-12-19T11:38:46Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 9944d7b0be670134eccf65d0328f503748e892902ca91b1951a5abf21ea26bb8.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="bracketed-paste-events-paste-unwrapped-when-disabled"></a>

## ✅ Leaving pasted text unmarked

A real clipboard paste inserts two leading spaces, paste me, and two trailing spaces. With paste mode off, only that exact interior is sent, without markers.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Leaving pasted text unmarked on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/1d/1d5cc4a354fb43d6e4ede3bb2e774c451b53961ebb3793b84ef035e0dbbb99b2.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/bracketed-paste/events/paste-unwrapped-when-disabled/README.md)

<sub>`bracketed-paste/events/paste-unwrapped-when-disabled` · status verified · tests `bracketed-paste/events/paste-unwrapped-when-disabled#scored` ✅, `bracketed-paste/events/paste-unwrapped-when-disabled#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T113846Z-a5c7`, single session with resets between cases, recorded 2026-12-19T11:38:46Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 9944d7b0be670134eccf65d0328f503748e892902ca91b1951a5abf21ea26bb8.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="bracketed-paste-modes-bracketed-paste-mode-is-stored"></a>

## ✅ Asking to have pasted text marked as pasted

Shells and editors can ask the terminal to mark text that is pasted, as opposed to typed, with an invisible code before and after it. The program can then insert pasted text as it is, instead of running each pasted line as a command or re-indenting it. Programs switch this on when they start and off when they exit.

**What you should see:** Marking of pasted text (setting 2004) was switched on, then the terminal was asked whether it is on. The line "Terminal answered:" must read "DECRQM says ?2004 is set (1)", like the line "Correct answer:" above it. "reset (2)" means the switch was ignored, "not recognised (0)" that the terminal has no such setting, and "(no answer)" that it cannot report settings at all.

![Asking to have pasted text marked as pasted on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/7c/7c5334b415ec0e6db1fea5196f9a9bff63e33b600c7e2851d0fd64784f3014cb.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/bracketed-paste/modes/bracketed-paste-mode-is-stored/README.md)

<sub>`bracketed-paste/modes/bracketed-paste-mode-is-stored` · status Awaiting re-verification (recorded: verified) · tests `bracketed-paste/modes/bracketed-paste-mode-is-stored#stored` ✅, `bracketed-paste/modes/bracketed-paste-mode-is-stored#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T113846Z-a5c7`, single session with resets between cases, recorded 2026-12-19T11:38:46Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 9944d7b0be670134eccf65d0328f503748e892902ca91b1951a5abf21ea26bb8.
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
| bracketed-paste | — (3/3, n<10) | 100% (3/3) | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 |
| bracketed-paste (own) | — (3/3, n<10) | 100% (3/3) | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| bracketed-paste | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| bracketed-paste (own) | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-19T113846Z-a5c7`: single session with resets between cases · no level limit · 3 behaviours
- device attributes (DA1): `?65;4;6;18;22;52c`
- secondary device attributes (DA2): `>1;277;0c`
- version (XTVERSION): `WezTerm 0-unstable-2026-11-08`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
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
