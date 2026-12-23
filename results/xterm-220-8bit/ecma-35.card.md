# How xterm acting as an eight-bit VT220 did against ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)

xterm set to identify itself as a DEC VT220, in an 80×24 window, with UTF-8 disabled so raw eight-bit control bytes work. It stands in for a real VT220, which ttest cannot run.

The newest results counted 4 behaviours: 4 pass. 4 more were measured only in part and are not counted.

<sub>Verification of the rules themselves: 4 awaiting re-verification; 4 draft.</sub>

<sub>ttest scorecard · terminal `xterm-220-8bit` 412 · standard `ecma-35`</sub>

Scope: declared claim.

This card covers 4 of the 8 behaviours in [ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)](../../library/README.md#ecma-35). 4 more were measured only in part and are not counted.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Switching the main character set](#ecma-35-designation-scs-into-g0-takes-effect-at-once) | A terminal has a few slots for character sets, and the one in use for ordinary text is called G0.<br>*Not all required rows were checked.* |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Loading the second character set does not switch to it](#ecma-35-designation-scs-into-g1-waits-for-shift-out) | The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time.<br>*Not all required rows were checked.* |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Flipping between the two character sets](#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back.<br>*Not all required rows were checked.* |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Switching sets does not forget what was loaded](#ecma-35-designation-designation-survives-locking-shifts) | Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else.<br>*Not all required rows were checked.* |
| ✅ pass | [Using character slot G2 until switching back](#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | A program can load line drawing into character slot G2 without replacing ordinary letters in G0. |
| ✅ pass | [Using character slot G2 for just one character](#ecma-35-invocation-ss2-invokes-g2-for-one-character) | A program can load line drawing into character slot G2 without replacing ordinary letters in G0. |
| ✅ pass | [Using character slot G3 until switching back](#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | A program can load line drawing into character slot G3 without replacing ordinary letters in G0. |
| ✅ pass | [Using character slot G3 for just one character](#ecma-35-invocation-ss3-invokes-g3-for-one-character) | A program can load line drawing into character slot G3 without replacing ordinary letters in G0. |

<a id="ecma-35-designation-scs-into-g0-takes-effect-at-once"></a>

## ❔ Switching the main character set

A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. A program can put a different set into G0, such as the DEC line-drawing set, and the very next characters it sends are shown from that set; putting ASCII back returns to ordinary letters.

**What you should see:** Row 6 shows a horizontal line of line-drawing segments followed by the word ascii in ordinary letters: the line was written as the letter q after the line-drawing set was put into G0, and ascii after ASCII was put back. When the switch is ignored, row 6 reads qqqqqqqqqqascii; when it is not undone, the word ascii is garbled into line pieces.

Screen measurements for test designate-special-graphics <img src="../media/18/184fd76f28607c52d419942af7cfa6bcd2f321ae3de93718c888a9a1bf10034e.png" alt="cursor on a space" width="240"> <img src="../media/b6/b6d474bcb3d43c02d11ab088e37bdc0b6d8dfb5cf013695a81e55fabb6a886ac.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/3f/3fa97c6ef08d74a92b001dc7093de0aac984209cd5acc4c2732d5b1629b86f62.png" alt="before reading the screen" width="240"> <img src="../media/3f/3fa97c6ef08d74a92b001dc7093de0aac984209cd5acc4c2732d5b1629b86f62.png" alt="after reading the screen" width="240">

*No screenshot was captured for this behaviour in this run.*

1 required case still lack a current result. This partial selection cannot establish a pass.

[Compare with the original](../../library/ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md)

<sub>`ecma-35/designation/scs-into-g0-takes-effect-at-once` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics` ✅, `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T072942Z-0e77`, primary cold run of a paired acquisition, recorded 2026-12-21T07:29:42Z.
- Terminal `xterm-220-8bit 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment c05bee0ae83eb31aabe13fcb794c29d300a692c0059f321271d4dd01fb703dce.
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics`: Readback: screen grid
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again`: Readback: screen grid read through the screen print route; Readback: printed screen contents

</details>

<a id="ecma-35-designation-scs-into-g1-waits-for-shift-out"></a>

## ❔ Loading the second character set does not switch to it

The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time. Loading it changes nothing on its own; the terminal switches to it only when the program sends the "shift out" control. Programs load G1 once at start-up and then flip between the two sets cheaply.

**What you should see:** Row 6 reads qqqqqqqqqq in ordinary letters: the line-drawing set was loaded into G1 just before, but no shift was sent. Row 8 shows a horizontal line: the same q's written after the shift-out control. When loading G1 switches sets immediately, row 6 is a line too; when shift-out is ignored, row 8 shows q's.

Screen measurements for test effect-after-so <img src="../media/09/09145e95b8c072d562fb85f5b280b63757850d4f4975b487953832e872c4e528.png" alt="cursor on a space" width="240"> <img src="../media/46/4678d116e500f45e6b6f05aaa2d248c5027f99f464bf3a9e65a676b769c429a9.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/3f/3fa97c6ef08d74a92b001dc7093de0aac984209cd5acc4c2732d5b1629b86f62.png" alt="before reading the screen" width="240"> <img src="../media/3f/3fa97c6ef08d74a92b001dc7093de0aac984209cd5acc4c2732d5b1629b86f62.png" alt="after reading the screen" width="240">

*No screenshot was captured for this behaviour in this run.*

1 required case still lack a current result. This partial selection cannot establish a pass.

[Compare with the original](../../library/ecma-35/designation/scs-into-g1-waits-for-shift-out/README.md)

<sub>`ecma-35/designation/scs-into-g1-waits-for-shift-out` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so` ✅, `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T072942Z-0e77`, primary cold run of a paired acquisition, recorded 2026-12-21T07:29:42Z.
- Terminal `xterm-220-8bit 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment c05bee0ae83eb31aabe13fcb794c29d300a692c0059f321271d4dd01fb703dce.
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so`: Readback: screen grid
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so`: Readback: screen grid read through the screen print route; Readback: printed screen contents

</details>

<a id="ecma-35-designation-locking-shifts-invoke-g0-and-g1"></a>

## ❔ Flipping between the two character sets

With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. The switch stays in effect for every following character, so a program can draw a whole frame and then return to text with two single-byte controls.

**What you should see:** Row 6 alternates: a short line, the word text, another short line, the word text. Each line was written as q's after shift-out and each word after shift-in, with line drawing in G1 and ASCII in G0. When the shifts are ignored, the row reads qqqqtextqqqqtext; when shift-in does not switch back, the words are garbled into line pieces.

Screen measurements for test so-then-si <img src="../media/b8/b888583003308800f0ac6ca067b6a4039b8ec37f397db3a6d26fa133086d9414.png" alt="cursor on a space" width="240"> <img src="../media/07/073583e0ecdadbbd85ce3d0cb42c052e1c8eb4bccd684c6a4084d029e053bc9a.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/ca/cac3e72ecdbf8e7699e9255ab47f3e154470bacb686332072957e4d4c91857e4.png" alt="before reading the screen" width="240"> <img src="../media/ca/cac3e72ecdbf8e7699e9255ab47f3e154470bacb686332072957e4d4c91857e4.png" alt="after reading the screen" width="240">

Screen measurements for test shift-lasts <img src="../media/d9/d98e9e5bdd5c813ac6b9a4bd80344e04d45e4b5c9881a47cde472ba299330d55.png" alt="cursor on a space" width="240"> <img src="../media/c6/c6de1195bc6c57e1a58b7c02b762502ddb33f9a7f30a825859d2fad5d0706b83.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/cc/ccf293c4dc2ae88b4c716fcac834f109351ed5ebcd83a1cc0da0ddc84028377a.png" alt="before reading the screen" width="240"> <img src="../media/cc/ccf293c4dc2ae88b4c716fcac834f109351ed5ebcd83a1cc0da0ddc84028377a.png" alt="after reading the screen" width="240">

1 required case still lack a current result. This partial selection cannot establish a pass.

[Compare with the original](../../library/ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md)

<sub>`ecma-35/designation/locking-shifts-invoke-g0-and-g1` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si` ✅, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T072942Z-0e77`, primary cold run of a paired acquisition, recorded 2026-12-21T07:29:42Z.
- Terminal `xterm-220-8bit 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment c05bee0ae83eb31aabe13fcb794c29d300a692c0059f321271d4dd01fb703dce.
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si`: Readback: screen grid
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts`: Readback: screen grid

</details>

<a id="ecma-35-designation-designation-survives-locking-shifts"></a>

## ❔ Switching sets does not forget what was loaded

Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else. Programs load the set once and rely on it staying loaded.

**What you should see:** Rows 6, 7 and 8 each show a short horizontal line: each was written as q's after a shift-out, with shift-ins and shift-outs in between but the line-drawing set loaded into G1 only once, before row 6. Row 10 reads qqqq in ordinary letters: ASCII was loaded into G1 before it. When a shift forgets the loaded set, rows 7 and 8 show q's.

Screen measurements for test after-several-shifts <img src="../media/ce/ce0b41f607dda494fab209b7818756685b2656ccc91aa2bad9af10f1180cda77.png" alt="cursor on a space" width="240"> <img src="../media/1b/1bc0f0111a1ac7a7aef7172ddb8cb793fe4c908f4d48acae04021dc5386895b2.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/38/38ff28b116b4957d9042538a746d086d1119cdd5d03eae8a73234b0f668b5257.png" alt="before reading the screen" width="240"> <img src="../media/38/38ff28b116b4957d9042538a746d086d1119cdd5d03eae8a73234b0f668b5257.png" alt="after reading the screen" width="240">

*No screenshot was captured for this behaviour in this run.*

1 required case still lack a current result. This partial selection cannot establish a pass.

[Compare with the original](../../library/ecma-35/designation/designation-survives-locking-shifts/README.md)

<sub>`ecma-35/designation/designation-survives-locking-shifts` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts` ✅, `ecma-35/designation/designation-survives-locking-shifts#until-redesignated` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T072942Z-0e77`, primary cold run of a paired acquisition, recorded 2026-12-21T07:29:42Z.
- Terminal `xterm-220-8bit 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment c05bee0ae83eb31aabe13fcb794c29d300a692c0059f321271d4dd01fb703dce.
- Note from test `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts`: Readback: screen grid
- Note from test `ecma-35/designation/designation-survives-locking-shifts#until-redesignated`: Readback: screen grid read through the screen print route; Readback: printed screen contents

</details>

<a id="ecma-35-invocation-ls2-invokes-g2-until-shift-in"></a>

## ✅ Using character slot G2 until switching back

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 until switching back on xterm acting as an eight-bit VT220 (test demo)](../media/fc/fc9c14182dc788cf4adab21a0a9603b23b5ef6c76936a4f1084d9b5211d3d0ed.png)

Screen measurements for test scored <img src="../media/c0/c08641f74ba14c0284374336bc09649844c1638169e719b2231470d0c873cab9.png" alt="cursor on a space" width="240"> <img src="../media/58/581dd3849998f96997f82b04a20e6c3c8ff18e1081ac7f57f0236fb05fd325f8.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/76/76e9841d4722fc333f47e2830dd3115cd5e718ef015e5bd53d97f57f1bb85be7.png" alt="before reading the screen" width="240"> <img src="../media/76/76e9841d4722fc333f47e2830dd3115cd5e718ef015e5bd53d97f57f1bb85be7.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/64/64310b0148c1c4c9249ece805d8b635c93e4bb8352fa0abeed57a3fc01fee378.png" alt="cursor on a space" width="240"> <img src="../media/61/614aef5d9759122b220ecc0c2f3a675107c89c144fe853fc5da1be771dcaaa25.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/f6/f6c96dec4e4c5fe462a0a002cb7e2ac239483b3da26efb0d290e6a8d2ef287dd.png" alt="before reading the screen" width="240"> <img src="../media/f6/f6c96dec4e4c5fe462a0a002cb7e2ac239483b3da26efb0d290e6a8d2ef287dd.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/invocation/ls2-invokes-g2-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls2-invokes-g2-until-shift-in` · status draft · tests `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored` ✅, `ecma-35/invocation/ls2-invokes-g2-until-shift-in#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T072942Z-0e77`, primary cold run of a paired acquisition, recorded 2026-12-21T07:29:42Z.
- Terminal `xterm-220-8bit 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment c05bee0ae83eb31aabe13fcb794c29d300a692c0059f321271d4dd01fb703dce.
- Note from test `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored`: Readback: screen grid
- Note from test `ecma-35/invocation/ls2-invokes-g2-until-shift-in#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ss2-invokes-g2-for-one-character"></a>

## ✅ Using character slot G2 for just one character

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 for just one character on xterm acting as an eight-bit VT220 (test demo)](../media/39/392b56c84c5a7d018c3cbba67f8a51c3b3c78e9ba4f03513b19dbb459c5607d2.png)

Screen measurements for test scored <img src="../media/7e/7e5f8893b108b6613c036bb280e621a14c4068c43a7b4a7f7e589d2284557cb5.png" alt="cursor on a space" width="240"> <img src="../media/cf/cf4bbe5dc5a3190c1293b6aaac9cc96a07e257d7059b0c8ee598a3d5e9e52677.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/d1/d1c0a04e435836f3b65068bcc4d310d57d38e0db08c46394e1467cab4dbbc47c.png" alt="before reading the screen" width="240"> <img src="../media/d1/d1c0a04e435836f3b65068bcc4d310d57d38e0db08c46394e1467cab4dbbc47c.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/19/190b47e920e4b5a289b6ba08d56a2458d9c0f4f0bf72c2f436d8c94c5a589004.png" alt="cursor on a space" width="240"> <img src="../media/fe/fe11af460788fa891d38e1df57a4bb6531c2614079bb545175f3523a4333f1cf.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/76/767af4bbedc48d639b8d0c8fcca5540bf5c54393ae40f0b393ba3f64c18490d8.png" alt="before reading the screen" width="240"> <img src="../media/76/767af4bbedc48d639b8d0c8fcca5540bf5c54393ae40f0b393ba3f64c18490d8.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/invocation/ss2-invokes-g2-for-one-character/README.md)

<sub>`ecma-35/invocation/ss2-invokes-g2-for-one-character` · status draft · tests `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored` ✅, `ecma-35/invocation/ss2-invokes-g2-for-one-character#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T072942Z-0e77`, primary cold run of a paired acquisition, recorded 2026-12-21T07:29:42Z.
- Terminal `xterm-220-8bit 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment c05bee0ae83eb31aabe13fcb794c29d300a692c0059f321271d4dd01fb703dce.
- Note from test `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored`: Readback: screen grid
- Note from test `ecma-35/invocation/ss2-invokes-g2-for-one-character#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ls3-invokes-g3-until-shift-in"></a>

## ✅ Using character slot G3 until switching back

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 until switching back on xterm acting as an eight-bit VT220 (test demo)](../media/5a/5a6a044e389df3d4ca8ee341666037bf01c3ebe72c41dbe023b80b8323ff5c7f.png)

Screen measurements for test scored <img src="../media/2a/2a8330dd7a0d3e15357b35ffe7ea58f5487a8bb02e3bc894b82c2a37285b20b2.png" alt="cursor on a space" width="240"> <img src="../media/31/311750dd4df0244c855977de1e313863bbb15767b7c3d0636e9bc78ba2ccfdb1.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/76/76e9841d4722fc333f47e2830dd3115cd5e718ef015e5bd53d97f57f1bb85be7.png" alt="before reading the screen" width="240"> <img src="../media/76/76e9841d4722fc333f47e2830dd3115cd5e718ef015e5bd53d97f57f1bb85be7.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/1f/1f7b18b473a956a80d658b1132e2d4a0c702dfcbaa28b8dfb4d8a5862f287d92.png" alt="cursor on a space" width="240"> <img src="../media/65/65ee1be68a8e3f5bf27b6d16cf2f80a573a21341e6a1beab89e5ab8ac9ca3d4c.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/99/99dd12a42644af0511719797ed43c2a5757d3a184333e36d2b30175aa282a330.png" alt="before reading the screen" width="240"> <img src="../media/99/99dd12a42644af0511719797ed43c2a5757d3a184333e36d2b30175aa282a330.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/invocation/ls3-invokes-g3-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls3-invokes-g3-until-shift-in` · status draft · tests `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored` ✅, `ecma-35/invocation/ls3-invokes-g3-until-shift-in#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T072942Z-0e77`, primary cold run of a paired acquisition, recorded 2026-12-21T07:29:42Z.
- Terminal `xterm-220-8bit 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment c05bee0ae83eb31aabe13fcb794c29d300a692c0059f321271d4dd01fb703dce.
- Note from test `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored`: Readback: screen grid
- Note from test `ecma-35/invocation/ls3-invokes-g3-until-shift-in#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ss3-invokes-g3-for-one-character"></a>

## ✅ Using character slot G3 for just one character

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 for just one character on xterm acting as an eight-bit VT220 (test demo)](../media/30/30f1fdef91a38f0f4eb906b42d734f0d98f3fe9bf11601e217cbc24e4bd3d4db.png)

Screen measurements for test scored <img src="../media/95/9532ab60e9b03e322f8fcee151f56ad2f2560ce48370823486ff3fd763fde468.png" alt="cursor on a space" width="240"> <img src="../media/eb/ebac88ae867365c887be7b867039946dbd10c1da4671c21e1f9cffe5b582baad.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/d1/d1c0a04e435836f3b65068bcc4d310d57d38e0db08c46394e1467cab4dbbc47c.png" alt="before reading the screen" width="240"> <img src="../media/d1/d1c0a04e435836f3b65068bcc4d310d57d38e0db08c46394e1467cab4dbbc47c.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/3a/3a36d39f5d3073e624e714b236f4cc928e3d60e45f779580c913f31d3b2e3b0b.png" alt="cursor on a space" width="240"> <img src="../media/cf/cfc3a4bfc31282efd341df574e4d11d5f620a4a73bda09798b3025d128c51137.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/ce/cec18f25e5ee0384927e93cd87e923ac6132a59aedca228af5a30f6355beff34.png" alt="before reading the screen" width="240"> <img src="../media/ce/cec18f25e5ee0384927e93cd87e923ac6132a59aedca228af5a30f6355beff34.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/invocation/ss3-invokes-g3-for-one-character/README.md)

<sub>`ecma-35/invocation/ss3-invokes-g3-for-one-character` · status draft · tests `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored` ✅, `ecma-35/invocation/ss3-invokes-g3-for-one-character#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T072942Z-0e77`, primary cold run of a paired acquisition, recorded 2026-12-21T07:29:42Z.
- Terminal `xterm-220-8bit 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment c05bee0ae83eb31aabe13fcb794c29d300a692c0059f321271d4dd01fb703dce.
- Note from test `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored`: Readback: screen grid
- Note from test `ecma-35/invocation/ss3-invokes-g3-for-one-character#demo`: Readback: screen grid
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
| ecma-35 | — (4/4, n<10) | 100% (4/4) | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-35 (own) | — (4/4, n<10) | 100% (4/4) | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| ecma-35 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-35 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-21T072942Z-0e77`: primary cold run of a paired acquisition · no level limit · 8 behaviours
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
- terminal's own plain text copy: `:xterm`
- screen print encoding: `:8-bit`
- line-drawing characters: `"┘┐┌└┼─├┤┴┬│£"`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- On eight-bit xterm, ttest checks each character in the screen print against two stable pictures. The print marks line-drawing characters with shift bytes. Their strokes must match xterm’s built-in shapes. The runner checks ordinary characters against a fresh ASCII chart and the pound sign against the reviewed bitmap.
- Run `2026-12-20T025019Z-410b`: primary cold run of a paired acquisition · no level limit · 3 behaviours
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
