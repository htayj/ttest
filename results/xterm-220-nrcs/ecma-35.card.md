# How xterm requesting an eight-bit German VT220 dialect did against ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)

xterm identifying as a VT220 with UTF-8 disabled and the German keyboard dialect requested. This is a diagnostic configuration for national alphabets, not proof that the dialect works or the correct letters are drawn. It is a modern stand-in, not DEC firmware.

The newest results recorded outcomes for 8 behaviours: 8 pass.

<sub>Verification of the rules themselves: 4 awaiting re-verification; 4 draft.</sub>

<sub>ttest scorecard · terminal `xterm-220-nrcs` 412 · standard `ecma-35`</sub>

Scope: declared claim.

This card covers all 8 behaviours in [ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)](../../library/README.md#ecma-35).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Switching the main character set](#ecma-35-designation-scs-into-g0-takes-effect-at-once) | A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. |
| ✅ pass | [Loading the second character set does not switch to it](#ecma-35-designation-scs-into-g1-waits-for-shift-out) | The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time. |
| ✅ pass | [Flipping between the two character sets](#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. |
| ✅ pass | [Switching sets does not forget what was loaded](#ecma-35-designation-designation-survives-locking-shifts) | Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else. |
| ✅ pass | [Using character slot G2 until switching back](#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | A program can load line drawing into character slot G2 without replacing ordinary letters in G0. |
| ✅ pass | [Using character slot G2 for just one character](#ecma-35-invocation-ss2-invokes-g2-for-one-character) | A program can load line drawing into character slot G2 without replacing ordinary letters in G0. |
| ✅ pass | [Using character slot G3 until switching back](#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | A program can load line drawing into character slot G3 without replacing ordinary letters in G0. |
| ✅ pass | [Using character slot G3 for just one character](#ecma-35-invocation-ss3-invokes-g3-for-one-character) | A program can load line drawing into character slot G3 without replacing ordinary letters in G0. |

<a id="ecma-35-designation-scs-into-g0-takes-effect-at-once"></a>

## ✅ Switching the main character set

A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. A program can put a different set into G0, such as the DEC line-drawing set, and the very next characters it sends are shown from that set; putting ASCII back returns to ordinary letters.

**What you should see:** Row 6 shows a horizontal line of line-drawing segments followed by the word ascii in ordinary letters: the line was written as the letter q after the line-drawing set was put into G0, and ascii after ASCII was put back. When the switch is ignored, row 6 reads qqqqqqqqqqascii; when it is not undone, the word ascii is garbled into line pieces.

![Switching the main character set on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/77/77d6548435e144548b3e2671d175cce379c181a0dbd814f9252a673ab1004022.png)

Screen measurements for test designate-special-graphics <img src="../media/c6/c6d9131d55622236c8b14082285b294cb3294944e585a90adbc6dcdb5fb17da1.png" alt="cursor on a space" width="240"> <img src="../media/f0/f0a87323bae01fb64fe3c8c5ae1c8e3d2454613b4b87dc7a407a63c70b43424a.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/3f/3fa97c6ef08d74a92b001dc7093de0aac984209cd5acc4c2732d5b1629b86f62.png" alt="before reading the screen" width="240"> <img src="../media/3f/3fa97c6ef08d74a92b001dc7093de0aac984209cd5acc4c2732d5b1629b86f62.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/dc/dc51930d28818715a39258087745d2ea1fe7e0db045772e1134d3a598d370792.png" alt="cursor on a space" width="240"> <img src="../media/c1/c1946750caa19cf08dd30d9acba342c65e626545ef705dbf0a418ab82e294285.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/97/97141465e3298a6be212d34c01769f7b386aafb299778e18ecccccb4ebc4a37d.png" alt="before reading the screen" width="240"> <img src="../media/97/97141465e3298a6be212d34c01769f7b386aafb299778e18ecccccb4ebc4a37d.png" alt="after reading the screen" width="240">

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md)

<sub>`ecma-35/designation/scs-into-g0-takes-effect-at-once` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics` ✅, `ecma-35/designation/scs-into-g0-takes-effect-at-once#demo` ✅, `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T073505Z-1ca6`, primary cold run of a paired acquisition, recorded 2026-12-21T07:35:05Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 6a47bc0c22c9c880b03ec2286331390bd04fb715c874386a43ea3208a82db47b.
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics`: Readback: screen grid
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-scs-into-g1-waits-for-shift-out"></a>

## ✅ Loading the second character set does not switch to it

The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time. Loading it changes nothing on its own; the terminal switches to it only when the program sends the "shift out" control. Programs load G1 once at start-up and then flip between the two sets cheaply.

**What you should see:** Row 6 reads qqqqqqqqqq in ordinary letters: the line-drawing set was loaded into G1 just before, but no shift was sent. Row 8 shows a horizontal line: the same q's written after the shift-out control. When loading G1 switches sets immediately, row 6 is a line too; when shift-out is ignored, row 8 shows q's.

![Loading the second character set does not switch to it on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/18/18786bb76092fe35e25011e40bab07c151ed2c055855364f005d4cf50d9601b2.png)

Screen measurements for test effect-after-so <img src="../media/be/be71bf0f7e7cb88ed8502bdc0a3ff3268682f8ff30acba7b777112abc0605315.png" alt="cursor on a space" width="240"> <img src="../media/69/6938468771f3e20c096048f833066ca8cad88808e4e2ef59f20773e8ea3e8310.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/3f/3fa97c6ef08d74a92b001dc7093de0aac984209cd5acc4c2732d5b1629b86f62.png" alt="before reading the screen" width="240"> <img src="../media/3f/3fa97c6ef08d74a92b001dc7093de0aac984209cd5acc4c2732d5b1629b86f62.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/ac/ac5d760c99eb1b69181c35c00c1d4ad90a3748b7f71aa04021da0eb9b4a15f2c.png" alt="cursor on a space" width="240"> <img src="../media/a5/a531d4dea9cc2aa5baf6a135230222d07203cf670c7ce67f05c884fcd11f9d6c.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/cf/cf9f1ac0260b9e07448714b7dd5c39b753b3b321106718da4d70df9ebca94e8f.png" alt="before reading the screen" width="240"> <img src="../media/cf/cf9f1ac0260b9e07448714b7dd5c39b753b3b321106718da4d70df9ebca94e8f.png" alt="after reading the screen" width="240">

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/designation/scs-into-g1-waits-for-shift-out/README.md)

<sub>`ecma-35/designation/scs-into-g1-waits-for-shift-out` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so` ✅, `ecma-35/designation/scs-into-g1-waits-for-shift-out#demo` ✅, `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T073505Z-1ca6`, primary cold run of a paired acquisition, recorded 2026-12-21T07:35:05Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 6a47bc0c22c9c880b03ec2286331390bd04fb715c874386a43ea3208a82db47b.
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so`: Readback: screen grid
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-locking-shifts-invoke-g0-and-g1"></a>

## ✅ Flipping between the two character sets

With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. The switch stays in effect for every following character, so a program can draw a whole frame and then return to text with two single-byte controls.

**What you should see:** Row 6 alternates: a short line, the word text, another short line, the word text. Each line was written as q's after shift-out and each word after shift-in, with line drawing in G1 and ASCII in G0. When the shifts are ignored, the row reads qqqqtextqqqqtext; when shift-in does not switch back, the words are garbled into line pieces.

![Flipping between the two character sets on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/95/956061cde45b9b7f182050166001624e2ce444e4f3319a4f65dd480531ddbf56.png)

Screen measurements for test so-then-si <img src="../media/19/1980a5a61c3ea1ecd602c90e1aebdc64ca553b2271880d655cd05f917cea31b4.png" alt="cursor on a space" width="240"> <img src="../media/b5/b58bbcd46d691e9fd642a1045bda931271f1405fa5cd4d759b9ab4ec8aeef2e2.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/ca/cac3e72ecdbf8e7699e9255ab47f3e154470bacb686332072957e4d4c91857e4.png" alt="before reading the screen" width="240"> <img src="../media/ca/cac3e72ecdbf8e7699e9255ab47f3e154470bacb686332072957e4d4c91857e4.png" alt="after reading the screen" width="240">

Screen measurements for test shift-lasts <img src="../media/ef/efb6662f7f67f1dbe5d447e4b6f4d7dd3945e3f9899b30567a1fcfeeec9d8885.png" alt="cursor on a space" width="240"> <img src="../media/f9/f9c282645040d96d9c5d743492cad179d9d27dc5bc3ea4999a0e0075462e1860.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/cc/ccf293c4dc2ae88b4c716fcac834f109351ed5ebcd83a1cc0da0ddc84028377a.png" alt="before reading the screen" width="240"> <img src="../media/cc/ccf293c4dc2ae88b4c716fcac834f109351ed5ebcd83a1cc0da0ddc84028377a.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/56/563e00bf87d33c829732357d001baccd2f38e761421c6b271dad7835b33586b3.png" alt="cursor on a space" width="240"> <img src="../media/ea/eae5a82491c95d26e23437bcbcf6a659d523cc6845e1cf0890843519fd18813b.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/4c/4ca0b26cc2c691ff658f8443e706011e0818c3a01a46587ae7b4e1d60978692d.png" alt="before reading the screen" width="240"> <img src="../media/4c/4ca0b26cc2c691ff658f8443e706011e0818c3a01a46587ae7b4e1d60978692d.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md)

<sub>`ecma-35/designation/locking-shifts-invoke-g0-and-g1` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si` ✅, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts` ✅, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T073505Z-1ca6`, primary cold run of a paired acquisition, recorded 2026-12-21T07:35:05Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 6a47bc0c22c9c880b03ec2286331390bd04fb715c874386a43ea3208a82db47b.
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si`: Readback: screen grid
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-designation-survives-locking-shifts"></a>

## ✅ Switching sets does not forget what was loaded

Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else. Programs load the set once and rely on it staying loaded.

**What you should see:** Rows 6, 7 and 8 each show a short horizontal line: each was written as q's after a shift-out, with shift-ins and shift-outs in between but the line-drawing set loaded into G1 only once, before row 6. Row 10 reads qqqq in ordinary letters: ASCII was loaded into G1 before it. When a shift forgets the loaded set, rows 7 and 8 show q's.

![Switching sets does not forget what was loaded on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/e3/e3e103ef29d7b792727d007adeb55b95cd6c276cbeed86fc477273f3513ef113.png)

Screen measurements for test after-several-shifts <img src="../media/a8/a810fa4e7505819173b3f6f4bacf2d0d339eefe3e0938ff5f9e42d7daf58db4b.png" alt="cursor on a space" width="240"> <img src="../media/3a/3a2063abfdcc9979dcf4e56dcb573c182d4199163629daffce9ebb3182b44cdc.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/38/38ff28b116b4957d9042538a746d086d1119cdd5d03eae8a73234b0f668b5257.png" alt="before reading the screen" width="240"> <img src="../media/38/38ff28b116b4957d9042538a746d086d1119cdd5d03eae8a73234b0f668b5257.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/ce/cec1250534ee178b3bb2e60c24785e3b81818cc52d4b2cdec5b1d9c7c3718d49.png" alt="cursor on a space" width="240"> <img src="../media/3c/3c81e1c34d037e037c74102c60673ccc28f5315907d348a766ffad1af2da044a.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/fb/fba378002b4b05bc594259ae6c7d6e644fc11b239a362130d5e27b9501d46656.png" alt="before reading the screen" width="240"> <img src="../media/fb/fba378002b4b05bc594259ae6c7d6e644fc11b239a362130d5e27b9501d46656.png" alt="after reading the screen" width="240">

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/designation/designation-survives-locking-shifts/README.md)

<sub>`ecma-35/designation/designation-survives-locking-shifts` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts` ✅, `ecma-35/designation/designation-survives-locking-shifts#demo` ✅, `ecma-35/designation/designation-survives-locking-shifts#until-redesignated` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T073505Z-1ca6`, primary cold run of a paired acquisition, recorded 2026-12-21T07:35:05Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 6a47bc0c22c9c880b03ec2286331390bd04fb715c874386a43ea3208a82db47b.
- Note from test `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts`: Readback: screen grid
- Note from test `ecma-35/designation/designation-survives-locking-shifts#until-redesignated`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ls2-invokes-g2-until-shift-in"></a>

## ✅ Using character slot G2 until switching back

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 until switching back on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/fc/fc9c14182dc788cf4adab21a0a9603b23b5ef6c76936a4f1084d9b5211d3d0ed.png)

Screen measurements for test scored <img src="../media/39/39e4b7056fc272893a812f593fa92a23debad557d29856c19127f4b1cf275d28.png" alt="cursor on a space" width="240"> <img src="../media/19/19d0438707b44f210ffc50c2713660d3cc80f8d7ecb18c0b0398519d53c6a08d.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/76/76e9841d4722fc333f47e2830dd3115cd5e718ef015e5bd53d97f57f1bb85be7.png" alt="before reading the screen" width="240"> <img src="../media/76/76e9841d4722fc333f47e2830dd3115cd5e718ef015e5bd53d97f57f1bb85be7.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/7b/7be79ff2d869746ed2725294bdc6fdccfc5cad76533c24802c7d9e499355e5b8.png" alt="cursor on a space" width="240"> <img src="../media/03/037c11aee5835c82be5c4065badcab2a017c4a5dde70d117a8118bdd4bd592f3.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/f6/f6c96dec4e4c5fe462a0a002cb7e2ac239483b3da26efb0d290e6a8d2ef287dd.png" alt="before reading the screen" width="240"> <img src="../media/f6/f6c96dec4e4c5fe462a0a002cb7e2ac239483b3da26efb0d290e6a8d2ef287dd.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/invocation/ls2-invokes-g2-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls2-invokes-g2-until-shift-in` · status draft · tests `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored` ✅, `ecma-35/invocation/ls2-invokes-g2-until-shift-in#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T073505Z-1ca6`, primary cold run of a paired acquisition, recorded 2026-12-21T07:35:05Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 6a47bc0c22c9c880b03ec2286331390bd04fb715c874386a43ea3208a82db47b.
- Note from test `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored`: Readback: screen grid
- Note from test `ecma-35/invocation/ls2-invokes-g2-until-shift-in#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ss2-invokes-g2-for-one-character"></a>

## ✅ Using character slot G2 for just one character

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 for just one character on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/39/392b56c84c5a7d018c3cbba67f8a51c3b3c78e9ba4f03513b19dbb459c5607d2.png)

Screen measurements for test scored <img src="../media/b6/b6a257ed801ac21f3dce0f06e44ea1ea9432e778b1739e43709d7452b58f93ff.png" alt="cursor on a space" width="240"> <img src="../media/bd/bdfe1637bad840f485c9e9470fd4c8708f327837f9e3ff71d7f77e5bf33052c1.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/d1/d1c0a04e435836f3b65068bcc4d310d57d38e0db08c46394e1467cab4dbbc47c.png" alt="before reading the screen" width="240"> <img src="../media/d1/d1c0a04e435836f3b65068bcc4d310d57d38e0db08c46394e1467cab4dbbc47c.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/6c/6cfce20389b394095b9cb5b839b7cdf65dea1469c12f4cc88fcad4093bf5b832.png" alt="cursor on a space" width="240"> <img src="../media/74/7423acc0c37ae50c9e7911f77a5545d5862915aa65030700cf8a94e7074912ed.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/76/767af4bbedc48d639b8d0c8fcca5540bf5c54393ae40f0b393ba3f64c18490d8.png" alt="before reading the screen" width="240"> <img src="../media/76/767af4bbedc48d639b8d0c8fcca5540bf5c54393ae40f0b393ba3f64c18490d8.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/invocation/ss2-invokes-g2-for-one-character/README.md)

<sub>`ecma-35/invocation/ss2-invokes-g2-for-one-character` · status draft · tests `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored` ✅, `ecma-35/invocation/ss2-invokes-g2-for-one-character#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T073505Z-1ca6`, primary cold run of a paired acquisition, recorded 2026-12-21T07:35:05Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 6a47bc0c22c9c880b03ec2286331390bd04fb715c874386a43ea3208a82db47b.
- Note from test `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored`: Readback: screen grid
- Note from test `ecma-35/invocation/ss2-invokes-g2-for-one-character#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ls3-invokes-g3-until-shift-in"></a>

## ✅ Using character slot G3 until switching back

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 until switching back on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/5a/5a6a044e389df3d4ca8ee341666037bf01c3ebe72c41dbe023b80b8323ff5c7f.png)

Screen measurements for test scored <img src="../media/8f/8fdcdfc4bea94becca191c827a0ec6d519f0435938c8fdaaaa3d60811b28ced3.png" alt="cursor on a space" width="240"> <img src="../media/cf/cf434c6f43d3ba3cf52248814f52026179057450012250698bc44a39eda6e824.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/76/76e9841d4722fc333f47e2830dd3115cd5e718ef015e5bd53d97f57f1bb85be7.png" alt="before reading the screen" width="240"> <img src="../media/76/76e9841d4722fc333f47e2830dd3115cd5e718ef015e5bd53d97f57f1bb85be7.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/85/85fa096faae6e9c7a76199732308523167e36321eec938137a0d14dab39e4810.png" alt="cursor on a space" width="240"> <img src="../media/9b/9b25da7cf32722d55f4d8aee11d43f31e786da3ecb68e4ba0c013ae478202697.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/99/99dd12a42644af0511719797ed43c2a5757d3a184333e36d2b30175aa282a330.png" alt="before reading the screen" width="240"> <img src="../media/99/99dd12a42644af0511719797ed43c2a5757d3a184333e36d2b30175aa282a330.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/invocation/ls3-invokes-g3-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls3-invokes-g3-until-shift-in` · status draft · tests `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored` ✅, `ecma-35/invocation/ls3-invokes-g3-until-shift-in#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T073505Z-1ca6`, primary cold run of a paired acquisition, recorded 2026-12-21T07:35:05Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 6a47bc0c22c9c880b03ec2286331390bd04fb715c874386a43ea3208a82db47b.
- Note from test `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored`: Readback: screen grid
- Note from test `ecma-35/invocation/ls3-invokes-g3-until-shift-in#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ss3-invokes-g3-for-one-character"></a>

## ✅ Using character slot G3 for just one character

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 for just one character on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/30/30f1fdef91a38f0f4eb906b42d734f0d98f3fe9bf11601e217cbc24e4bd3d4db.png)

Screen measurements for test scored <img src="../media/c8/c898980c32bac43aede4a16b7101cb1fed94d8be19d461b6b2bcea1f3564bc21.png" alt="cursor on a space" width="240"> <img src="../media/1f/1f4186c91784ef7a4ed6fe4a27d54a92f2e61813fecb6cbc18621a6ec57f6a75.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/d1/d1c0a04e435836f3b65068bcc4d310d57d38e0db08c46394e1467cab4dbbc47c.png" alt="before reading the screen" width="240"> <img src="../media/d1/d1c0a04e435836f3b65068bcc4d310d57d38e0db08c46394e1467cab4dbbc47c.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/36/3665b52d401d249908f71da3d5d20786daf071dfb2247ff7d090af0236cc28ed.png" alt="cursor on a space" width="240"> <img src="../media/7f/7f410281b9aaba2cc0d91a8c1ece6fd55ff7bea54ffe0a03299da5659095e135.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/ce/cec18f25e5ee0384927e93cd87e923ac6132a59aedca228af5a30f6355beff34.png" alt="before reading the screen" width="240"> <img src="../media/ce/cec18f25e5ee0384927e93cd87e923ac6132a59aedca228af5a30f6355beff34.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/invocation/ss3-invokes-g3-for-one-character/README.md)

<sub>`ecma-35/invocation/ss3-invokes-g3-for-one-character` · status draft · tests `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored` ✅, `ecma-35/invocation/ss3-invokes-g3-for-one-character#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T073505Z-1ca6`, primary cold run of a paired acquisition, recorded 2026-12-21T07:35:05Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 6a47bc0c22c9c880b03ec2286331390bd04fb715c874386a43ea3208a82db47b.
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
| ecma-35 | — (8/8, n<10) | 100% (8/8) | 8 | 8 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-35 (own) | — (8/8, n<10) | 100% (8/8) | 8 | 8 | 0 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| ecma-35 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-35 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-21T073505Z-1ca6`: primary cold run of a paired acquisition · no level limit · 8 behaviours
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
- Run `2026-12-20T025429Z-ffd4`: primary cold run of a paired acquisition · no level limit · 3 behaviours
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
