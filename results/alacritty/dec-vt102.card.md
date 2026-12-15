# How Alacritty in an isolated X11 window did against DEC VT102 (DEC Level 1)

Alacritty running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 12 behaviours: 1 pass, 11 unobservable. Of the unobservable ones: 11 not checked yet.

<sub>Verification of the rules themselves: 1 verified; 3 verified-provisional; 4 awaiting re-verification; 4 draft.</sub>

<sub>ttest scorecard · terminal `alacritty` 0.17.0 · standard `dec-vt102`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 12 of the 129 behaviours in [DEC VT102 (DEC Level 1)](../../library/README.md#dec-vt102). The other 117 have not been run on Alacritty in an isolated X11 window for this card.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ❔ not checked yet | [Switching the main character set](#ecma-35-designation-scs-into-g0-takes-effect-at-once) | A terminal has a few slots for character sets, and the one in use for ordinary text is called G0.<br>*The test could not determine which glyph the terminal drew.* |
| ❔ not checked yet | [Loading the second character set does not switch to it](#ecma-35-designation-scs-into-g1-waits-for-shift-out) | The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time.<br>*The test could not determine which glyph the terminal drew.* |
| ❔ not checked yet | [Flipping between the two character sets](#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back.<br>*The test could not determine which glyph the terminal drew.* |
| ❔ not checked yet | [Switching sets does not forget what was loaded](#ecma-35-designation-designation-survives-locking-shifts) | Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else.<br>*The test could not determine which glyph the terminal drew.* |
| ❔ not checked yet | [Using character slot G2 until switching back](#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | A program can load line drawing into character slot G2 without replacing ordinary letters in G0.<br>*The test could not determine which glyph the terminal drew.* |
| ❔ not checked yet | [Using character slot G2 for just one character](#ecma-35-invocation-ss2-invokes-g2-for-one-character) | A program can load line drawing into character slot G2 without replacing ordinary letters in G0.<br>*The test could not determine which glyph the terminal drew.* |
| ❔ not checked yet | [Using character slot G3 until switching back](#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | A program can load line drawing into character slot G3 without replacing ordinary letters in G0.<br>*The test could not determine which glyph the terminal drew.* |
| ❔ not checked yet | [Using character slot G3 for just one character](#ecma-35-invocation-ss3-invokes-g3-for-one-character) | A program can load line drawing into character slot G3 without replacing ordinary letters in G0.<br>*The test could not determine which glyph the terminal drew.* |
| ❔ not checked yet | [Drawing boxes with the line-drawing characters](#dec-vt100-charset-special-graphics-draws-lines) | DEC terminals have a line-drawing character set.<br>*The test could not determine which glyph the terminal drew.* |
| ❔ not checked yet | [The British character set shows a pound sign for #](#dec-vt100-charset-scs-uk-set-shows-pound) | The VT100 has a British variant of its character set, which is ASCII with one change: the # key and code show the pound sign £.<br>*The test could not determine which glyph the terminal drew.* |
| ❔ not checked yet | [Saving and restoring the character set](#dec-vt100-cursor-decsc-saves-character-set) | The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore.<br>*The test could not determine which glyph the terminal drew.* |

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on Alacritty in an isolated X11 window (test demo)](../media/4f/4f189ed11fb89ba98990f1beb7343285de9930651395680440f23394e3214ec3.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status verified · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T134918Z-f0e6`, primary cold run of a paired acquisition, recorded 2026-12-01T13:49:18Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `bff5491505e027923a9441e818704991aac416fb`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 3c2ac51204f22043a18656a1a1aad26566415ba9fdb144157c28e14fc8591f8d.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-scs-into-g0-takes-effect-at-once"></a>

## ❔ Switching the main character set

A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. A program can put a different set into G0, such as the DEC line-drawing set, and the very next characters it sends are shown from that set; putting ASCII back returns to ordinary letters.

**What you should see:** Row 6 shows a horizontal line of line-drawing segments followed by the word ascii in ordinary letters: the line was written as the letter q after the line-drawing set was put into G0, and ascii after ASCII was put back. When the switch is ignored, row 6 reads qqqqqqqqqqascii; when it is not undone, the word ascii is garbled into line pieces.

![Switching the main character set on Alacritty in an isolated X11 window, enlarged (test designate-special-graphics)](../media/e8/e8328e5358c00409224f341d8f66cbfa0cc8d8d152fcf2e5d6c2e94224ef9fd3.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

![Switching the main character set on Alacritty in an isolated X11 window, enlarged (test designate-ascii-again)](../media/c7/c70b20e7dcfc7510d5ac5bfe1849c9fcdb22aacf4ef39422cb23bfcd644b9a06.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

Whole-screen captures for test designate-special-graphics: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/c1/c13cc46c57cf23355348ff906323f4ba84eddd7bf7f52f899edd0c420686d4b5.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/e9/e9ff7532ab44cf26a6bf9e06e8d25898471d2fb3c7a63db47caa125942b36e3a.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test designate-ascii-again: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/bb/bb2f76b20be1333eca4c25093e26b5ca3510ac8dd317748bd451a798177e1149.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/d6/d67629989438f7b52e0095f56b331cbab8251adf8367b22e076a60819b484461.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *designate-special-graphics*: The cells the test wrote are the same picture this terminal draws for ─│, and not the one it draws for qx. Whether that picture has the intended shape has not been reviewed. It is not scored.
- Test *designate-ascii-again*: The cells the test wrote are the same picture this terminal draws for qx, and not the one it draws for ─│. Whether that picture has the intended shape has not been reviewed. It is not scored.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md)

<sub>`ecma-35/designation/scs-into-g0-takes-effect-at-once` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics` ❔, `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T163746Z-7ec3`, primary cold run of a paired acquisition, recorded 2026-11-23T16:37:46Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `370d640182dd50dfd052307f05c95febaf87c83e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d6c1a24ae1d08634198aa1be1d3915299c81a57ff694bc4310b696e0871c4bac.
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics`: Readback: glyph comparison
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again`: Readback: glyph comparison

</details>

<a id="ecma-35-designation-scs-into-g1-waits-for-shift-out"></a>

## ❔ Loading the second character set does not switch to it

The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time. Loading it changes nothing on its own; the terminal switches to it only when the program sends the "shift out" control. Programs load G1 once at start-up and then flip between the two sets cheaply.

**What you should see:** Row 6 reads qqqqqqqqqq in ordinary letters: the line-drawing set was loaded into G1 just before, but no shift was sent. Row 8 shows a horizontal line: the same q's written after the shift-out control. When loading G1 switches sets immediately, row 6 is a line too; when shift-out is ignored, row 8 shows q's.

![Loading the second character set does not switch to it on Alacritty in an isolated X11 window, enlarged (test no-effect-before-so)](../media/c7/c70b20e7dcfc7510d5ac5bfe1849c9fcdb22aacf4ef39422cb23bfcd644b9a06.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

![Loading the second character set does not switch to it on Alacritty in an isolated X11 window, enlarged (test effect-after-so)](../media/e8/e8328e5358c00409224f341d8f66cbfa0cc8d8d152fcf2e5d6c2e94224ef9fd3.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

Whole-screen captures for test no-effect-before-so: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/bb/bb2f76b20be1333eca4c25093e26b5ca3510ac8dd317748bd451a798177e1149.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/d6/d67629989438f7b52e0095f56b331cbab8251adf8367b22e076a60819b484461.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test effect-after-so: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/c1/c13cc46c57cf23355348ff906323f4ba84eddd7bf7f52f899edd0c420686d4b5.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/e9/e9ff7532ab44cf26a6bf9e06e8d25898471d2fb3c7a63db47caa125942b36e3a.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *no-effect-before-so*: The cells the test wrote are the same picture this terminal draws for qx, and not the one it draws for ─│. Whether that picture has the intended shape has not been reviewed. It is not scored.
- Test *effect-after-so*: The cells the test wrote are the same picture this terminal draws for ─│, and not the one it draws for qx. Whether that picture has the intended shape has not been reviewed. It is not scored.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/designation/scs-into-g1-waits-for-shift-out/README.md)

<sub>`ecma-35/designation/scs-into-g1-waits-for-shift-out` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so` ❔, `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T163746Z-7ec3`, primary cold run of a paired acquisition, recorded 2026-11-23T16:37:46Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `370d640182dd50dfd052307f05c95febaf87c83e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d6c1a24ae1d08634198aa1be1d3915299c81a57ff694bc4310b696e0871c4bac.
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so`: Readback: glyph comparison
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so`: Readback: glyph comparison

</details>

<a id="ecma-35-designation-locking-shifts-invoke-g0-and-g1"></a>

## ❔ Flipping between the two character sets

With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. The switch stays in effect for every following character, so a program can draw a whole frame and then return to text with two single-byte controls.

**What you should see:** Row 6 alternates: a short line, the word text, another short line, the word text. Each line was written as q's after shift-out and each word after shift-in, with line drawing in G1 and ASCII in G0. When the shifts are ignored, the row reads qqqqtextqqqqtext; when shift-in does not switch back, the words are garbled into line pieces.

![Flipping between the two character sets on Alacritty in an isolated X11 window, enlarged (test so-then-si)](../media/30/309b9f948d717b612811846c68200f028d4eb00f4d65dce4ed8a8e84b9c3e9d5.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

![Flipping between the two character sets on Alacritty in an isolated X11 window, enlarged (test shift-lasts)](../media/19/19d5baadc66e0fa447ba4cc217f1c75e735ee40f8c8b13d5bfa6ce0f245bb44e.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

Whole-screen captures for test so-then-si: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/85/859911c4ef39da8895ff495b60cf1f71e0526b9646b29de21aab8e5af5d756f2.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/9d/9d78ae091ba224fff30c371a6d6cd4923f43efb1a0b1fa1e1ed2639610cb9227.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test shift-lasts: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/05/05b7d02a66f77f3aef2771d14c8901a495a58deb1a396a0b2d2370048d26081e.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/0c/0c59e4aae8c03d75157c6bee7d45792666df0a56d49683fca64239ae82d5bf07.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *so-then-si*: The cells the test wrote are the same picture this terminal draws for ─q, and not the one it draws for qq or ──. Whether that picture has the intended shape has not been reviewed. It is not scored.
- Test *shift-lasts*: The rows the test wrote are the same picture this terminal draws for ─── / │, and not the one it draws for qqq / x. Whether that picture has the intended shape has not been reviewed. It is not scored.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md)

<sub>`ecma-35/designation/locking-shifts-invoke-g0-and-g1` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si` ❔, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T163746Z-7ec3`, primary cold run of a paired acquisition, recorded 2026-11-23T16:37:46Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `370d640182dd50dfd052307f05c95febaf87c83e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d6c1a24ae1d08634198aa1be1d3915299c81a57ff694bc4310b696e0871c4bac.
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si`: Readback: glyph comparison
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts`: Readback: glyph comparison

</details>

<a id="ecma-35-designation-designation-survives-locking-shifts"></a>

## ❔ Switching sets does not forget what was loaded

Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else. Programs load the set once and rely on it staying loaded.

**What you should see:** Rows 6, 7 and 8 each show a short horizontal line: each was written as q's after a shift-out, with shift-ins and shift-outs in between but the line-drawing set loaded into G1 only once, before row 6. Row 10 reads qqqq in ordinary letters: ASCII was loaded into G1 before it. When a shift forgets the loaded set, rows 7 and 8 show q's.

![Switching sets does not forget what was loaded on Alacritty in an isolated X11 window, enlarged (test after-several-shifts)](../media/fb/fb80341dfca6167668c6a852e0c67e2de95ce5bc384d272e67dbb053e6d099ef.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

![Switching sets does not forget what was loaded on Alacritty in an isolated X11 window, enlarged (test until-redesignated)](../media/23/230f1d10c13037098f1c49cadbf78d400636688dc6e893602eddf6b75b1bf04a.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

Whole-screen captures for test after-several-shifts: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/8d/8d6dc61bab38d4be6d594aeace9fd7da160121d96442bbb6f645da866215c602.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/e6/e62a3a56c1f052847a12655f89703b305eb6fc5c3d33d978bc2e493b6f8c81af.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test until-redesignated: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/90/9026193a597de18861768044eab6c48951e123861347603329c56833d3d3fd92.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/2d/2df437a689390816b79e7cf3ad33da8a8c1a54ea64f5c5c236e1987c65e37488.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *after-several-shifts*: The cell the test wrote is the same picture this terminal draws for ─, and not the one it draws for q. Whether that picture has the intended shape has not been reviewed. It is not scored.
- Test *until-redesignated*: The cell the test wrote is the same picture this terminal draws for q, and not the one it draws for ─. Whether that picture has the intended shape has not been reviewed. It is not scored.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/designation/designation-survives-locking-shifts/README.md)

<sub>`ecma-35/designation/designation-survives-locking-shifts` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts` ❔, `ecma-35/designation/designation-survives-locking-shifts#until-redesignated` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T163746Z-7ec3`, primary cold run of a paired acquisition, recorded 2026-11-23T16:37:46Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `370d640182dd50dfd052307f05c95febaf87c83e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d6c1a24ae1d08634198aa1be1d3915299c81a57ff694bc4310b696e0871c4bac.
- Note from test `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts`: Readback: glyph comparison
- Note from test `ecma-35/designation/designation-survives-locking-shifts#until-redesignated`: Readback: glyph comparison

</details>

<a id="ecma-35-invocation-ls2-invokes-g2-until-shift-in"></a>

## ❔ Using character slot G2 until switching back

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 until switching back on Alacritty in an isolated X11 window, enlarged (test scored)](../media/f6/f60fd411a3d424c73a1efdbb46a46670f606016a122f861e776bdb209465770a.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot. Red outlines mark pixels that differ from the cells the test wrote.*

Whole-screen captures for test scored: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/5b/5beab0d574e57eb166197cd9ba8a33b46d95cb87e475b904971adc2b45f3b802.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/9e/9e4eaebd6d0364e3ebf5afd33aaa469ca9f318cd677db99162f8cac4da1ee5a6.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *scored*: The cells show the same picture this terminal draws for qqq, where ──q was expected. It is not scored because this terminal's pictures have not been reviewed.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ls2-invokes-g2-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls2-invokes-g2-until-shift-in` · status draft · tests `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T163746Z-7ec3`, primary cold run of a paired acquisition, recorded 2026-11-23T16:37:46Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `370d640182dd50dfd052307f05c95febaf87c83e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d6c1a24ae1d08634198aa1be1d3915299c81a57ff694bc4310b696e0871c4bac.
- Note from test `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored`: Readback: glyph comparison

</details>

<a id="ecma-35-invocation-ss2-invokes-g2-for-one-character"></a>

## ❔ Using character slot G2 for just one character

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 for just one character on Alacritty in an isolated X11 window, enlarged (test scored)](../media/6b/6b8fad8aaaa99fb69d566f50cdb1761ff225669915bd79e44ca5ae40c0861637.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot. Red outlines mark pixels that differ from the cells the test wrote.*

Whole-screen captures for test scored: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/5b/5beab0d574e57eb166197cd9ba8a33b46d95cb87e475b904971adc2b45f3b802.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/56/5665dfa5d98c15902a8c3ebeb60e338cb1c593f87f091850ddbe3b0e49dd7b30.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *scored*: The cells show the same picture this terminal draws for qqq, where ─qq was expected. It is not scored because this terminal's pictures have not been reviewed.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ss2-invokes-g2-for-one-character/README.md)

<sub>`ecma-35/invocation/ss2-invokes-g2-for-one-character` · status draft · tests `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T163746Z-7ec3`, primary cold run of a paired acquisition, recorded 2026-11-23T16:37:46Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `370d640182dd50dfd052307f05c95febaf87c83e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d6c1a24ae1d08634198aa1be1d3915299c81a57ff694bc4310b696e0871c4bac.
- Note from test `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored`: Readback: glyph comparison

</details>

<a id="ecma-35-invocation-ls3-invokes-g3-until-shift-in"></a>

## ❔ Using character slot G3 until switching back

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 until switching back on Alacritty in an isolated X11 window, enlarged (test scored)](../media/f6/f60fd411a3d424c73a1efdbb46a46670f606016a122f861e776bdb209465770a.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot. Red outlines mark pixels that differ from the cells the test wrote.*

Whole-screen captures for test scored: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/5b/5beab0d574e57eb166197cd9ba8a33b46d95cb87e475b904971adc2b45f3b802.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/9e/9e4eaebd6d0364e3ebf5afd33aaa469ca9f318cd677db99162f8cac4da1ee5a6.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *scored*: The cells show the same picture this terminal draws for qqq, where ──q was expected. It is not scored because this terminal's pictures have not been reviewed.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ls3-invokes-g3-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls3-invokes-g3-until-shift-in` · status draft · tests `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T163746Z-7ec3`, primary cold run of a paired acquisition, recorded 2026-11-23T16:37:46Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `370d640182dd50dfd052307f05c95febaf87c83e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d6c1a24ae1d08634198aa1be1d3915299c81a57ff694bc4310b696e0871c4bac.
- Note from test `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored`: Readback: glyph comparison

</details>

<a id="ecma-35-invocation-ss3-invokes-g3-for-one-character"></a>

## ❔ Using character slot G3 for just one character

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 for just one character on Alacritty in an isolated X11 window, enlarged (test scored)](../media/6b/6b8fad8aaaa99fb69d566f50cdb1761ff225669915bd79e44ca5ae40c0861637.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot. Red outlines mark pixels that differ from the cells the test wrote.*

Whole-screen captures for test scored: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/5b/5beab0d574e57eb166197cd9ba8a33b46d95cb87e475b904971adc2b45f3b802.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/56/5665dfa5d98c15902a8c3ebeb60e338cb1c593f87f091850ddbe3b0e49dd7b30.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *scored*: The cells show the same picture this terminal draws for qqq, where ─qq was expected. It is not scored because this terminal's pictures have not been reviewed.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ss3-invokes-g3-for-one-character/README.md)

<sub>`ecma-35/invocation/ss3-invokes-g3-for-one-character` · status draft · tests `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T163746Z-7ec3`, primary cold run of a paired acquisition, recorded 2026-11-23T16:37:46Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `370d640182dd50dfd052307f05c95febaf87c83e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d6c1a24ae1d08634198aa1be1d3915299c81a57ff694bc4310b696e0871c4bac.
- Note from test `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored`: Readback: glyph comparison

</details>

<a id="dec-vt100-charset-special-graphics-draws-lines"></a>

## ❔ Drawing boxes with the line-drawing characters

DEC terminals have a line-drawing character set. After switching to it, some lowercase letters appear as pieces of lines and corners, which programs use to draw boxes, menus and tables. A terminal that gets the mapping wrong draws broken frames or plain letters.

**What you should see:** A closed rectangular frame with a vertical divider down its middle and a crossing where a horizontal divider meets it, drawn with continuous lines and corners. Below it, the eleven letters j k l m n q t u v w x are each followed by the piece they stand for. When the set is not supported, the frame shows as plain letters such as lqqqk and x.

![Drawing boxes with the line-drawing characters on Alacritty in an isolated X11 window, enlarged (test line-pieces)](../media/f4/f41d5fbd2ed8ecb4ecbafeba5a389356755df2359b1d5e3cdc4e482a435a424b.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

![Drawing boxes with the line-drawing characters on Alacritty in an isolated X11 window, enlarged (test ascii-unaffected)](../media/17/174252367f81d767501140d5bd15eb92d96c9c293af08fc4117174064c30d44a.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

Whole-screen captures for test line-pieces: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/46/460e2758bfb8d5daeb25a0df0e2734befafb03ce8a181bf2240997d4624b45d3.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/91/9114017fbbdd2d72f6927e5357203839cc0819f32ad98846c3d860265d06b4ff.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test ascii-unaffected: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/55/55bda877e123d6f392222ae3d80965cb3064055566137cfd7cc32da14125b4f5.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/b8/b8af76e3df6111c3540f9453ff42f44707378ac4bcfa4d4554482a56186f19bb.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *line-pieces*: The cells the test wrote are the same picture this terminal draws for ┘┐┌└┼─├┤┴┬│, and not the one it draws for jklmnqtuvwx. Whether that picture has the intended shape has not been reviewed. It is not scored.
- Test *ascii-unaffected*: The cells the test wrote are the same picture this terminal draws for ABC. Whether that picture has the intended shape has not been reviewed. It is not scored.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/dec-vt100/charset/special-graphics-draws-lines/README.md)

<sub>`dec-vt100/charset/special-graphics-draws-lines` · status verified-provisional · tests `dec-vt100/charset/special-graphics-draws-lines#line-pieces` ❔, `dec-vt100/charset/special-graphics-draws-lines#ascii-unaffected` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T163746Z-7ec3`, primary cold run of a paired acquisition, recorded 2026-11-23T16:37:46Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `370d640182dd50dfd052307f05c95febaf87c83e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d6c1a24ae1d08634198aa1be1d3915299c81a57ff694bc4310b696e0871c4bac.
- Note from test `dec-vt100/charset/special-graphics-draws-lines#line-pieces`: Readback: glyph comparison
- Note from test `dec-vt100/charset/special-graphics-draws-lines#ascii-unaffected`: Readback: glyph comparison

</details>

<a id="dec-vt100-charset-scs-uk-set-shows-pound"></a>

## ❔ The British character set shows a pound sign for #

The VT100 has a British variant of its character set, which is ASCII with one change: the # key and code show the pound sign £. British users and programs written for them select it so that prices come out right.

**What you should see:** Row 6 reads "£1ABC": the line was written with the British set selected, using # for the pound sign, and the letters ABC look the same as in ordinary text. When the set is not supported, it reads "#1ABC".

![The British character set shows a pound sign for # on Alacritty in an isolated X11 window, enlarged (test pound)](../media/62/6231112cb9f021a64ebc50467a0ce22427af6020b944104d940a68f9ad35be21.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot. Red outlines mark pixels that differ from the cells the test wrote.*

![The British character set shows a pound sign for # on Alacritty in an isolated X11 window (test demo)](../media/06/06a759d37a125982a81f4b4fd9efc977b675c0b71a1bbbb71070fefddbc22ab1.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![The British character set shows a pound sign for # on Alacritty in an isolated X11 window, enlarged (test demo)](../media/73/73aebecfc2d2ab8a22671068771eb828d03c024e49bca62c37f30e07c97a3b13.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot. Red outlines mark pixels that differ from the cells the test wrote.*

Whole-screen captures for test pound: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/4b/4bf80fb790fd8ded51b65fd7268b48986c2fab7fc0aa18b9ee2e95191daf538b.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/fe/fe2ae766260b9ae0d85b3dc68cc49a49551c0747a424196bc53ec04432dfe99c.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/06/06a759d37a125982a81f4b4fd9efc977b675c0b71a1bbbb71070fefddbc22ab1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/66/66cb0fdda148be229a727824636b6e6addcb61396f308d64f494c3296c13d564.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *pound*: The cells show the same picture this terminal draws for #1#, where £1£ was expected. It is not scored because this terminal's pictures have not been reviewed.
- Test *demo*: The cells show the same picture this terminal draws for #1ABC, where £1ABC was expected. It is not scored because this terminal's pictures have not been reviewed.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/dec-vt100/charset/scs-uk-set-shows-pound/README.md)

<sub>`dec-vt100/charset/scs-uk-set-shows-pound` · status verified-provisional · tests `dec-vt100/charset/scs-uk-set-shows-pound#pound` ❔, `dec-vt100/charset/scs-uk-set-shows-pound#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T134918Z-f0e6`, primary cold run of a paired acquisition, recorded 2026-12-01T13:49:18Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `bff5491505e027923a9441e818704991aac416fb`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 3c2ac51204f22043a18656a1a1aad26566415ba9fdb144157c28e14fc8591f8d.
- Note from test `dec-vt100/charset/scs-uk-set-shows-pound#pound`: Readback: glyph comparison
- Note from test `dec-vt100/charset/scs-uk-set-shows-pound#demo`: Readback: glyph comparison

</details>

<a id="dec-vt100-cursor-decsc-saves-character-set"></a>

## ❔ Saving and restoring the character set

The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore. A program can switch to plain letters to write a label and return to drawing lines just by restoring.

**What you should see:** Row 6 ends in a horizontal line of four line-drawing segments (────) and row 8 ends in the four letters qqqq. The line was written after restoring a cursor saved while the line-drawing set was selected (plain letters were selected in between); the letters after restoring a cursor saved with plain letters selected. When the set is not restored, row 6 shows qqqq, or row 8 shows a line.

![Saving and restoring the character set on Alacritty in an isolated X11 window, enlarged (test restores-line-drawing)](../media/de/de890236b3a227786348c65433620d82400cb08f7c78cdd196b3025572be82e1.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

![Saving and restoring the character set on Alacritty in an isolated X11 window, enlarged (test restores-ascii)](../media/0d/0d376853691529db98b7b7835b020fa05336c2fdeabf065e9a01979bb9f0b07e.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

Whole-screen captures for test restores-line-drawing: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/8d/8d6dc61bab38d4be6d594aeace9fd7da160121d96442bbb6f645da866215c602.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/e6/e62a3a56c1f052847a12655f89703b305eb6fc5c3d33d978bc2e493b6f8c81af.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test restores-ascii: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/90/9026193a597de18861768044eab6c48951e123861347603329c56833d3d3fd92.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/2d/2df437a689390816b79e7cf3ad33da8a8c1a54ea64f5c5c236e1987c65e37488.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *restores-line-drawing*: The cell the test wrote is the same picture this terminal draws for ─, and not the one it draws for q. Whether that picture has the intended shape has not been reviewed. It is not scored.
- Test *restores-ascii*: The cell the test wrote is the same picture this terminal draws for q, and not the one it draws for ─. Whether that picture has the intended shape has not been reviewed. It is not scored.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-character-set/README.md)

<sub>`dec-vt100/cursor/decsc-saves-character-set` · status verified-provisional · tests `dec-vt100/cursor/decsc-saves-character-set#restores-line-drawing` ❔, `dec-vt100/cursor/decsc-saves-character-set#restores-ascii` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T163746Z-7ec3`, primary cold run of a paired acquisition, recorded 2026-11-23T16:37:46Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `370d640182dd50dfd052307f05c95febaf87c83e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d6c1a24ae1d08634198aa1be1d3915299c81a57ff694bc4310b696e0871c4bac.
- Note from test `dec-vt100/cursor/decsc-saves-character-set#restores-line-drawing`: Readback: glyph comparison
- Note from test `dec-vt100/cursor/decsc-saves-character-set#restores-ascii`: Readback: glyph comparison

</details>

## The numbers

**Det-score** is the share of behaviours with a definite answer that passed: passes divided by passes, failures, documented deviations and missing required features. It shows as — when fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead.

**Coverage** is the share of the behaviours that apply to this terminal whose outcome could be determined at all; the rest could not be observed or the test hit an error.

The **measured set** counts every behaviour whose rule can be scored: verified rules, rules still being verified, rules awaiting re-verification and drafts. A measurement records what the terminal did, not how recently the rule was checked. Results for a rule that is disputed or unsettled are shown but never scored. The **verified-only set** counts only the behaviours whose rule is verified today.

Each table has one row for the whole standard and one row per standard its behaviours come from; *(own)* marks the behaviours that standard defines itself or changes for this one, and another standard appears only when it contributes behaviours to that set. The columns count behaviours: *n* in the set, then *pass*, *fail*, *dev* (deviates in a documented way), *unsup* (a required feature is missing), *unobs* (could not be observed), *n/a* (does not apply to this terminal) and *err* (the test could not run).

The **probe** records what the terminal said about itself when asked (its device attributes, version and screen size); it is reported, never scored.

The **by DEC level** tables count the same behaviours again, split by the DEC conformance level at which each first appears: Level 1 is the VT102, Level 2 the VT220, Level 3 the VT320, Level 4 the VT420 and Level 5 the VT520. The cumulative row adds the levels up. This terminal's device attributes claim Level 1; a row above that is marked *not claimed on the wire*. Passes on such a row show a terminal doing more than it claims; ttest reports that and draws no verdict from it.

### Measured set

Statuses counted: verified, verified-provisional, awaiting-reverification, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt102 | — (1/1, n<10) | 8.3% (1/12) | 12 | 1 | 0 | 0 | 0 | 11 | 0 | 0 |
| dec-vt102 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | — | 0% (0/3) | 3 | 0 | 0 | 0 | 0 | 3 | 0 | 0 |
| ecma-48 (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-35 (own) | — | 0% (0/8) | 8 | 0 | 0 | 0 | 0 | 8 | 0 | 0 |

**Measured set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | — (1/1, n<10) | 8.3% (1/12) | 12 | 1 | 0 | 0 | 0 | 11 | 0 | 0 |
| cumulative L1 | — (1/1, n<10) | 8.3% (1/12) | 12 | 1 | 0 | 0 | 0 | 11 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt102 | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt102 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |

**Verified-only set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| cumulative L1 | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-12-01T134918Z-f0e6`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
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
- For character-set checks, ttest compares the cells the test wrote with this terminal's own reference characters in the same screenshot. These pictures have not been independently verified, so the comparisons are not scored.
- Run `2026-11-23T163746Z-7ec3`: primary cold run of a paired acquisition · no level limit · 10 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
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
- For character-set checks, ttest compares the cells the test wrote with this terminal's own reference characters in the same screenshot. These pictures have not been independently verified, so the comparisons are not scored.

</details>
