# How Native xterm in an isolated X11 window did against kitty terminal graphics protocol (APC G)

Native xterm running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 8 behaviours: 8 unsupported.

<sub>Verification of the rules themselves: 7 verified; 1 draft.</sub>

<sub>ttest scorecard · terminal `xterm` 412 · standard `kitty-graphics-protocol`</sub>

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

![Red, green and blue squares on an otherwise blank screen on Native xterm in an isolated X11 window (test scored)](../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png)

![Red, green and blue squares on an otherwise blank screen on Native xterm in an isolated X11 window (test scored)](../media/f0/f071a7f642ddc8063bcf91772578a4fdf6a192ebe3837971f5f764a462dbfd47.png)

![Red, green and blue squares on an otherwise blank screen on Native xterm in an isolated X11 window (test scored)](../media/37/3718c593c1a16a47bbb77ea490b49c436e52c195959050e739f9c048f7f7f9a3.png)

![Red, green and blue squares on an otherwise blank screen on Native xterm in an isolated X11 window (test scored)](../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png)

![Red, green and blue squares on an otherwise blank screen on Native xterm in an isolated X11 window (test demo)](../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png)

![Red, green and blue squares on an otherwise blank screen on Native xterm in an isolated X11 window (test demo)](../media/a8/a87ab8cc09c22b01f73e1a83c46d81883ee7b309a286483de8e13db8e9860aa1.png)

![Red, green and blue squares on an otherwise blank screen on Native xterm in an isolated X11 window (test demo)](../media/ba/badb84db4ef5dc9f6838bb39510afcb29624c580282a13671ea1f55d4e3e555a.png)

![Red, green and blue squares on an otherwise blank screen on Native xterm in an isolated X11 window (test demo)](../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png)

**What went wrong**

- Test *scored*: the terminal did not answer the graphics question, answered the ordinary status question sent straight after it, and nothing on the screen changed, so it does not support this
- Test *demo*: the terminal did not answer the graphics question, answered the ordinary status question sent straight after it, and nothing on the screen changed, so it does not support this

**Illustration, not scored:** drawn by ttest, not captured from the terminal. It labels the cell where the top-left corner of each 16 by 16 pixel square belongs; the test itself writes no labels on the terminal's screen.

```
        col 10    col 20    col 30
        v         v         v
row 12  RED       GREEN     BLUE

Every other cell stays blank: no text, no cursor.
```

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/opaque-rgb-placement/README.md)

<sub>`kitty-graphics-protocol/graphics/opaque-rgb-placement` · status draft · tests `kitty-graphics-protocol/graphics/opaque-rgb-placement#scored` 🚫, `kitty-graphics-protocol/graphics/opaque-rgb-placement#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T104859Z-b69a`, primary cold run of a paired acquisition, recorded 2026-12-17T10:48:59Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `79926c90103bbbd6c857992f37519ac7bcf378f0`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment ae6da0efbd037919c0d9b4c54785b2c63f696b948aae26eaf7252b1eb5be5df4.
- Note from test `kitty-graphics-protocol/graphics/opaque-rgb-placement#scored`: No placement pixels changed and no graphics reply preceded the answered DA1 sentinel
- Note from test `kitty-graphics-protocol/graphics/opaque-rgb-placement#demo`: No placement pixels changed and no graphics reply preceded the answered DA1 sentinel
- Picture check for snapshot placement-checkpoint: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot rgb-blocks: visual-unconfirmed (The placement is scored against exact RGB rectangles, not against a stored picture.).
- Picture check for snapshot placement-checkpoint: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot rgb-blocks: visual-unconfirmed (The placement is scored against exact RGB rectangles, not against a stored picture.).

</details>

<a id="kitty-graphics-protocol-graphics-query-rgb-replies"></a>

## 🚫 Trying a tiny picture without keeping it

A program can send one red dot as a trial picture. The terminal should report that it understood the dot without keeping an image. Here replies are explicitly enabled.

**What you should see:** The picture trial is invisible. Expected reply and Observed reply should both identify the trial image and end in OK. The terminal is also asked to identify itself after the trial so a missing graphics reply cannot leave the program waiting indefinitely.

![Trying a tiny picture without keeping it on Native xterm in an isolated X11 window (test demo)](../media/96/96f532df78df386369dc4c860b33dca0862eca43382cd501a5b75c8166002b74.png)

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *scored*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/query-rgb-replies/README.md)

<sub>`kitty-graphics-protocol/graphics/query-rgb-replies` · status verified · tests `kitty-graphics-protocol/graphics/query-rgb-replies#demo` 🚫, `kitty-graphics-protocol/graphics/query-rgb-replies#scored` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T225004Z-a6a9`, primary cold run of a paired acquisition, recorded 2026-11-20T22:50:04Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Note from test `kitty-graphics-protocol/graphics/query-rgb-replies#demo`: no reply before the sentinel
- Note from test `kitty-graphics-protocol/graphics/query-rgb-replies#scored`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix"></a>

## 🚫 Rejecting two conflicting picture identifiers

A picture request cannot name both an exact image and an image number. This trial deliberately supplies both and checks the standard error name, not the terminal-specific explanation.

**What you should see:** No picture should be drawn. Expected reply names EINVAL, and Observed reply should begin with the same identifier fields and EINVAL error name. Any explanation after the error name can differ or be absent.

![Rejecting two conflicting picture identifiers on Native xterm in an isolated X11 window (test demo)](../media/8b/8bbe61718399df54b162024df72371e06e65215b86a5b602f724d2e13944bf65.png)

**What went wrong**

- Test *scored*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix/README.md)

<sub>`kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix` · status verified · tests `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#scored` 🚫, `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T033537Z-2aaa`, primary cold run of a paired acquisition, recorded 2026-11-17T03:35:37Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 4603faae0ff431bc07ec3822c645b6ed0fe06aee2ad8866bc37acf9d35394346.
- Note from test `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#scored`: no reply before the sentinel
- Note from test `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-query-does-not-store"></a>

## 🚫 A trial picture is not saved for later display

Trying a picture is different from saving it. After a successful trial, this program asks to display that same image; the terminal should say that there is no saved image.

**What you should see:** No picture should be drawn. The trial first receives OK. Expected reply then names ENOENT for the attempted display, and Observed reply should start with that same image, placement and error name.

![A trial picture is not saved for later display on Native xterm in an isolated X11 window (test demo)](../media/d2/d2fce8e72d1f9eb19d3feacfd1e6f9dde2703ac20b9238ce716895fc2a5bc56c.png)

**What went wrong**

- Test *scored*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/query-does-not-store/README.md)

<sub>`kitty-graphics-protocol/graphics/query-does-not-store` · status verified · tests `kitty-graphics-protocol/graphics/query-does-not-store#scored` 🚫, `kitty-graphics-protocol/graphics/query-does-not-store#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T033537Z-2aaa`, primary cold run of a paired acquisition, recorded 2026-11-17T03:35:37Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 4603faae0ff431bc07ec3822c645b6ed0fe06aee2ad8866bc37acf9d35394346.
- Note from test `kitty-graphics-protocol/graphics/query-does-not-store#scored`: no reply before the sentinel
- Note from test `kitty-graphics-protocol/graphics/query-does-not-store#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-transmission-acknowledged"></a>

## 🚫 Saving a picture without asking to show it

Programs can upload a small picture now and display it later. This trial sends a two-by-two red picture using the save-only action and asks for an acknowledgement.

**What you should see:** Only the text labels should be visible; this is a save-only request, not a display request. Expected reply and Observed reply should identify the saved image and end in OK. This reply check does not prove that a picture can be drawn.

![Saving a picture without asking to show it on Native xterm in an isolated X11 window (test demo)](../media/c6/c62866e9939f13faa499a0bff1e4f9696fa264ed58b2d4592a83a28d18e3a807.png)

**What went wrong**

- Test *scored*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/transmission-acknowledged/README.md)

<sub>`kitty-graphics-protocol/graphics/transmission-acknowledged` · status verified · tests `kitty-graphics-protocol/graphics/transmission-acknowledged#scored` 🚫, `kitty-graphics-protocol/graphics/transmission-acknowledged#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T033537Z-2aaa`, primary cold run of a paired acquisition, recorded 2026-11-17T03:35:37Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 4603faae0ff431bc07ec3822c645b6ed0fe06aee2ad8866bc37acf9d35394346.
- Note from test `kitty-graphics-protocol/graphics/transmission-acknowledged#scored`: no reply before the sentinel
- Note from test `kitty-graphics-protocol/graphics/transmission-acknowledged#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-placement-acknowledged"></a>

## 🚫 Acknowledging a request to show a saved red square

After saving a two-by-two red picture, the program asks to put it at a labelled location. The reply should name both the picture and this particular placement.

**What you should see:** A tiny red square should sit at row 12, column 10, immediately below the location label. Expected reply and Observed reply should end in OK and name the same image and placement. The scored claim here is the reply, not the square appearance.

![Acknowledging a request to show a saved red square on Native xterm in an isolated X11 window (test demo)](../media/63/63cc676ea8676a4d6179b9f1c7579d0a3ea570edc27914902cc5293ce1a1f3a1.png)

**What went wrong**

- Test *scored*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/placement-acknowledged/README.md)

<sub>`kitty-graphics-protocol/graphics/placement-acknowledged` · status verified · tests `kitty-graphics-protocol/graphics/placement-acknowledged#scored` 🚫, `kitty-graphics-protocol/graphics/placement-acknowledged#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T033537Z-2aaa`, primary cold run of a paired acquisition, recorded 2026-11-17T03:35:37Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 4603faae0ff431bc07ec3822c645b6ed0fe06aee2ad8866bc37acf9d35394346.
- Note from test `kitty-graphics-protocol/graphics/placement-acknowledged#scored`: no reply before the sentinel
- Note from test `kitty-graphics-protocol/graphics/placement-acknowledged#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-missing-image-enoent"></a>

## 🚫 Asking for a picture that was never saved

An application may accidentally request an image the terminal does not have. The terminal should report a missing image rather than pretend the display request succeeded.

**What you should see:** No picture should be drawn. Expected reply names ENOENT for the requested picture and placement, and Observed reply should begin with those same identifiers and error name. The explanation after the colon is not prescribed.

![Asking for a picture that was never saved on Native xterm in an isolated X11 window (test demo)](../media/56/56e4e6db4131e6199b9f1c9864840ec4c63ab867f15c93b3b2f4b1a59dab2566.png)

**What went wrong**

- Test *scored*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/missing-image-enoent/README.md)

<sub>`kitty-graphics-protocol/graphics/missing-image-enoent` · status verified · tests `kitty-graphics-protocol/graphics/missing-image-enoent#scored` 🚫, `kitty-graphics-protocol/graphics/missing-image-enoent#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T033537Z-2aaa`, primary cold run of a paired acquisition, recorded 2026-11-17T03:35:37Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 4603faae0ff431bc07ec3822c645b6ed0fe06aee2ad8866bc37acf9d35394346.
- Note from test `kitty-graphics-protocol/graphics/missing-image-enoent#scored`: no reply before the sentinel
- Note from test `kitty-graphics-protocol/graphics/missing-image-enoent#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-delete-frees-image"></a>

## 🚫 Removing a saved picture so it cannot be shown again

The program saves a red picture, then deletes its stored data, not just a visible placement. A later attempt to show it should report that the picture is missing.

**What you should see:** No picture should remain or appear. The upload first receives OK. After deletion, Expected reply names ENOENT for the display attempt, and Observed reply should begin with the same identifiers and error name.

![Removing a saved picture so it cannot be shown again on Native xterm in an isolated X11 window (test demo)](../media/a2/a2b29eb1f7b3a99f3792626946f3de92ae9c8e8495039226841fdd9925036451.png)

**What went wrong**

- Test *scored*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/delete-frees-image/README.md)

<sub>`kitty-graphics-protocol/graphics/delete-frees-image` · status verified · tests `kitty-graphics-protocol/graphics/delete-frees-image#scored` 🚫, `kitty-graphics-protocol/graphics/delete-frees-image#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T033537Z-2aaa`, primary cold run of a paired acquisition, recorded 2026-11-17T03:35:37Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 4603faae0ff431bc07ec3822c645b6ed0fe06aee2ad8866bc37acf9d35394346.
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

- Run `2026-12-17T104859Z-b69a`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?64;1;2;6;9;15;16;17;18;21;22;28;29c`
- secondary device attributes (DA2): `>41;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 4
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- screen print (Media Copy): `(:calibrated :format :attributed :attributes (:bold :underline :blink :reverse :invisible) :rows 24 :dumps ("c4a77fe90b6d25f4046fd218778fa1d8069a699f717749cf6464c0230f2dbd2c" "12d4710156b73c1d7ca34bd4253663fcfe2e144d2bd0cc0a3f875e263fcaf02e"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints, with bold, underline, blink, reverse and invisible. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-11-20T225004Z-a6a9`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?64;1;2;6;9;15;16;17;18;21;22;28;29c`
- secondary device attributes (DA2): `>41;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 4
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-11-17T033537Z-2aaa`: primary cold run of a paired acquisition · no level limit · 7 behaviours
- device attributes (DA1): `?64;1;2;6;9;15;16;17;18;21;22;28;29c`
- secondary device attributes (DA2): `>41;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 4
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.

</details>
