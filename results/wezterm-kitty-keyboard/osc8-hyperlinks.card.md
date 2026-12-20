# How WezTerm with the kitty keyboard protocol turned on did against OSC 8 hyperlinks

The same WezTerm program as the default WezTerm subject, on a private display with a fixed font and a fresh configuration, except that its configuration turns on enable\_kitty\_keyboard. WezTerm leaves that protocol off unless asked, so this subject shows what WezTerm does when it is enabled. Results here are never merged with the default WezTerm subject.

The newest results recorded outcomes for 5 behaviours: 5 pass.

<sub>Verification of the rules themselves: 5 draft.</sub>

<sub>ttest scorecard · terminal `wezterm-kitty-keyboard` 0-unstable-2026-11-08 · standard `osc8-hyperlinks`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 5 behaviours in [OSC 8 hyperlinks](../../library/README.md#osc8-hyperlinks).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Closing a link twice leaves ordinary text](#osc8-hyperlinks-cells-close-already-closed) | The demo closes the link setting twice, then prints X. |
| ✅ pass | [Switching directly to a different link](#osc8-hyperlinks-cells-direct-switch-changes-target) | The demo prints A with one destination, changes directly to a second destination and prints B, then closes the link setting. |
| ✅ pass | [A link stops before the next letter](#osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor) | The demo prints a linked A, closes the link setting, and prints B immediately next to it. |
| ✅ pass | [Replacing a letter removes its old link](#osc8-hyperlinks-cells-overwrite-clears-link) | The demo paints linked AB, closes the link setting, moves back over A and replaces it with an ordinary X. |
| ✅ pass | [Link instructions stay invisible](#osc8-hyperlinks-parser-st-keeps-control-text-invisible) | The demo writes A, asks for a link on B, then closes the link setting and writes C. |

<a id="osc8-hyperlinks-cells-close-already-closed"></a>

## ✅ Closing a link twice leaves ordinary text

The demo closes the link setting twice, then prints X. X should be ordinary text, with no stored destination.

**What you should see:** Row 6 contains X. The expected line says that X has no link. A library cell readback checks that invisible property; a window picture cannot prove it.

![Closing a link twice leaves ordinary text on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/95/95c5fb1db15393746b623a36f42edb0665b87f51dd05fa845a5f54b4ce5bf3b5.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/osc8-hyperlinks/cells/close-already-closed/README.md)

<sub>`osc8-hyperlinks/cells/close-already-closed` · status draft · tests `osc8-hyperlinks/cells/close-already-closed#scored` ✅, `osc8-hyperlinks/cells/close-already-closed#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T114136Z-f50b`, single session with resets between cases, recorded 2026-12-19T11:41:36Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d418dc50cccc8580fbd64c5b48696edd669256f8865641088ec19ce16487d340.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="osc8-hyperlinks-cells-direct-switch-changes-target"></a>

## ✅ Switching directly to a different link

The demo prints A with one destination, changes directly to a second destination and prints B, then closes the link setting.

**What you should see:** Row 6 contains AB. The expected lines list a different reserved destination for each letter. Cell URI readback checks the difference; identical-looking letters in a screenshot do not prove it.

![Switching directly to a different link on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/2c/2cebd61b225d3ed230c8ccfccc8bfa2f8df102f28400b92eb79715b216cea20b.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/osc8-hyperlinks/cells/direct-switch-changes-target/README.md)

<sub>`osc8-hyperlinks/cells/direct-switch-changes-target` · status draft · tests `osc8-hyperlinks/cells/direct-switch-changes-target#scored` ✅, `osc8-hyperlinks/cells/direct-switch-changes-target#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T114136Z-f50b`, single session with resets between cases, recorded 2026-12-19T11:41:36Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d418dc50cccc8580fbd64c5b48696edd669256f8865641088ec19ce16487d340.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor"></a>

## ✅ A link stops before the next letter

The demo prints a linked A, closes the link setting, and prints B immediately next to it. A points to the reserved example address and B has no link.

**What you should see:** Row 6 contains AB. The expected lines name A's destination and say B has no link. Only cell URI readback, not the visible letters or their styling, checks those destinations.

![A link stops before the next letter on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/54/5435c2c87508176975427c16185ba80b234c003df7a1ed111826fa0a7c4e0990.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor/README.md)

<sub>`osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor` · status draft · tests `osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor#scored` ✅, `osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T114136Z-f50b`, single session with resets between cases, recorded 2026-12-19T11:41:36Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d418dc50cccc8580fbd64c5b48696edd669256f8865641088ec19ce16487d340.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="osc8-hyperlinks-cells-overwrite-clears-link"></a>

## ✅ Replacing a letter removes its old link

The demo paints linked AB, closes the link setting, moves back over A and replaces it with an ordinary X. B is left untouched.

**What you should see:** Row 6 contains XB. X should have no link, while B still points to the expected address printed below. The library checks cell URIs; the window picture cannot establish them.

![Replacing a letter removes its old link on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/52/52da3648cddc6af624612ec2725aeb1e6881e44b8f4461df3d783cadc09c4c2f.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/osc8-hyperlinks/cells/overwrite-clears-link/README.md)

<sub>`osc8-hyperlinks/cells/overwrite-clears-link` · status draft · tests `osc8-hyperlinks/cells/overwrite-clears-link#scored` ✅, `osc8-hyperlinks/cells/overwrite-clears-link#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T114136Z-f50b`, single session with resets between cases, recorded 2026-12-19T11:41:36Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d418dc50cccc8580fbd64c5b48696edd669256f8865641088ec19ce16487d340.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="osc8-hyperlinks-parser-st-keeps-control-text-invisible"></a>

## ✅ Link instructions stay invisible

The demo writes A, asks for a link on B, then closes the link setting and writes C. The address and the invisible instructions must not appear as extra text, even if the terminal ignores the link request.

**What you should see:** Row 6 must start with ABC followed by blank space. The expected line below also says ABC. This picture checks visible text only; it cannot show whether B has a stored link.

![Link instructions stay invisible on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/34/34bc47222fb3ed6aee9a334b53bd4d2d9c5ca6470f6e541b4bc312f3c884b695.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/osc8-hyperlinks/parser/st-keeps-control-text-invisible/README.md)

<sub>`osc8-hyperlinks/parser/st-keeps-control-text-invisible` · status draft · tests `osc8-hyperlinks/parser/st-keeps-control-text-invisible#scored` ✅, `osc8-hyperlinks/parser/st-keeps-control-text-invisible#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T114136Z-f50b`, single session with resets between cases, recorded 2026-12-19T11:41:36Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d418dc50cccc8580fbd64c5b48696edd669256f8865641088ec19ce16487d340.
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
| osc8-hyperlinks | — (5/5, n<10) | 100% (5/5) | 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 |
| osc8-hyperlinks (own) | — (5/5, n<10) | 100% (5/5) | 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| osc8-hyperlinks | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| osc8-hyperlinks (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-19T114136Z-f50b`: single session with resets between cases · no level limit · 5 behaviours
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
- terminal's own screen copy: `:wezterm`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- For the hyperlink checks ttest asked the terminal for a text copy of its own screen (WezTerm's command cli get-text, on the private socket of this instance). The copy carries the link stored on each cell. Before every read ttest wrote a fresh marker with its own link in the bottom-right corner, waited for the terminal to answer a query sent after it, and used the copy only if that marker and its link came back in place, so an old copy or another window's copy could not be used. The copy holds printable ASCII and links only; it does not show how a link looks on screen.

</details>
