# How st in an isolated X11 window did against OSC 8 hyperlinks

st running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 5 behaviours: 5 unobservable.

<sub>Verification of the rules themselves: 5 draft.</sub>

<sub>ttest scorecard · terminal `st` 0.9.3 · standard `osc8-hyperlinks`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 5 behaviours in [OSC 8 hyperlinks](../../library/README.md#osc8-hyperlinks).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❔ unobservable | [Closing a link twice leaves ordinary text](#osc8-hyperlinks-cells-close-already-closed) | The demo closes the link setting twice, then prints X. |
| ❔ unobservable | [Switching directly to a different link](#osc8-hyperlinks-cells-direct-switch-changes-target) | The demo prints A with one destination, changes directly to a second destination and prints B, then closes the link setting. |
| ❔ unobservable | [A link stops before the next letter](#osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor) | The demo prints a linked A, closes the link setting, and prints B immediately next to it. |
| ❔ unobservable | [Replacing a letter removes its old link](#osc8-hyperlinks-cells-overwrite-clears-link) | The demo paints linked AB, closes the link setting, moves back over A and replaces it with an ordinary X. |
| ❔ unobservable | [Link instructions stay invisible](#osc8-hyperlinks-parser-st-keeps-control-text-invisible) | The demo writes A, asks for a link on B, then closes the link setting and writes C. |

<a id="osc8-hyperlinks-cells-close-already-closed"></a>

## ❔ Closing a link twice leaves ordinary text

The demo closes the link setting twice, then prints X. X should be ordinary text, with no stored destination.

**What you should see:** Row 6 contains X. The expected line says that X has no link. A library cell readback checks that invisible property; a window picture cannot prove it.

![Closing a link twice leaves ordinary text on st in an isolated X11 window (test demo)](pairs/2026-11-16T215412Z-3954/run.lisp.evidence/2026-11-16T215412Z-3954/1/1/captures/osc8-hyperlinks-cells-close-already-closed--demo.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *demo*: the test could not read the link attached to the cell

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/osc8-hyperlinks/cells/close-already-closed/README.md)

<sub>`osc8-hyperlinks/cells/close-already-closed` · status draft · tests `osc8-hyperlinks/cells/close-already-closed#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T215412Z-3954`, primary cold run of a paired acquisition, recorded 2026-11-16T21:54:12Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment b82584715e6d6505dbb0af701d5dc7bfd89159b4bbb0f64e377cf8b7848f8dc5.
- Note from test `osc8-hyperlinks/cells/close-already-closed#demo`: cell hyperlink metadata is unavailable
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="osc8-hyperlinks-cells-direct-switch-changes-target"></a>

## ❔ Switching directly to a different link

The demo prints A with one destination, changes directly to a second destination and prints B, then closes the link setting.

**What you should see:** Row 6 contains AB. The expected lines list a different reserved destination for each letter. Cell URI readback checks the difference; identical-looking letters in a screenshot do not prove it.

![Switching directly to a different link on st in an isolated X11 window (test demo)](pairs/2026-11-16T215501Z-f495/run.lisp.evidence/2026-11-16T215501Z-f495/1/1/captures/osc8-hyperlinks-cells-direct-switch-changes-target--demo.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *demo*: the test could not read the link attached to the cell

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/osc8-hyperlinks/cells/direct-switch-changes-target/README.md)

<sub>`osc8-hyperlinks/cells/direct-switch-changes-target` · status draft · tests `osc8-hyperlinks/cells/direct-switch-changes-target#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T215501Z-f495`, primary cold run of a paired acquisition, recorded 2026-11-16T21:55:01Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment b82584715e6d6505dbb0af701d5dc7bfd89159b4bbb0f64e377cf8b7848f8dc5.
- Note from test `osc8-hyperlinks/cells/direct-switch-changes-target#demo`: cell hyperlink metadata is unavailable
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor"></a>

## ❔ A link stops before the next letter

The demo prints a linked A, closes the link setting, and prints B immediately next to it. A points to the reserved example address and B has no link.

**What you should see:** Row 6 contains AB. The expected lines name A's destination and say B has no link. Only cell URI readback, not the visible letters or their styling, checks those destinations.

![A link stops before the next letter on st in an isolated X11 window (test demo)](pairs/2026-11-16T215438Z-1131/run.lisp.evidence/2026-11-16T215438Z-1131/1/1/captures/osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor--demo.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *demo*: the test could not read the link attached to the cell

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor/README.md)

<sub>`osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor` · status draft · tests `osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T215438Z-1131`, primary cold run of a paired acquisition, recorded 2026-11-16T21:54:38Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment b82584715e6d6505dbb0af701d5dc7bfd89159b4bbb0f64e377cf8b7848f8dc5.
- Note from test `osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor#demo`: cell hyperlink metadata is unavailable
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="osc8-hyperlinks-cells-overwrite-clears-link"></a>

## ❔ Replacing a letter removes its old link

The demo paints linked AB, closes the link setting, moves back over A and replaces it with an ordinary X. B is left untouched.

**What you should see:** Row 6 contains XB. X should have no link, while B still points to the expected address printed below. The library checks cell URIs; the window picture cannot establish them.

![Replacing a letter removes its old link on st in an isolated X11 window (test demo)](pairs/2026-11-16T215527Z-f71d/run.lisp.evidence/2026-11-16T215527Z-f71d/1/1/captures/osc8-hyperlinks-cells-overwrite-clears-link--demo.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *demo*: the test could not read the link attached to the cell

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/osc8-hyperlinks/cells/overwrite-clears-link/README.md)

<sub>`osc8-hyperlinks/cells/overwrite-clears-link` · status draft · tests `osc8-hyperlinks/cells/overwrite-clears-link#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T215527Z-f71d`, primary cold run of a paired acquisition, recorded 2026-11-16T21:55:27Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment b82584715e6d6505dbb0af701d5dc7bfd89159b4bbb0f64e377cf8b7848f8dc5.
- Note from test `osc8-hyperlinks/cells/overwrite-clears-link#demo`: cell hyperlink metadata is unavailable
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="osc8-hyperlinks-parser-st-keeps-control-text-invisible"></a>

## ❔ Link instructions stay invisible

The demo writes A, asks for a link on B, then closes the link setting and writes C. The address and the invisible instructions must not appear as extra text, even if the terminal ignores the link request.

**What you should see:** Row 6 must start with ABC followed by blank space. The expected line below also says ABC. This picture checks visible text only; it cannot show whether B has a stored link.

![Link instructions stay invisible on st in an isolated X11 window (test demo)](pairs/2026-11-16T215504Z-a333/run.lisp.evidence/2026-11-16T215504Z-a333/1/1/captures/osc8-hyperlinks-parser-st-keeps-control-text-invisible--demo.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *demo*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/osc8-hyperlinks/parser/st-keeps-control-text-invisible/README.md)

<sub>`osc8-hyperlinks/parser/st-keeps-control-text-invisible` · status draft · tests `osc8-hyperlinks/parser/st-keeps-control-text-invisible#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T215504Z-a333`, primary cold run of a paired acquisition, recorded 2026-11-16T21:55:04Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment b82584715e6d6505dbb0af701d5dc7bfd89159b4bbb0f64e377cf8b7848f8dc5.
- Note from test `osc8-hyperlinks/parser/st-keeps-control-text-invisible#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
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
| osc8-hyperlinks | — | 0% (0/5) | 5 | 0 | 0 | 0 | 0 | 5 | 0 | 0 |
| osc8-hyperlinks (own) | — | 0% (0/5) | 5 | 0 | 0 | 0 | 0 | 5 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| osc8-hyperlinks | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| osc8-hyperlinks (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-11-16T215527Z-f71d`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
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
- Run `2026-11-16T215504Z-a333`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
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
- Run `2026-11-16T215501Z-f495`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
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
- Run `2026-11-16T215438Z-1131`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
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
- Run `2026-11-16T215412Z-3954`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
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
