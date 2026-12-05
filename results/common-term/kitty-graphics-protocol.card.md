# How common-term in an isolated X11 window did against kitty terminal graphics protocol (APC G)

common-term, a Common Lisp terminal, running on a private display with its built-in Terminus bitmap font, its own colour palette and its CPU renderer. Screenshots are its own output. common-term declares no standard, so every result here is a cross-check. Asked for its primary device attributes (DA1) it answers CSI ? 1 ; 2 c, which reads as a VT100 with the Advanced Video Option; asked for its secondary device attributes (DA2) it answers CSI &gt; 1 ; 10 ; 0 c, whose first parameter xterm's table reads as a VT220-class terminal. The two replies disagree; both are shown and neither is treated as a claim. Colours are scored as common-term draws them. When asked for its colours it reports different values (it draws dark red as aa0000 but reports 800000, and draws its default text colour as aaaaaa but reports ffffff); the reported values are recorded separately as a finding. The protocol roster does not cover the full DEC or ECMA suites. The separate ECMA-48 cross-check covers cursor-position reports only. The same person owns and maintains ttest and common-term.

The newest results recorded outcomes for 8 behaviours: 7 unsupported, 1 unobservable. Of the unobservable ones: 1 not checked yet.

<sub>Verification of the rules themselves: 7 verified; 1 draft.</sub>

<sub>ttest scorecard · terminal `common-term` 0-unstable-2026-11-24-8bfc651 · standard `kitty-graphics-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 8 behaviours in [kitty terminal graphics protocol (APC G)](../../library/README.md#kitty-graphics-protocol).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❔ not checked yet | [Red, green and blue squares at the labelled positions](#kitty-graphics-protocol-graphics-opaque-rgb-placement) | Programs can draw pictures at the text cursor.<br>*The picture has not been compared with an approved picture for this terminal.* |
| 🚫 unsupported | [Trying a tiny picture without keeping it](#kitty-graphics-protocol-graphics-query-rgb-replies) | A program can send one red dot as a trial picture. |
| 🚫 unsupported | [Rejecting two conflicting picture identifiers](#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | A picture request cannot name both an exact image and an image number. |
| 🚫 unsupported | [A trial picture is not saved for later display](#kitty-graphics-protocol-graphics-query-does-not-store) | Trying a picture is different from saving it. |
| 🚫 unsupported | [Saving a picture without asking to show it](#kitty-graphics-protocol-graphics-transmission-acknowledged) | Programs can upload a small picture now and display it later. |
| 🚫 unsupported | [Acknowledging a request to show a saved red square](#kitty-graphics-protocol-graphics-placement-acknowledged) | After saving a two-by-two red picture, the program asks to put it at a labelled location. |
| 🚫 unsupported | [Asking for a picture that was never saved](#kitty-graphics-protocol-graphics-missing-image-enoent) | An application may accidentally request an image the terminal does not have. |
| 🚫 unsupported | [Removing a saved picture so it cannot be shown again](#kitty-graphics-protocol-graphics-delete-frees-image) | The program saves a red picture, then deletes its stored data, not just a visible placement. |

<a id="kitty-graphics-protocol-graphics-opaque-rgb-placement"></a>

## ❔ Red, green and blue squares at the labelled positions

Programs can draw pictures at the text cursor. This page puts one solid red, one solid green and one solid blue square below matching labels, using small raw pictures rather than image files.

**What you should see:** In the final rgb-blocks picture, below RED, GREEN and BLUE are opaque red, green and blue squares, each exactly 16 pixels wide and 16 pixels high. Their top-left corners are at row 12, columns 10, 20 and 30 respectively. There should be no picture elsewhere. The line below the squares warns that replies alone do not prove they appeared. The scoring frames contain a light-and-dark freshness strip that is removed from the final picture. The earlier placement-checkpoint capture is preparation evidence; the squares may not have appeared yet.

![Red, green and blue squares at the labelled positions on common-term in an isolated X11 window (test scored)](pairs/2026-12-01T022510Z-33d9/run.lisp.evidence/2026-12-01T022510Z-33d9/1/1/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--scored-placement-checkpoint.png)

![Red, green and blue squares at the labelled positions on common-term in an isolated X11 window (test scored)](pairs/2026-12-01T022510Z-33d9/run.lisp.evidence/2026-12-01T022510Z-33d9/1/1/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--scored-rgb-reference.png)

![Red, green and blue squares at the labelled positions on common-term in an isolated X11 window (test scored)](pairs/2026-12-01T022510Z-33d9/run.lisp.evidence/2026-12-01T022510Z-33d9/1/1/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--scored-rgb-proof.png)

![Red, green and blue squares at the labelled positions on common-term in an isolated X11 window (test scored)](pairs/2026-12-01T022510Z-33d9/run.lisp.evidence/2026-12-01T022510Z-33d9/1/1/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--scored-rgb-blocks.png)

![Red, green and blue squares at the labelled positions on common-term in an isolated X11 window (test demo)](pairs/2026-12-01T022510Z-33d9/run.lisp.evidence/2026-12-01T022510Z-33d9/1/2/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--demo-placement-checkpoint.png)

![Red, green and blue squares at the labelled positions on common-term in an isolated X11 window (test demo)](pairs/2026-12-01T022510Z-33d9/run.lisp.evidence/2026-12-01T022510Z-33d9/1/2/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--demo-rgb-reference.png)

![Red, green and blue squares at the labelled positions on common-term in an isolated X11 window (test demo)](pairs/2026-12-01T022510Z-33d9/run.lisp.evidence/2026-12-01T022510Z-33d9/1/2/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--demo-rgb-proof.png)

![Red, green and blue squares at the labelled positions on common-term in an isolated X11 window (test demo)](pairs/2026-12-01T022510Z-33d9/run.lisp.evidence/2026-12-01T022510Z-33d9/1/2/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--demo-rgb-blocks.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: the test could not take trustworthy pictures of the screen before and after the squares were drawn, so their colours were not checked
- Test *demo*: the test could not take trustworthy pictures of the screen before and after the squares were drawn, so their colours were not checked

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/opaque-rgb-placement/README.md)

<sub>`kitty-graphics-protocol/graphics/opaque-rgb-placement` · status draft · tests `kitty-graphics-protocol/graphics/opaque-rgb-placement#scored` ❔, `kitty-graphics-protocol/graphics/opaque-rgb-placement#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T022510Z-33d9`, primary cold run of a paired acquisition, recorded 2026-12-01T02:25:10Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f8b636303a457ab1696bf54fe943ba1363786484`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 93d6f4a9cdd9c4597344c6c58f6042efd8f39ef23236350e5e58e01c993377d5.
- Note from test `kitty-graphics-protocol/graphics/opaque-rgb-placement#scored`: RGB placement unobservable: RGB placement frames disagree in geometry, fiducials or final presentation
- Note from test `kitty-graphics-protocol/graphics/opaque-rgb-placement#demo`: RGB placement unobservable: RGB placement frames disagree in geometry, fiducials or final presentation
- Picture check for snapshot placement-checkpoint: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot placement-checkpoint: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-query-rgb-replies"></a>

## 🚫 Trying a tiny picture without keeping it

A program can send one red dot as a trial picture. The terminal should report that it understood the dot without keeping an image. Here replies are explicitly enabled.

**What you should see:** The picture trial is invisible. Expected reply and Observed reply should both identify the trial image and end in OK. The terminal is also asked to identify itself after the trial so a missing graphics reply cannot leave the program waiting indefinitely.

![Trying a tiny picture without keeping it on common-term in an isolated X11 window (test demo)](pairs/2026-11-25T034410Z-8ed2/run.lisp.evidence/2026-11-25T034410Z-8ed2/1/4/captures/kitty-graphics-protocol-graphics-query-rgb-replies--demo.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/query-rgb-replies/README.md)

<sub>`kitty-graphics-protocol/graphics/query-rgb-replies` · status verified · tests `kitty-graphics-protocol/graphics/query-rgb-replies#scored` 🚫, `kitty-graphics-protocol/graphics/query-rgb-replies#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T034410Z-8ed2`, primary cold run of a paired acquisition, recorded 2026-11-25T03:44:10Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
- Note from test `kitty-graphics-protocol/graphics/query-rgb-replies#scored`: no reply before the sentinel
- Note from test `kitty-graphics-protocol/graphics/query-rgb-replies#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix"></a>

## 🚫 Rejecting two conflicting picture identifiers

A picture request cannot name both an exact image and an image number. This trial deliberately supplies both and checks the standard error name, not the terminal-specific explanation.

**What you should see:** No picture should be drawn. Expected reply names EINVAL, and Observed reply should begin with the same identifier fields and EINVAL error name. Any explanation after the error name can differ or be absent.

![Rejecting two conflicting picture identifiers on common-term in an isolated X11 window (test demo)](pairs/2026-11-25T034410Z-8ed2/run.lisp.evidence/2026-11-25T034410Z-8ed2/1/6/captures/kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix--demo.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix/README.md)

<sub>`kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix` · status verified · tests `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#scored` 🚫, `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T034410Z-8ed2`, primary cold run of a paired acquisition, recorded 2026-11-25T03:44:10Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
- Note from test `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#scored`: no reply before the sentinel
- Note from test `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-query-does-not-store"></a>

## 🚫 A trial picture is not saved for later display

Trying a picture is different from saving it. After a successful trial, this program asks to display that same image; the terminal should say that there is no saved image.

**What you should see:** No picture should be drawn. The trial first receives OK. Expected reply then names ENOENT for the attempted display, and Observed reply should start with that same image, placement and error name.

![A trial picture is not saved for later display on common-term in an isolated X11 window (test demo)](pairs/2026-11-25T034410Z-8ed2/run.lisp.evidence/2026-11-25T034410Z-8ed2/1/8/captures/kitty-graphics-protocol-graphics-query-does-not-store--demo.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/query-does-not-store/README.md)

<sub>`kitty-graphics-protocol/graphics/query-does-not-store` · status verified · tests `kitty-graphics-protocol/graphics/query-does-not-store#scored` 🚫, `kitty-graphics-protocol/graphics/query-does-not-store#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T034410Z-8ed2`, primary cold run of a paired acquisition, recorded 2026-11-25T03:44:10Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
- Note from test `kitty-graphics-protocol/graphics/query-does-not-store#scored`: no reply before the sentinel
- Note from test `kitty-graphics-protocol/graphics/query-does-not-store#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-transmission-acknowledged"></a>

## 🚫 Saving a picture without asking to show it

Programs can upload a small picture now and display it later. This trial sends a two-by-two red picture using the save-only action and asks for an acknowledgement.

**What you should see:** Only the text labels should be visible; this is a save-only request, not a display request. Expected reply and Observed reply should identify the saved image and end in OK. This reply check does not prove that a picture can be drawn.

![Saving a picture without asking to show it on common-term in an isolated X11 window (test demo)](pairs/2026-11-25T034410Z-8ed2/run.lisp.evidence/2026-11-25T034410Z-8ed2/1/10/captures/kitty-graphics-protocol-graphics-transmission-acknowledged--demo.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/transmission-acknowledged/README.md)

<sub>`kitty-graphics-protocol/graphics/transmission-acknowledged` · status verified · tests `kitty-graphics-protocol/graphics/transmission-acknowledged#scored` 🚫, `kitty-graphics-protocol/graphics/transmission-acknowledged#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T034410Z-8ed2`, primary cold run of a paired acquisition, recorded 2026-11-25T03:44:10Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
- Note from test `kitty-graphics-protocol/graphics/transmission-acknowledged#scored`: no reply before the sentinel
- Note from test `kitty-graphics-protocol/graphics/transmission-acknowledged#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-placement-acknowledged"></a>

## 🚫 Acknowledging a request to show a saved red square

After saving a two-by-two red picture, the program asks to put it at a labelled location. The reply should name both the picture and this particular placement.

**What you should see:** A tiny red square should sit at row 12, column 10, immediately below the location label. Expected reply and Observed reply should end in OK and name the same image and placement. The scored claim here is the reply, not the square appearance.

![Acknowledging a request to show a saved red square on common-term in an isolated X11 window (test demo)](pairs/2026-11-25T034410Z-8ed2/run.lisp.evidence/2026-11-25T034410Z-8ed2/1/12/captures/kitty-graphics-protocol-graphics-placement-acknowledged--demo.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/placement-acknowledged/README.md)

<sub>`kitty-graphics-protocol/graphics/placement-acknowledged` · status verified · tests `kitty-graphics-protocol/graphics/placement-acknowledged#scored` 🚫, `kitty-graphics-protocol/graphics/placement-acknowledged#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T034410Z-8ed2`, primary cold run of a paired acquisition, recorded 2026-11-25T03:44:10Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
- Note from test `kitty-graphics-protocol/graphics/placement-acknowledged#scored`: no reply before the sentinel
- Note from test `kitty-graphics-protocol/graphics/placement-acknowledged#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-missing-image-enoent"></a>

## 🚫 Asking for a picture that was never saved

An application may accidentally request an image the terminal does not have. The terminal should report a missing image rather than pretend the display request succeeded.

**What you should see:** No picture should be drawn. Expected reply names ENOENT for the requested picture and placement, and Observed reply should begin with those same identifiers and error name. The explanation after the colon is not prescribed.

![Asking for a picture that was never saved on common-term in an isolated X11 window (test demo)](pairs/2026-11-25T034410Z-8ed2/run.lisp.evidence/2026-11-25T034410Z-8ed2/1/14/captures/kitty-graphics-protocol-graphics-missing-image-enoent--demo.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/missing-image-enoent/README.md)

<sub>`kitty-graphics-protocol/graphics/missing-image-enoent` · status verified · tests `kitty-graphics-protocol/graphics/missing-image-enoent#scored` 🚫, `kitty-graphics-protocol/graphics/missing-image-enoent#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T034410Z-8ed2`, primary cold run of a paired acquisition, recorded 2026-11-25T03:44:10Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
- Note from test `kitty-graphics-protocol/graphics/missing-image-enoent#scored`: no reply before the sentinel
- Note from test `kitty-graphics-protocol/graphics/missing-image-enoent#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-delete-frees-image"></a>

## 🚫 Removing a saved picture so it cannot be shown again

The program saves a red picture, then deletes its stored data, not just a visible placement. A later attempt to show it should report that the picture is missing.

**What you should see:** No picture should remain or appear. The upload first receives OK. After deletion, Expected reply names ENOENT for the display attempt, and Observed reply should begin with the same identifiers and error name.

![Removing a saved picture so it cannot be shown again on common-term in an isolated X11 window (test demo)](pairs/2026-11-25T034410Z-8ed2/run.lisp.evidence/2026-11-25T034410Z-8ed2/1/16/captures/kitty-graphics-protocol-graphics-delete-frees-image--demo.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/delete-frees-image/README.md)

<sub>`kitty-graphics-protocol/graphics/delete-frees-image` · status verified · tests `kitty-graphics-protocol/graphics/delete-frees-image#scored` 🚫, `kitty-graphics-protocol/graphics/delete-frees-image#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T034410Z-8ed2`, primary cold run of a paired acquisition, recorded 2026-11-25T03:44:10Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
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

The first row scores the behaviours measured in this cross-check. The (own) rows retain the counts but show no score or coverage percentage because the terminal declares no claim here.

### Measured set

Statuses counted: verified, verified-provisional, awaiting-reverification, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty-graphics-protocol | — (0/7, n<10) | 87.5% (7/8) | 8 | 0 | 0 | 0 | 7 | 1 | 0 | 0 |
| kitty-graphics-protocol (own) | — | — | 8 | 0 | 0 | 0 | 7 | 1 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty-graphics-protocol | — (0/7, n<10) | 100% (7/7) | 7 | 0 | 0 | 0 | 7 | 0 | 0 | 0 |
| kitty-graphics-protocol (own) | — | — | 7 | 0 | 0 | 0 | 7 | 0 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-12-01T022510Z-33d9`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?1;2c`
- secondary device attributes (DA2): `>1;10;0c`
- version (XTVERSION): `nerimux lispterm/nerimux-0.4.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level inferred from DA1 (not a declared claim): Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-25T034410Z-8ed2`: primary cold run of a paired acquisition · no level limit · 7 behaviours
- device attributes (DA1): `?1;2c`
- secondary device attributes (DA2): `>1;10;0c`
- version (XTVERSION): `nerimux lispterm/nerimux-0.4.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level inferred from DA1 (not a declared claim): Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.

</details>

### Known-gap ratchet

The ratchet compares recorded outcomes, not just terminal defects. An unobservable case can differ from its expected outcome because a prerequisite failed; a missing case was not in this selection. Neither is a measured change in terminal behaviour.

No mismatches.

Prerequisite-blocked: 0. These cases did not execute; they are neither passes nor measured terminal failures.
