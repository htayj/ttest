# How Native xterm in an isolated X11 window did against xterm, the terminal (default VT420 personality plus its own extensions)

Native xterm running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

This run recorded outcomes for 6 behaviours: 3 pass, 1 fail, 2 unobservable.

<sub>ttest scorecard · terminal `xterm` 412 · standard `xterm-terminal`</sub>

Scope: cross-check only; this terminal does not declare this claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ❔ unobservable | [Using character slot G2 until switching back](#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | A program can load line drawing into character slot G2 without replacing ordinary letters in G0. |
| ❔ unobservable | [Using character slot G2 for just one character](#ecma-35-invocation-ss2-invokes-g2-for-one-character) | A program can load line drawing into character slot G2 without replacing ordinary letters in G0. |
| ✅ pass | [Using character slot G3 until switching back](#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | A program can load line drawing into character slot G3 without replacing ordinary letters in G0. |
| ✅ pass | [Using character slot G3 for just one character](#ecma-35-invocation-ss3-invokes-g3-for-one-character) | A program can load line drawing into character slot G3 without replacing ordinary letters in G0. |
| ❌ fail | [The British character set shows a pound sign for #](#dec-vt100-charset-scs-uk-set-shows-pound) | The VT100 has a British variant of its character set, which is ASCII with one change: the # key and code show the pound sign £. |

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-29T015105Z-4c26/1/4/captures/ecma-48-reports-cpr-reply--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-29T015105Z-4c26`, whole run, recorded 2026-11-29T01:51:05Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `3850578d3bb72e9eb3d4fe28d8796b18dbc646b1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f46bfa3dc83745c552bdc3386078865628dc54eee85df561853895560db3de04.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ls2-invokes-g2-until-shift-in"></a>

## ❔ Using character slot G2 until switching back

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 until switching back on Native xterm in an isolated X11 window, enlarged (test scored)](run.lisp.evidence/2026-11-29T015105Z-4c26/1/7/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--scored-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

![Using character slot G2 until switching back on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-29T015105Z-4c26/1/8/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--demo-glyph-s1.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![Using character slot G2 until switching back on Native xterm in an isolated X11 window, enlarged (test demo)](run.lisp.evidence/2026-11-29T015105Z-4c26/1/8/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--demo-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

Whole-screen captures for test scored: before the test <img src="run.lisp.evidence/2026-11-29T015105Z-4c26/1/7/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--scored-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-29T015105Z-4c26/1/7/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--scored-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-29T015105Z-4c26/1/7/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--scored-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="run.lisp.evidence/2026-11-29T015105Z-4c26/1/8/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--demo-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-29T015105Z-4c26/1/8/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--demo-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-29T015105Z-4c26/1/8/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--demo-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *scored*: The check could not run: the terminal did not draw the reference ──q the way it did in a clean state (see the enlarged picture).
- Test *demo*: The check could not run: the terminal did not draw the reference ──q the way it did in a clean state (see the enlarged picture).

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ls2-invokes-g2-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls2-invokes-g2-until-shift-in` · status draft · tests `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored` ❔, `ecma-35/invocation/ls2-invokes-g2-until-shift-in#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-29T015105Z-4c26`, whole run, recorded 2026-11-29T01:51:05Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `3850578d3bb72e9eb3d4fe28d8796b18dbc646b1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f46bfa3dc83745c552bdc3386078865628dc54eee85df561853895560db3de04.
- Note from test `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored`: (:route :glyph)
- Note from test `ecma-35/invocation/ls2-invokes-g2-until-shift-in#demo`: (:route :glyph)

</details>

<a id="ecma-35-invocation-ss2-invokes-g2-for-one-character"></a>

## ❔ Using character slot G2 for just one character

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 for just one character on Native xterm in an isolated X11 window, enlarged (test scored)](run.lisp.evidence/2026-11-29T015105Z-4c26/1/11/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--scored-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

![Using character slot G2 for just one character on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-29T015105Z-4c26/1/12/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--demo-glyph-s1.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![Using character slot G2 for just one character on Native xterm in an isolated X11 window, enlarged (test demo)](run.lisp.evidence/2026-11-29T015105Z-4c26/1/12/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--demo-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

Whole-screen captures for test scored: before the test <img src="run.lisp.evidence/2026-11-29T015105Z-4c26/1/11/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--scored-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-29T015105Z-4c26/1/11/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--scored-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-29T015105Z-4c26/1/11/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--scored-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="run.lisp.evidence/2026-11-29T015105Z-4c26/1/12/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--demo-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-29T015105Z-4c26/1/12/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--demo-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-29T015105Z-4c26/1/12/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--demo-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *scored*: The check could not run: the terminal did not draw the reference ─qq the way it did in a clean state (see the enlarged picture).
- Test *demo*: The check could not run: the terminal did not draw the reference ─qq the way it did in a clean state (see the enlarged picture).

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ss2-invokes-g2-for-one-character/README.md)

<sub>`ecma-35/invocation/ss2-invokes-g2-for-one-character` · status draft · tests `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored` ❔, `ecma-35/invocation/ss2-invokes-g2-for-one-character#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-29T015105Z-4c26`, whole run, recorded 2026-11-29T01:51:05Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `3850578d3bb72e9eb3d4fe28d8796b18dbc646b1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f46bfa3dc83745c552bdc3386078865628dc54eee85df561853895560db3de04.
- Note from test `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored`: (:route :glyph)
- Note from test `ecma-35/invocation/ss2-invokes-g2-for-one-character#demo`: (:route :glyph)

</details>

<a id="ecma-35-invocation-ls3-invokes-g3-until-shift-in"></a>

## ✅ Using character slot G3 until switching back

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 until switching back on Native xterm in an isolated X11 window, enlarged (test scored)](run.lisp.evidence/2026-11-29T015105Z-4c26/1/9/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--scored-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Using character slot G3 until switching back on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-29T015105Z-4c26/1/10/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--demo-glyph-s1.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![Using character slot G3 until switching back on Native xterm in an isolated X11 window, enlarged (test demo)](run.lisp.evidence/2026-11-29T015105Z-4c26/1/10/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--demo-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test scored: before the test <img src="run.lisp.evidence/2026-11-29T015105Z-4c26/1/9/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--scored-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-29T015105Z-4c26/1/9/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--scored-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-29T015105Z-4c26/1/9/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--scored-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="run.lisp.evidence/2026-11-29T015105Z-4c26/1/10/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--demo-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-29T015105Z-4c26/1/10/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--demo-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-29T015105Z-4c26/1/10/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--demo-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *scored*: The cells the test wrote look exactly like this terminal's own ──q, pixel for pixel, and not like its qqq or its ───. The ──q was also checked against the pinned font.
- Test *demo*: The cells the test wrote look exactly like this terminal's own ──q, pixel for pixel, and not like its qqq or its ───. The ──q was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ls3-invokes-g3-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls3-invokes-g3-until-shift-in` · status draft · tests `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored` ✅, `ecma-35/invocation/ls3-invokes-g3-until-shift-in#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-29T015105Z-4c26`, whole run, recorded 2026-11-29T01:51:05Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `3850578d3bb72e9eb3d4fe28d8796b18dbc646b1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f46bfa3dc83745c552bdc3386078865628dc54eee85df561853895560db3de04.
- Note from test `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored`: (:route :glyph)
- Note from test `ecma-35/invocation/ls3-invokes-g3-until-shift-in#demo`: (:route :glyph)

</details>

<a id="ecma-35-invocation-ss3-invokes-g3-for-one-character"></a>

## ✅ Using character slot G3 for just one character

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 for just one character on Native xterm in an isolated X11 window, enlarged (test scored)](run.lisp.evidence/2026-11-29T015105Z-4c26/1/13/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--scored-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Using character slot G3 for just one character on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-29T015105Z-4c26/1/14/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--demo-glyph-s1.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![Using character slot G3 for just one character on Native xterm in an isolated X11 window, enlarged (test demo)](run.lisp.evidence/2026-11-29T015105Z-4c26/1/14/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--demo-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test scored: before the test <img src="run.lisp.evidence/2026-11-29T015105Z-4c26/1/13/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--scored-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-29T015105Z-4c26/1/13/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--scored-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-29T015105Z-4c26/1/13/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--scored-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="run.lisp.evidence/2026-11-29T015105Z-4c26/1/14/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--demo-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-29T015105Z-4c26/1/14/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--demo-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-29T015105Z-4c26/1/14/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--demo-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *scored*: The cells the test wrote look exactly like this terminal's own ─qq, pixel for pixel, and not like its qqq or its ─── or its ──q. The ─qq was also checked against the pinned font.
- Test *demo*: The cells the test wrote look exactly like this terminal's own ─qq, pixel for pixel, and not like its qqq or its ─── or its ──q. The ─qq was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ss3-invokes-g3-for-one-character/README.md)

<sub>`ecma-35/invocation/ss3-invokes-g3-for-one-character` · status draft · tests `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored` ✅, `ecma-35/invocation/ss3-invokes-g3-for-one-character#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-29T015105Z-4c26`, whole run, recorded 2026-11-29T01:51:05Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `3850578d3bb72e9eb3d4fe28d8796b18dbc646b1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f46bfa3dc83745c552bdc3386078865628dc54eee85df561853895560db3de04.
- Note from test `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored`: (:route :glyph)
- Note from test `ecma-35/invocation/ss3-invokes-g3-for-one-character#demo`: (:route :glyph)

</details>

<a id="dec-vt100-charset-scs-uk-set-shows-pound"></a>

## ❌ The British character set shows a pound sign for #

The VT100 has a British variant of its character set, which is ASCII with one change: the # key and code show the pound sign £. British users and programs written for them select it so that prices come out right.

**What you should see:** Row 6 reads "£1ABC": the line was written with the British set selected, using # for the pound sign, and the letters ABC look the same as in ordinary text. When the set is not supported, it reads "#1ABC".

![The British character set shows a pound sign for # on Native xterm in an isolated X11 window, enlarged (test pound)](run.lisp.evidence/2026-11-29T015105Z-4c26/1/5/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

![The British character set shows a pound sign for # on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-29T015105Z-4c26/1/6/captures/dec-vt100-charset-scs-uk-set-shows-pound--demo-glyph-s1.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![The British character set shows a pound sign for # on Native xterm in an isolated X11 window, enlarged (test demo)](run.lisp.evidence/2026-11-29T015105Z-4c26/1/6/captures/dec-vt100-charset-scs-uk-set-shows-pound--demo-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

Whole-screen captures for test pound: before the test <img src="run.lisp.evidence/2026-11-29T015105Z-4c26/1/5/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-29T015105Z-4c26/1/5/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-29T015105Z-4c26/1/5/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="run.lisp.evidence/2026-11-29T015105Z-4c26/1/6/captures/dec-vt100-charset-scs-uk-set-shows-pound--demo-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-29T015105Z-4c26/1/6/captures/dec-vt100-charset-scs-uk-set-shows-pound--demo-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-29T015105Z-4c26/1/6/captures/dec-vt100-charset-scs-uk-set-shows-pound--demo-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

**What went wrong**

- Test *pound*: The cells show the same picture this terminal draws for #1#, where £1£ was expected. The pinned font agrees.
- Test *demo*: The cells show the same picture this terminal draws for #1ABC, where £1ABC was expected. The pinned font agrees.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/dec-vt100/charset/scs-uk-set-shows-pound/README.md)

<sub>`dec-vt100/charset/scs-uk-set-shows-pound` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/charset/scs-uk-set-shows-pound#pound` ❌, `dec-vt100/charset/scs-uk-set-shows-pound#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-29T015105Z-4c26`, whole run, recorded 2026-11-29T01:51:05Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `3850578d3bb72e9eb3d4fe28d8796b18dbc646b1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f46bfa3dc83745c552bdc3386078865628dc54eee85df561853895560db3de04.
- Note from test `dec-vt100/charset/scs-uk-set-shows-pound#pound`: (:route :glyph)
- Note from test `dec-vt100/charset/scs-uk-set-shows-pound#demo`: (:route :glyph)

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
| xterm-terminal | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-terminal (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Provisional set

Statuses counted: verified, verified-provisional, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-terminal | — (2/2, n<10) | 50% (2/4) | 4 | 2 | 0 | 0 | 0 | 2 | 0 | 0 |
| xterm-terminal (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-35 (own) | — (2/2, n<10) | 50% (2/4) | 4 | 2 | 0 | 0 | 0 | 2 | 0 | 0 |

### Probe

| | |
|---|---|
| device attributes (DA1) | `?64;1;2;6;9;15;16;17;18;21;22;28;29c` |
| secondary device attributes (DA2) | `>41;412;0c` |
| version (XTVERSION) | `XTerm(412)` |
| screen size | 24 rows × 80 columns, found by asking the window size |
| DEC level claimed on the wire | Level 4 |
| mode report (DECRQM) | `:answered` |
| setting report (DECRQSS) | `:answered` |
| cursor and tab-stop report (DECRQPSR) | `:answered` |
| xterm policy (OSC 60/61) | `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))` |
| screen checksum (DECRQCRA) | `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)` |

<details><summary>About this capture</summary>

- Run `2026-11-29T015105Z-4c26`, whole run, recorded 2026-11-29T01:51:05Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `3850578d3bb72e9eb3d4fe28d8796b18dbc646b1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f46bfa3dc83745c552bdc3386078865628dc54eee85df561853895560db3de04.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- For character-set checks, ttest compares the cells the test wrote with this terminal's own reference characters in the same screenshot. Only decisive comparisons that agree with the pinned font are scored.

<sub>Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.</sub>
