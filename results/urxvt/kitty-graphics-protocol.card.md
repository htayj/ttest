# How rxvt-unicode in an isolated X11 window did against kitty terminal graphics protocol (APC G)

rxvt-unicode running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 8 behaviours: 8 unsupported.

<sub>Verification of the rules themselves: 7 verified; 1 draft.</sub>

<sub>ttest scorecard · terminal `urxvt` 9.31 · standard `kitty-graphics-protocol`</sub>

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

![Red, green and blue squares on an otherwise blank screen on rxvt-unicode in an isolated X11 window (test demo)](../media/0d/0d2e187d72b65b3c6131cee3179f229833ab1fd0c0a4e3a9a7dfce19dde5f194.png)

![Red, green and blue squares on an otherwise blank screen on rxvt-unicode in an isolated X11 window (test demo)](../media/9d/9d8b48bbb139586084e6b3e7137cb2769158bd538aaddaf49a00388bdb8076ae.png)

![Red, green and blue squares on an otherwise blank screen on rxvt-unicode in an isolated X11 window (test demo)](../media/e9/e94dcd34f2b3e1998d44ab399d532ede6f5ad462349d498f3ccbec939bc055b4.png)

![Red, green and blue squares on an otherwise blank screen on rxvt-unicode in an isolated X11 window (test demo)](../media/3f/3fddc2b338812118fc815ef48e33547f656ea81c0b602293ba021856f360ea4e.png)

![Red, green and blue squares on an otherwise blank screen on rxvt-unicode in an isolated X11 window (test scored)](../media/71/71a9a156f93ea74922e5a772d42a6b3666dc9cfd266a67e7d0e02fa88c756579.png)

![Red, green and blue squares on an otherwise blank screen on rxvt-unicode in an isolated X11 window (test scored)](../media/99/995531e4bbb429bee96d79e3c615f2cf74dd2554e0d348e467c119708d0cb6e6.png)

![Red, green and blue squares on an otherwise blank screen on rxvt-unicode in an isolated X11 window (test scored)](../media/79/7928370fff5030134ad5a4713ddafa4b9268d1c9d9189dd3f005cf16e54a3081.png)

![Red, green and blue squares on an otherwise blank screen on rxvt-unicode in an isolated X11 window (test scored)](../media/d9/d9b833cc658be76052ae293d8802fc0da67b82dd42de78206fbedad3051509ac.png)

Screen measurements for test demo <img src="../media/b8/b82eea50587bce7726a64bbf19541b117b21b44fab3b1c8bf4a1cd7339fe8aac.png" alt="cursor on a space" width="240"> <img src="../media/45/45288b09bbf87f6d40680b58c32e7329bfc45e0d436e2e37d63899b72849094c.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240">

Screen measurements for test scored <img src="../media/f1/f136a51d90110562bf8164c7408ef7efd93b03db3667922f2cdc8d7effb0c04a.png" alt="cursor on a space" width="240"> <img src="../media/32/32c902caf1286f056797d8128242360bb56e0cf890d679b4a30f52b3f19e0f35.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240">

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

- Run `2026-12-22T161652Z-2cb8`, primary cold run of a paired acquisition, recorded 2026-12-22T16:16:52Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `6e591559486051dc60b1e659dd5c1647d94406f9`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 3fff11958d8ff71a8bd693c55e75c1d23e1a8b30ca5ed1823a4e190347387380.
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

![Trying a tiny picture without keeping it on rxvt-unicode in an isolated X11 window (test demo)](../media/6d/6def820203d744f0ff9d8db461d67102aa2252ca1ba8330e295b737b0862c86e.png)

**What went wrong**

- Test *scored*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/query-rgb-replies/README.md)

<sub>`kitty-graphics-protocol/graphics/query-rgb-replies` · status verified · tests `kitty-graphics-protocol/graphics/query-rgb-replies#scored` 🚫, `kitty-graphics-protocol/graphics/query-rgb-replies#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T083054Z-cb2a`, primary cold run of a paired acquisition, recorded 2026-11-17T08:30:54Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5c2b9ef86acdab989c91098a1dbe5fa210ecf2a56edc123b5fec54439beaf534.
- Note from test `kitty-graphics-protocol/graphics/query-rgb-replies#scored`: no reply before the sentinel
- Note from test `kitty-graphics-protocol/graphics/query-rgb-replies#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix"></a>

## 🚫 Rejecting two conflicting picture identifiers

A picture request cannot name both an exact image and an image number. This trial deliberately supplies both and checks the standard error name, not the terminal-specific explanation.

**What you should see:** No picture should be drawn. Expected reply names EINVAL, and Observed reply should begin with the same identifier fields and EINVAL error name. Any explanation after the error name can differ or be absent.

![Rejecting two conflicting picture identifiers on rxvt-unicode in an isolated X11 window (test demo)](../media/c6/c63fc994b5b29d490c08f63138dfd23d052bb75b6ff65939ba4864a88c10a4d6.png)

**What went wrong**

- Test *scored*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix/README.md)

<sub>`kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix` · status verified · tests `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#scored` 🚫, `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T083054Z-cb2a`, primary cold run of a paired acquisition, recorded 2026-11-17T08:30:54Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5c2b9ef86acdab989c91098a1dbe5fa210ecf2a56edc123b5fec54439beaf534.
- Note from test `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#scored`: no reply before the sentinel
- Note from test `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-query-does-not-store"></a>

## 🚫 A trial picture is not saved for later display

Trying a picture is different from saving it. After a successful trial, this program asks to display that same image; the terminal should say that there is no saved image.

**What you should see:** No picture should be drawn. The trial first receives OK. Expected reply then names ENOENT for the attempted display, and Observed reply should start with that same image, placement and error name.

![A trial picture is not saved for later display on rxvt-unicode in an isolated X11 window (test demo)](../media/71/7148ad73d98d77b54471fe75066afb8c53fe102e275c558d13a6d115d78c5f9c.png)

**What went wrong**

- Test *scored*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/query-does-not-store/README.md)

<sub>`kitty-graphics-protocol/graphics/query-does-not-store` · status verified · tests `kitty-graphics-protocol/graphics/query-does-not-store#scored` 🚫, `kitty-graphics-protocol/graphics/query-does-not-store#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T083054Z-cb2a`, primary cold run of a paired acquisition, recorded 2026-11-17T08:30:54Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5c2b9ef86acdab989c91098a1dbe5fa210ecf2a56edc123b5fec54439beaf534.
- Note from test `kitty-graphics-protocol/graphics/query-does-not-store#scored`: no reply before the sentinel
- Note from test `kitty-graphics-protocol/graphics/query-does-not-store#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-transmission-acknowledged"></a>

## 🚫 Saving a picture without asking to show it

Programs can upload a small picture now and display it later. This trial sends a two-by-two red picture using the save-only action and asks for an acknowledgement.

**What you should see:** Only the text labels should be visible; this is a save-only request, not a display request. Expected reply and Observed reply should identify the saved image and end in OK. This reply check does not prove that a picture can be drawn.

![Saving a picture without asking to show it on rxvt-unicode in an isolated X11 window (test demo)](../media/1e/1e2b5eeda7841c9e9200429dc35d0b09254c6456c3d439aa4cc1b7c5e9292d24.png)

**What went wrong**

- Test *scored*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/transmission-acknowledged/README.md)

<sub>`kitty-graphics-protocol/graphics/transmission-acknowledged` · status verified · tests `kitty-graphics-protocol/graphics/transmission-acknowledged#scored` 🚫, `kitty-graphics-protocol/graphics/transmission-acknowledged#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T083054Z-cb2a`, primary cold run of a paired acquisition, recorded 2026-11-17T08:30:54Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5c2b9ef86acdab989c91098a1dbe5fa210ecf2a56edc123b5fec54439beaf534.
- Note from test `kitty-graphics-protocol/graphics/transmission-acknowledged#scored`: no reply before the sentinel
- Note from test `kitty-graphics-protocol/graphics/transmission-acknowledged#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-placement-acknowledged"></a>

## 🚫 Acknowledging a request to show a saved red square

After saving a two-by-two red picture, the program asks to put it at a labelled location. The reply should name both the picture and this particular placement.

**What you should see:** A tiny red square should sit at row 12, column 10, immediately below the location label. Expected reply and Observed reply should end in OK and name the same image and placement. The scored claim here is the reply, not the square appearance.

![Acknowledging a request to show a saved red square on rxvt-unicode in an isolated X11 window (test demo)](../media/70/701a00915852835bad3468a98f6d8adafc8866279d34d22380b970df742960b3.png)

**What went wrong**

- Test *scored*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/placement-acknowledged/README.md)

<sub>`kitty-graphics-protocol/graphics/placement-acknowledged` · status verified · tests `kitty-graphics-protocol/graphics/placement-acknowledged#scored` 🚫, `kitty-graphics-protocol/graphics/placement-acknowledged#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T083054Z-cb2a`, primary cold run of a paired acquisition, recorded 2026-11-17T08:30:54Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5c2b9ef86acdab989c91098a1dbe5fa210ecf2a56edc123b5fec54439beaf534.
- Note from test `kitty-graphics-protocol/graphics/placement-acknowledged#scored`: no reply before the sentinel
- Note from test `kitty-graphics-protocol/graphics/placement-acknowledged#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-missing-image-enoent"></a>

## 🚫 Asking for a picture that was never saved

An application may accidentally request an image the terminal does not have. The terminal should report a missing image rather than pretend the display request succeeded.

**What you should see:** No picture should be drawn. Expected reply names ENOENT for the requested picture and placement, and Observed reply should begin with those same identifiers and error name. The explanation after the colon is not prescribed.

![Asking for a picture that was never saved on rxvt-unicode in an isolated X11 window (test demo)](../media/70/70ca3e62ed733255a134679c3809d05bb3d659f802670b507f9be89bcbdbf00a.png)

**What went wrong**

- Test *scored*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/missing-image-enoent/README.md)

<sub>`kitty-graphics-protocol/graphics/missing-image-enoent` · status verified · tests `kitty-graphics-protocol/graphics/missing-image-enoent#scored` 🚫, `kitty-graphics-protocol/graphics/missing-image-enoent#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T083054Z-cb2a`, primary cold run of a paired acquisition, recorded 2026-11-17T08:30:54Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5c2b9ef86acdab989c91098a1dbe5fa210ecf2a56edc123b5fec54439beaf534.
- Note from test `kitty-graphics-protocol/graphics/missing-image-enoent#scored`: no reply before the sentinel
- Note from test `kitty-graphics-protocol/graphics/missing-image-enoent#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-delete-frees-image"></a>

## 🚫 Removing a saved picture so it cannot be shown again

The program saves a red picture, then deletes its stored data, not just a visible placement. A later attempt to show it should report that the picture is missing.

**What you should see:** No picture should remain or appear. The upload first receives OK. After deletion, Expected reply names ENOENT for the display attempt, and Observed reply should begin with the same identifiers and error name.

![Removing a saved picture so it cannot be shown again on rxvt-unicode in an isolated X11 window (test demo)](../media/ea/ea6bbe45537bf0e80553e8764512ba69b28870c890f4e72b67cc9fa44d4817fa.png)

**What went wrong**

- Test *scored*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/delete-frees-image/README.md)

<sub>`kitty-graphics-protocol/graphics/delete-frees-image` · status verified · tests `kitty-graphics-protocol/graphics/delete-frees-image#scored` 🚫, `kitty-graphics-protocol/graphics/delete-frees-image#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T083054Z-cb2a`, primary cold run of a paired acquisition, recorded 2026-11-17T08:30:54Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5c2b9ef86acdab989c91098a1dbe5fa210ecf2a56edc123b5fec54439beaf534.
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

- Run `2026-12-22T161652Z-2cb8`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?1;2c`
- secondary device attributes (DA2): `>85;95;0c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :text :attributes nil :rows 24 :dumps ("c573d73f0c30b96dba7a825b403265d7ffb2aeff68b365e47bd53aba10c8a8f7" "d6b1220615917165143db37782fc203ba60bc2c376d685b5f0be615f2bed0e02"))`
- absolute cursor position: `:graphics`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- When a graphics query goes unanswered but the screen changes, ttest checks whether the terminal printed the commands. It matches the query ID and placement command against characters measured in the same window.
- Run `2026-11-17T083054Z-cb2a`: primary cold run of a paired acquisition · no level limit · 7 behaviours
- device attributes (DA1): `?1;2c`
- secondary device attributes (DA2): `>85;95;0c`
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

</details>
