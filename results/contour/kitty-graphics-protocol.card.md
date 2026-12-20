# How Contour in an isolated X11 window did against kitty terminal graphics protocol (APC G)

Contour running on a private display with a fixed font and a fresh configuration, with its tab bar, status line, scrollbar and animations turned off. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 8 behaviours: 2 pass, 6 fail.

<sub>Verification of the rules themselves: 7 verified; 1 draft.</sub>

<sub>ttest scorecard · terminal `contour` 0.8.0.9335 · standard `kitty-graphics-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 8 behaviours in [kitty terminal graphics protocol (APC G)](../../library/README.md#kitty-graphics-protocol).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [Red, green and blue squares on an otherwise blank screen](#kitty-graphics-protocol-graphics-opaque-rgb-placement) | Programs can draw pictures at the text cursor. |
| ✅ pass | [Trying a tiny picture without keeping it](#kitty-graphics-protocol-graphics-query-rgb-replies) | A program can send one red dot as a trial picture. |
| ❌ fail | [Rejecting two conflicting picture identifiers](#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | A picture request cannot name both an exact image and an image number. |
| ❌ fail | [A trial picture is not saved for later display](#kitty-graphics-protocol-graphics-query-does-not-store) | Trying a picture is different from saving it. |
| ✅ pass | [Saving a picture without asking to show it](#kitty-graphics-protocol-graphics-transmission-acknowledged) | Programs can upload a small picture now and display it later. |
| ❌ fail | [Acknowledging a request to show a saved red square](#kitty-graphics-protocol-graphics-placement-acknowledged) | After saving a two-by-two red picture, the program asks to put it at a labelled location. |
| ❌ fail | [Asking for a picture that was never saved](#kitty-graphics-protocol-graphics-missing-image-enoent) | An application may accidentally request an image the terminal does not have. |
| ❌ fail | [Removing a saved picture so it cannot be shown again](#kitty-graphics-protocol-graphics-delete-frees-image) | The program saves a red picture, then deletes its stored data, not just a visible placement. |

<a id="kitty-graphics-protocol-graphics-opaque-rgb-placement"></a>

## ❌ Red, green and blue squares on an otherwise blank screen

Programs can draw pictures at the text cursor. This test clears the screen, hides the cursor and puts one solid red, one solid green and one solid blue square in a row, using small raw pictures rather than image files. Nothing else is written on the screen, so the squares carry no labels there; the labelled illustration on this page shows where each one belongs. A reply from the terminal only confirms that it accepted a picture, so the squares themselves are checked.

**What you should see:** In the final rgb-blocks picture the screen is blank apart from three opaque squares, each exactly 16 pixels wide and 16 pixels high, with no scaling or transparency: red with its top-left corner at row 12, column 10; green at row 12, column 20; blue at row 12, column 30. There is no text, no cursor and no picture anywhere else, and any other pixel that changes fails the test. The scoring frames contain a light-and-dark freshness strip on row 18 that is removed from the final picture. The earlier placement-checkpoint capture is preparation evidence; the squares may not have appeared yet.

![Red, green and blue squares on an otherwise blank screen on Contour in an isolated X11 window (test scored)](../media/3d/3d87934c477eb2d4c4be0aec2b750ae6ff05118a087f6ad62001688fe425c287.png)

![Red, green and blue squares on an otherwise blank screen on Contour in an isolated X11 window (test scored)](../media/44/4467841bace44dc5f405c4c147b93c57c6b207177b1332206837d7ef8f75f5b0.png)

![Red, green and blue squares on an otherwise blank screen on Contour in an isolated X11 window (test scored)](../media/65/65e831ff890184a41dbeee3e8193e2f671aaf0bc0b7657d7deeacf55c82fe0b9.png)

![Red, green and blue squares on an otherwise blank screen on Contour in an isolated X11 window (test scored)](../media/3d/3d87934c477eb2d4c4be0aec2b750ae6ff05118a087f6ad62001688fe425c287.png)

![Red, green and blue squares on an otherwise blank screen on Contour in an isolated X11 window (test demo)](../media/3d/3d87934c477eb2d4c4be0aec2b750ae6ff05118a087f6ad62001688fe425c287.png)

![Red, green and blue squares on an otherwise blank screen on Contour in an isolated X11 window (test demo)](../media/49/49c30412b2c8b3155c225f147e1b04fac88037e90ac7a45aca5e9a4ae9e6fae8.png)

![Red, green and blue squares on an otherwise blank screen on Contour in an isolated X11 window (test demo)](../media/8a/8a2228f729df00ab74ec7a125f64ee180458fcaa2b55f43599d9ed5a5645593e.png)

![Red, green and blue squares on an otherwise blank screen on Contour in an isolated X11 window (test demo)](../media/3d/3d87934c477eb2d4c4be0aec2b750ae6ff05118a087f6ad62001688fe425c287.png)

**What went wrong**

- Test *scored*: all three squares were exact; 315 pixels changed elsewhere on the screen, which the test does not allow
- Test *demo*: all three squares were exact; 315 pixels changed elsewhere on the screen, which the test does not allow

**Illustration, not scored:** drawn by ttest, not captured from the terminal. It labels the cell where the top-left corner of each 16 by 16 pixel square belongs; the test itself writes no labels on the terminal's screen.

```
        col 10    col 20    col 30
        v         v         v
row 12  RED       GREEN     BLUE

Every other cell stays blank: no text, no cursor.
```

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/opaque-rgb-placement/README.md)

<sub>`kitty-graphics-protocol/graphics/opaque-rgb-placement` · status draft · tests `kitty-graphics-protocol/graphics/opaque-rgb-placement#scored` ❌, `kitty-graphics-protocol/graphics/opaque-rgb-placement#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110024Z-fb95`, single session with resets between cases, recorded 2026-12-19T11:00:24Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment d2f7568341ede6131c3b19b8041085f5ff4c989871a7ea96c1538fd94b2a3cbf.
- Note from test `kitty-graphics-protocol/graphics/opaque-rgb-placement#scored`: Wrong pixels (red/green/blue): 0/0/0; changes outside blocks: 315
- Note from test `kitty-graphics-protocol/graphics/opaque-rgb-placement#demo`: Wrong pixels (red/green/blue): 0/0/0; changes outside blocks: 315
- Exact check for test `kitty-graphics-protocol/graphics/opaque-rgb-placement#scored`: expected `(:RGB-PLACEMENT :OPAQUE-RGB-16X16)`; observed `(:RGB-PLACEMENT :QUERY :OK :QUERY-ID 146117196 :REPLIES ("APC Gi=146117196;OK")  :CELL-SIZE (10 19) :EPOCH 2 :BACKGROUND (0 0 0 255) :REFERENCE  ("4115f684287435d9d7c833ae54667029f946465d610efb8fbf374816eb41a998"   16245370132236636748)  :ACTUAL  ("ff90201394de60a49e4c7910c52d489a590ecbd1d57208b0772383a7d5933128"   9046653732773867368)  :PRESENTATION-PIXELS  "9c3d279a397852b1aaeb3dfefb9370fc220e229cdc5c253ffb7ff93349c03574"  :WRONG-PIXELS-PER-BLOCK (0 0 0) :OUTSIDE-CHANGES 315 :CHANGED-PIXELS 1083)`
- Exact check for test `kitty-graphics-protocol/graphics/opaque-rgb-placement#demo`: expected `(:RGB-PLACEMENT :OPAQUE-RGB-16X16)`; observed `(:RGB-PLACEMENT :QUERY :OK :QUERY-ID 136400771 :REPLIES ("APC Gi=136400771;OK")  :CELL-SIZE (10 19) :EPOCH 2 :BACKGROUND (0 0 0 255) :REFERENCE  ("a5b9c0122b3ba043ae0effd6f38e6195a40425e2c762cc01484acf87a33c145b"   3570655560185433987)  :ACTUAL  ("f88f0952aa3cc091024e221329c229ee1a5b7ddb7966bb36862bb78df4649a61"   8833787881022674893)  :PRESENTATION-PIXELS  "9c3d279a397852b1aaeb3dfefb9370fc220e229cdc5c253ffb7ff93349c03574"  :WRONG-PIXELS-PER-BLOCK (0 0 0) :OUTSIDE-CHANGES 315 :CHANGED-PIXELS 1083)`
- Picture check for snapshot placement-checkpoint: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot rgb-blocks: visual-unconfirmed (The placement is scored against exact RGB rectangles, not against a stored picture.).
- Picture check for snapshot placement-checkpoint: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot rgb-blocks: visual-unconfirmed (The placement is scored against exact RGB rectangles, not against a stored picture.).

</details>

<a id="kitty-graphics-protocol-graphics-query-rgb-replies"></a>

## ✅ Trying a tiny picture without keeping it

A program can send one red dot as a trial picture. The terminal should report that it understood the dot without keeping an image. Here replies are explicitly enabled.

**What you should see:** The picture trial is invisible. Expected reply and Observed reply should both identify the trial image and end in OK. The terminal is also asked to identify itself after the trial so a missing graphics reply cannot leave the program waiting indefinitely.

![Trying a tiny picture without keeping it on Contour in an isolated X11 window (test demo)](../media/7f/7fa43fbaad249eb1ed197a4a194dc79ddedfecbb2c7210f862ae11accabd15c3.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/query-rgb-replies/README.md)

<sub>`kitty-graphics-protocol/graphics/query-rgb-replies` · status verified · tests `kitty-graphics-protocol/graphics/query-rgb-replies#scored` ✅, `kitty-graphics-protocol/graphics/query-rgb-replies#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110024Z-fb95`, single session with resets between cases, recorded 2026-12-19T11:00:24Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment d2f7568341ede6131c3b19b8041085f5ff4c989871a7ea96c1538fd94b2a3cbf.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix"></a>

## ❌ Rejecting two conflicting picture identifiers

A picture request cannot name both an exact image and an image number. This trial deliberately supplies both and checks the standard error name, not the terminal-specific explanation.

**What you should see:** No picture should be drawn. Expected reply names EINVAL, and Observed reply should begin with the same identifier fields and EINVAL error name. Any explanation after the error name can differ or be absent.

![Rejecting two conflicting picture identifiers on Contour in an isolated X11 window (test demo)](../media/99/9986bcf03225b36278f1ed83c477b0379c891d4971d3ac67b6d1ff045d4ff15d.png)

**What went wrong**

- Test *scored*: expected an answer like `ESC _ G i = 4 1 0 0 2 , I = 4 2 0 0 2 ; E I N V A L ESC \ or ESC _ G i = 4 1 0 0 2 , I = 4 2 0 0 2 ; E I N V A L : … ESC \`; it answered `ESC _ G i = 4 1 0 0 2 , I = 4 2 0 0 2 ; O K ESC \`
- Test *demo*: expected an answer like `ESC _ G i = 4 1 1 0 2 , I = 4 2 1 0 2 ; E I N V A L ESC \ or ESC _ G i = 4 1 1 0 2 , I = 4 2 1 0 2 ; E I N V A L : … ESC \`; it answered `ESC _ G i = 4 1 1 0 2 , I = 4 2 1 0 2 ; O K ESC \`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix/README.md)

<sub>`kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix` · status verified · tests `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#scored` ❌, `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110024Z-fb95`, single session with resets between cases, recorded 2026-12-19T11:00:24Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment d2f7568341ede6131c3b19b8041085f5ff4c989871a7ea96c1538fd94b2a3cbf.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-query-does-not-store"></a>

## ❌ A trial picture is not saved for later display

Trying a picture is different from saving it. After a successful trial, this program asks to display that same image; the terminal should say that there is no saved image.

**What you should see:** No picture should be drawn. The trial first receives OK. Expected reply then names ENOENT for the attempted display, and Observed reply should start with that same image, placement and error name.

![A trial picture is not saved for later display on Contour in an isolated X11 window (test demo)](../media/43/4308cc1b65f96869e3cafd76d05cd5d8454a307e6050ced3af3e78846e5209c6.png)

**What went wrong**

- Test *scored*: expected an answer like `ESC _ G i = 4 1 0 0 3 , p = 4 3 0 0 3 ; E N O E N T : … ESC \`; it answered `ESC _ G i = 4 1 0 0 3 ; E N O E N T : n o SP s u c h SP i m a g e ESC \`
- Test *demo*: expected an answer like `ESC _ G i = 4 1 1 0 3 , p = 4 3 1 0 3 ; E N O E N T : … ESC \`; it answered `ESC _ G i = 4 1 1 0 3 ; E N O E N T : n o SP s u c h SP i m a g e ESC \`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/query-does-not-store/README.md)

<sub>`kitty-graphics-protocol/graphics/query-does-not-store` · status verified · tests `kitty-graphics-protocol/graphics/query-does-not-store#scored` ❌, `kitty-graphics-protocol/graphics/query-does-not-store#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110024Z-fb95`, single session with resets between cases, recorded 2026-12-19T11:00:24Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment d2f7568341ede6131c3b19b8041085f5ff4c989871a7ea96c1538fd94b2a3cbf.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-transmission-acknowledged"></a>

## ✅ Saving a picture without asking to show it

Programs can upload a small picture now and display it later. This trial sends a two-by-two red picture using the save-only action and asks for an acknowledgement.

**What you should see:** Only the text labels should be visible; this is a save-only request, not a display request. Expected reply and Observed reply should identify the saved image and end in OK. This reply check does not prove that a picture can be drawn.

![Saving a picture without asking to show it on Contour in an isolated X11 window (test demo)](../media/c9/c9f53c4daed5965248aeb25902bafe4bc924b5c11cea5c7b3b8f2061001efbae.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/transmission-acknowledged/README.md)

<sub>`kitty-graphics-protocol/graphics/transmission-acknowledged` · status verified · tests `kitty-graphics-protocol/graphics/transmission-acknowledged#scored` ✅, `kitty-graphics-protocol/graphics/transmission-acknowledged#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110024Z-fb95`, single session with resets between cases, recorded 2026-12-19T11:00:24Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment d2f7568341ede6131c3b19b8041085f5ff4c989871a7ea96c1538fd94b2a3cbf.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-placement-acknowledged"></a>

## ❌ Acknowledging a request to show a saved red square

After saving a two-by-two red picture, the program asks to put it at a labelled location. The reply should name both the picture and this particular placement.

**What you should see:** A tiny red square should sit at row 12, column 10, immediately below the location label. Expected reply and Observed reply should end in OK and name the same image and placement. The scored claim here is the reply, not the square appearance.

![Acknowledging a request to show a saved red square on Contour in an isolated X11 window (test demo)](../media/e6/e6c2955b28aeaf6616e4cf523e9cf732533fe9d70500bb1806dbcd1584c237ff.png)

**What went wrong**

- Test *scored*: expected an answer like `ESC _ G i = 4 1 0 0 5 , p = 4 3 0 0 5 ; O K ESC \`; it answered `ESC _ G i = 4 1 0 0 5 ; O K ESC \`
- Test *demo*: expected an answer like `ESC _ G i = 4 1 1 0 5 , p = 4 3 1 0 5 ; O K ESC \`; it answered `ESC _ G i = 4 1 1 0 5 ; O K ESC \`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/placement-acknowledged/README.md)

<sub>`kitty-graphics-protocol/graphics/placement-acknowledged` · status verified · tests `kitty-graphics-protocol/graphics/placement-acknowledged#scored` ❌, `kitty-graphics-protocol/graphics/placement-acknowledged#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110024Z-fb95`, single session with resets between cases, recorded 2026-12-19T11:00:24Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment d2f7568341ede6131c3b19b8041085f5ff4c989871a7ea96c1538fd94b2a3cbf.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-missing-image-enoent"></a>

## ❌ Asking for a picture that was never saved

An application may accidentally request an image the terminal does not have. The terminal should report a missing image rather than pretend the display request succeeded.

**What you should see:** No picture should be drawn. Expected reply names ENOENT for the requested picture and placement, and Observed reply should begin with those same identifiers and error name. The explanation after the colon is not prescribed.

![Asking for a picture that was never saved on Contour in an isolated X11 window (test demo)](../media/66/66d44bbe2c06b63386cd363bb3ea112e94b0231c1e9a4f2e5acea257e41dc445.png)

**What went wrong**

- Test *scored*: expected an answer like `ESC _ G i = 4 1 0 0 6 , p = 4 3 0 0 6 ; E N O E N T : … ESC \`; it answered `ESC _ G i = 4 1 0 0 6 ; E N O E N T : n o SP s u c h SP i m a g e ESC \`
- Test *demo*: expected an answer like `ESC _ G i = 4 1 1 0 6 , p = 4 3 1 0 6 ; E N O E N T : … ESC \`; it answered `ESC _ G i = 4 1 1 0 6 ; E N O E N T : n o SP s u c h SP i m a g e ESC \`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/missing-image-enoent/README.md)

<sub>`kitty-graphics-protocol/graphics/missing-image-enoent` · status verified · tests `kitty-graphics-protocol/graphics/missing-image-enoent#scored` ❌, `kitty-graphics-protocol/graphics/missing-image-enoent#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110024Z-fb95`, single session with resets between cases, recorded 2026-12-19T11:00:24Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment d2f7568341ede6131c3b19b8041085f5ff4c989871a7ea96c1538fd94b2a3cbf.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-delete-frees-image"></a>

## ❌ Removing a saved picture so it cannot be shown again

The program saves a red picture, then deletes its stored data, not just a visible placement. A later attempt to show it should report that the picture is missing.

**What you should see:** No picture should remain or appear. The upload first receives OK. After deletion, Expected reply names ENOENT for the display attempt, and Observed reply should begin with the same identifiers and error name.

![Removing a saved picture so it cannot be shown again on Contour in an isolated X11 window (test demo)](../media/c5/c5fb889ca04a26102bb6f96f49cd61350da8d6c1c4e547fb9264542362a55779.png)

**What went wrong**

- Test *scored*: expected an answer like `ESC _ G i = 4 1 0 0 7 , p = 4 3 0 0 7 ; E N O E N T : … ESC \`; it answered `ESC _ G i = 4 1 0 0 7 ; E N O E N T : n o SP s u c h SP i m a g e ESC \`
- Test *demo*: expected an answer like `ESC _ G i = 4 1 1 0 7 , p = 4 3 1 0 7 ; E N O E N T : … ESC \`; it answered `ESC _ G i = 4 1 1 0 7 ; E N O E N T : n o SP s u c h SP i m a g e ESC \`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/delete-frees-image/README.md)

<sub>`kitty-graphics-protocol/graphics/delete-frees-image` · status verified · tests `kitty-graphics-protocol/graphics/delete-frees-image#scored` ❌, `kitty-graphics-protocol/graphics/delete-frees-image#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110024Z-fb95`, single session with resets between cases, recorded 2026-12-19T11:00:24Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment d2f7568341ede6131c3b19b8041085f5ff4c989871a7ea96c1538fd94b2a3cbf.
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
| kitty-graphics-protocol | — (2/8, n<10) | 100% (8/8) | 8 | 2 | 6 | 0 | 0 | 0 | 0 | 0 |
| kitty-graphics-protocol (own) | — (2/8, n<10) | 100% (8/8) | 8 | 2 | 6 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty-graphics-protocol | — (2/7, n<10) | 100% (7/7) | 7 | 2 | 5 | 0 | 0 | 0 | 0 | 0 |
| kitty-graphics-protocol (own) | — (2/7, n<10) | 100% (7/7) | 7 | 2 | 5 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-19T110024Z-fb95`: single session with resets between cases · no level limit · 8 behaviours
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
