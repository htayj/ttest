# How Ghostty GUI in an isolated X11 window did against XTerm identification and state queries (XTGETTCAP, XTVERSION, XTREPORTSGR, XTCHECKSUM)

Ghostty GUI running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 5 behaviours: 2 pass, 1 fail, 2 unsupported.

<sub>Verification of the rules themselves: 5 awaiting re-verification.</sub>

<sub>ttest scorecard · terminal `ghostty` 1.4.0 · standard `xterm-queries`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 5 behaviours in [XTerm identification and state queries (XTGETTCAP, XTVERSION, XTREPORTSGR, XTCHECKSUM)](../../library/README.md#xterm-queries).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Switching how the screen checksum is worked out](#xterm-queries-checksum-xtchecksum-bit-one-stops-negation) | A terminal can add up the character codes in a rectangle of the screen and report the total, a checksum that test programs use to check what is on the screen. |
| ✅ pass | [Asking the terminal for its name and version](#xterm-queries-queries-xtversion-reports-name-and-version) | A program can ask the terminal which program it is and which version it runs, and the terminal answers with a short coded reply that spells out its name, for example XTerm(412). |
| ❌ fail | [Asking the terminal for one of its capabilities by name](#xterm-queries-queries-xtgettcap-answers-known-capability) | Instead of trusting a database of terminal descriptions that may be out of date, a program can ask the terminal itself about a capability, such as how many colours it can show. |
| 🚫 unsupported | [Being told plainly that a capability is unknown](#xterm-queries-queries-xtgettcap-rejects-unknown-capability) | When a program asks the terminal about a capability it does not know, the terminal should say so with a short "invalid" reply rather than stay silent. |
| 🚫 unsupported | [Asking which text styles a stretch of the screen has](#xterm-queries-queries-xtreportsgr-reports-common-attributes) | A program can ask the terminal which styles, such as bold or underline, are used by the text in a given rectangle of the screen. |

<a id="xterm-queries-checksum-xtchecksum-bit-one-stops-negation"></a>

## ✅ Switching how the screen checksum is worked out

A terminal can add up the character codes in a rectangle of the screen and report the total, a checksum that test programs use to check what is on the screen. By default xterm reports the total turned negative, as DEC's VT420 did; a program can ask for the plain total instead and switch back afterwards. Programs that compare checksums across terminals need to know which way the total is reported.

**What you should see:** An A was written on row 15 and the terminal was asked three times for the checksum of that one cell. First the default, which must read ESC P 1 ! ~ F F B F ESC \\ (the negative total); then, after switching to the plain total, ESC P 2 ! ~ 0 0 4 1 ESC \\ (41 is the code of A); then, after switching back, ESC P 3 ! ~ F F B F ESC \\ again. Each "Terminal answered:" line must match the "Correct answer:" line above it. The same number in all three answers means the switch did nothing; "(no answer)" means the terminal does not report checksums at all.

![Switching how the screen checksum is worked out on Ghostty GUI in an isolated X11 window (test demo)](../media/f0/f05d3a50f35a41abd2ad27e6eb48798762779989c6b3b990183332739296dc8f.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-queries/checksum/xtchecksum-bit-one-stops-negation/README.md)

<sub>`xterm-queries/checksum/xtchecksum-bit-one-stops-negation` · status Awaiting re-verification (recorded: verified) · tests `xterm-queries/checksum/xtchecksum-bit-one-stops-negation#plain-total` ✅, `xterm-queries/checksum/xtchecksum-bit-one-stops-negation#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110934Z-c03c`, single session with resets between cases, recorded 2026-12-19T11:09:34Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment b998c2b1614396a04b261dc041bf7abf22f4457294e2f084db6656e8a4d902c1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-queries-queries-xtversion-reports-name-and-version"></a>

## ✅ Asking the terminal for its name and version

A program can ask the terminal which program it is and which version it runs, and the terminal answers with a short coded reply that spells out its name, for example XTerm(412). Editors and terminal libraries use the answer to switch features on or to work around a bug in one particular version, which the older device-identification replies cannot tell apart.

**What you should see:** The terminal was asked for its name and version. The line "Terminal answered:" shows the reply character by character: it starts with ESC P &gt; |, then comes the terminal's name and version, and it ends with ESC \\. xterm 412 answers ESC P &gt; | X T e r m ( 4 1 2 ) ESC \\, the same as the line "Correct answer:" above it. Another terminal names itself instead, but the reply must still start with ESC P &gt; | and end with ESC \\. "(no answer)" means the terminal does not support the question.

![Asking the terminal for its name and version on Ghostty GUI in an isolated X11 window (test demo)](../media/a3/a39630ae02a7183b8927a52d735064ade66c1c24b646d3744eab60f3cb2a686f.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-queries/queries/xtversion-reports-name-and-version/README.md)

<sub>`xterm-queries/queries/xtversion-reports-name-and-version` · status Awaiting re-verification (recorded: verified) · tests `xterm-queries/queries/xtversion-reports-name-and-version#no-parameter` ✅, `xterm-queries/queries/xtversion-reports-name-and-version#zero-parameter` ✅, `xterm-queries/queries/xtversion-reports-name-and-version#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110934Z-c03c`, single session with resets between cases, recorded 2026-12-19T11:09:34Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment b998c2b1614396a04b261dc041bf7abf22f4457294e2f084db6656e8a4d902c1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-queries-queries-xtgettcap-answers-known-capability"></a>

## ❌ Asking the terminal for one of its capabilities by name

Instead of trusting a database of terminal descriptions that may be out of date, a program can ask the terminal itself about a capability, such as how many colours it can show. The terminal answers with the capability's name and its value, both spelled as hexadecimal digits. Editors such as vim use this to learn what the terminal really supports.

**What you should see:** The terminal was asked how many colours it has (the capability Co, sent as the hexadecimal digits 4 3 6 f). The line "Terminal answered:" must start like the line "Correct answer:" above it: ESC P 1 + r, the name 4 3 6 f again, then =. After the = comes the number of colours in hexadecimal digits; xterm with 256 colours sends 3 2 3 5 3 6, the digits of "256", and the reply ends with ESC \\. A reply starting ESC P 0 + r means the terminal claims not to know the name; "(no answer)" means it does not support the question.

![Asking the terminal for one of its capabilities by name on Ghostty GUI in an isolated X11 window (test demo)](../media/5f/5f55af7781af0f3fec80cf41b7ebce93b8780aef333bb9279343f94d1e4cbe60.png)

**What went wrong**

- Test *colours*: expected an answer like `ESC P 4 3 6 f = … ESC \ (ST terminator)`; it answered `ESC P 1 + r 4 3 6 F = 3 2 3 5 3 6 ESC \`
- Test *terminal-name*: expected an answer like `ESC P 5 4 4 e = … ESC \ (ST terminator)`; it answered `ESC P 1 + r 5 4 4 E = 7 8 7 4 6 5 7 2 6 D 2 D 6 7 6 8 6 F 7 3 7 4 7 4 7 9 ESC \`
- Test *demo*: expected an answer like `ESC P 4 3 6 f = … ESC \ (ST terminator)`; it answered `ESC P 1 + r 4 3 6 F = 3 2 3 5 3 6 ESC \`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-queries/queries/xtgettcap-answers-known-capability/README.md)

<sub>`xterm-queries/queries/xtgettcap-answers-known-capability` · status Awaiting re-verification (recorded: verified) · tests `xterm-queries/queries/xtgettcap-answers-known-capability#colours` ❌, `xterm-queries/queries/xtgettcap-answers-known-capability#terminal-name` ❌, `xterm-queries/queries/xtgettcap-answers-known-capability#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110934Z-c03c`, single session with resets between cases, recorded 2026-12-19T11:09:34Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment b998c2b1614396a04b261dc041bf7abf22f4457294e2f084db6656e8a4d902c1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-queries-queries-xtgettcap-rejects-unknown-capability"></a>

## 🚫 Being told plainly that a capability is unknown

When a program asks the terminal about a capability it does not know, the terminal should say so with a short "invalid" reply rather than stay silent. A program that gets no reply has to wait for a timeout before it can go on, so a clear refusal keeps start-up fast.

**What you should see:** The terminal was asked about a capability called zz, which no terminal has (sent as the hexadecimal digits 7 a 7 a). The line "Terminal answered:" must read ESC P 0 + r ESC \\, like the line "Correct answer:" above it; the 0 after ESC P means "not known". A reply with 1 instead of 0 claims a capability that does not exist, and "(no answer)" means the terminal left the question unanswered.

![Being told plainly that a capability is unknown on Ghostty GUI in an isolated X11 window (test demo)](../media/af/af7e2715dc1d54a05a9e76438f0f1a8251cce8019ef827e19925bb9c444a8fb5.png)

**What went wrong**

- Test *unknown-name*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-queries/queries/xtgettcap-rejects-unknown-capability/README.md)

<sub>`xterm-queries/queries/xtgettcap-rejects-unknown-capability` · status Awaiting re-verification (recorded: verified) · tests `xterm-queries/queries/xtgettcap-rejects-unknown-capability#unknown-name` 🚫, `xterm-queries/queries/xtgettcap-rejects-unknown-capability#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110934Z-c03c`, single session with resets between cases, recorded 2026-12-19T11:09:34Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment b998c2b1614396a04b261dc041bf7abf22f4457294e2f084db6656e8a4d902c1.
- Note from test `xterm-queries/queries/xtgettcap-rejects-unknown-capability#unknown-name`: no reply before the sentinel
- Note from test `xterm-queries/queries/xtgettcap-rejects-unknown-capability#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-queries-queries-xtreportsgr-reports-common-attributes"></a>

## 🚫 Asking which text styles a stretch of the screen has

A program can ask the terminal which styles, such as bold or underline, are used by the text in a given rectangle of the screen. The answer lists only the styles that every character in the rectangle has in common. Test programs use it to check that text was drawn in the right style without looking at the screen.

**What you should see:** Row 5 holds AB in bold underlined letters followed by a plain C. The terminal was asked twice which styles the characters share. For A and B together the line "Terminal answered:" must read ESC \[ 0 ; 1 ; 4 m (bold is 1, underline is 4). For A, B and C together it must read ESC \[ 0 m, because the plain C shares no style with them. Each answer sits under its "Correct answer:" line; a different reply means the terminal reports styles the letters do not share, or misses ones they do.

![Asking which text styles a stretch of the screen has on Ghostty GUI in an isolated X11 window (test demo)](../media/ec/ec36e5cdc2cf71141451f0725ac230e687bcee2236b0b3deee8b289a10748ccb.png)

**What went wrong**

- Test *shared-attributes*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *nothing-in-common*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-queries/queries/xtreportsgr-reports-common-attributes/README.md)

<sub>`xterm-queries/queries/xtreportsgr-reports-common-attributes` · status Awaiting re-verification (recorded: verified) · tests `xterm-queries/queries/xtreportsgr-reports-common-attributes#shared-attributes` 🚫, `xterm-queries/queries/xtreportsgr-reports-common-attributes#nothing-in-common` 🚫, `xterm-queries/queries/xtreportsgr-reports-common-attributes#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110934Z-c03c`, single session with resets between cases, recorded 2026-12-19T11:09:34Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment b998c2b1614396a04b261dc041bf7abf22f4457294e2f084db6656e8a4d902c1.
- Note from test `xterm-queries/queries/xtreportsgr-reports-common-attributes#shared-attributes`: no reply before the sentinel
- Note from test `xterm-queries/queries/xtreportsgr-reports-common-attributes#nothing-in-common`: no reply before the sentinel
- Note from test `xterm-queries/queries/xtreportsgr-reports-common-attributes#demo`: no reply before the sentinel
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
| xterm-queries | — (2/5, n<10) | 100% (5/5) | 5 | 2 | 1 | 0 | 2 | 0 | 0 | 0 |
| xterm-queries (own) | — (2/5, n<10) | 100% (5/5) | 5 | 2 | 1 | 0 | 2 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-queries | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-queries (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-19T110934Z-c03c`: single session with resets between cases · no level limit · 5 behaviours
- device attributes (DA1): `?62;22;52c`
- secondary device attributes (DA2): `>1;10;0c`
- version (XTVERSION): `ghostty 1.4.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.

</details>
