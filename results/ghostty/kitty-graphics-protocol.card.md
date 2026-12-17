# How Ghostty GUI in an isolated X11 window did against kitty terminal graphics protocol (APC G)

Ghostty GUI running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 8 behaviours: 8 pass.

<sub>Verification of the rules themselves: 7 verified; 1 draft.</sub>

<sub>ttest scorecard · terminal `ghostty` 1.4.0 · standard `kitty-graphics-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 8 behaviours in [kitty terminal graphics protocol (APC G)](../../library/README.md#kitty-graphics-protocol).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Red, green and blue squares on an otherwise blank screen](#kitty-graphics-protocol-graphics-opaque-rgb-placement) | Programs can draw pictures at the text cursor. |
| ✅ pass | [Trying a tiny picture without keeping it](#kitty-graphics-protocol-graphics-query-rgb-replies) | A program can send one red dot as a trial picture. |
| ✅ pass | [Rejecting two conflicting picture identifiers](#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | A picture request cannot name both an exact image and an image number. |
| ✅ pass | [A trial picture is not saved for later display](#kitty-graphics-protocol-graphics-query-does-not-store) | Trying a picture is different from saving it. |
| ✅ pass | [Saving a picture without asking to show it](#kitty-graphics-protocol-graphics-transmission-acknowledged) | Programs can upload a small picture now and display it later. |
| ✅ pass | [Acknowledging a request to show a saved red square](#kitty-graphics-protocol-graphics-placement-acknowledged) | After saving a two-by-two red picture, the program asks to put it at a labelled location. |
| ✅ pass | [Asking for a picture that was never saved](#kitty-graphics-protocol-graphics-missing-image-enoent) | An application may accidentally request an image the terminal does not have. |
| ✅ pass | [Removing a saved picture so it cannot be shown again](#kitty-graphics-protocol-graphics-delete-frees-image) | The program saves a red picture, then deletes its stored data, not just a visible placement. |

<a id="kitty-graphics-protocol-graphics-opaque-rgb-placement"></a>

## ✅ Red, green and blue squares on an otherwise blank screen

Programs can draw pictures at the text cursor. This test clears the screen, hides the cursor and puts one solid red, one solid green and one solid blue square in a row, using small raw pictures rather than image files. Nothing else is written on the screen, so the squares carry no labels there; the labelled illustration on this page shows where each one belongs. A reply from the terminal only confirms that it accepted a picture, so the squares themselves are checked.

**What you should see:** In the final rgb-blocks picture the screen is blank apart from three opaque squares, each exactly 16 pixels wide and 16 pixels high, with no scaling or transparency: red with its top-left corner at row 12, column 10; green at row 12, column 20; blue at row 12, column 30. There is no text, no cursor and no picture anywhere else, and any other pixel that changes fails the test. The scoring frames contain a light-and-dark freshness strip on row 18 that is removed from the final picture. The earlier placement-checkpoint capture is preparation evidence; the squares may not have appeared yet.

![Red, green and blue squares on an otherwise blank screen on Ghostty GUI in an isolated X11 window (test scored)](../media/3b/3b0bbef841ff809b1af7c8099cfccda4773c9de7d70202c0431622817bab5977.png)

![Red, green and blue squares on an otherwise blank screen on Ghostty GUI in an isolated X11 window (test scored)](../media/a5/a55a9a8673d60524d9ef2144345a379c22db1543bfad5ff1d49837b1df3a313f.png)

![Red, green and blue squares on an otherwise blank screen on Ghostty GUI in an isolated X11 window (test scored)](../media/f8/f89cd3c73c6ff2706f40a4a9ba9a19afc2974e2271460017b88af9b6062dfd4f.png)

![Red, green and blue squares on an otherwise blank screen on Ghostty GUI in an isolated X11 window (test scored)](../media/3b/3b0bbef841ff809b1af7c8099cfccda4773c9de7d70202c0431622817bab5977.png)

![Red, green and blue squares on an otherwise blank screen on Ghostty GUI in an isolated X11 window (test demo)](../media/3b/3b0bbef841ff809b1af7c8099cfccda4773c9de7d70202c0431622817bab5977.png)

![Red, green and blue squares on an otherwise blank screen on Ghostty GUI in an isolated X11 window (test demo)](../media/2a/2a74c27f8e1c9197bf217a27ee9be64757fb49337587d21be686c594971c9238.png)

![Red, green and blue squares on an otherwise blank screen on Ghostty GUI in an isolated X11 window (test demo)](../media/10/10c5713ba5fd8b0d9cff5010f4d20a274d154a5d05c34a4664aebf168a5b01f0.png)

![Red, green and blue squares on an otherwise blank screen on Ghostty GUI in an isolated X11 window (test demo)](../media/3b/3b0bbef841ff809b1af7c8099cfccda4773c9de7d70202c0431622817bab5977.png)

**Illustration, not scored:** drawn by ttest, not captured from the terminal. It labels the cell where the top-left corner of each 16 by 16 pixel square belongs; the test itself writes no labels on the terminal's screen.

```
        col 10    col 20    col 30
        v         v         v
row 12  RED       GREEN     BLUE

Every other cell stays blank: no text, no cursor.
```

ttest took one picture just before the squares were drawn and one after, each with a fresh light-and-dark strip so that an old picture cannot pass for a new one. In the later picture every pixel of the three squares has exactly the colour that was sent, and no other pixel changed. No stored reference picture is used.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/opaque-rgb-placement/README.md)

<sub>`kitty-graphics-protocol/graphics/opaque-rgb-placement` · status draft · tests `kitty-graphics-protocol/graphics/opaque-rgb-placement#scored` ✅, `kitty-graphics-protocol/graphics/opaque-rgb-placement#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T104415Z-754a`, primary cold run of a paired acquisition, recorded 2026-12-17T10:44:15Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `79926c90103bbbd6c857992f37519ac7bcf378f0`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 147aa70734d4526ee5b59be534e0e6eaaf8c5176ce6a083ff7001bc09fb06c5c.
- Picture check for snapshot placement-checkpoint: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot rgb-blocks: visual-unconfirmed (The placement is scored against exact RGB rectangles, not against a stored picture.).
- Picture check for snapshot placement-checkpoint: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot rgb-blocks: visual-unconfirmed (The placement is scored against exact RGB rectangles, not against a stored picture.).

</details>

<a id="kitty-graphics-protocol-graphics-query-rgb-replies"></a>

## ✅ Trying a tiny picture without keeping it

A program can send one red dot as a trial picture. The terminal should report that it understood the dot without keeping an image. Here replies are explicitly enabled.

**What you should see:** The picture trial is invisible. Expected reply and Observed reply should both identify the trial image and end in OK. The terminal is also asked to identify itself after the trial so a missing graphics reply cannot leave the program waiting indefinitely.

![Trying a tiny picture without keeping it on Ghostty GUI in an isolated X11 window (test demo)](../media/d1/d1ac0f20e4188b462e52ba2f754e44e8d9e2a77e947d9987390af7580a1e99f5.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/query-rgb-replies/README.md)

<sub>`kitty-graphics-protocol/graphics/query-rgb-replies` · status verified · tests `kitty-graphics-protocol/graphics/query-rgb-replies#scored` ✅, `kitty-graphics-protocol/graphics/query-rgb-replies#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T114458Z-a2f0`, primary cold run of a paired acquisition, recorded 2026-11-17T11:44:58Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment b2a7d27385bf8247be180796660598ea5458cb6d1be08b77889304858cb47158.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix"></a>

## ✅ Rejecting two conflicting picture identifiers

A picture request cannot name both an exact image and an image number. This trial deliberately supplies both and checks the standard error name, not the terminal-specific explanation.

**What you should see:** No picture should be drawn. Expected reply names EINVAL, and Observed reply should begin with the same identifier fields and EINVAL error name. Any explanation after the error name can differ or be absent.

![Rejecting two conflicting picture identifiers on Ghostty GUI in an isolated X11 window (test demo)](../media/14/144bd441bf03644dd6704b351c1ba8b33a25578c32db10c551a33ab72ea5d5cb.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix/README.md)

<sub>`kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix` · status verified · tests `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#scored` ✅, `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T114458Z-a2f0`, primary cold run of a paired acquisition, recorded 2026-11-17T11:44:58Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment b2a7d27385bf8247be180796660598ea5458cb6d1be08b77889304858cb47158.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-query-does-not-store"></a>

## ✅ A trial picture is not saved for later display

Trying a picture is different from saving it. After a successful trial, this program asks to display that same image; the terminal should say that there is no saved image.

**What you should see:** No picture should be drawn. The trial first receives OK. Expected reply then names ENOENT for the attempted display, and Observed reply should start with that same image, placement and error name.

![A trial picture is not saved for later display on Ghostty GUI in an isolated X11 window (test demo)](../media/eb/eb9f7fb622ad59318f3c4541063525c07c6704b8f07eaef6129167cabae18dfc.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/query-does-not-store/README.md)

<sub>`kitty-graphics-protocol/graphics/query-does-not-store` · status verified · tests `kitty-graphics-protocol/graphics/query-does-not-store#scored` ✅, `kitty-graphics-protocol/graphics/query-does-not-store#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T114458Z-a2f0`, primary cold run of a paired acquisition, recorded 2026-11-17T11:44:58Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment b2a7d27385bf8247be180796660598ea5458cb6d1be08b77889304858cb47158.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-transmission-acknowledged"></a>

## ✅ Saving a picture without asking to show it

Programs can upload a small picture now and display it later. This trial sends a two-by-two red picture using the save-only action and asks for an acknowledgement.

**What you should see:** Only the text labels should be visible; this is a save-only request, not a display request. Expected reply and Observed reply should identify the saved image and end in OK. This reply check does not prove that a picture can be drawn.

![Saving a picture without asking to show it on Ghostty GUI in an isolated X11 window (test demo)](../media/0e/0e23970e95b4fea1c84c29f81c8ac6521aa44af04abdbbae6303acd14a8ad2b9.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/transmission-acknowledged/README.md)

<sub>`kitty-graphics-protocol/graphics/transmission-acknowledged` · status verified · tests `kitty-graphics-protocol/graphics/transmission-acknowledged#scored` ✅, `kitty-graphics-protocol/graphics/transmission-acknowledged#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T114458Z-a2f0`, primary cold run of a paired acquisition, recorded 2026-11-17T11:44:58Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment b2a7d27385bf8247be180796660598ea5458cb6d1be08b77889304858cb47158.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-placement-acknowledged"></a>

## ✅ Acknowledging a request to show a saved red square

After saving a two-by-two red picture, the program asks to put it at a labelled location. The reply should name both the picture and this particular placement.

**What you should see:** A tiny red square should sit at row 12, column 10, immediately below the location label. Expected reply and Observed reply should end in OK and name the same image and placement. The scored claim here is the reply, not the square appearance.

![Acknowledging a request to show a saved red square on Ghostty GUI in an isolated X11 window (test demo)](../media/06/06293b07d375f9fc90f7dcc1e05f261a938d11cd8332d4c785eb8a7b733f01e2.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/placement-acknowledged/README.md)

<sub>`kitty-graphics-protocol/graphics/placement-acknowledged` · status verified · tests `kitty-graphics-protocol/graphics/placement-acknowledged#scored` ✅, `kitty-graphics-protocol/graphics/placement-acknowledged#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T114458Z-a2f0`, primary cold run of a paired acquisition, recorded 2026-11-17T11:44:58Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment b2a7d27385bf8247be180796660598ea5458cb6d1be08b77889304858cb47158.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-missing-image-enoent"></a>

## ✅ Asking for a picture that was never saved

An application may accidentally request an image the terminal does not have. The terminal should report a missing image rather than pretend the display request succeeded.

**What you should see:** No picture should be drawn. Expected reply names ENOENT for the requested picture and placement, and Observed reply should begin with those same identifiers and error name. The explanation after the colon is not prescribed.

![Asking for a picture that was never saved on Ghostty GUI in an isolated X11 window (test demo)](../media/2c/2c69c89f2b67bbc0fd217a427acfc615eba057dd1da1c58a5d9430a1d86a869d.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/missing-image-enoent/README.md)

<sub>`kitty-graphics-protocol/graphics/missing-image-enoent` · status verified · tests `kitty-graphics-protocol/graphics/missing-image-enoent#scored` ✅, `kitty-graphics-protocol/graphics/missing-image-enoent#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T114458Z-a2f0`, primary cold run of a paired acquisition, recorded 2026-11-17T11:44:58Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment b2a7d27385bf8247be180796660598ea5458cb6d1be08b77889304858cb47158.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-delete-frees-image"></a>

## ✅ Removing a saved picture so it cannot be shown again

The program saves a red picture, then deletes its stored data, not just a visible placement. A later attempt to show it should report that the picture is missing.

**What you should see:** No picture should remain or appear. The upload first receives OK. After deletion, Expected reply names ENOENT for the display attempt, and Observed reply should begin with the same identifiers and error name.

![Removing a saved picture so it cannot be shown again on Ghostty GUI in an isolated X11 window (test demo)](../media/af/af6f96ac0d38d841496362bec56a0288e5df3e467172015da5a8295301931e45.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/delete-frees-image/README.md)

<sub>`kitty-graphics-protocol/graphics/delete-frees-image` · status verified · tests `kitty-graphics-protocol/graphics/delete-frees-image#scored` ✅, `kitty-graphics-protocol/graphics/delete-frees-image#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T114458Z-a2f0`, primary cold run of a paired acquisition, recorded 2026-11-17T11:44:58Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment b2a7d27385bf8247be180796660598ea5458cb6d1be08b77889304858cb47158.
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
| kitty-graphics-protocol | — (8/8, n<10) | 100% (8/8) | 8 | 8 | 0 | 0 | 0 | 0 | 0 | 0 |
| kitty-graphics-protocol (own) | — (8/8, n<10) | 100% (8/8) | 8 | 8 | 0 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty-graphics-protocol | — (7/7, n<10) | 100% (7/7) | 7 | 7 | 0 | 0 | 0 | 0 | 0 | 0 |
| kitty-graphics-protocol (own) | — (7/7, n<10) | 100% (7/7) | 7 | 7 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-12-17T104415Z-754a`: primary cold run of a paired acquisition · no level limit · 1 behaviour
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
- Run `2026-11-17T114458Z-a2f0`: primary cold run of a paired acquisition · no level limit · 7 behaviours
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
