# How libghostty-vt, Ghostty's terminal library (no window) did against XTerm identification and state queries (XTGETTCAP, XTVERSION, XTREPORTSGR, XTCHECKSUM)

The terminal-emulation library from the Ghostty project, driven directly by ttest with no window and no tty. It is not the Ghostty application, so these results say nothing about Ghostty itself. Its pictures are drawn by ttest from the library's screen contents, not screenshots.

The newest results recorded outcomes for 5 behaviours: 1 pass, 4 unsupported.

<sub>Verification of the rules themselves: 5 awaiting re-verification.</sub>

<sub>ttest scorecard · terminal `ghostty-vt` 0.1.0-unstable-2026-08-06 · standard `xterm-queries`</sub>

This card covers all 5 behaviours in [XTerm identification and state queries (XTGETTCAP, XTVERSION, XTREPORTSGR, XTCHECKSUM)](../../library/README.md#xterm-queries).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| 🚫 unsupported | [Switching how the screen checksum is worked out](#xterm-queries-checksum-xtchecksum-bit-one-stops-negation) | A terminal can add up the character codes in a rectangle of the screen and report the total, a checksum that test programs use to check what is on the screen. |
| ✅ pass | [Asking the terminal for its name and version](#xterm-queries-queries-xtversion-reports-name-and-version) | A program can ask the terminal which program it is and which version it runs, and the terminal answers with a short coded reply that spells out its name, for example XTerm(412). |
| 🚫 unsupported | [Asking the terminal for one of its capabilities by name](#xterm-queries-queries-xtgettcap-answers-known-capability) | Instead of trusting a database of terminal descriptions that may be out of date, a program can ask the terminal itself about a capability, such as how many colours it can show. |
| 🚫 unsupported | [Being told plainly that a capability is unknown](#xterm-queries-queries-xtgettcap-rejects-unknown-capability) | When a program asks the terminal about a capability it does not know, the terminal should say so with a short "invalid" reply rather than stay silent. |
| 🚫 unsupported | [Asking which text styles a stretch of the screen has](#xterm-queries-queries-xtreportsgr-reports-common-attributes) | A program can ask the terminal which styles, such as bold or underline, are used by the text in a given rectangle of the screen. |

<a id="xterm-queries-checksum-xtchecksum-bit-one-stops-negation"></a>

## 🚫 Switching how the screen checksum is worked out

A terminal can add up the character codes in a rectangle of the screen and report the total, a checksum that test programs use to check what is on the screen. By default xterm reports the total turned negative, as DEC's VT420 did; a program can ask for the plain total instead and switch back afterwards. Programs that compare checksums across terminals need to know which way the total is reported.

**What you should see:** An A was written on row 15 and the terminal was asked three times for the checksum of that one cell. First the default, which must read ESC P 1 ! ~ F F B F ESC \\ (the negative total); then, after switching to the plain total, ESC P 2 ! ~ 0 0 4 1 ESC \\ (41 is the code of A); then, after switching back, ESC P 3 ! ~ F F B F ESC \\ again. Each "Terminal answered:" line must match the "Correct answer:" line above it. The same number in all three answers means the switch did nothing; "(no answer)" means the terminal does not report checksums at all.

![Switching how the screen checksum is worked out on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T212707Z-ad6c/run.lisp.evidence/xterm-queries/checksum/xtchecksum-bit-one-stops-negation--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 59
+--------------------------------------------------------------------------------+
|Switching how the screen checksum is worked out                                 |
|                                                                                |
|The terminal was asked three times for the checksum of the A on row 15.         |
|First with the default recipe (a negative total):                               |
|Correct answer:      ESC P 1 ! ~ F F B F ESC \                                  |
|Terminal answered:   (no answer)                                                |
|Then after switching to the plain total (41 is the code of A):                  |
|Correct answer:      ESC P 2 ! ~ 0 0 4 1 ESC \                                  |
|Terminal answered:   (not checked: an earlier step failed)                      |
|Then after switching back to the default:                                       |
|Correct answer:      ESC P 3 ! ~ F F B F ESC \                                  |
|Terminal answered:   (not checked: an earlier step failed)                      |
|                                                                                |
|                                                                                |
|A <- the cell that was added up                                                 |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *plain-total*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-queries/checksum/xtchecksum-bit-one-stops-negation/README.md)

<sub>`xterm-queries/checksum/xtchecksum-bit-one-stops-negation` · status Awaiting re-verification (recorded: verified) · tests `xterm-queries/checksum/xtchecksum-bit-one-stops-negation#plain-total` 🚫, `xterm-queries/checksum/xtchecksum-bit-one-stops-negation#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T212707Z-ad6c`, reference run, recorded 2026-11-20T21:27:07Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Note from test `xterm-queries/checksum/xtchecksum-bit-one-stops-negation#plain-total`: no reply before the sentinel
- Note from test `xterm-queries/checksum/xtchecksum-bit-one-stops-negation#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-queries-queries-xtversion-reports-name-and-version"></a>

## ✅ Asking the terminal for its name and version

A program can ask the terminal which program it is and which version it runs, and the terminal answers with a short coded reply that spells out its name, for example XTerm(412). Editors and terminal libraries use the answer to switch features on or to work around a bug in one particular version, which the older device-identification replies cannot tell apart.

**What you should see:** The terminal was asked for its name and version. The line "Terminal answered:" shows the reply character by character: it starts with ESC P &gt; |, then comes the terminal's name and version, and it ends with ESC \\. xterm 412 answers ESC P &gt; | X T e r m ( 4 1 2 ) ESC \\, the same as the line "Correct answer:" above it. Another terminal names itself instead, but the reply must still start with ESC P &gt; | and end with ESC \\. "(no answer)" means the terminal does not support the question.

![Asking the terminal for its name and version on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T212707Z-ad6c/run.lisp.evidence/xterm-queries/queries/xtversion-reports-name-and-version--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 57
+--------------------------------------------------------------------------------+
|Asking the terminal for its name and version                                    |
|                                                                                |
|The terminal was asked which program it is and which version it runs.           |
|The reply starts with ESC P > |, names the terminal and ends with ESC \.        |
|                                                                                |
|Correct answer:      ESC P > | X T e r m ( 4 1 2 ) ESC \   (xterm 412)          |
|Terminal answered:   ESC P > | l i b g h o s t t y ESC \                        |
|                                                                                |
|Another terminal names itself instead of XTerm(412); no answer is a failure.    |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-queries/queries/xtversion-reports-name-and-version/README.md)

<sub>`xterm-queries/queries/xtversion-reports-name-and-version` · status Awaiting re-verification (recorded: verified) · tests `xterm-queries/queries/xtversion-reports-name-and-version#no-parameter` ✅, `xterm-queries/queries/xtversion-reports-name-and-version#zero-parameter` ✅, `xterm-queries/queries/xtversion-reports-name-and-version#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T212707Z-ad6c`, reference run, recorded 2026-11-20T21:27:07Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-queries-queries-xtgettcap-answers-known-capability"></a>

## 🚫 Asking the terminal for one of its capabilities by name

Instead of trusting a database of terminal descriptions that may be out of date, a program can ask the terminal itself about a capability, such as how many colours it can show. The terminal answers with the capability's name and its value, both spelled as hexadecimal digits. Editors such as vim use this to learn what the terminal really supports.

**What you should see:** The terminal was asked how many colours it has (the capability Co, sent as the hexadecimal digits 4 3 6 f). The line "Terminal answered:" must start like the line "Correct answer:" above it: ESC P 1 + r, the name 4 3 6 f again, then =. After the = comes the number of colours in hexadecimal digits; xterm with 256 colours sends 3 2 3 5 3 6, the digits of "256", and the reply ends with ESC \\. A reply starting ESC P 0 + r means the terminal claims not to know the name; "(no answer)" means it does not support the question.

![Asking the terminal for one of its capabilities by name on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T212707Z-ad6c/run.lisp.evidence/xterm-queries/queries/xtgettcap-answers-known-capability--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 33
+--------------------------------------------------------------------------------+
|Asking the terminal for one of its capabilities by name                         |
|                                                                                |
|The terminal was asked how many colours it has. The question names the          |
|capability Co as hexadecimal digits: 4 3 6 f.                                   |
|                                                                                |
|Correct answer:      ESC P 1 + r 4 3 6 f = 3 2 3 5 3 6 ESC \                    |
|Terminal answered:   (no answer)                                                |
|                                                                                |
|After the = comes the number of colours, here 3 2 3 5 3 6 for "256". The        |
|number may differ, but ESC P 1 + r 4 3 6 f = must be there.                     |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *colours*: the terminal did not answer at all, so it does not support this
- Test *terminal-name*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-queries/queries/xtgettcap-answers-known-capability/README.md)

<sub>`xterm-queries/queries/xtgettcap-answers-known-capability` · status Awaiting re-verification (recorded: verified) · tests `xterm-queries/queries/xtgettcap-answers-known-capability#colours` 🚫, `xterm-queries/queries/xtgettcap-answers-known-capability#terminal-name` 🚫, `xterm-queries/queries/xtgettcap-answers-known-capability#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T212707Z-ad6c`, reference run, recorded 2026-11-20T21:27:07Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Note from test `xterm-queries/queries/xtgettcap-answers-known-capability#colours`: no reply before the sentinel
- Note from test `xterm-queries/queries/xtgettcap-answers-known-capability#terminal-name`: no reply before the sentinel
- Note from test `xterm-queries/queries/xtgettcap-answers-known-capability#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-queries-queries-xtgettcap-rejects-unknown-capability"></a>

## 🚫 Being told plainly that a capability is unknown

When a program asks the terminal about a capability it does not know, the terminal should say so with a short "invalid" reply rather than stay silent. A program that gets no reply has to wait for a timeout before it can go on, so a clear refusal keeps start-up fast.

**What you should see:** The terminal was asked about a capability called zz, which no terminal has (sent as the hexadecimal digits 7 a 7 a). The line "Terminal answered:" must read ESC P 0 + r ESC \\, like the line "Correct answer:" above it; the 0 after ESC P means "not known". A reply with 1 instead of 0 claims a capability that does not exist, and "(no answer)" means the terminal left the question unanswered.

![Being told plainly that a capability is unknown on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T212707Z-ad6c/run.lisp.evidence/xterm-queries/queries/xtgettcap-rejects-unknown-capability--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 33
+--------------------------------------------------------------------------------+
|Being told plainly that a capability is unknown                                 |
|                                                                                |
|The terminal was asked about a capability called zz, which does not exist       |
|(sent as the hexadecimal digits 7 a 7 a).                                       |
|                                                                                |
|Correct answer:      ESC P 0 + r ESC \                                          |
|Terminal answered:   (no answer)                                                |
|                                                                                |
|The 0 means "not known". A 1 there, or no answer at all, is a failure.          |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *unknown-name*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-queries/queries/xtgettcap-rejects-unknown-capability/README.md)

<sub>`xterm-queries/queries/xtgettcap-rejects-unknown-capability` · status Awaiting re-verification (recorded: verified) · tests `xterm-queries/queries/xtgettcap-rejects-unknown-capability#unknown-name` 🚫, `xterm-queries/queries/xtgettcap-rejects-unknown-capability#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T212707Z-ad6c`, reference run, recorded 2026-11-20T21:27:07Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Note from test `xterm-queries/queries/xtgettcap-rejects-unknown-capability#unknown-name`: no reply before the sentinel
- Note from test `xterm-queries/queries/xtgettcap-rejects-unknown-capability#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-queries-queries-xtreportsgr-reports-common-attributes"></a>

## 🚫 Asking which text styles a stretch of the screen has

A program can ask the terminal which styles, such as bold or underline, are used by the text in a given rectangle of the screen. The answer lists only the styles that every character in the rectangle has in common. Test programs use it to check that text was drawn in the right style without looking at the screen.

**What you should see:** Row 5 holds AB in bold underlined letters followed by a plain C. The terminal was asked twice which styles the characters share. For A and B together the line "Terminal answered:" must read ESC \[ 0 ; 1 ; 4 m (bold is 1, underline is 4). For A, B and C together it must read ESC \[ 0 m, because the plain C shares no style with them. Each answer sits under its "Correct answer:" line; a different reply means the terminal reports styles the letters do not share, or misses ones they do.

![Asking which text styles a stretch of the screen has on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T212707Z-ad6c/run.lisp.evidence/xterm-queries/queries/xtreportsgr-reports-common-attributes--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 13, column 59
+--------------------------------------------------------------------------------+
|Asking which text styles a stretch of the screen has                            |
|                                                                                |
|Below, A and B are bold and underlined; C is plain.                             |
|                                                                                |
|ABC                                                                             |
|                                                                                |
|Styles shared by A and B:                                                       |
|Correct answer:      ESC [ 0 ; 1 ; 4 m                                          |
|Terminal answered:   (no answer)                                                |
|                                                                                |
|Styles shared by A, B and C:                                                    |
|Correct answer:      ESC [ 0 m                                                  |
|Terminal answered:   (not checked: an earlier step failed)                      |
|                                                                                |
|1 means bold and 4 underline; each pair of lines should match.                  |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *shared-attributes*: the terminal did not answer at all, so it does not support this
- Test *nothing-in-common*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-queries/queries/xtreportsgr-reports-common-attributes/README.md)

<sub>`xterm-queries/queries/xtreportsgr-reports-common-attributes` · status Awaiting re-verification (recorded: verified) · tests `xterm-queries/queries/xtreportsgr-reports-common-attributes#shared-attributes` 🚫, `xterm-queries/queries/xtreportsgr-reports-common-attributes#nothing-in-common` 🚫, `xterm-queries/queries/xtreportsgr-reports-common-attributes#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T212707Z-ad6c`, reference run, recorded 2026-11-20T21:27:07Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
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
| xterm-queries | — (1/5, n<10) | 100% (5/5) | 5 | 1 | 0 | 0 | 4 | 0 | 0 | 0 |
| xterm-queries (own) | — (1/5, n<10) | 100% (5/5) | 5 | 1 | 0 | 0 | 4 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-queries | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-queries (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-11-20T212707Z-ad6c`: reference run · no level limit · 5 behaviours
- device attributes (DA1): `?62;22c`
- secondary device attributes (DA2): `>1;0;0c`
- version (XTVERSION): `libghostty`
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- ttest reads the screen contents straight from the terminal library, so screen-content checks need no report from the terminal.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.

</details>
