# How Genuine VT100 firmware (emulated) did against kitty terminal graphics protocol (APC G)

terminal-simulator running DEC's original VT100 firmware on an emulated VT100 board, a base VT100 without the Advanced Video Option. It is an emulator, not the physical terminal, and its picture comes through a CRT effect, so it is slightly curved and glows. ttest uses it only as the original to compare with, never scores it as a product.

The newest results recorded outcomes for 8 behaviours: 8 unsupported.

<sub>Verification of the rules themselves: 7 verified; 1 draft.</sub>

<sub>ttest scorecard · terminal `terminal-simulator-vt100` 0-unstable-2024-03-03 · standard `kitty-graphics-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 8 behaviours in [kitty terminal graphics protocol (APC G)](../../library/README.md#kitty-graphics-protocol).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| 🚫 unsupported | [Red, green and blue squares on an otherwise blank screen](#kitty-graphics-protocol-graphics-opaque-rgb-placement) | Programs can draw pictures at the text cursor. |
| 🚫 unsupported | [Trying a tiny picture without keeping it](#kitty-graphics-protocol-graphics-query-rgb-replies) | A program can send one red dot as a trial picture. |
| 🚫 unsupported | [Rejecting two conflicting picture identifiers](#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | A picture request cannot name both an exact image and an image number. |
| 🚫 unsupported | [A trial picture is not saved for later display](#kitty-graphics-protocol-graphics-query-does-not-store) | Trying a picture is different from saving it. |
| 🚫 unsupported | [Saving a picture without asking to show it](#kitty-graphics-protocol-graphics-transmission-acknowledged) | Programs can upload a small picture now and display it later. |
| 🚫 unsupported | [Acknowledging a request to show a saved red square](#kitty-graphics-protocol-graphics-placement-acknowledged) | After saving a two-by-two red picture, the program asks to put it at a labelled location. |
| 🚫 unsupported | [Asking for a picture that was never saved](#kitty-graphics-protocol-graphics-missing-image-enoent) | An application may accidentally request an image the terminal does not have. |
| 🚫 unsupported | [Removing a saved picture so it cannot be shown again](#kitty-graphics-protocol-graphics-delete-frees-image) | The program saves a red picture, then deletes its stored data, not just a visible placement. |

<a id="kitty-graphics-protocol-graphics-opaque-rgb-placement"></a>

## 🚫 Red, green and blue squares on an otherwise blank screen

Programs can draw pictures at the text cursor. This test clears the screen, hides the cursor and puts one solid red, one solid green and one solid blue square in a row, using small raw pictures rather than image files. Nothing else is written on the screen, so the squares carry no labels there; the labelled illustration on this page shows where each one belongs. A reply from the terminal only confirms that it accepted a picture, so the squares themselves are checked.

**What you should see:** In the final rgb-blocks picture the screen is blank apart from three opaque squares, each exactly 16 pixels wide and 16 pixels high, with no scaling or transparency: red with its top-left corner at row 12, column 10; green at row 12, column 20; blue at row 12, column 30. There is no text, no cursor and no picture anywhere else, and any other pixel that changes fails the test. The scoring frames contain a light-and-dark freshness strip on row 18 that is removed from the final picture. The earlier placement-checkpoint capture is preparation evidence; the squares may not have appeared yet.

![Red, green and blue squares on an otherwise blank screen on Genuine VT100 firmware (emulated) (test demo)](../media/21/21542d83e4fbca6cf7e2ea2cf689270080b55571c5e53e5cf9aeb298b90f099d.png)

![Red, green and blue squares on an otherwise blank screen on Genuine VT100 firmware (emulated) (test demo)](../media/3e/3e5b07b2525f2bfaa70481b185a60d0ec3e7b652c3955212ee57281fc6ecbf28.png)

![Red, green and blue squares on an otherwise blank screen on Genuine VT100 firmware (emulated) (test demo)](../media/49/498a695923bfac3d29f4ecec896a7c050e366ab088910b3f8b7e0b6d4eab923e.png)

![Red, green and blue squares on an otherwise blank screen on Genuine VT100 firmware (emulated) (test demo)](../media/ad/ad51376d91fb55fcdb41db8baf602516cd5b45ab7f0a54723cdae64acc4759b3.png)

![Red, green and blue squares on an otherwise blank screen on Genuine VT100 firmware (emulated) (test scored)](../media/34/342b399feac8f0d004eea4664816a73340939d15c33efc3df37d3640d92e8fc6.png)

![Red, green and blue squares on an otherwise blank screen on Genuine VT100 firmware (emulated) (test scored)](../media/79/79a69b33d29292686ade22f8d58be73b76fc97099f03541bedf4f3a001a29910.png)

![Red, green and blue squares on an otherwise blank screen on Genuine VT100 firmware (emulated) (test scored)](../media/46/46bdcd47f848dff31e1cec6317e9c47292e8cca8d82602b17c79e365006ef212.png)

![Red, green and blue squares on an otherwise blank screen on Genuine VT100 firmware (emulated) (test scored)](../media/ed/ed4e40e7231ece351d89b71d2a6858b281fccbfededa49bc638bfc693913ce37.png)

Screen measurements for test demo <img src="../media/bc/bc0f63d80f009ce389d5ec305d9b03cabea6e225de3d2c6c467f96513edbe5a4.png" alt="cursor on a space" width="240"> <img src="../media/bc/bc0f63d80f009ce389d5ec305d9b03cabea6e225de3d2c6c467f96513edbe5a4.png" alt="cursor on a space" width="240"> <img src="../media/f0/f015df524185c8b3e9a7b17180d31c3c7f5eb8c7e422d0623ff7a8fd3e82ed3c.png" alt="cursor on a space" width="240"> <img src="../media/bc/bc0f63d80f009ce389d5ec305d9b03cabea6e225de3d2c6c467f96513edbe5a4.png" alt="cursor on a space" width="240"> <img src="../media/bc/bc0f63d80f009ce389d5ec305d9b03cabea6e225de3d2c6c467f96513edbe5a4.png" alt="cursor on a space" width="240"> <img src="../media/f0/f015df524185c8b3e9a7b17180d31c3c7f5eb8c7e422d0623ff7a8fd3e82ed3c.png" alt="cursor on a space" width="240"> <img src="../media/e1/e16b88d96b32730d3c88da100431a70d6678999427608e1c8cde1480c42c1232.png" alt="cursor on A" width="240"> <img src="../media/e1/e16b88d96b32730d3c88da100431a70d6678999427608e1c8cde1480c42c1232.png" alt="cursor on A" width="240"> <img src="../media/f0/f015df524185c8b3e9a7b17180d31c3c7f5eb8c7e422d0623ff7a8fd3e82ed3c.png" alt="cursor on A" width="240"> <img src="../media/e1/e16b88d96b32730d3c88da100431a70d6678999427608e1c8cde1480c42c1232.png" alt="cursor on A" width="240"> <img src="../media/e1/e16b88d96b32730d3c88da100431a70d6678999427608e1c8cde1480c42c1232.png" alt="cursor on A" width="240"> <img src="../media/f0/f015df524185c8b3e9a7b17180d31c3c7f5eb8c7e422d0623ff7a8fd3e82ed3c.png" alt="cursor on A" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240">

Screen measurements for test scored <img src="../media/85/857a37ab98bae0b26d91d59e324235717aa285bf0feb9a5687a1b159d4f91618.png" alt="cursor on a space" width="240"> <img src="../media/85/857a37ab98bae0b26d91d59e324235717aa285bf0feb9a5687a1b159d4f91618.png" alt="cursor on a space" width="240"> <img src="../media/c2/c229826b148a0056f0a1655185e75609861b15e6d4e85a67664730e03ee6ed1d.png" alt="cursor on a space" width="240"> <img src="../media/85/857a37ab98bae0b26d91d59e324235717aa285bf0feb9a5687a1b159d4f91618.png" alt="cursor on a space" width="240"> <img src="../media/85/857a37ab98bae0b26d91d59e324235717aa285bf0feb9a5687a1b159d4f91618.png" alt="cursor on a space" width="240"> <img src="../media/c2/c229826b148a0056f0a1655185e75609861b15e6d4e85a67664730e03ee6ed1d.png" alt="cursor on a space" width="240"> <img src="../media/b0/b085a9c47f79067ce4741e995574e679f1e331aa4c2942d680205a9eed74545d.png" alt="cursor on A" width="240"> <img src="../media/b0/b085a9c47f79067ce4741e995574e679f1e331aa4c2942d680205a9eed74545d.png" alt="cursor on A" width="240"> <img src="../media/c2/c229826b148a0056f0a1655185e75609861b15e6d4e85a67664730e03ee6ed1d.png" alt="cursor on A" width="240"> <img src="../media/b0/b085a9c47f79067ce4741e995574e679f1e331aa4c2942d680205a9eed74545d.png" alt="cursor on A" width="240"> <img src="../media/b0/b085a9c47f79067ce4741e995574e679f1e331aa4c2942d680205a9eed74545d.png" alt="cursor on A" width="240"> <img src="../media/c2/c229826b148a0056f0a1655185e75609861b15e6d4e85a67664730e03ee6ed1d.png" alt="cursor on A" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240">

**What went wrong**

- Test *demo*: The terminal printed the graphics query and placement command as text. None of the three squares contained a pixel of the requested colour.
- Test *scored*: The terminal printed the graphics query and placement command as text. None of the three squares contained a pixel of the requested colour.

**Illustration, not scored:** drawn by ttest, not captured from the terminal. It labels the cell where the top-left corner of each 16 by 16 pixel square belongs; the test itself writes no labels on the terminal's screen.

```
        col 10    col 20    col 30
        v         v         v
row 12  RED       GREEN     BLUE

Every other cell stays blank: no text, no cursor.
```

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/opaque-rgb-placement/README.md)

<sub>`kitty-graphics-protocol/graphics/opaque-rgb-placement` · status draft · tests `kitty-graphics-protocol/graphics/opaque-rgb-placement#demo` 🚫, `kitty-graphics-protocol/graphics/opaque-rgb-placement#scored` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T161713Z-42fc`, primary cold run of a paired acquisition, recorded 2026-12-22T16:17:13Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `6e591559486051dc60b1e659dd5c1647d94406f9`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 2b1665cf12b06aaee796ce9ace1522639b0b67058190a1f9041eb0cda813ee79.
- Note from test `kitty-graphics-protocol/graphics/opaque-rgb-placement#demo`: The graphics query and placement command appeared as text. No pixel in any square had its requested colour.
- Note from test `kitty-graphics-protocol/graphics/opaque-rgb-placement#scored`: The graphics query and placement command appeared as text. No pixel in any square had its requested colour.
- Picture check for snapshot placement-checkpoint: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot rgb-blocks: visual-unconfirmed (The placement is scored against exact RGB rectangles, not against a stored picture.).
- Picture check for snapshot placement-checkpoint: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot rgb-blocks: visual-unconfirmed (The placement is scored against exact RGB rectangles, not against a stored picture.).

</details>

<a id="kitty-graphics-protocol-graphics-query-rgb-replies"></a>

## 🚫 Trying a tiny picture without keeping it

A program can send one red dot as a trial picture. The terminal should report that it understood the dot without keeping an image. Here replies are explicitly enabled.

**What you should see:** The picture trial is invisible. Expected reply and Observed reply should both identify the trial image and end in OK. The terminal is also asked to identify itself after the trial so a missing graphics reply cannot leave the program waiting indefinitely.

![Trying a tiny picture without keeping it on Genuine VT100 firmware (emulated) (test demo)](../media/ed/ed098db42f19955284dd971c3783a7b2ad869d2ae4fccba820eadd771cccb22d.png)

**What went wrong**

- Test *scored*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/query-rgb-replies/README.md)

<sub>`kitty-graphics-protocol/graphics/query-rgb-replies` · status verified · tests `kitty-graphics-protocol/graphics/query-rgb-replies#scored` 🚫, `kitty-graphics-protocol/graphics/query-rgb-replies#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T143953Z-6e3b`, single session with resets between cases, recorded 2026-12-19T14:39:53Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `kitty-graphics-protocol/graphics/query-rgb-replies#scored`: no reply before the sentinel
- Note from test `kitty-graphics-protocol/graphics/query-rgb-replies#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix"></a>

## 🚫 Rejecting two conflicting picture identifiers

A picture request cannot name both an exact image and an image number. This trial deliberately supplies both and checks the standard error name, not the terminal-specific explanation.

**What you should see:** No picture should be drawn. Expected reply names EINVAL, and Observed reply should begin with the same identifier fields and EINVAL error name. Any explanation after the error name can differ or be absent.

![Rejecting two conflicting picture identifiers on Genuine VT100 firmware (emulated) (test demo)](../media/2e/2e3be893cc29d53b39cac594416a1d909e27de7263ae02541edb4083bd6747a7.png)

**What went wrong**

- Test *scored*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix/README.md)

<sub>`kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix` · status verified · tests `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#scored` 🚫, `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T143953Z-6e3b`, single session with resets between cases, recorded 2026-12-19T14:39:53Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#scored`: no reply before the sentinel
- Note from test `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-query-does-not-store"></a>

## 🚫 A trial picture is not saved for later display

Trying a picture is different from saving it. After a successful trial, this program asks to display that same image; the terminal should say that there is no saved image.

**What you should see:** No picture should be drawn. The trial first receives OK. Expected reply then names ENOENT for the attempted display, and Observed reply should start with that same image, placement and error name.

![A trial picture is not saved for later display on Genuine VT100 firmware (emulated) (test demo)](../media/4a/4a75f432e8bf7ba47f4255ca05d79280f9b6911bb2dca553eb8ecc872c43d083.png)

**What went wrong**

- Test *scored*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/query-does-not-store/README.md)

<sub>`kitty-graphics-protocol/graphics/query-does-not-store` · status verified · tests `kitty-graphics-protocol/graphics/query-does-not-store#scored` 🚫, `kitty-graphics-protocol/graphics/query-does-not-store#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T143953Z-6e3b`, single session with resets between cases, recorded 2026-12-19T14:39:53Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `kitty-graphics-protocol/graphics/query-does-not-store#scored`: no reply before the sentinel
- Note from test `kitty-graphics-protocol/graphics/query-does-not-store#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-transmission-acknowledged"></a>

## 🚫 Saving a picture without asking to show it

Programs can upload a small picture now and display it later. This trial sends a two-by-two red picture using the save-only action and asks for an acknowledgement.

**What you should see:** Only the text labels should be visible; this is a save-only request, not a display request. Expected reply and Observed reply should identify the saved image and end in OK. This reply check does not prove that a picture can be drawn.

![Saving a picture without asking to show it on Genuine VT100 firmware (emulated) (test demo)](../media/8e/8e6f4496707d458f110bed355db47d0004750251bad40f2986bbd044ffde67e0.png)

**What went wrong**

- Test *scored*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/transmission-acknowledged/README.md)

<sub>`kitty-graphics-protocol/graphics/transmission-acknowledged` · status verified · tests `kitty-graphics-protocol/graphics/transmission-acknowledged#scored` 🚫, `kitty-graphics-protocol/graphics/transmission-acknowledged#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T143953Z-6e3b`, single session with resets between cases, recorded 2026-12-19T14:39:53Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `kitty-graphics-protocol/graphics/transmission-acknowledged#scored`: no reply before the sentinel
- Note from test `kitty-graphics-protocol/graphics/transmission-acknowledged#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-placement-acknowledged"></a>

## 🚫 Acknowledging a request to show a saved red square

After saving a two-by-two red picture, the program asks to put it at a labelled location. The reply should name both the picture and this particular placement.

**What you should see:** A tiny red square should sit at row 12, column 10, immediately below the location label. Expected reply and Observed reply should end in OK and name the same image and placement. The scored claim here is the reply, not the square appearance.

![Acknowledging a request to show a saved red square on Genuine VT100 firmware (emulated) (test demo)](../media/e7/e71265c49c266ae3f9b98ee897e0bede539bef2011dd586c0a2cefe20fb8a8bc.png)

**What went wrong**

- Test *scored*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/placement-acknowledged/README.md)

<sub>`kitty-graphics-protocol/graphics/placement-acknowledged` · status verified · tests `kitty-graphics-protocol/graphics/placement-acknowledged#scored` 🚫, `kitty-graphics-protocol/graphics/placement-acknowledged#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T143953Z-6e3b`, single session with resets between cases, recorded 2026-12-19T14:39:53Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `kitty-graphics-protocol/graphics/placement-acknowledged#scored`: no reply before the sentinel
- Note from test `kitty-graphics-protocol/graphics/placement-acknowledged#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-missing-image-enoent"></a>

## 🚫 Asking for a picture that was never saved

An application may accidentally request an image the terminal does not have. The terminal should report a missing image rather than pretend the display request succeeded.

**What you should see:** No picture should be drawn. Expected reply names ENOENT for the requested picture and placement, and Observed reply should begin with those same identifiers and error name. The explanation after the colon is not prescribed.

![Asking for a picture that was never saved on Genuine VT100 firmware (emulated) (test demo)](../media/5c/5c02c2176b85ff903928012f3d782d621ccf5c7b3e017f55a5d8f614c6fa3633.png)

**What went wrong**

- Test *scored*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/missing-image-enoent/README.md)

<sub>`kitty-graphics-protocol/graphics/missing-image-enoent` · status verified · tests `kitty-graphics-protocol/graphics/missing-image-enoent#scored` 🚫, `kitty-graphics-protocol/graphics/missing-image-enoent#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T143953Z-6e3b`, single session with resets between cases, recorded 2026-12-19T14:39:53Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `kitty-graphics-protocol/graphics/missing-image-enoent#scored`: no reply before the sentinel
- Note from test `kitty-graphics-protocol/graphics/missing-image-enoent#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-delete-frees-image"></a>

## 🚫 Removing a saved picture so it cannot be shown again

The program saves a red picture, then deletes its stored data, not just a visible placement. A later attempt to show it should report that the picture is missing.

**What you should see:** No picture should remain or appear. The upload first receives OK. After deletion, Expected reply names ENOENT for the display attempt, and Observed reply should begin with the same identifiers and error name.

![Removing a saved picture so it cannot be shown again on Genuine VT100 firmware (emulated) (test demo)](../media/70/707251ce43ff06ffc63075797230ad3891c3d0089eb5ca106b6a21d9cf9ff310.png)

**What went wrong**

- Test *scored*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/delete-frees-image/README.md)

<sub>`kitty-graphics-protocol/graphics/delete-frees-image` · status verified · tests `kitty-graphics-protocol/graphics/delete-frees-image#scored` 🚫, `kitty-graphics-protocol/graphics/delete-frees-image#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T143953Z-6e3b`, single session with resets between cases, recorded 2026-12-19T14:39:53Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `kitty-graphics-protocol/graphics/delete-frees-image#scored`: no reply before the sentinel
- Note from test `kitty-graphics-protocol/graphics/delete-frees-image#demo`: no reply before the sentinel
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
| kitty-graphics-protocol | — (0/8, n<10) | 100% (8/8) | 8 | 0 | 0 | 0 | 8 | 0 | 0 | 0 |
| kitty-graphics-protocol (own) | — (0/8, n<10) | 100% (8/8) | 8 | 0 | 0 | 0 | 8 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty-graphics-protocol | — (0/7, n<10) | 100% (7/7) | 7 | 0 | 0 | 0 | 7 | 0 | 0 | 0 |
| kitty-graphics-protocol (own) | — (0/7, n<10) | 100% (7/7) | 7 | 0 | 0 | 0 | 7 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-22T161713Z-42fc`: primary cold run of a paired acquisition · no level limit · 1 behaviour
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
- absolute cursor position: `:graphics`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- When a graphics query goes unanswered but the screen changes, ttest checks whether the terminal printed the commands. It matches the query ID and placement command against characters measured in the same window.
- Run `2026-12-19T143953Z-6e3b`: single session with resets between cases · no level limit · 7 behaviours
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

</details>
