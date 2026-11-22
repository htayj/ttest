# How kitty in an isolated X11 window did against kitty terminal protocol extensions

kitty running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

This run recorded outcomes for 2 behaviours: 2 pass.

<sub>ttest scorecard · terminal `kitty` 0.50.0 · standard `kitty`</sub>

Scope: declared claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Turning off bold without turning off faint](#kitty-sgr-sgr-221-resets-only-bold) | Bold makes text heavier and faint makes it dimmer. |
| ✅ pass | [Turning off faint without turning off bold](#kitty-sgr-sgr-222-resets-only-faint) | Bold makes text heavier and faint makes it dimmer. |

<a id="kitty-sgr-sgr-221-resets-only-bold"></a>

## ✅ Turning off bold without turning off faint

Bold makes text heavier and faint makes it dimmer. A program can combine the two. This kitty extension lets it remove just bold while keeping faint, instead of removing both styles together.

**What you should see:** Row 5 shows a directly selected FAINT sample. Row 7 shows the same word after both styles were selected and only bold was removed. Both samples should look alike: dim but not heavy. Row 9 is a plain sample for comparison. The small coded reply near the bottom reports style state; it is not proof of the pixels.

![Turning off bold without turning off faint on kitty in an isolated X11 window (test demo)](pairs/2026-11-20T214055Z-a7e5/run.lisp.evidence/2026-11-20T214055Z-a7e5/1/2/captures/kitty-sgr-sgr-221-resets-only-bold--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty/sgr/sgr-221-resets-only-bold/README.md)

<sub>`kitty/sgr/sgr-221-resets-only-bold` · status verified · tests `kitty/sgr/sgr-221-resets-only-bold#scored` ✅, `kitty/sgr/sgr-221-resets-only-bold#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T214055Z-a7e5`, primary cold run of a paired acquisition, recorded 2026-11-20T21:40:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-sgr-sgr-222-resets-only-faint"></a>

## ✅ Turning off faint without turning off bold

Bold makes text heavier and faint makes it dimmer. A program can combine the two. This kitty extension lets it remove just faint while keeping bold, instead of removing both styles together.

**What you should see:** Row 5 shows a directly selected BOLD sample. Row 7 shows the same word after both styles were selected and only faint was removed. Both samples should look alike: heavy but not dim. Row 9 is a plain sample for comparison. The small coded reply near the bottom reports style state; it is not proof of the pixels.

![Turning off faint without turning off bold on kitty in an isolated X11 window (test demo)](pairs/2026-11-20T214055Z-a7e5/run.lisp.evidence/2026-11-20T214055Z-a7e5/1/4/captures/kitty-sgr-sgr-222-resets-only-faint--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty/sgr/sgr-222-resets-only-faint/README.md)

<sub>`kitty/sgr/sgr-222-resets-only-faint` · status verified · tests `kitty/sgr/sgr-222-resets-only-faint#scored` ✅, `kitty/sgr/sgr-222-resets-only-faint#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T214055Z-a7e5`, primary cold run of a paired acquisition, recorded 2026-11-20T21:40:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

## The numbers

**Det-score** is the share of behaviours with a definite answer that passed: passes divided by passes, failures, documented deviations and missing required features. It shows as — when fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead.

**Coverage** is the share of the behaviours that apply to this terminal whose outcome could be determined at all; the rest could not be observed or the test hit an error.

The **headline set** counts only behaviours whose sources have been checked and verified; the **provisional set** also counts behaviours still being verified, so it is less certain. Neither set counts behaviours awaiting re-verification.

Each table has one row for the whole standard and one row per standard its behaviours come from; *(own)* marks the behaviours that standard defines itself or changes for this one, and another standard appears only when it contributes behaviours to that set. The columns count behaviours: *n* in the set, then *pass*, *fail*, *dev* (deviates in a documented way), *unsup* (a required feature is missing), *unobs* (could not be observed), *n/a* (does not apply to this terminal) and *err* (the test could not run).

The **probe** records what the terminal said about itself when asked (its device attributes, version and screen size); it is reported, never scored.

### Headline set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| kitty (own) | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |

### Provisional set

Statuses counted: verified, verified-provisional, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| kitty (own) | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |

### Probe

| | |
|---|---|
| device attributes (DA1) | `?62;52;c` |
| secondary device attributes (DA2) | `>1;4000;50c` |
| version (XTVERSION) | `kitty(0.50.0)` |
| screen size | 24 rows × 80 columns, found by asking the window size |
| DEC level claimed on the wire | Level 2 |
| mode report (DECRQM) | `:answered` |
| setting report (DECRQSS) | `:answered` |
| cursor and tab-stop report (DECRQPSR) | `:unanswered` |
| xterm policy (OSC 60/61) | `nil` |
| screen checksum (DECRQCRA) | `:unanswered` |

<details><summary>About this capture</summary>

- Run `2026-11-20T214055Z-a7e5`, primary cold run of a paired acquisition, recorded 2026-11-20T21:40:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.

### Known-gap ratchet

The ratchet compares recorded outcomes, not just terminal defects. An unobservable case can differ from its expected outcome because a prerequisite failed; a missing case was not in this selection. Neither is a measured change in terminal behaviour.

| test | expected | got |
|---|---|---|
| `kitty-keyboard-protocol/keyboard/all-keys-as-escape#scored` | pass | missing |
| `kitty-keyboard-protocol/keyboard/all-keys-as-escape#demo` | pass | missing |
| `kitty-keyboard-protocol/keyboard/alternate-key-identity#scored` | pass | missing |
| `kitty-keyboard-protocol/keyboard/alternate-key-identity#demo` | pass | missing |
| `kitty-keyboard-protocol/keyboard/associated-text#scored` | pass | missing |
| `kitty-keyboard-protocol/keyboard/associated-text#demo` | pass | missing |
| `kitty-keyboard-protocol/keyboard/clear-selected-flags#scored` | pass | missing |
| `kitty-keyboard-protocol/keyboard/clear-selected-flags#demo` | pass | missing |
| `kitty-keyboard-protocol/keyboard/disambiguated-control-i#scored` | pass | missing |
| `kitty-keyboard-protocol/keyboard/disambiguated-control-i#demo` | pass | missing |
| `kitty-keyboard-protocol/keyboard/disambiguated-escape#scored` | pass | missing |
| `kitty-keyboard-protocol/keyboard/disambiguated-escape#demo` | pass | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-table#scored` | pass | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-table#demo` | pass | missing |
| `kitty-keyboard-protocol/keyboard/independent-screen-stacks#scored` | pass | missing |
| `kitty-keyboard-protocol/keyboard/independent-screen-stacks#demo` | pass | missing |
| `kitty-keyboard-protocol/keyboard/legacy-enter-exception#scored` | pass | missing |
| `kitty-keyboard-protocol/keyboard/legacy-enter-exception#demo` | pass | missing |
| `kitty-keyboard-protocol/keyboard/modifier-mask#scored` | pass | missing |
| `kitty-keyboard-protocol/keyboard/modifier-mask#demo` | pass | missing |
| `kitty-keyboard-protocol/keyboard/multi-pop#scored` | pass | missing |
| `kitty-keyboard-protocol/keyboard/multi-pop#demo` | pass | missing |
| `kitty-keyboard-protocol/keyboard/nested-stack#scored` | pass | missing |
| `kitty-keyboard-protocol/keyboard/nested-stack#demo` | pass | missing |
| `kitty-keyboard-protocol/keyboard/or-flags#scored` | pass | missing |
| `kitty-keyboard-protocol/keyboard/or-flags#demo` | pass | missing |
| `kitty-keyboard-protocol/keyboard/pop-default-one#scored` | pass | missing |
| `kitty-keyboard-protocol/keyboard/pop-default-one#demo` | pass | missing |
| `kitty-keyboard-protocol/keyboard/push-default-zero#scored` | pass | missing |
| `kitty-keyboard-protocol/keyboard/push-default-zero#demo` | pass | missing |
| `kitty-keyboard-protocol/keyboard/query-current-flags#scored` | pass | missing |
| `kitty-keyboard-protocol/keyboard/query-current-flags#demo` | pass | missing |
| `kitty-keyboard-protocol/keyboard/release-event#scored` | pass | missing |
| `kitty-keyboard-protocol/keyboard/release-event#demo` | pass | missing |
| `kitty-keyboard-protocol/keyboard/repeat-event#scored` | pass | missing |
| `kitty-keyboard-protocol/keyboard/repeat-event#demo` | pass | missing |
| `kitty-keyboard-protocol/keyboard/replace-flags#scored` | pass | missing |
| `kitty-keyboard-protocol/keyboard/replace-flags#demo` | pass | missing |
| `kitty-keyboard-protocol/keyboard/stack-underflow#scored` | pass | missing |
| `kitty-keyboard-protocol/keyboard/stack-underflow#demo` | pass | missing |
| `kitty-graphics-protocol/graphics/opaque-rgb-placement#scored` | pass | missing |
| `kitty-graphics-protocol/graphics/opaque-rgb-placement#demo` | pass | missing |
| `kitty-graphics-protocol/graphics/query-rgb-replies#scored` | pass | missing |
| `kitty-graphics-protocol/graphics/query-rgb-replies#demo` | pass | missing |
| `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#scored` | pass | missing |
| `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#demo` | pass | missing |
| `kitty-graphics-protocol/graphics/query-does-not-store#scored` | pass | missing |
| `kitty-graphics-protocol/graphics/query-does-not-store#demo` | pass | missing |
| `kitty-graphics-protocol/graphics/transmission-acknowledged#scored` | pass | missing |
| `kitty-graphics-protocol/graphics/transmission-acknowledged#demo` | pass | missing |
| `kitty-graphics-protocol/graphics/placement-acknowledged#scored` | pass | missing |
| `kitty-graphics-protocol/graphics/placement-acknowledged#demo` | pass | missing |
| `kitty-graphics-protocol/graphics/missing-image-enoent#scored` | pass | missing |
| `kitty-graphics-protocol/graphics/missing-image-enoent#demo` | pass | missing |
| `kitty-graphics-protocol/graphics/delete-frees-image#scored` | pass | missing |
| `kitty-graphics-protocol/graphics/delete-frees-image#demo` | pass | missing |

Prerequisite-blocked: 0. These cases did not execute; they are neither passes nor measured terminal failures.
