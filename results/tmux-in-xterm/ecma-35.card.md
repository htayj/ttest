# How tmux inside xterm did against ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)

The tmux terminal multiplexer running in the "xterm acting as a VT102" window. tmux keeps its own copy of the screen and redraws it through xterm, so these results show how tmux handles what programs send, not how xterm does.

The newest results recorded outcomes for 8 behaviours: 4 pass, 4 fail.

<sub>Verification of the rules themselves: 4 awaiting re-verification; 4 draft.</sub>

<sub>ttest scorecard · terminal `tmux-in-xterm` 3.8 · standard `ecma-35`</sub>

Scope: declared claim.

This card covers all 8 behaviours in [ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)](../../library/README.md#ecma-35).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Switching the main character set](#ecma-35-designation-scs-into-g0-takes-effect-at-once) | A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. |
| ✅ pass | [Loading the second character set does not switch to it](#ecma-35-designation-scs-into-g1-waits-for-shift-out) | The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time. |
| ✅ pass | [Flipping between the two character sets](#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. |
| ✅ pass | [Switching sets does not forget what was loaded](#ecma-35-designation-designation-survives-locking-shifts) | Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else. |
| ❌ fail | [Using character slot G2 until switching back](#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | A program can load line drawing into character slot G2 without replacing ordinary letters in G0. |
| ❌ fail | [Using character slot G2 for just one character](#ecma-35-invocation-ss2-invokes-g2-for-one-character) | A program can load line drawing into character slot G2 without replacing ordinary letters in G0. |
| ❌ fail | [Using character slot G3 until switching back](#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | A program can load line drawing into character slot G3 without replacing ordinary letters in G0. |
| ❌ fail | [Using character slot G3 for just one character](#ecma-35-invocation-ss3-invokes-g3-for-one-character) | A program can load line drawing into character slot G3 without replacing ordinary letters in G0. |

<a id="ecma-35-designation-scs-into-g0-takes-effect-at-once"></a>

## ✅ Switching the main character set

A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. A program can put a different set into G0, such as the DEC line-drawing set, and the very next characters it sends are shown from that set; putting ASCII back returns to ordinary letters.

**What you should see:** Row 6 shows a horizontal line of line-drawing segments followed by the word ascii in ordinary letters: the line was written as the letter q after the line-drawing set was put into G0, and ascii after ASCII was put back. When the switch is ignored, row 6 reads qqqqqqqqqqascii; when it is not undone, the word ascii is garbled into line pieces.

![Switching the main character set on tmux inside xterm (test demo)](../media/d3/d3ccfd5ed8316a5b108b3eb982709fa6736779ca0fdacf32420dbcacbfcf8d90.png)

Screen measurements for test designate-special-graphics <img src="../media/12/124c0675ffb7b52276ddbd6ed93a28c49ef5ce143fba7fb7d9715316e8c5ca01.png" alt="tmux character comparison" width="240"> <img src="../media/84/84406ba8c6ea0b17fdf972d354acccd38ca2d794ef316e687b1fb0d18ba98e07.png" alt="tmux character comparison" width="240">

Screen measurements for test designate-ascii-again <img src="../media/ae/aed92f17e93abc22f3218a6b34648f8993ba594abeb093f5ea95f498a56848a1.png" alt="tmux character comparison" width="240">

Screen measurements for test demo <img src="../media/bb/bb211676af94e68d08aef6cd88c1422843b27755ad3e58355627c6cc8724f528.png" alt="tmux character comparison" width="240"> <img src="../media/d3/d3ccfd5ed8316a5b108b3eb982709fa6736779ca0fdacf32420dbcacbfcf8d90.png" alt="tmux character comparison" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md)

<sub>`ecma-35/designation/scs-into-g0-takes-effect-at-once` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics` ✅, `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again` ✅, `ecma-35/designation/scs-into-g0-takes-effect-at-once#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T220522Z-ecdd`, primary cold run of a paired acquisition, recorded 2026-12-19T22:05:22Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: TMUX; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 14e8687eddaa7785cee418f4e06c2ef9075c95035a66a406102ac4a4c60c093f.
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics`: Readback: screen grid
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-scs-into-g1-waits-for-shift-out"></a>

## ✅ Loading the second character set does not switch to it

The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time. Loading it changes nothing on its own; the terminal switches to it only when the program sends the "shift out" control. Programs load G1 once at start-up and then flip between the two sets cheaply.

**What you should see:** Row 6 reads qqqqqqqqqq in ordinary letters: the line-drawing set was loaded into G1 just before, but no shift was sent. Row 8 shows a horizontal line: the same q's written after the shift-out control. When loading G1 switches sets immediately, row 6 is a line too; when shift-out is ignored, row 8 shows q's.

![Loading the second character set does not switch to it on tmux inside xterm (test demo)](../media/d6/d6f1284b740e1950141129c859ca388933df0a0018a2701ab89a49539dc5077b.png)

Screen measurements for test demo <img src="../media/69/699e06390aa3b30c9e3fbb2e6875a6ae12e5f4aa48421bb198653c986331243a.png" alt="tmux character comparison" width="240"> <img src="../media/d6/d6f1284b740e1950141129c859ca388933df0a0018a2701ab89a49539dc5077b.png" alt="tmux character comparison" width="240">

Screen measurements for test no-effect-before-so <img src="../media/0b/0bf7a0b0933d3ed38191993081bf7ed994fce355a388c58d81ad32c0c2a52e29.png" alt="tmux character comparison" width="240">

Screen measurements for test effect-after-so <img src="../media/8d/8ded2681bac11864cd24dcad500974731b3f96e25ef8841139b953bad46ab95e.png" alt="tmux character comparison" width="240"> <img src="../media/84/84406ba8c6ea0b17fdf972d354acccd38ca2d794ef316e687b1fb0d18ba98e07.png" alt="tmux character comparison" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/designation/scs-into-g1-waits-for-shift-out/README.md)

<sub>`ecma-35/designation/scs-into-g1-waits-for-shift-out` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g1-waits-for-shift-out#demo` ✅, `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so` ✅, `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T070058Z-4620`, primary cold run of a paired acquisition, recorded 2026-12-21T07:00:58Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: TMUX; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f24acf8bcf541c8b6f8795b6dcb076928da091352cc8ddd98f319a53458819a0.
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so`: Readback: screen grid
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-locking-shifts-invoke-g0-and-g1"></a>

## ✅ Flipping between the two character sets

With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. The switch stays in effect for every following character, so a program can draw a whole frame and then return to text with two single-byte controls.

**What you should see:** Row 6 alternates: a short line, the word text, another short line, the word text. Each line was written as q's after shift-out and each word after shift-in, with line drawing in G1 and ASCII in G0. When the shifts are ignored, the row reads qqqqtextqqqqtext; when shift-in does not switch back, the words are garbled into line pieces.

![Flipping between the two character sets on tmux inside xterm (test demo)](../media/69/699dd3389aed213bb212b8c5a9df3e99da7a7b7c6a8d9a69c5acb32fbc6ada18.png)

Screen measurements for test demo <img src="../media/1a/1a24f5b44595f434c4a6cc61ac2a53c25b008a076f91a6c943c95b486d59f5aa.png" alt="tmux character comparison" width="240"> <img src="../media/69/699dd3389aed213bb212b8c5a9df3e99da7a7b7c6a8d9a69c5acb32fbc6ada18.png" alt="tmux character comparison" width="240">

Screen measurements for test so-then-si <img src="../media/11/1114700b1b1df1b7120e4a0ac1b624ad77af4df641d9231300d437bc05af5c86.png" alt="tmux character comparison" width="240"> <img src="../media/3d/3dbb865393ac85b13ffe6cf2a7b404e292fe7638e01371a6a79139bb36ea221b.png" alt="tmux character comparison" width="240">

Screen measurements for test shift-lasts <img src="../media/c5/c5a89062fb40347e9dd7201e1d1831427b279a26f7a6d65bef850f7c5f58b3b3.png" alt="tmux character comparison" width="240"> <img src="../media/3b/3bc9d2dea21341153aa659cda463fd7e2ca415acff8d8c360ab731ee55835e5e.png" alt="tmux character comparison" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md)

<sub>`ecma-35/designation/locking-shifts-invoke-g0-and-g1` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/locking-shifts-invoke-g0-and-g1#demo` ✅, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si` ✅, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T070058Z-4620`, primary cold run of a paired acquisition, recorded 2026-12-21T07:00:58Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: TMUX; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f24acf8bcf541c8b6f8795b6dcb076928da091352cc8ddd98f319a53458819a0.
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si`: Readback: screen grid
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-designation-survives-locking-shifts"></a>

## ✅ Switching sets does not forget what was loaded

Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else. Programs load the set once and rely on it staying loaded.

**What you should see:** Rows 6, 7 and 8 each show a short horizontal line: each was written as q's after a shift-out, with shift-ins and shift-outs in between but the line-drawing set loaded into G1 only once, before row 6. Row 10 reads qqqq in ordinary letters: ASCII was loaded into G1 before it. When a shift forgets the loaded set, rows 7 and 8 show q's.

![Switching sets does not forget what was loaded on tmux inside xterm (test demo)](../media/37/37b4cb1a746b2beedda5e56ebec51326f293b8d70b3b38cecb4eed1cbedfeba3.png)

Screen measurements for test demo <img src="../media/51/5111561a2c5ae42eabffb8e064900f4b6c3c334d674bc579205110d1a13c32c0.png" alt="tmux character comparison" width="240"> <img src="../media/37/37b4cb1a746b2beedda5e56ebec51326f293b8d70b3b38cecb4eed1cbedfeba3.png" alt="tmux character comparison" width="240">

Screen measurements for test after-several-shifts <img src="../media/7b/7bd6798ec24d0ea507dc23dfcc0431e93c2d0f1b683438cf98baefc48023f938.png" alt="tmux character comparison" width="240"> <img src="../media/56/56d263ccc4ef07be30575e895ddb1d8d629c2053c68f181ce1ccfe0308d52c61.png" alt="tmux character comparison" width="240">

Screen measurements for test until-redesignated <img src="../media/ba/badbe43085c0543a2e445448a321eb5927d1ac6b3a9387c361b2d8da064ba71c.png" alt="tmux character comparison" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/designation/designation-survives-locking-shifts/README.md)

<sub>`ecma-35/designation/designation-survives-locking-shifts` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/designation-survives-locking-shifts#demo` ✅, `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts` ✅, `ecma-35/designation/designation-survives-locking-shifts#until-redesignated` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T070058Z-4620`, primary cold run of a paired acquisition, recorded 2026-12-21T07:00:58Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: TMUX; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f24acf8bcf541c8b6f8795b6dcb076928da091352cc8ddd98f319a53458819a0.
- Note from test `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts`: Readback: screen grid
- Note from test `ecma-35/designation/designation-survives-locking-shifts#until-redesignated`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ls2-invokes-g2-until-shift-in"></a>

## ❌ Using character slot G2 until switching back

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 until switching back on tmux inside xterm (test demo)](../media/ec/ecb26d2e3d5c04722112e7c9844c04c612e6ea4dd2e074238d192186d6ee8109.png)

Screen measurements for test scored <img src="../media/09/0942e53f6d916673008e568f1a058d2ef890665727b199bcbdc6ee2df11754ba.png" alt="tmux character comparison" width="240">

Screen measurements for test demo <img src="../media/0a/0a16c2b6888e34fe6a85a4cb2698d0ecfe1731cf438620e22a8a8e4b1ca4ad82.png" alt="tmux character comparison" width="240">

**What went wrong**

- Test *scored*: expected row 6 to read “──q”; row 6 read “qqq”
- Test *demo*: expected row 6 to read “──q”; row 6 read “qqq”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/invocation/ls2-invokes-g2-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls2-invokes-g2-until-shift-in` · status draft · tests `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored` ❌, `ecma-35/invocation/ls2-invokes-g2-until-shift-in#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T220522Z-ecdd`, primary cold run of a paired acquisition, recorded 2026-12-19T22:05:22Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: TMUX; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 14e8687eddaa7785cee418f4e06c2ef9075c95035a66a406102ac4a4c60c093f.
- Note from test `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored`: Readback: screen grid
- Note from test `ecma-35/invocation/ls2-invokes-g2-until-shift-in#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ss2-invokes-g2-for-one-character"></a>

## ❌ Using character slot G2 for just one character

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 for just one character on tmux inside xterm (test demo)](../media/e7/e76e3f432b0e6f61f318aa4698e5cbe17f3bb9ce1c7dc58e238caed483ad9494.png)

Screen measurements for test scored <img src="../media/5d/5dc6edd25ba773cd0595b66183866936187e07a74c81351b1521c974d246470e.png" alt="tmux character comparison" width="240">

Screen measurements for test demo <img src="../media/bd/bd4101c52a23eaf38b563adc794e54a39c3fff576a60d9f009e2b29abb918784.png" alt="tmux character comparison" width="240">

**What went wrong**

- Test *scored*: expected row 6 to read “─qq”; row 6 read “qqq”
- Test *demo*: expected row 6 to read “─qq”; row 6 read “qqq”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/invocation/ss2-invokes-g2-for-one-character/README.md)

<sub>`ecma-35/invocation/ss2-invokes-g2-for-one-character` · status draft · tests `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored` ❌, `ecma-35/invocation/ss2-invokes-g2-for-one-character#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T220522Z-ecdd`, primary cold run of a paired acquisition, recorded 2026-12-19T22:05:22Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: TMUX; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 14e8687eddaa7785cee418f4e06c2ef9075c95035a66a406102ac4a4c60c093f.
- Note from test `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored`: Readback: screen grid
- Note from test `ecma-35/invocation/ss2-invokes-g2-for-one-character#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ls3-invokes-g3-until-shift-in"></a>

## ❌ Using character slot G3 until switching back

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 until switching back on tmux inside xterm (test demo)](../media/0a/0afb2f62c4b6b9d4461bb60b68468288688964671dcb3c8fd864f66c99215475.png)

Screen measurements for test scored <img src="../media/55/55cb5980146d3f83fb80cb4983a367c5151aa94f8ad8a2751585a6827fa27718.png" alt="tmux character comparison" width="240">

Screen measurements for test demo <img src="../media/79/79f1ae1ad10dceee0d4daaffa3b9e6fe2dc7118ac47590a64cef9667ca4af737.png" alt="tmux character comparison" width="240">

**What went wrong**

- Test *scored*: expected row 6 to read “──q”; row 6 read “qqq”
- Test *demo*: expected row 6 to read “──q”; row 6 read “qqq”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/invocation/ls3-invokes-g3-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls3-invokes-g3-until-shift-in` · status draft · tests `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored` ❌, `ecma-35/invocation/ls3-invokes-g3-until-shift-in#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T220522Z-ecdd`, primary cold run of a paired acquisition, recorded 2026-12-19T22:05:22Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: TMUX; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 14e8687eddaa7785cee418f4e06c2ef9075c95035a66a406102ac4a4c60c093f.
- Note from test `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored`: Readback: screen grid
- Note from test `ecma-35/invocation/ls3-invokes-g3-until-shift-in#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ss3-invokes-g3-for-one-character"></a>

## ❌ Using character slot G3 for just one character

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 for just one character on tmux inside xterm (test demo)](../media/78/786de990e28e9ce4e3ac9588b549da5ebdea5c59c75edb9aee3af3edf990297d.png)

Screen measurements for test scored <img src="../media/fc/fcbe599c1fa030c3e882de1d006329f84ac7f45c2c7562ca1c5f5b6953e4ebfe.png" alt="tmux character comparison" width="240">

Screen measurements for test demo <img src="../media/cf/cf072aaa50eadabc0979109cafdd89e9321a80cd96c4d6b6117bd87763a95a37.png" alt="tmux character comparison" width="240">

**What went wrong**

- Test *scored*: expected row 6 to read “─qq”; row 6 read “qqq”
- Test *demo*: expected row 6 to read “─qq”; row 6 read “qqq”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/invocation/ss3-invokes-g3-for-one-character/README.md)

<sub>`ecma-35/invocation/ss3-invokes-g3-for-one-character` · status draft · tests `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored` ❌, `ecma-35/invocation/ss3-invokes-g3-for-one-character#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T220522Z-ecdd`, primary cold run of a paired acquisition, recorded 2026-12-19T22:05:22Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: TMUX; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 14e8687eddaa7785cee418f4e06c2ef9075c95035a66a406102ac4a4c60c093f.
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
| ecma-35 | — (4/8, n<10) | 100% (8/8) | 8 | 4 | 4 | 0 | 0 | 0 | 0 | 0 |
| ecma-35 (own) | — (4/8, n<10) | 100% (8/8) | 8 | 4 | 4 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| ecma-35 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-35 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-21T070058Z-4620`: primary cold run of a paired acquisition · no level limit · 3 behaviours
- device attributes (DA1): `?1;2;4c`
- secondary device attributes (DA2): `>84;0;0c`
- version (XTVERSION): `tmux 3.8`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- tmux pane capture (capture-pane): `(:calibrated :rows 24 :cols 80 :attributes (:bold :underline :blink :reverse :invisible) :pane "%0" :server 533431)`
- terminal's own plain text copy: `:tmux`
- line-drawing characters: `"┘┐┌└┼─├┤┴┬│£"`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- tmux keeps its own copy of the screen. ttest read that copy (capture-pane) after a query confirmed that tmux had processed the test. It checked a known screen, changed one cell and checked that only that cell changed. The ordinary pane reader covers printable ASCII and the bold, underline, blink, reverse and invisible attributes in tmux’s model. The colours in the capture were ignored, and tmux keeps no record of protected cells.
- For character set checks, ttest reads two matching copies of the tmux pane. For each cell marked as using the alternate character set, the host window must also show an exact pixel match to an independently drawn literal character.
- The reader accepts printable ASCII. For character set tests that allow a grid check, it can also read eleven line-drawing characters and the pound sign after verifying their values and widths with literal UTF-8.
- Run `2026-12-19T220522Z-ecdd`: primary cold run of a paired acquisition · no level limit · 8 behaviours
- device attributes (DA1): `?1;2;4c`
- secondary device attributes (DA2): `>84;0;0c`
- version (XTVERSION): `tmux 3.8`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- tmux pane capture (capture-pane): `(:calibrated :rows 24 :cols 80 :attributes (:bold :underline :blink :reverse :invisible) :pane "%0" :server 3170760)`
- terminal's own plain text copy: `:tmux`
- line-drawing characters: `"┘┐┌└┼─├┤┴┬│£"`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- tmux keeps its own copy of the screen. ttest read that copy (capture-pane) after a query confirmed that tmux had processed the test. It checked a known screen, changed one cell and checked that only that cell changed. The ordinary pane reader covers printable ASCII and the bold, underline, blink, reverse and invisible attributes in tmux’s model. The colours in the capture were ignored, and tmux keeps no record of protected cells.
- For character set checks, ttest reads two matching copies of the tmux pane. For each cell marked as using the alternate character set, the host window must also show an exact pixel match to an independently drawn literal character.
- The reader accepts printable ASCII. For character set tests that allow a grid check, it can also read eleven line-drawing characters and the pound sign after verifying their values and widths with literal UTF-8.

</details>
