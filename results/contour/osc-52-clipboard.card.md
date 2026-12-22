# How Contour in an isolated X11 window did against OSC 52 Manipulate Selection Data

Contour running on a private display with a fixed font and a fresh configuration, with its tab bar, status line, scrollbar and animations turned off. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 1 behaviour: 1 unsupported.

<sub>Verification of the rules themselves: 1 awaiting re-verification.</sub>

<sub>ttest scorecard · terminal `contour` 0.8.0.9335 · standard `osc-52-clipboard`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers the only behaviour in [OSC 52 Manipulate Selection Data](../../library/README.md#osc-52-clipboard).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| 🚫 unsupported | [Copying to the clipboard from a program, and reading it back](#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection) | A program running in the terminal, even on another computer over ssh, can put text on the desktop's clipboard by sending it through the terminal, so that copying in a remote editor lands in the local clipboard. |

<a id="osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection"></a>

## 🚫 Copying to the clipboard from a program, and reading it back

A program running in the terminal, even on another computer over ssh, can put text on the desktop's clipboard by sending it through the terminal, so that copying in a remote editor lands in the local clipboard. A program can also ask what is on the clipboard. Because this lets programs read the clipboard, many terminals switch the reading half off by default.

**What you should see:** The word ttest was put on the clipboard (sent as dHRlc3Q=, its base64 spelling), then the terminal was asked what the clipboard holds. The line "Terminal answered:" must read ESC \] 5 2 ; c ; d H R l c 3 Q = ESC \\, like the line "Correct answer:" above it. Other letters after c ; mean the clipboard holds something else; "(no answer)" means the terminal does not let programs read the clipboard, so the copy could not be checked.

![Copying to the clipboard from a program, and reading it back on Contour in an isolated X11 window (test demo)](../media/63/638b7a7416fd22fa139a718dadf03eb68e534f6e53c830c446146991063fa3e7.png)

**What went wrong**

- Test *clipboard*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *primary*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection/README.md)

<sub>`osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection` · status Awaiting re-verification (recorded: verified) · tests `osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection#clipboard` 🚫, `osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection#primary` 🚫, `osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T111150Z-7453`, single cold capture, recorded 2026-12-20T11:11:50Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment cc755251adf88ee996b21030c77d409659ac0bb24b432cfe994fe8c602eba40a.
- Note from test `osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection#clipboard`: no reply before the sentinel
- Note from test `osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection#primary`: no reply before the sentinel
- Note from test `osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection#demo`: no reply before the sentinel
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
| osc-52-clipboard | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |
| osc-52-clipboard (own) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| osc-52-clipboard | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| osc-52-clipboard (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-20T111150Z-7453`: single cold capture · no level limit · 1 behaviour
- device attributes (DA1): `?65;1;3;4;7;9;18;21;22;29;52;314c`
- secondary device attributes (DA2): `>65;800;0c`
- version (XTVERSION): `contour 0.8.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("1200;DejaVu Sans Mono;auto;auto;auto;emoji"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.

</details>
