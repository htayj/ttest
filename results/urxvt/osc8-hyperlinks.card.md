# How rxvt-unicode in an isolated X11 window did against OSC 8 hyperlinks

rxvt-unicode running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 5 behaviours: 1 pass, 4 unsupported.

<sub>Verification of the rules themselves: 5 draft.</sub>

<sub>ttest scorecard · terminal `urxvt` 9.31 · standard `osc8-hyperlinks`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 5 behaviours in [OSC 8 hyperlinks](../../library/README.md#osc8-hyperlinks).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| 🚫 unsupported | [Closing a link twice leaves ordinary text](#osc8-hyperlinks-cells-close-already-closed) | The demo closes the link setting twice, then prints X. |
| 🚫 unsupported | [Switching directly to a different link](#osc8-hyperlinks-cells-direct-switch-changes-target) | The demo prints A with one destination, changes directly to a second destination and prints B, then closes the link setting. |
| 🚫 unsupported | [A link stops before the next letter](#osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor) | The demo prints a linked A, closes the link setting, and prints B immediately next to it. |
| 🚫 unsupported | [Replacing a letter removes its old link](#osc8-hyperlinks-cells-overwrite-clears-link) | The demo paints linked AB, closes the link setting, moves back over A and replaces it with an ordinary X. |
| ✅ pass | [Link instructions stay invisible](#osc8-hyperlinks-parser-st-keeps-control-text-invisible) | The demo writes A, asks for a link on B, then closes the link setting and writes C. |

<a id="osc8-hyperlinks-cells-close-already-closed"></a>

## 🚫 Closing a link twice leaves ordinary text

The demo closes the link setting twice, then prints X. X should be ordinary text, with no stored destination.

**What you should see:** Row 6 contains X. The expected line says that X has no link. A library cell readback checks that invisible property; a window picture cannot prove it.

![Closing a link twice leaves ordinary text on rxvt-unicode in an isolated X11 window (test demo)](pairs/2026-12-01T074149Z-fc34/run.lisp.evidence/2026-12-01T074149Z-fc34/1/2/captures/osc8-hyperlinks-cells-close-already-closed--demo.png)

**What went wrong**

- Test *scored*: this version of the terminal has no code for hyperlinks, so it does not support this. ttest checked the terminal's source (rxvt-unicode 9.31, src/command.C:process\_xterm\_seq and src/rxvt.h have no OSC 8 selector) and saw the terminal answer a question sent straight after the link request, so the request did reach it
- Test *demo*: this version of the terminal has no code for hyperlinks, so it does not support this. ttest checked the terminal's source (rxvt-unicode 9.31, src/command.C:process\_xterm\_seq and src/rxvt.h have no OSC 8 selector) and saw the terminal answer a question sent straight after the link request, so the request did reach it

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/osc8-hyperlinks/cells/close-already-closed/README.md)

<sub>`osc8-hyperlinks/cells/close-already-closed` · status draft · tests `osc8-hyperlinks/cells/close-already-closed#scored` 🚫, `osc8-hyperlinks/cells/close-already-closed#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T074149Z-fc34`, primary cold run of a paired acquisition, recorded 2026-12-01T07:41:49Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2d1b34bce7be16f8f33698dbc625e51991cab608`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b485ae55b8d6c6f616353bba3719a79abca9aac5f6a040b9fbd63f01d0e9b306.
- Note from test `osc8-hyperlinks/cells/close-already-closed#scored`: rxvt-unicode 9.31, src/command.C:process\_xterm\_seq and src/rxvt.h have no OSC 8 selector; the terminal answered the processing fence after the authored OSC 8
- Note from test `osc8-hyperlinks/cells/close-already-closed#demo`: rxvt-unicode 9.31, src/command.C:process\_xterm\_seq and src/rxvt.h have no OSC 8 selector; the terminal answered the processing fence after the authored OSC 8
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="osc8-hyperlinks-cells-direct-switch-changes-target"></a>

## 🚫 Switching directly to a different link

The demo prints A with one destination, changes directly to a second destination and prints B, then closes the link setting.

**What you should see:** Row 6 contains AB. The expected lines list a different reserved destination for each letter. Cell URI readback checks the difference; identical-looking letters in a screenshot do not prove it.

![Switching directly to a different link on rxvt-unicode in an isolated X11 window (test demo)](pairs/2026-12-01T074149Z-fc34/run.lisp.evidence/2026-12-01T074149Z-fc34/1/4/captures/osc8-hyperlinks-cells-direct-switch-changes-target--demo.png)

**What went wrong**

- Test *scored*: this version of the terminal has no code for hyperlinks, so it does not support this. ttest checked the terminal's source (rxvt-unicode 9.31, src/command.C:process\_xterm\_seq and src/rxvt.h have no OSC 8 selector) and saw the terminal answer a question sent straight after the link request, so the request did reach it
- Test *demo*: this version of the terminal has no code for hyperlinks, so it does not support this. ttest checked the terminal's source (rxvt-unicode 9.31, src/command.C:process\_xterm\_seq and src/rxvt.h have no OSC 8 selector) and saw the terminal answer a question sent straight after the link request, so the request did reach it

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/osc8-hyperlinks/cells/direct-switch-changes-target/README.md)

<sub>`osc8-hyperlinks/cells/direct-switch-changes-target` · status draft · tests `osc8-hyperlinks/cells/direct-switch-changes-target#scored` 🚫, `osc8-hyperlinks/cells/direct-switch-changes-target#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T074149Z-fc34`, primary cold run of a paired acquisition, recorded 2026-12-01T07:41:49Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2d1b34bce7be16f8f33698dbc625e51991cab608`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b485ae55b8d6c6f616353bba3719a79abca9aac5f6a040b9fbd63f01d0e9b306.
- Note from test `osc8-hyperlinks/cells/direct-switch-changes-target#scored`: rxvt-unicode 9.31, src/command.C:process\_xterm\_seq and src/rxvt.h have no OSC 8 selector; the terminal answered the processing fence after the authored OSC 8
- Note from test `osc8-hyperlinks/cells/direct-switch-changes-target#demo`: rxvt-unicode 9.31, src/command.C:process\_xterm\_seq and src/rxvt.h have no OSC 8 selector; the terminal answered the processing fence after the authored OSC 8
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor"></a>

## 🚫 A link stops before the next letter

The demo prints a linked A, closes the link setting, and prints B immediately next to it. A points to the reserved example address and B has no link.

**What you should see:** Row 6 contains AB. The expected lines name A's destination and say B has no link. Only cell URI readback, not the visible letters or their styling, checks those destinations.

![A link stops before the next letter on rxvt-unicode in an isolated X11 window (test demo)](pairs/2026-12-01T074149Z-fc34/run.lisp.evidence/2026-12-01T074149Z-fc34/1/6/captures/osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor--demo.png)

**What went wrong**

- Test *scored*: this version of the terminal has no code for hyperlinks, so it does not support this. ttest checked the terminal's source (rxvt-unicode 9.31, src/command.C:process\_xterm\_seq and src/rxvt.h have no OSC 8 selector) and saw the terminal answer a question sent straight after the link request, so the request did reach it
- Test *demo*: this version of the terminal has no code for hyperlinks, so it does not support this. ttest checked the terminal's source (rxvt-unicode 9.31, src/command.C:process\_xterm\_seq and src/rxvt.h have no OSC 8 selector) and saw the terminal answer a question sent straight after the link request, so the request did reach it

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor/README.md)

<sub>`osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor` · status draft · tests `osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor#scored` 🚫, `osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T074149Z-fc34`, primary cold run of a paired acquisition, recorded 2026-12-01T07:41:49Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2d1b34bce7be16f8f33698dbc625e51991cab608`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b485ae55b8d6c6f616353bba3719a79abca9aac5f6a040b9fbd63f01d0e9b306.
- Note from test `osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor#scored`: rxvt-unicode 9.31, src/command.C:process\_xterm\_seq and src/rxvt.h have no OSC 8 selector; the terminal answered the processing fence after the authored OSC 8
- Note from test `osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor#demo`: rxvt-unicode 9.31, src/command.C:process\_xterm\_seq and src/rxvt.h have no OSC 8 selector; the terminal answered the processing fence after the authored OSC 8
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="osc8-hyperlinks-cells-overwrite-clears-link"></a>

## 🚫 Replacing a letter removes its old link

The demo paints linked AB, closes the link setting, moves back over A and replaces it with an ordinary X. B is left untouched.

**What you should see:** Row 6 contains XB. X should have no link, while B still points to the expected address printed below. The library checks cell URIs; the window picture cannot establish them.

![Replacing a letter removes its old link on rxvt-unicode in an isolated X11 window (test demo)](pairs/2026-12-01T074149Z-fc34/run.lisp.evidence/2026-12-01T074149Z-fc34/1/8/captures/osc8-hyperlinks-cells-overwrite-clears-link--demo.png)

**What went wrong**

- Test *scored*: this version of the terminal has no code for hyperlinks, so it does not support this. ttest checked the terminal's source (rxvt-unicode 9.31, src/command.C:process\_xterm\_seq and src/rxvt.h have no OSC 8 selector) and saw the terminal answer a question sent straight after the link request, so the request did reach it
- Test *demo*: this version of the terminal has no code for hyperlinks, so it does not support this. ttest checked the terminal's source (rxvt-unicode 9.31, src/command.C:process\_xterm\_seq and src/rxvt.h have no OSC 8 selector) and saw the terminal answer a question sent straight after the link request, so the request did reach it

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/osc8-hyperlinks/cells/overwrite-clears-link/README.md)

<sub>`osc8-hyperlinks/cells/overwrite-clears-link` · status draft · tests `osc8-hyperlinks/cells/overwrite-clears-link#scored` 🚫, `osc8-hyperlinks/cells/overwrite-clears-link#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T074149Z-fc34`, primary cold run of a paired acquisition, recorded 2026-12-01T07:41:49Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2d1b34bce7be16f8f33698dbc625e51991cab608`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b485ae55b8d6c6f616353bba3719a79abca9aac5f6a040b9fbd63f01d0e9b306.
- Note from test `osc8-hyperlinks/cells/overwrite-clears-link#scored`: rxvt-unicode 9.31, src/command.C:process\_xterm\_seq and src/rxvt.h have no OSC 8 selector; the terminal answered the processing fence after the authored OSC 8
- Note from test `osc8-hyperlinks/cells/overwrite-clears-link#demo`: rxvt-unicode 9.31, src/command.C:process\_xterm\_seq and src/rxvt.h have no OSC 8 selector; the terminal answered the processing fence after the authored OSC 8
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="osc8-hyperlinks-parser-st-keeps-control-text-invisible"></a>

## ✅ Link instructions stay invisible

The demo writes A, asks for a link on B, then closes the link setting and writes C. The address and the invisible instructions must not appear as extra text, even if the terminal ignores the link request.

**What you should see:** Row 6 must start with ABC followed by blank space. The expected line below also says ABC. This picture checks visible text only; it cannot show whether B has a stored link.

![Link instructions stay invisible on rxvt-unicode in an isolated X11 window (test demo)](pairs/2026-12-01T074149Z-fc34/run.lisp.evidence/2026-12-01T074149Z-fc34/1/10/captures/osc8-hyperlinks-parser-st-keeps-control-text-invisible--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/osc8-hyperlinks/parser/st-keeps-control-text-invisible/README.md)

<sub>`osc8-hyperlinks/parser/st-keeps-control-text-invisible` · status draft · tests `osc8-hyperlinks/parser/st-keeps-control-text-invisible#scored` ✅, `osc8-hyperlinks/parser/st-keeps-control-text-invisible#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T074149Z-fc34`, primary cold run of a paired acquisition, recorded 2026-12-01T07:41:49Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2d1b34bce7be16f8f33698dbc625e51991cab608`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b485ae55b8d6c6f616353bba3719a79abca9aac5f6a040b9fbd63f01d0e9b306.
- Note from test `osc8-hyperlinks/parser/st-keeps-control-text-invisible#scored`: Readback: printed screen contents
- Note from test `osc8-hyperlinks/parser/st-keeps-control-text-invisible#demo`: Readback: printed screen contents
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
| osc8-hyperlinks | — (1/5, n<10) | 100% (5/5) | 5 | 1 | 0 | 0 | 4 | 0 | 0 | 0 |
| osc8-hyperlinks (own) | — (1/5, n<10) | 100% (5/5) | 5 | 1 | 0 | 0 | 4 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| osc8-hyperlinks | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| osc8-hyperlinks (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-12-01T074149Z-fc34`: primary cold run of a paired acquisition · no level limit · 5 behaviours
- device attributes (DA1): `?1;2c`
- secondary device attributes (DA2): `>85;95;0c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :text :attributes nil :rows 24 :dumps ("c573d73f0c30b96dba7a825b403265d7ffb2aeff68b365e47bd53aba10c8a8f7" "d6b1220615917165143db37782fc203ba60bc2c376d685b5f0be615f2bed0e02"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.

</details>
