# How Rio in an isolated X11 window did against OSC 8 hyperlinks

Rio running on a private display with a fixed font and a fresh configuration, drawn by the software Vulkan driver. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 5 behaviours: 1 pass, 4 unobservable. Of the unobservable ones: 4 not checked yet.

<sub>Verification of the rules themselves: 5 draft.</sub>

<sub>ttest scorecard · terminal `rio` 0.5.28 · standard `osc8-hyperlinks`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 5 behaviours in [OSC 8 hyperlinks](../../library/README.md#osc8-hyperlinks).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❔ not checked yet | [Closing a link twice leaves ordinary text](#osc8-hyperlinks-cells-close-already-closed) | The demo closes the link setting twice, then prints X.<br>*The test could not inspect the cell’s link target. The visible text alone cannot identify a hyperlink.* |
| ❔ not checked yet | [Switching directly to a different link](#osc8-hyperlinks-cells-direct-switch-changes-target) | The demo prints A with one destination, changes directly to a second destination and prints B, then closes the link setting.<br>*The test could not inspect the cell’s link target. The visible text alone cannot identify a hyperlink.* |
| ❔ not checked yet | [A link stops before the next letter](#osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor) | The demo prints a linked A, closes the link setting, and prints B immediately next to it.<br>*The test could not inspect the cell’s link target. The visible text alone cannot identify a hyperlink.* |
| ❔ not checked yet | [Replacing a letter removes its old link](#osc8-hyperlinks-cells-overwrite-clears-link) | The demo paints linked AB, closes the link setting, moves back over A and replaces it with an ordinary X.<br>*The test could not inspect the cell’s link target. The visible text alone cannot identify a hyperlink.* |
| ✅ pass | [Link instructions stay invisible](#osc8-hyperlinks-parser-st-keeps-control-text-invisible) | The demo writes A, asks for a link on B, then closes the link setting and writes C. |

<a id="osc8-hyperlinks-cells-close-already-closed"></a>

## ❔ Closing a link twice leaves ordinary text

The demo closes the link setting twice, then prints X. X should be ordinary text, with no stored destination.

**What you should see:** Row 6 contains X. The expected line says that X has no link. A library cell readback checks that invisible property; a window picture cannot prove it.

![Closing a link twice leaves ordinary text on Rio in an isolated X11 window (test demo)](../media/e0/e062f63e5dcdec9e4090d46de993c2b5789628d28e617bb8c10465f1b3a9abaa.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: The test could not inspect the cell’s link target. The visible text alone cannot identify a hyperlink.
- Test *demo*: The test could not inspect the cell’s link target. The visible text alone cannot identify a hyperlink.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/osc8-hyperlinks/cells/close-already-closed/README.md)

<sub>`osc8-hyperlinks/cells/close-already-closed` · status draft · tests `osc8-hyperlinks/cells/close-already-closed#scored` ❔, `osc8-hyperlinks/cells/close-already-closed#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111608Z-8768`, single session with resets between cases, recorded 2026-12-19T11:16:08Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment d775645833d42aae9a51a759a6ac92984da01f1d480fa0e5edae279b791adf00.
- Note from test `osc8-hyperlinks/cells/close-already-closed#scored`: cell hyperlink metadata is unavailable
- Note from test `osc8-hyperlinks/cells/close-already-closed#demo`: cell hyperlink metadata is unavailable
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="osc8-hyperlinks-cells-direct-switch-changes-target"></a>

## ❔ Switching directly to a different link

The demo prints A with one destination, changes directly to a second destination and prints B, then closes the link setting.

**What you should see:** Row 6 contains AB. The expected lines list a different reserved destination for each letter. Cell URI readback checks the difference; identical-looking letters in a screenshot do not prove it.

![Switching directly to a different link on Rio in an isolated X11 window (test demo)](../media/bc/bc24a30b235c7ebbab49f8d053bc9df4e3e87a7478f57a5101a86e292ea27a54.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: The test could not inspect the cell’s link target. The visible text alone cannot identify a hyperlink.
- Test *demo*: The test could not inspect the cell’s link target. The visible text alone cannot identify a hyperlink.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/osc8-hyperlinks/cells/direct-switch-changes-target/README.md)

<sub>`osc8-hyperlinks/cells/direct-switch-changes-target` · status draft · tests `osc8-hyperlinks/cells/direct-switch-changes-target#scored` ❔, `osc8-hyperlinks/cells/direct-switch-changes-target#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111608Z-8768`, single session with resets between cases, recorded 2026-12-19T11:16:08Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment d775645833d42aae9a51a759a6ac92984da01f1d480fa0e5edae279b791adf00.
- Note from test `osc8-hyperlinks/cells/direct-switch-changes-target#scored`: cell hyperlink metadata is unavailable
- Note from test `osc8-hyperlinks/cells/direct-switch-changes-target#demo`: cell hyperlink metadata is unavailable
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor"></a>

## ❔ A link stops before the next letter

The demo prints a linked A, closes the link setting, and prints B immediately next to it. A points to the reserved example address and B has no link.

**What you should see:** Row 6 contains AB. The expected lines name A's destination and say B has no link. Only cell URI readback, not the visible letters or their styling, checks those destinations.

![A link stops before the next letter on Rio in an isolated X11 window (test demo)](../media/ed/eda4f3a9c704ce00e29864409085012f1bdc4e7472512385e013b994f4a5cf54.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: The test could not inspect the cell’s link target. The visible text alone cannot identify a hyperlink.
- Test *demo*: The test could not inspect the cell’s link target. The visible text alone cannot identify a hyperlink.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor/README.md)

<sub>`osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor` · status draft · tests `osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor#scored` ❔, `osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111608Z-8768`, single session with resets between cases, recorded 2026-12-19T11:16:08Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment d775645833d42aae9a51a759a6ac92984da01f1d480fa0e5edae279b791adf00.
- Note from test `osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor#scored`: cell hyperlink metadata is unavailable
- Note from test `osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor#demo`: cell hyperlink metadata is unavailable
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="osc8-hyperlinks-cells-overwrite-clears-link"></a>

## ❔ Replacing a letter removes its old link

The demo paints linked AB, closes the link setting, moves back over A and replaces it with an ordinary X. B is left untouched.

**What you should see:** Row 6 contains XB. X should have no link, while B still points to the expected address printed below. The library checks cell URIs; the window picture cannot establish them.

![Replacing a letter removes its old link on Rio in an isolated X11 window (test demo)](../media/02/02b1ac02532d7bf6dc39cd75a79aca23a62a7b0f4891aba24142631934ce2827.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: The test could not inspect the cell’s link target. The visible text alone cannot identify a hyperlink.
- Test *demo*: The test could not inspect the cell’s link target. The visible text alone cannot identify a hyperlink.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/osc8-hyperlinks/cells/overwrite-clears-link/README.md)

<sub>`osc8-hyperlinks/cells/overwrite-clears-link` · status draft · tests `osc8-hyperlinks/cells/overwrite-clears-link#scored` ❔, `osc8-hyperlinks/cells/overwrite-clears-link#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111608Z-8768`, single session with resets between cases, recorded 2026-12-19T11:16:08Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment d775645833d42aae9a51a759a6ac92984da01f1d480fa0e5edae279b791adf00.
- Note from test `osc8-hyperlinks/cells/overwrite-clears-link#scored`: cell hyperlink metadata is unavailable
- Note from test `osc8-hyperlinks/cells/overwrite-clears-link#demo`: cell hyperlink metadata is unavailable
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="osc8-hyperlinks-parser-st-keeps-control-text-invisible"></a>

## ✅ Link instructions stay invisible

The demo writes A, asks for a link on B, then closes the link setting and writes C. The address and the invisible instructions must not appear as extra text, even if the terminal ignores the link request.

**What you should see:** Row 6 must start with ABC followed by blank space. The expected line below also says ABC. This picture checks visible text only; it cannot show whether B has a stored link.

![Link instructions stay invisible on Rio in an isolated X11 window (test demo)](../media/cd/cd29b324ed2d8e03a76b573ef060483b390751d0a0f5e6450ec1cc9ed60aeb65.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/osc8-hyperlinks/parser/st-keeps-control-text-invisible/README.md)

<sub>`osc8-hyperlinks/parser/st-keeps-control-text-invisible` · status draft · tests `osc8-hyperlinks/parser/st-keeps-control-text-invisible#scored` ✅, `osc8-hyperlinks/parser/st-keeps-control-text-invisible#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T185454Z-8e42`, primary cold run of a paired acquisition, recorded 2026-12-19T18:54:54Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 17dc23a07f92e35a3185d6f289cf457b7208f3c1597c2d467beac3a8b7770158.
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
| osc8-hyperlinks | — (1/1, n<10) | 20% (1/5) | 5 | 1 | 0 | 0 | 0 | 4 | 0 | 0 |
| osc8-hyperlinks (own) | — (1/1, n<10) | 20% (1/5) | 5 | 1 | 0 | 0 | 0 | 4 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| osc8-hyperlinks | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| osc8-hyperlinks (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-19T185454Z-8e42`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?62;4;6;22;52c`
- secondary device attributes (DA2): `>0;528;1c`
- version (XTVERSION): `Rio 0.5.28`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- terminal's own plain text copy: `:rio`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- For plain text checks, ttest selects the 24 visible rows as a rectangle on the private X11 display. It checks a fresh marker, the rightmost column and the cleared screen before each test. Each read requires a new selection and verified release. This reader cannot verify cell attributes.
- Run `2026-12-19T111608Z-8768`: single session with resets between cases · no level limit · 4 behaviours
- device attributes (DA1): `?62;4;6;22;52c`
- secondary device attributes (DA2): `>0;528;1c`
- version (XTVERSION): `Rio 0.5.28`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.

</details>
