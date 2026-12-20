# How xterm requesting an eight-bit German VT220 dialect did against OSC 52 Manipulate Selection Data

xterm identifying as a VT220 with UTF-8 disabled and the German keyboard dialect requested. This is a diagnostic configuration for national alphabets, not proof that the dialect works or the correct letters are drawn. It is a modern stand-in, not DEC firmware.

The newest results recorded outcomes for 1 behaviour: 1 pass.

<sub>Verification of the rules themselves: 1 awaiting re-verification.</sub>

<sub>ttest scorecard · terminal `xterm-220-nrcs` 412 · standard `osc-52-clipboard`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers the only behaviour in [OSC 52 Manipulate Selection Data](../../library/README.md#osc-52-clipboard).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Copying to the clipboard from a program, and reading it back](#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection) | A program running in the terminal, even on another computer over ssh, can put text on the desktop's clipboard by sending it through the terminal, so that copying in a remote editor lands in the local clipboard. |

<a id="osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection"></a>

## ✅ Copying to the clipboard from a program, and reading it back

A program running in the terminal, even on another computer over ssh, can put text on the desktop's clipboard by sending it through the terminal, so that copying in a remote editor lands in the local clipboard. A program can also ask what is on the clipboard. Because this lets programs read the clipboard, many terminals switch the reading half off by default.

**What you should see:** The word ttest was put on the clipboard (sent as dHRlc3Q=, its base64 spelling), then the terminal was asked what the clipboard holds. The line "Terminal answered:" must read ESC \] 5 2 ; c ; d H R l c 3 Q = ESC \\, like the line "Correct answer:" above it. Other letters after c ; mean the clipboard holds something else; "(no answer)" means the terminal does not let programs read the clipboard, so the copy could not be checked.

![Copying to the clipboard from a program, and reading it back on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/d7/d7942e2786b680b071220fd445342ba5a4d5b06fbdf9fd8a2c3263cfd450d8a3.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection/README.md)

<sub>`osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection` · status Awaiting re-verification (recorded: verified) · tests `osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection#clipboard` ✅, `osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection#primary` ✅, `osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T115921Z-bfb9`, single session with resets between cases, recorded 2026-12-19T11:59:21Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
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
| osc-52-clipboard | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| osc-52-clipboard (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| osc-52-clipboard | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| osc-52-clipboard (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-19T115921Z-bfb9`: single session with resets between cases · no level limit · 1 behaviour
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
