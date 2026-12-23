# How Genuine VT100 firmware (emulated) did against ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)

terminal-simulator running DEC's original VT100 firmware on an emulated VT100 board, a base VT100 without the Advanced Video Option. It is an emulator, not the physical terminal, and its picture comes through a CRT effect, so it is slightly curved and glows. ttest uses it only as the original to compare with, never scores it as a product.

The newest results recorded outcomes for 8 behaviours: 4 pass, 4 fail.

<sub>Verification of the rules themselves: 4 awaiting re-verification; 4 draft.</sub>

<sub>ttest scorecard · terminal `terminal-simulator-vt100` 0-unstable-2024-03-03 · standard `ecma-35`</sub>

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

![Switching the main character set on Genuine VT100 firmware (emulated) (test demo)](../media/27/272d723dc9303bcedebd2bbf69f9b3c30ffec7c940f6f8c205d042bd2f48d8f2.png)

Screen measurements for test demo <img src="../media/20/20555dc868618d3f8aa7ad3e19f7b74db1cd3276271ae24393e6e1d48b0eb5ef.png" alt="VT100 character reference" width="240"> <img src="../media/20/20555dc868618d3f8aa7ad3e19f7b74db1cd3276271ae24393e6e1d48b0eb5ef.png" alt="VT100 character reference" width="240"> <img src="../media/f1/f10b29c448e5fdf921f109b54534e11f39961bc2bdb35ad2d6a6e53f70d44115.png" alt="VT100 character reference" width="240"> <img src="../media/20/20555dc868618d3f8aa7ad3e19f7b74db1cd3276271ae24393e6e1d48b0eb5ef.png" alt="VT100 character reference" width="240"> <img src="../media/20/20555dc868618d3f8aa7ad3e19f7b74db1cd3276271ae24393e6e1d48b0eb5ef.png" alt="VT100 character reference" width="240"> <img src="../media/f1/f10b29c448e5fdf921f109b54534e11f39961bc2bdb35ad2d6a6e53f70d44115.png" alt="VT100 character reference" width="240"> <img src="../media/27/272d723dc9303bcedebd2bbf69f9b3c30ffec7c940f6f8c205d042bd2f48d8f2.png" alt="VT100 cursor blink" width="240"> <img src="../media/27/272d723dc9303bcedebd2bbf69f9b3c30ffec7c940f6f8c205d042bd2f48d8f2.png" alt="VT100 cursor blink" width="240"> <img src="../media/9e/9e60e709e898c92f3eb39dc5722ee21265df7b68576d206cee60ab1f08f48942.png" alt="VT100 cursor blink" width="240"> <img src="../media/27/272d723dc9303bcedebd2bbf69f9b3c30ffec7c940f6f8c205d042bd2f48d8f2.png" alt="VT100 cursor blink" width="240"> <img src="../media/27/272d723dc9303bcedebd2bbf69f9b3c30ffec7c940f6f8c205d042bd2f48d8f2.png" alt="VT100 cursor blink" width="240"> <img src="../media/9e/9e60e709e898c92f3eb39dc5722ee21265df7b68576d206cee60ab1f08f48942.png" alt="VT100 cursor blink" width="240">

![Switching the main character set on Genuine VT100 firmware (emulated) (test designate-ascii-again)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Switching the main character set on Genuine VT100 firmware (emulated) (test designate-ascii-again)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Switching the main character set on Genuine VT100 firmware (emulated) (test designate-ascii-again)](../media/e0/e0dd510cda3a734373e199be76efcbf96664c54fe42edd3149cc0ac9b4936f03.png)

![Switching the main character set on Genuine VT100 firmware (emulated) (test designate-ascii-again)](../media/b2/b2d38321fc4aa94be16b98cd304312fe32802501c9ce09708454e13ea7e1f866.png)

![Switching the main character set on Genuine VT100 firmware (emulated) (test designate-ascii-again)](../media/e4/e48a56b20495186606388c53ef51ec1de9883f3c228bda2da663e743c28cfef0.png)

![Switching the main character set on Genuine VT100 firmware (emulated) (test designate-ascii-again)](../media/5c/5c627b7d484ddc56088030c7175112a9ae4d2f036ed3ad02e2d6fc7b1778a46c.png)

![Switching the main character set on Genuine VT100 firmware (emulated), enlarged (test designate-ascii-again)](../media/91/91dfa2dfb6e0beba89389fb94cfcb200e1d5381762c9dc1ea2176676e2c0fa66.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test designate-ascii-again: before the test <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/e0/e0dd510cda3a734373e199be76efcbf96664c54fe42edd3149cc0ac9b4936f03.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/e4/e48a56b20495186606388c53ef51ec1de9883f3c228bda2da663e743c28cfef0.png" alt="Whole screen with the reference characters added" width="240">.

![Switching the main character set on Genuine VT100 firmware (emulated) (test designate-special-graphics)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Switching the main character set on Genuine VT100 firmware (emulated) (test designate-special-graphics)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Switching the main character set on Genuine VT100 firmware (emulated) (test designate-special-graphics)](../media/e9/e9964712c80a10a44ade63bedee78b9d1bc9e0c590ce63394547aaf07d01b1a3.png)

![Switching the main character set on Genuine VT100 firmware (emulated) (test designate-special-graphics)](../media/f4/f46412964839c1b3a133206e7e88085e7f6861a4cdd97ee3928d4fe8d3e70e38.png)

![Switching the main character set on Genuine VT100 firmware (emulated) (test designate-special-graphics)](../media/3e/3e4deb782a298d80db723becaa17a6e3da588d88c322cf3094799e48aedfc4f9.png)

![Switching the main character set on Genuine VT100 firmware (emulated) (test designate-special-graphics)](../media/d1/d125d9308ea1c80a136efeef32ab4078ae60a1161acd0b05cf712ff8dbb9e371.png)

![Switching the main character set on Genuine VT100 firmware (emulated), enlarged (test designate-special-graphics)](../media/e2/e20a4e70875796c8d61338fc7a3a71c6b11ecc0911474556a0cdee829139df08.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test designate-special-graphics: before the test <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/e9/e9964712c80a10a44ade63bedee78b9d1bc9e0c590ce63394547aaf07d01b1a3.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/3e/3e4deb782a298d80db723becaa17a6e3da588d88c322cf3094799e48aedfc4f9.png" alt="Whole screen with the reference characters added" width="240">.

- Test *designate-ascii-again*: The cells the test wrote look exactly like this terminal's own qx, pixel for pixel, and not like its ─│. The qx was also checked against the pinned font.
- Test *designate-special-graphics*: The cells the test wrote look exactly like this terminal's own ─│, pixel for pixel, and not like its qx. The ─│ was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md)

<sub>`ecma-35/designation/scs-into-g0-takes-effect-at-once` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g0-takes-effect-at-once#demo` ✅, `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again` ✅, `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T110501Z-dce0`, primary cold run of a paired acquisition, recorded 2026-12-20T11:05:01Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 972f9f597eaf502b9f1f086980828efda35ccf5c6be6f087ef8090bef020e9ef.
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again`: Readback: glyph comparison
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics`: Readback: glyph comparison
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-scs-into-g1-waits-for-shift-out"></a>

## ✅ Loading the second character set does not switch to it

The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time. Loading it changes nothing on its own; the terminal switches to it only when the program sends the "shift out" control. Programs load G1 once at start-up and then flip between the two sets cheaply.

**What you should see:** Row 6 reads qqqqqqqqqq in ordinary letters: the line-drawing set was loaded into G1 just before, but no shift was sent. Row 8 shows a horizontal line: the same q's written after the shift-out control. When loading G1 switches sets immediately, row 6 is a line too; when shift-out is ignored, row 8 shows q's.

![Loading the second character set does not switch to it on Genuine VT100 firmware (emulated) (test demo)](../media/c4/c481c0f173901e38fbca7c6e19c977b58c27613b05cc9bb2ff6821be4ffa9688.png)

Screen measurements for test demo <img src="../media/6b/6bdfa5d6b9fba143f573b3e55c709b7da7c02152c62f262d420efcfbb4a1c332.png" alt="VT100 character reference" width="240"> <img src="../media/6b/6bdfa5d6b9fba143f573b3e55c709b7da7c02152c62f262d420efcfbb4a1c332.png" alt="VT100 character reference" width="240"> <img src="../media/25/2553a4da2d1034c3f765d53a64287f3886171068a74325d5762c8aad676b8a66.png" alt="VT100 character reference" width="240"> <img src="../media/6b/6bdfa5d6b9fba143f573b3e55c709b7da7c02152c62f262d420efcfbb4a1c332.png" alt="VT100 character reference" width="240"> <img src="../media/6b/6bdfa5d6b9fba143f573b3e55c709b7da7c02152c62f262d420efcfbb4a1c332.png" alt="VT100 character reference" width="240"> <img src="../media/25/2553a4da2d1034c3f765d53a64287f3886171068a74325d5762c8aad676b8a66.png" alt="VT100 character reference" width="240"> <img src="../media/c4/c481c0f173901e38fbca7c6e19c977b58c27613b05cc9bb2ff6821be4ffa9688.png" alt="VT100 cursor blink" width="240"> <img src="../media/c4/c481c0f173901e38fbca7c6e19c977b58c27613b05cc9bb2ff6821be4ffa9688.png" alt="VT100 cursor blink" width="240"> <img src="../media/c3/c394a82d3adfec17d199f462964aab7aabe5f2cc2e0b3c4e3d6249b31d03f257.png" alt="VT100 cursor blink" width="240"> <img src="../media/c4/c481c0f173901e38fbca7c6e19c977b58c27613b05cc9bb2ff6821be4ffa9688.png" alt="VT100 cursor blink" width="240"> <img src="../media/c4/c481c0f173901e38fbca7c6e19c977b58c27613b05cc9bb2ff6821be4ffa9688.png" alt="VT100 cursor blink" width="240"> <img src="../media/c3/c394a82d3adfec17d199f462964aab7aabe5f2cc2e0b3c4e3d6249b31d03f257.png" alt="VT100 cursor blink" width="240">

![Loading the second character set does not switch to it on Genuine VT100 firmware (emulated) (test no-effect-before-so)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Loading the second character set does not switch to it on Genuine VT100 firmware (emulated) (test no-effect-before-so)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Loading the second character set does not switch to it on Genuine VT100 firmware (emulated) (test no-effect-before-so)](../media/e0/e0dd510cda3a734373e199be76efcbf96664c54fe42edd3149cc0ac9b4936f03.png)

![Loading the second character set does not switch to it on Genuine VT100 firmware (emulated) (test no-effect-before-so)](../media/b2/b2d38321fc4aa94be16b98cd304312fe32802501c9ce09708454e13ea7e1f866.png)

![Loading the second character set does not switch to it on Genuine VT100 firmware (emulated) (test no-effect-before-so)](../media/e4/e48a56b20495186606388c53ef51ec1de9883f3c228bda2da663e743c28cfef0.png)

![Loading the second character set does not switch to it on Genuine VT100 firmware (emulated) (test no-effect-before-so)](../media/5c/5c627b7d484ddc56088030c7175112a9ae4d2f036ed3ad02e2d6fc7b1778a46c.png)

![Loading the second character set does not switch to it on Genuine VT100 firmware (emulated), enlarged (test no-effect-before-so)](../media/91/91dfa2dfb6e0beba89389fb94cfcb200e1d5381762c9dc1ea2176676e2c0fa66.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test no-effect-before-so: before the test <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/e0/e0dd510cda3a734373e199be76efcbf96664c54fe42edd3149cc0ac9b4936f03.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/e4/e48a56b20495186606388c53ef51ec1de9883f3c228bda2da663e743c28cfef0.png" alt="Whole screen with the reference characters added" width="240">.

![Loading the second character set does not switch to it on Genuine VT100 firmware (emulated) (test effect-after-so)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Loading the second character set does not switch to it on Genuine VT100 firmware (emulated) (test effect-after-so)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Loading the second character set does not switch to it on Genuine VT100 firmware (emulated) (test effect-after-so)](../media/e9/e9964712c80a10a44ade63bedee78b9d1bc9e0c590ce63394547aaf07d01b1a3.png)

![Loading the second character set does not switch to it on Genuine VT100 firmware (emulated) (test effect-after-so)](../media/f4/f46412964839c1b3a133206e7e88085e7f6861a4cdd97ee3928d4fe8d3e70e38.png)

![Loading the second character set does not switch to it on Genuine VT100 firmware (emulated) (test effect-after-so)](../media/3e/3e4deb782a298d80db723becaa17a6e3da588d88c322cf3094799e48aedfc4f9.png)

![Loading the second character set does not switch to it on Genuine VT100 firmware (emulated) (test effect-after-so)](../media/d1/d125d9308ea1c80a136efeef32ab4078ae60a1161acd0b05cf712ff8dbb9e371.png)

![Loading the second character set does not switch to it on Genuine VT100 firmware (emulated), enlarged (test effect-after-so)](../media/e2/e20a4e70875796c8d61338fc7a3a71c6b11ecc0911474556a0cdee829139df08.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test effect-after-so: before the test <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/e9/e9964712c80a10a44ade63bedee78b9d1bc9e0c590ce63394547aaf07d01b1a3.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/3e/3e4deb782a298d80db723becaa17a6e3da588d88c322cf3094799e48aedfc4f9.png" alt="Whole screen with the reference characters added" width="240">.

- Test *no-effect-before-so*: The cells the test wrote look exactly like this terminal's own qx, pixel for pixel, and not like its ─│. The qx was also checked against the pinned font.
- Test *effect-after-so*: The cells the test wrote look exactly like this terminal's own ─│, pixel for pixel, and not like its qx. The ─│ was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/designation/scs-into-g1-waits-for-shift-out/README.md)

<sub>`ecma-35/designation/scs-into-g1-waits-for-shift-out` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g1-waits-for-shift-out#demo` ✅, `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so` ✅, `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T110501Z-dce0`, primary cold run of a paired acquisition, recorded 2026-12-20T11:05:01Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 972f9f597eaf502b9f1f086980828efda35ccf5c6be6f087ef8090bef020e9ef.
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so`: Readback: glyph comparison
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so`: Readback: glyph comparison
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-locking-shifts-invoke-g0-and-g1"></a>

## ✅ Flipping between the two character sets

With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. The switch stays in effect for every following character, so a program can draw a whole frame and then return to text with two single-byte controls.

**What you should see:** Row 6 alternates: a short line, the word text, another short line, the word text. Each line was written as q's after shift-out and each word after shift-in, with line drawing in G1 and ASCII in G0. When the shifts are ignored, the row reads qqqqtextqqqqtext; when shift-in does not switch back, the words are garbled into line pieces.

![Flipping between the two character sets on Genuine VT100 firmware (emulated) (test demo)](../media/52/52a0b7cb1ee87bf393905e0baffebb554f826086604f91be39ae1bdd15ab523d.png)

Screen measurements for test demo <img src="../media/26/2603e4d7f84c901d01b86618c8599b526058abf94ae58316e9364c9a8308719d.png" alt="VT100 character reference" width="240"> <img src="../media/26/2603e4d7f84c901d01b86618c8599b526058abf94ae58316e9364c9a8308719d.png" alt="VT100 character reference" width="240"> <img src="../media/fd/fd2bcee729eb39fc3c2562fd20f895083cb12669a45031461b0aa7c8e5dcfbaa.png" alt="VT100 character reference" width="240"> <img src="../media/26/2603e4d7f84c901d01b86618c8599b526058abf94ae58316e9364c9a8308719d.png" alt="VT100 character reference" width="240"> <img src="../media/26/2603e4d7f84c901d01b86618c8599b526058abf94ae58316e9364c9a8308719d.png" alt="VT100 character reference" width="240"> <img src="../media/fd/fd2bcee729eb39fc3c2562fd20f895083cb12669a45031461b0aa7c8e5dcfbaa.png" alt="VT100 character reference" width="240"> <img src="../media/52/52a0b7cb1ee87bf393905e0baffebb554f826086604f91be39ae1bdd15ab523d.png" alt="VT100 cursor blink" width="240"> <img src="../media/52/52a0b7cb1ee87bf393905e0baffebb554f826086604f91be39ae1bdd15ab523d.png" alt="VT100 cursor blink" width="240"> <img src="../media/be/bed8a3ed7514c9910039754b4cdec7312b70aab35e12b4bd7ce0095262220927.png" alt="VT100 cursor blink" width="240"> <img src="../media/52/52a0b7cb1ee87bf393905e0baffebb554f826086604f91be39ae1bdd15ab523d.png" alt="VT100 cursor blink" width="240"> <img src="../media/52/52a0b7cb1ee87bf393905e0baffebb554f826086604f91be39ae1bdd15ab523d.png" alt="VT100 cursor blink" width="240"> <img src="../media/be/bed8a3ed7514c9910039754b4cdec7312b70aab35e12b4bd7ce0095262220927.png" alt="VT100 cursor blink" width="240">

![Flipping between the two character sets on Genuine VT100 firmware (emulated) (test so-then-si)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Flipping between the two character sets on Genuine VT100 firmware (emulated) (test so-then-si)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Flipping between the two character sets on Genuine VT100 firmware (emulated) (test so-then-si)](../media/04/04535ff286e6cbc35664292b0860049362ff1d31c1173b107756136ade9e12e9.png)

![Flipping between the two character sets on Genuine VT100 firmware (emulated) (test so-then-si)](../media/3d/3d0a271722f945c70d66d6a3563f3e6f8c870ec9c60c429b6c21b7a09d2d77c5.png)

![Flipping between the two character sets on Genuine VT100 firmware (emulated) (test so-then-si)](../media/5e/5e28ffe7e5bcfb15d7b1118c5d641b59f800f2f0609e6b6c83608fdeab99e7ab.png)

![Flipping between the two character sets on Genuine VT100 firmware (emulated) (test so-then-si)](../media/f8/f8a237b3d0ce1babe3df41b8d9fb5bd9045a425a73ff834ee2f7ff6b4d4d6090.png)

![Flipping between the two character sets on Genuine VT100 firmware (emulated), enlarged (test so-then-si)](../media/8a/8abcbb939b1f5fef7553b0e6a4f7b9d3f605c9fe96c2dd8a4e6958d48b6143be.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Flipping between the two character sets on Genuine VT100 firmware (emulated) (test shift-lasts)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Flipping between the two character sets on Genuine VT100 firmware (emulated) (test shift-lasts)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Flipping between the two character sets on Genuine VT100 firmware (emulated) (test shift-lasts)](../media/30/30960f806faf59f6fb8a2f36a74357e6c00a491dee67884d49f52701383b64e1.png)

![Flipping between the two character sets on Genuine VT100 firmware (emulated) (test shift-lasts)](../media/1d/1d63ff92b82053061c878ce7293611419832e9023fb65c23e47f56422b7d637b.png)

![Flipping between the two character sets on Genuine VT100 firmware (emulated) (test shift-lasts)](../media/c6/c6f95c41125b03670e35ffa12f137c9a4bf7d6ed824b1541d437a6b9820e2bda.png)

![Flipping between the two character sets on Genuine VT100 firmware (emulated) (test shift-lasts)](../media/36/36e7ad7c98c06557e6d1bf7cf1c53516513000f67be0ed789628096278b39bd3.png)

![Flipping between the two character sets on Genuine VT100 firmware (emulated), enlarged (test shift-lasts)](../media/0a/0a7f872f93915d444026d44e8d8d11542622c36e21b17138b4760e2302ad92f3.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test so-then-si: before the test <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/04/04535ff286e6cbc35664292b0860049362ff1d31c1173b107756136ade9e12e9.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/5e/5e28ffe7e5bcfb15d7b1118c5d641b59f800f2f0609e6b6c83608fdeab99e7ab.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test shift-lasts: before the test <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/30/30960f806faf59f6fb8a2f36a74357e6c00a491dee67884d49f52701383b64e1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/c6/c6f95c41125b03670e35ffa12f137c9a4bf7d6ed824b1541d437a6b9820e2bda.png" alt="Whole screen with the reference characters added" width="240">.

- Test *so-then-si*: The cells the test wrote look exactly like this terminal's own ─q, pixel for pixel, and not like its qq or its ──. The ─q was also checked against the pinned font.
- Test *shift-lasts*: The rows the test wrote look exactly like this terminal's own ─── / │, pixel for pixel, and not like its qqq / x. The ─── / │ was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md)

<sub>`ecma-35/designation/locking-shifts-invoke-g0-and-g1` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/locking-shifts-invoke-g0-and-g1#demo` ✅, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si` ✅, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T110501Z-dce0`, primary cold run of a paired acquisition, recorded 2026-12-20T11:05:01Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 972f9f597eaf502b9f1f086980828efda35ccf5c6be6f087ef8090bef020e9ef.
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si`: Readback: glyph comparison
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts`: Readback: glyph comparison
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-designation-survives-locking-shifts"></a>

## ✅ Switching sets does not forget what was loaded

Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else. Programs load the set once and rely on it staying loaded.

**What you should see:** Rows 6, 7 and 8 each show a short horizontal line: each was written as q's after a shift-out, with shift-ins and shift-outs in between but the line-drawing set loaded into G1 only once, before row 6. Row 10 reads qqqq in ordinary letters: ASCII was loaded into G1 before it. When a shift forgets the loaded set, rows 7 and 8 show q's.

![Switching sets does not forget what was loaded on Genuine VT100 firmware (emulated) (test demo)](../media/d8/d8431076a1ad38dd681d95d82a1698142296805ce552b1b22c7774ce689e05e3.png)

Screen measurements for test demo <img src="../media/4e/4eda402e0dd04ad8f1a793ede615877af332a82bbd5d292539f93fe453e24985.png" alt="VT100 character reference" width="240"> <img src="../media/4e/4eda402e0dd04ad8f1a793ede615877af332a82bbd5d292539f93fe453e24985.png" alt="VT100 character reference" width="240"> <img src="../media/87/87fa3031834cb2ccb0f350279d0bfb16c8c82ea94c08fe79dd89b443978e94d3.png" alt="VT100 character reference" width="240"> <img src="../media/4e/4eda402e0dd04ad8f1a793ede615877af332a82bbd5d292539f93fe453e24985.png" alt="VT100 character reference" width="240"> <img src="../media/4e/4eda402e0dd04ad8f1a793ede615877af332a82bbd5d292539f93fe453e24985.png" alt="VT100 character reference" width="240"> <img src="../media/87/87fa3031834cb2ccb0f350279d0bfb16c8c82ea94c08fe79dd89b443978e94d3.png" alt="VT100 character reference" width="240"> <img src="../media/d8/d8431076a1ad38dd681d95d82a1698142296805ce552b1b22c7774ce689e05e3.png" alt="VT100 cursor blink" width="240"> <img src="../media/d8/d8431076a1ad38dd681d95d82a1698142296805ce552b1b22c7774ce689e05e3.png" alt="VT100 cursor blink" width="240"> <img src="../media/fd/fd1bbac39e561bd041664c40f4cdb212ac1b14e114c99523155372680d75b89a.png" alt="VT100 cursor blink" width="240"> <img src="../media/d8/d8431076a1ad38dd681d95d82a1698142296805ce552b1b22c7774ce689e05e3.png" alt="VT100 cursor blink" width="240"> <img src="../media/d8/d8431076a1ad38dd681d95d82a1698142296805ce552b1b22c7774ce689e05e3.png" alt="VT100 cursor blink" width="240"> <img src="../media/fd/fd1bbac39e561bd041664c40f4cdb212ac1b14e114c99523155372680d75b89a.png" alt="VT100 cursor blink" width="240">

![Switching sets does not forget what was loaded on Genuine VT100 firmware (emulated) (test until-redesignated)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Switching sets does not forget what was loaded on Genuine VT100 firmware (emulated) (test until-redesignated)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Switching sets does not forget what was loaded on Genuine VT100 firmware (emulated) (test until-redesignated)](../media/2e/2edf26bf4308f44b7be9f613c3a4942cd80942ada40d1c6dae4bdb0f0555ba1c.png)

![Switching sets does not forget what was loaded on Genuine VT100 firmware (emulated) (test until-redesignated)](../media/bb/bbbcb90d2a6ba551a6e29821f8381cfeba25864f84396482e88c56e8ea537b1d.png)

![Switching sets does not forget what was loaded on Genuine VT100 firmware (emulated) (test until-redesignated)](../media/6d/6df3b1d0129d2b290e083fc591959a726560fe51ebb124ea3cc559d105681992.png)

![Switching sets does not forget what was loaded on Genuine VT100 firmware (emulated) (test until-redesignated)](../media/43/43115520468947c9145ef0166e43467ad6cd319c28920729dbe239a0cf0a6312.png)

![Switching sets does not forget what was loaded on Genuine VT100 firmware (emulated), enlarged (test until-redesignated)](../media/64/64b47386e9b7bf840ffd0e9a87117abc6869008928f48826e8245b3cccd0ceb5.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test until-redesignated: before the test <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/2e/2edf26bf4308f44b7be9f613c3a4942cd80942ada40d1c6dae4bdb0f0555ba1c.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/6d/6df3b1d0129d2b290e083fc591959a726560fe51ebb124ea3cc559d105681992.png" alt="Whole screen with the reference characters added" width="240">.

![Switching sets does not forget what was loaded on Genuine VT100 firmware (emulated) (test after-several-shifts)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Switching sets does not forget what was loaded on Genuine VT100 firmware (emulated) (test after-several-shifts)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Switching sets does not forget what was loaded on Genuine VT100 firmware (emulated) (test after-several-shifts)](../media/bc/bc3b7146e12a8f0b982fb93b7e79251fc51670bdd0f928856be520809d4d7225.png)

![Switching sets does not forget what was loaded on Genuine VT100 firmware (emulated) (test after-several-shifts)](../media/d0/d0bdbb8706e7a3bfaa204be92756ad21c3982fb1fcddc08dc3a1ea35b17d3f58.png)

![Switching sets does not forget what was loaded on Genuine VT100 firmware (emulated) (test after-several-shifts)](../media/79/79b7ec368b69de97d66519f5c8c7d2acdefe96522c379c1bcea9575b48ce3713.png)

![Switching sets does not forget what was loaded on Genuine VT100 firmware (emulated) (test after-several-shifts)](../media/02/0255145d0569761d417946dd37d6e34f61fcb8a0078ef272aef8bd05639520ac.png)

![Switching sets does not forget what was loaded on Genuine VT100 firmware (emulated), enlarged (test after-several-shifts)](../media/09/09cb5931d76cf474ed0e4542f5d31fa4f5799d77635781bc3738e5481b235988.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test after-several-shifts: before the test <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/bc/bc3b7146e12a8f0b982fb93b7e79251fc51670bdd0f928856be520809d4d7225.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/79/79b7ec368b69de97d66519f5c8c7d2acdefe96522c379c1bcea9575b48ce3713.png" alt="Whole screen with the reference characters added" width="240">.

- Test *until-redesignated*: The cell the test wrote looks exactly like this terminal's own q, pixel for pixel, and not like its ─. The q was also checked against the pinned font.
- Test *after-several-shifts*: The cell the test wrote looks exactly like this terminal's own ─, pixel for pixel, and not like its q. The ─ was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/designation/designation-survives-locking-shifts/README.md)

<sub>`ecma-35/designation/designation-survives-locking-shifts` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/designation-survives-locking-shifts#demo` ✅, `ecma-35/designation/designation-survives-locking-shifts#until-redesignated` ✅, `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T110501Z-dce0`, primary cold run of a paired acquisition, recorded 2026-12-20T11:05:01Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 972f9f597eaf502b9f1f086980828efda35ccf5c6be6f087ef8090bef020e9ef.
- Note from test `ecma-35/designation/designation-survives-locking-shifts#until-redesignated`: Readback: glyph comparison
- Note from test `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts`: Readback: glyph comparison
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ls2-invokes-g2-until-shift-in"></a>

## ❌ Using character slot G2 until switching back

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 until switching back on Genuine VT100 firmware (emulated) (test scored)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Using character slot G2 until switching back on Genuine VT100 firmware (emulated) (test scored)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Using character slot G2 until switching back on Genuine VT100 firmware (emulated) (test scored)](../media/fe/fe9bdd5310e1db3baa82c38d2eab1a268ca032fa241bbcd67a17a4207ac45f77.png)

![Using character slot G2 until switching back on Genuine VT100 firmware (emulated) (test scored)](../media/1a/1af6bb42c72bbcac582c5c2c7f0146cfcec718a4e8f85aa510006c5bc82dcf09.png)

![Using character slot G2 until switching back on Genuine VT100 firmware (emulated) (test scored)](../media/94/94bf2164305fd83e8f82d4bbe4393122bb41a182dbb8019b9405ee9b44d44f65.png)

![Using character slot G2 until switching back on Genuine VT100 firmware (emulated) (test scored)](../media/f5/f5b6c3ac0254717d088ce579e47ef559f4d82f9310a8a152a57f05c4e13c8a92.png)

![Using character slot G2 until switching back on Genuine VT100 firmware (emulated), enlarged (test scored)](../media/b4/b485acfe453c583b87d76209517cbc0d19a0abb4f9b4018f4d0d5561d26e25f3.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

![Using character slot G2 until switching back on Genuine VT100 firmware (emulated) (test demo)](../media/cb/cb7b0e8c43cf45b94aaab0f3c2bd7bb5ea6ea724c71eb2ac804de01e8ea50ae2.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![Using character slot G2 until switching back on Genuine VT100 firmware (emulated) (test demo)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Using character slot G2 until switching back on Genuine VT100 firmware (emulated) (test demo)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Using character slot G2 until switching back on Genuine VT100 firmware (emulated) (test demo)](../media/cb/cb7b0e8c43cf45b94aaab0f3c2bd7bb5ea6ea724c71eb2ac804de01e8ea50ae2.png)

![Using character slot G2 until switching back on Genuine VT100 firmware (emulated) (test demo)](../media/8d/8d36c4f9a5b007e227d7cf0fb023be3c33e5f3d8ee39487ec03a85461d991432.png)

![Using character slot G2 until switching back on Genuine VT100 firmware (emulated) (test demo)](../media/a7/a76baf427dd606a4e42c38e4818fcc658d6d50b72f99fe2d2194f8707bac6837.png)

![Using character slot G2 until switching back on Genuine VT100 firmware (emulated) (test demo)](../media/db/dbf2e8b28bb816004fea527bfb4152296bdd5344feea18553729cd42d0cdabb1.png)

![Using character slot G2 until switching back on Genuine VT100 firmware (emulated), enlarged (test demo)](../media/b4/b485acfe453c583b87d76209517cbc0d19a0abb4f9b4018f4d0d5561d26e25f3.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

Whole-screen captures for test scored: before the test <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/fe/fe9bdd5310e1db3baa82c38d2eab1a268ca032fa241bbcd67a17a4207ac45f77.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/94/94bf2164305fd83e8f82d4bbe4393122bb41a182dbb8019b9405ee9b44d44f65.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/cb/cb7b0e8c43cf45b94aaab0f3c2bd7bb5ea6ea724c71eb2ac804de01e8ea50ae2.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/a7/a76baf427dd606a4e42c38e4818fcc658d6d50b72f99fe2d2194f8707bac6837.png" alt="Whole screen with the reference characters added" width="240">.

**What went wrong**

- Test *scored*: The cells show the same picture this terminal draws for qqq, where ──q was expected. The pinned font agrees.
- Test *demo*: The cells show the same picture this terminal draws for qqq, where ──q was expected. The pinned font agrees.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ls2-invokes-g2-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls2-invokes-g2-until-shift-in` · status draft · tests `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored` ❌, `ecma-35/invocation/ls2-invokes-g2-until-shift-in#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T034223Z-68be`, primary cold run of a paired acquisition, recorded 2026-12-20T03:42:23Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.
- Note from test `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored`: Readback: glyph comparison
- Note from test `ecma-35/invocation/ls2-invokes-g2-until-shift-in#demo`: Readback: glyph comparison

</details>

<a id="ecma-35-invocation-ss2-invokes-g2-for-one-character"></a>

## ❌ Using character slot G2 for just one character

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 for just one character on Genuine VT100 firmware (emulated) (test scored)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Using character slot G2 for just one character on Genuine VT100 firmware (emulated) (test scored)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Using character slot G2 for just one character on Genuine VT100 firmware (emulated) (test scored)](../media/fe/fe9bdd5310e1db3baa82c38d2eab1a268ca032fa241bbcd67a17a4207ac45f77.png)

![Using character slot G2 for just one character on Genuine VT100 firmware (emulated) (test scored)](../media/1a/1af6bb42c72bbcac582c5c2c7f0146cfcec718a4e8f85aa510006c5bc82dcf09.png)

![Using character slot G2 for just one character on Genuine VT100 firmware (emulated) (test scored)](../media/6f/6f611b4d278ba1e8c050aec8abfbcc93edb6d6a3b509b2b9cbe37d762ace8be8.png)

![Using character slot G2 for just one character on Genuine VT100 firmware (emulated) (test scored)](../media/90/9068e12087764b6bd21c29fc5a3ffaecd114b4728a18caadfa78480ce5c9da9c.png)

![Using character slot G2 for just one character on Genuine VT100 firmware (emulated), enlarged (test scored)](../media/6e/6e015f02068218907e088e110d95446d887c29ead2f58d98edb790c78a508529.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

![Using character slot G2 for just one character on Genuine VT100 firmware (emulated) (test demo)](../media/14/1446906098d1044a72df579f1191f367402eaa471d2c79c809130a4de5015d3e.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![Using character slot G2 for just one character on Genuine VT100 firmware (emulated) (test demo)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Using character slot G2 for just one character on Genuine VT100 firmware (emulated) (test demo)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Using character slot G2 for just one character on Genuine VT100 firmware (emulated) (test demo)](../media/14/1446906098d1044a72df579f1191f367402eaa471d2c79c809130a4de5015d3e.png)

![Using character slot G2 for just one character on Genuine VT100 firmware (emulated) (test demo)](../media/e5/e5ea3f6f8b075c7f573e6eadbc0d3203fa6583cff8182507ec7e95838babb87f.png)

![Using character slot G2 for just one character on Genuine VT100 firmware (emulated) (test demo)](../media/44/447dbc7aa220cc4f6c03be6c06824041bb1b6dbdffe474f3ba6ff2e7d3581009.png)

![Using character slot G2 for just one character on Genuine VT100 firmware (emulated) (test demo)](../media/99/99410f96af79ea0af8deedf91267481c339532b1f70e385bdc7f73e2bb698681.png)

![Using character slot G2 for just one character on Genuine VT100 firmware (emulated), enlarged (test demo)](../media/6e/6e015f02068218907e088e110d95446d887c29ead2f58d98edb790c78a508529.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

Whole-screen captures for test scored: before the test <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/fe/fe9bdd5310e1db3baa82c38d2eab1a268ca032fa241bbcd67a17a4207ac45f77.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/6f/6f611b4d278ba1e8c050aec8abfbcc93edb6d6a3b509b2b9cbe37d762ace8be8.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/14/1446906098d1044a72df579f1191f367402eaa471d2c79c809130a4de5015d3e.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/44/447dbc7aa220cc4f6c03be6c06824041bb1b6dbdffe474f3ba6ff2e7d3581009.png" alt="Whole screen with the reference characters added" width="240">.

**What went wrong**

- Test *scored*: The cells show the same picture this terminal draws for qqq, where ─qq was expected. The pinned font agrees.
- Test *demo*: The cells show the same picture this terminal draws for qqq, where ─qq was expected. The pinned font agrees.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ss2-invokes-g2-for-one-character/README.md)

<sub>`ecma-35/invocation/ss2-invokes-g2-for-one-character` · status draft · tests `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored` ❌, `ecma-35/invocation/ss2-invokes-g2-for-one-character#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T034223Z-68be`, primary cold run of a paired acquisition, recorded 2026-12-20T03:42:23Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.
- Note from test `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored`: Readback: glyph comparison
- Note from test `ecma-35/invocation/ss2-invokes-g2-for-one-character#demo`: Readback: glyph comparison

</details>

<a id="ecma-35-invocation-ls3-invokes-g3-until-shift-in"></a>

## ❌ Using character slot G3 until switching back

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 until switching back on Genuine VT100 firmware (emulated) (test scored)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Using character slot G3 until switching back on Genuine VT100 firmware (emulated) (test scored)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Using character slot G3 until switching back on Genuine VT100 firmware (emulated) (test scored)](../media/fe/fe9bdd5310e1db3baa82c38d2eab1a268ca032fa241bbcd67a17a4207ac45f77.png)

![Using character slot G3 until switching back on Genuine VT100 firmware (emulated) (test scored)](../media/1a/1af6bb42c72bbcac582c5c2c7f0146cfcec718a4e8f85aa510006c5bc82dcf09.png)

![Using character slot G3 until switching back on Genuine VT100 firmware (emulated) (test scored)](../media/94/94bf2164305fd83e8f82d4bbe4393122bb41a182dbb8019b9405ee9b44d44f65.png)

![Using character slot G3 until switching back on Genuine VT100 firmware (emulated) (test scored)](../media/f5/f5b6c3ac0254717d088ce579e47ef559f4d82f9310a8a152a57f05c4e13c8a92.png)

![Using character slot G3 until switching back on Genuine VT100 firmware (emulated), enlarged (test scored)](../media/b4/b485acfe453c583b87d76209517cbc0d19a0abb4f9b4018f4d0d5561d26e25f3.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

![Using character slot G3 until switching back on Genuine VT100 firmware (emulated) (test demo)](../media/80/80ec04e05799af306d31e32aa95a81f47766169c4a764a073ff3372166470aaa.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![Using character slot G3 until switching back on Genuine VT100 firmware (emulated) (test demo)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Using character slot G3 until switching back on Genuine VT100 firmware (emulated) (test demo)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Using character slot G3 until switching back on Genuine VT100 firmware (emulated) (test demo)](../media/80/80ec04e05799af306d31e32aa95a81f47766169c4a764a073ff3372166470aaa.png)

![Using character slot G3 until switching back on Genuine VT100 firmware (emulated) (test demo)](../media/ac/acfa4fa66f5bf515c38878a8b2ad14571666973ad38e85a10caa86d5e42e2e20.png)

![Using character slot G3 until switching back on Genuine VT100 firmware (emulated) (test demo)](../media/3c/3ce1995997ddaea561c7ae84f6bd26e86f797d94adff1ce70844334324e3c8b6.png)

![Using character slot G3 until switching back on Genuine VT100 firmware (emulated) (test demo)](../media/37/37a30bb5e3b9b5686aaf2bf349c072ed04b10065850628acf4c58cc6ebbc7d7f.png)

![Using character slot G3 until switching back on Genuine VT100 firmware (emulated), enlarged (test demo)](../media/b4/b485acfe453c583b87d76209517cbc0d19a0abb4f9b4018f4d0d5561d26e25f3.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

Whole-screen captures for test scored: before the test <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/fe/fe9bdd5310e1db3baa82c38d2eab1a268ca032fa241bbcd67a17a4207ac45f77.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/94/94bf2164305fd83e8f82d4bbe4393122bb41a182dbb8019b9405ee9b44d44f65.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/80/80ec04e05799af306d31e32aa95a81f47766169c4a764a073ff3372166470aaa.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/3c/3ce1995997ddaea561c7ae84f6bd26e86f797d94adff1ce70844334324e3c8b6.png" alt="Whole screen with the reference characters added" width="240">.

**What went wrong**

- Test *scored*: The cells show the same picture this terminal draws for qqq, where ──q was expected. The pinned font agrees.
- Test *demo*: The cells show the same picture this terminal draws for qqq, where ──q was expected. The pinned font agrees.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ls3-invokes-g3-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls3-invokes-g3-until-shift-in` · status draft · tests `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored` ❌, `ecma-35/invocation/ls3-invokes-g3-until-shift-in#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T034223Z-68be`, primary cold run of a paired acquisition, recorded 2026-12-20T03:42:23Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.
- Note from test `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored`: Readback: glyph comparison
- Note from test `ecma-35/invocation/ls3-invokes-g3-until-shift-in#demo`: Readback: glyph comparison

</details>

<a id="ecma-35-invocation-ss3-invokes-g3-for-one-character"></a>

## ❌ Using character slot G3 for just one character

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 for just one character on Genuine VT100 firmware (emulated) (test scored)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Using character slot G3 for just one character on Genuine VT100 firmware (emulated) (test scored)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Using character slot G3 for just one character on Genuine VT100 firmware (emulated) (test scored)](../media/fe/fe9bdd5310e1db3baa82c38d2eab1a268ca032fa241bbcd67a17a4207ac45f77.png)

![Using character slot G3 for just one character on Genuine VT100 firmware (emulated) (test scored)](../media/1a/1af6bb42c72bbcac582c5c2c7f0146cfcec718a4e8f85aa510006c5bc82dcf09.png)

![Using character slot G3 for just one character on Genuine VT100 firmware (emulated) (test scored)](../media/6f/6f611b4d278ba1e8c050aec8abfbcc93edb6d6a3b509b2b9cbe37d762ace8be8.png)

![Using character slot G3 for just one character on Genuine VT100 firmware (emulated) (test scored)](../media/90/9068e12087764b6bd21c29fc5a3ffaecd114b4728a18caadfa78480ce5c9da9c.png)

![Using character slot G3 for just one character on Genuine VT100 firmware (emulated), enlarged (test scored)](../media/6e/6e015f02068218907e088e110d95446d887c29ead2f58d98edb790c78a508529.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

![Using character slot G3 for just one character on Genuine VT100 firmware (emulated) (test demo)](../media/ee/ee2eafbae1564ff62c626515b5edb9c2ad0239f9fa5d421a6bc385085286af9a.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![Using character slot G3 for just one character on Genuine VT100 firmware (emulated) (test demo)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Using character slot G3 for just one character on Genuine VT100 firmware (emulated) (test demo)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Using character slot G3 for just one character on Genuine VT100 firmware (emulated) (test demo)](../media/ee/ee2eafbae1564ff62c626515b5edb9c2ad0239f9fa5d421a6bc385085286af9a.png)

![Using character slot G3 for just one character on Genuine VT100 firmware (emulated) (test demo)](../media/df/df18108623baa52fe8ba3587d0dda34cf43c93c736a21ade89d56ca91b85019f.png)

![Using character slot G3 for just one character on Genuine VT100 firmware (emulated) (test demo)](../media/ba/bad1921c07197cb67c116c511f20e5397271e76fce1e733fd8416b175a283373.png)

![Using character slot G3 for just one character on Genuine VT100 firmware (emulated) (test demo)](../media/26/265ccee09b76e409f899ac57ee68194724c5124e62b1eb4c058902838f2ed577.png)

![Using character slot G3 for just one character on Genuine VT100 firmware (emulated), enlarged (test demo)](../media/6e/6e015f02068218907e088e110d95446d887c29ead2f58d98edb790c78a508529.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

Whole-screen captures for test scored: before the test <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/fe/fe9bdd5310e1db3baa82c38d2eab1a268ca032fa241bbcd67a17a4207ac45f77.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/6f/6f611b4d278ba1e8c050aec8abfbcc93edb6d6a3b509b2b9cbe37d762ace8be8.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/ee/ee2eafbae1564ff62c626515b5edb9c2ad0239f9fa5d421a6bc385085286af9a.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/ba/bad1921c07197cb67c116c511f20e5397271e76fce1e733fd8416b175a283373.png" alt="Whole screen with the reference characters added" width="240">.

**What went wrong**

- Test *scored*: The cells show the same picture this terminal draws for qqq, where ─qq was expected. The pinned font agrees.
- Test *demo*: The cells show the same picture this terminal draws for qqq, where ─qq was expected. The pinned font agrees.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ss3-invokes-g3-for-one-character/README.md)

<sub>`ecma-35/invocation/ss3-invokes-g3-for-one-character` · status draft · tests `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored` ❌, `ecma-35/invocation/ss3-invokes-g3-for-one-character#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T034223Z-68be`, primary cold run of a paired acquisition, recorded 2026-12-20T03:42:23Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.
- Note from test `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored`: Readback: glyph comparison
- Note from test `ecma-35/invocation/ss3-invokes-g3-for-one-character#demo`: Readback: glyph comparison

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

- Run `2026-12-20T110501Z-dce0`: primary cold run of a paired acquisition · no level limit · 4 behaviours
- device attributes (DA1): `?1;0c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- terminal's own plain text copy: `:vt100`
- line-drawing characters: `"┘┐┌└┼─├┤┴┬│£"`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- For line-drawing demos on the flat VT100 simulator, ttest matches exact cell bitmaps against a live ASCII reference and the reviewed DEC dot chart. It checks both cursor blink phases and decodes the screen with the cursor off. An unknown or ambiguous bitmap leaves the screen check unmeasured.
- For plain text checks, the VT100 simulator copies the character rows sent to its video renderer. Before each test ttest checks a fresh marker, the right edge and the cleared screen. Each read requires two identical refreshes of 24 rows of printable ASCII. This reader cannot verify cell attributes or double-size lines.
- For character-set checks, ttest compares the cells the test wrote with this terminal's own reference characters in the same screenshot. Only decisive comparisons that agree with the pinned font are scored.
- Run `2026-12-20T065756Z-93d3`: primary cold run of a paired acquisition · no level limit · 3 behaviours
- device attributes (DA1): `?1;0c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- For character-set checks, ttest compares the cells the test wrote with this terminal's own reference characters in the same screenshot. Only decisive comparisons that agree with the pinned font are scored.
- Run `2026-12-20T034223Z-68be`: primary cold run of a paired acquisition · no level limit · 8 behaviours
- device attributes (DA1): `?1;0c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- For character-set checks, ttest compares the cells the test wrote with this terminal's own reference characters in the same screenshot. Only decisive comparisons that agree with the pinned font are scored.

</details>
