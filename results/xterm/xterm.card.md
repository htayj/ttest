# How Native xterm in an isolated X11 window did against XTerm extensions (xterm-originated control functions, modes and protocols)

Native xterm running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

This run recorded outcomes for 16 behaviours: 16 pass.

<sub>ttest scorecard · terminal `xterm` 412 · standard `xterm`</sub>

Scope: declared claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Three numbers in xterm's model and version answer](#xterm-queries-da2-has-three-parameters) | A program can ask xterm which model it is imitating and which version it runs. |
| ✅ pass | [xterm's unit number is eight zeros](#xterm-queries-da3-uses-zero-unit-id) | A physical terminal can have a factory identification number. |
| ✅ pass | [Reporting a mouse press and release](#xterm-mouse-events-normal-reports-press-release) | The terminal is asked to report clicks, then the left button is pressed and released at column 4, row 2. |
| ✅ pass | [Finishing a mouse selection handshake](#xterm-mouse-events-highlight-handshake-completes) | The left button is held at column 4, row 2 over a line of text. |
| ✅ pass | [Reporting motion only while a button is held](#xterm-mouse-events-button-motion-requires-button) | A move without a button produces no input. |
| ✅ pass | [Reporting motion without a held button](#xterm-mouse-events-any-motion-reports-movement) | After positioning the pointer, the terminal is asked for all motion events. |
| ✅ pass | [Encoding a distant mouse column as UTF-8](#xterm-mouse-events-utf8-encodes-coordinates) | The window is widened to 120 columns. |
| ✅ pass | [Distinguishing mouse press from release](#xterm-mouse-events-sgr-encodes-press-release) | A left click at column 4, row 2 uses decimal coordinates. |
| ✅ pass | [Writing mouse coordinates as decimal numbers](#xterm-mouse-events-urxvt-encodes-coordinates) | A left click at column 4, row 2 produces decimal button values 32 for press and 35 for release, followed by the column and row. |
| ✅ pass | [Reporting mouse position in pixels](#xterm-mouse-events-sgr-pixel-uses-text-pixels) | The left button is clicked at pixel x=20, y=12 relative to the text area. |
| ✅ pass | [Reporting when the window loses and regains focus](#xterm-mouse-events-focus-reports-transitions) | With mouse tracking disabled and focus notifications enabled independently, moving focus away reports ESC \[ O and bringing it back reports ESC \[ I. |
| ✅ pass | [Spelling out Control-1](#xterm-modified-keys-encoding-modify-other-keys-level-one) | The program selects xterm keyboard level 1 and its usual report format. |
| ✅ pass | [Telling Control-Space apart from a zero byte](#xterm-modified-keys-encoding-modify-other-keys-level-two) | The program selects xterm keyboard level 2 and its usual report format. |
| ✅ pass | [Changing the spelling of Control-1](#xterm-modified-keys-encoding-format-other-keys-selects-csi-u) | The program selects xterm keyboard level 1 and its alternate report format. |
| ✅ pass | [Marking pasted text](#bracketed-paste-events-paste-wraps-when-enabled) | A real clipboard paste inserts two leading spaces, paste me, and two trailing spaces. |
| ✅ pass | [Leaving pasted text unmarked](#bracketed-paste-events-paste-unwrapped-when-disabled) | A real clipboard paste inserts two leading spaces, paste me, and two trailing spaces. |

<a id="xterm-queries-da2-has-three-parameters"></a>

## ✅ Three numbers in xterm's model and version answer

A program can ask xterm which model it is imitating and which version it runs. xterm's answer contains three numbers. This checks the number of fields, not whether the model number proves that every feature of that model works.

**What you should see:** The page asks for model and version information. Expected shows ESC \[ &gt; followed by three numbers separated by semicolons and a final c. Observed shows the actual coded reply on row 7. The numbers may differ from the labels, but there must be exactly three.

![Three numbers in xterm's model and version answer on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/3/captures/xterm-queries-da2-has-three-parameters--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm/queries/da2-has-three-parameters/README.md)

<sub>`xterm/queries/da2-has-three-parameters` · status verified · tests `xterm/queries/da2-has-three-parameters#omitted` ✅, `xterm/queries/da2-has-three-parameters#zero` ✅, `xterm/queries/da2-has-three-parameters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-queries-da3-uses-zero-unit-id"></a>

## ✅ xterm's unit number is eight zeros

A physical terminal can have a factory identification number. xterm does not invent a unique serial number for this question: it answers with eight zeros. Programs must not use that answer to distinguish xterm windows.

**What you should see:** Expected shows ESC P ! | followed by eight zeros and ESC backslash. Observed on row 7 should show the same coded answer. A different unit number or no answer does not match xterm's documented policy.

![xterm's unit number is eight zeros on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/6/captures/xterm-queries-da3-uses-zero-unit-id--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm/queries/da3-uses-zero-unit-id/README.md)

<sub>`xterm/queries/da3-uses-zero-unit-id` · status verified · tests `xterm/queries/da3-uses-zero-unit-id#omitted` ✅, `xterm/queries/da3-uses-zero-unit-id#zero` ✅, `xterm/queries/da3-uses-zero-unit-id#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-normal-reports-press-release"></a>

## ✅ Reporting a mouse press and release

The terminal is asked to report clicks, then the left button is pressed and released at column 4, row 2. Two reports identify the press and release at that cell.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting a mouse press and release on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/22/captures/xterm-mouse-events-normal-reports-press-release--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/normal-reports-press-release/README.md)

<sub>`xterm-mouse/events/normal-reports-press-release` · status verified · tests `xterm-mouse/events/normal-reports-press-release#scored` ✅, `xterm-mouse/events/normal-reports-press-release#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-highlight-handshake-completes"></a>

## ✅ Finishing a mouse selection handshake

The left button is held at column 4, row 2 over a line of text. After its press report, the program supplies the allowed selection rows and starting point, then drags to column 6 before release. The final short selection report identifies column 6, row 2.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Finishing a mouse selection handshake on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/24/captures/xterm-mouse-events-highlight-handshake-completes--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/highlight-handshake-completes/README.md)

<sub>`xterm-mouse/events/highlight-handshake-completes` · status verified · tests `xterm-mouse/events/highlight-handshake-completes#scored` ✅, `xterm-mouse/events/highlight-handshake-completes#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-button-motion-requires-button"></a>

## ✅ Reporting motion only while a button is held

A move without a button produces no input. Holding the left button while moving one cell right produces a press, a motion report, and a release. The pointer is positioned before reporting is enabled.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting motion only while a button is held on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/26/captures/xterm-mouse-events-button-motion-requires-button--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/button-motion-requires-button/README.md)

<sub>`xterm-mouse/events/button-motion-requires-button` · status verified · tests `xterm-mouse/events/button-motion-requires-button#scored` ✅, `xterm-mouse/events/button-motion-requires-button#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-any-motion-reports-movement"></a>

## ✅ Reporting motion without a held button

After positioning the pointer, the terminal is asked for all motion events. Moving one cell right with no button held reports the new cell, column 5, row 2.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting motion without a held button on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/28/captures/xterm-mouse-events-any-motion-reports-movement--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/any-motion-reports-movement/README.md)

<sub>`xterm-mouse/events/any-motion-reports-movement` · status verified · tests `xterm-mouse/events/any-motion-reports-movement#scored` ✅, `xterm-mouse/events/any-motion-reports-movement#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-utf8-encodes-coordinates"></a>

## ✅ Encoding a distant mouse column as UTF-8

The window is widened to 120 columns. Clicking column 100, row 2 reports its column plus 32 as the two UTF-8 bytes 0xC2 0x84, for both press and release.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Encoding a distant mouse column as UTF-8 on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/30/captures/xterm-mouse-events-utf8-encodes-coordinates--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/utf8-encodes-coordinates/README.md)

<sub>`xterm-mouse/events/utf8-encodes-coordinates` · status verified · tests `xterm-mouse/events/utf8-encodes-coordinates#scored` ✅, `xterm-mouse/events/utf8-encodes-coordinates#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-sgr-encodes-press-release"></a>

## ✅ Distinguishing mouse press from release

A left click at column 4, row 2 uses decimal coordinates. The press ends with uppercase M and the release with lowercase m, both identifying the left button as zero.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Distinguishing mouse press from release on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/32/captures/xterm-mouse-events-sgr-encodes-press-release--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/sgr-encodes-press-release/README.md)

<sub>`xterm-mouse/events/sgr-encodes-press-release` · status verified · tests `xterm-mouse/events/sgr-encodes-press-release#scored` ✅, `xterm-mouse/events/sgr-encodes-press-release#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-urxvt-encodes-coordinates"></a>

## ✅ Writing mouse coordinates as decimal numbers

A left click at column 4, row 2 produces decimal button values 32 for press and 35 for release, followed by the column and row. This spelling originated in rxvt-unicode; xterm is an adoption cross-check.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Writing mouse coordinates as decimal numbers on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/34/captures/xterm-mouse-events-urxvt-encodes-coordinates--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/urxvt-encodes-coordinates/README.md)

<sub>`xterm-mouse/events/urxvt-encodes-coordinates` · status verified · tests `xterm-mouse/events/urxvt-encodes-coordinates#scored` ✅, `xterm-mouse/events/urxvt-encodes-coordinates#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-sgr-pixel-uses-text-pixels"></a>

## ✅ Reporting mouse position in pixels

The left button is clicked at pixel x=20, y=12 relative to the text area. The reports use one-based pixel coordinates 21 and 13, rather than character cell positions.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting mouse position in pixels on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/36/captures/xterm-mouse-events-sgr-pixel-uses-text-pixels--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/sgr-pixel-uses-text-pixels/README.md)

<sub>`xterm-mouse/events/sgr-pixel-uses-text-pixels` · status verified · tests `xterm-mouse/events/sgr-pixel-uses-text-pixels#scored` ✅, `xterm-mouse/events/sgr-pixel-uses-text-pixels#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-focus-reports-transitions"></a>

## ✅ Reporting when the window loses and regains focus

With mouse tracking disabled and focus notifications enabled independently, moving focus away reports ESC \[ O and bringing it back reports ESC \[ I.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting when the window loses and regains focus on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/38/captures/xterm-mouse-events-focus-reports-transitions--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/focus-reports-transitions/README.md)

<sub>`xterm-mouse/events/focus-reports-transitions` · status verified · tests `xterm-mouse/events/focus-reports-transitions#scored` ✅, `xterm-mouse/events/focus-reports-transitions#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-modified-keys-encoding-modify-other-keys-level-one"></a>

## ✅ Spelling out Control-1

The program selects xterm keyboard level 1 and its usual report format. Holding Control while tapping 1 sends a report containing 49 for the digit and 5 for Control. Holding Control while tapping Space still sends its familiar invisible zero byte, shown as 0x00. The two comparisons demonstrate which combinations level 1 changes. This is xterm modifyOtherKeys, not the kitty keyboard protocol.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Spelling out Control-1 on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/52/captures/xterm-modified-keys-encoding-modify-other-keys-level-one--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-modified-keys/encoding/modify-other-keys-level-one/README.md)

<sub>`xterm-modified-keys/encoding/modify-other-keys-level-one` · status verified · tests `xterm-modified-keys/encoding/modify-other-keys-level-one#scored` ✅, `xterm-modified-keys/encoding/modify-other-keys-level-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-modified-keys-encoding-modify-other-keys-level-two"></a>

## ✅ Telling Control-Space apart from a zero byte

The program selects xterm keyboard level 2 and its usual report format. Holding Control while tapping Space now sends a report containing 32 for Space and 5 for Control, instead of its usual invisible zero byte. The screen compares that report with the bytes actually received. This is xterm modifyOtherKeys, not the kitty keyboard protocol.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Telling Control-Space apart from a zero byte on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/54/captures/xterm-modified-keys-encoding-modify-other-keys-level-two--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-modified-keys/encoding/modify-other-keys-level-two/README.md)

<sub>`xterm-modified-keys/encoding/modify-other-keys-level-two` · status verified · tests `xterm-modified-keys/encoding/modify-other-keys-level-two#scored` ✅, `xterm-modified-keys/encoding/modify-other-keys-level-two#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-modified-keys-encoding-format-other-keys-selects-csi-u"></a>

## ✅ Changing the spelling of Control-1

The program selects xterm keyboard level 1 and its alternate report format. Holding Control while tapping 1 sends a report containing 49 for the digit, then 5 for Control, ending in lowercase u. The screen compares that spelling with the bytes actually received. This is xterm formatOtherKeys, not the kitty keyboard protocol.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Changing the spelling of Control-1 on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/56/captures/xterm-modified-keys-encoding-format-other-keys-selects-csi-u--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-modified-keys/encoding/format-other-keys-selects-csi-u/README.md)

<sub>`xterm-modified-keys/encoding/format-other-keys-selects-csi-u` · status verified · tests `xterm-modified-keys/encoding/format-other-keys-selects-csi-u#scored` ✅, `xterm-modified-keys/encoding/format-other-keys-selects-csi-u#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="bracketed-paste-events-paste-wraps-when-enabled"></a>

## ✅ Marking pasted text

A real clipboard paste inserts two leading spaces, paste me, and two trailing spaces. Paste mode adds an opening and closing marker around that exact interior.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Marking pasted text on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/63/captures/bracketed-paste-events-paste-wraps-when-enabled--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/bracketed-paste/events/paste-wraps-when-enabled/README.md)

<sub>`bracketed-paste/events/paste-wraps-when-enabled` · status verified · tests `bracketed-paste/events/paste-wraps-when-enabled#scored` ✅, `bracketed-paste/events/paste-wraps-when-enabled#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="bracketed-paste-events-paste-unwrapped-when-disabled"></a>

## ✅ Leaving pasted text unmarked

A real clipboard paste inserts two leading spaces, paste me, and two trailing spaces. With paste mode off, only that exact interior is sent, without markers.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Leaving pasted text unmarked on Native xterm in an isolated X11 window (test demo)](pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/65/captures/bracketed-paste-events-paste-unwrapped-when-disabled--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/bracketed-paste/events/paste-unwrapped-when-disabled/README.md)

<sub>`bracketed-paste/events/paste-unwrapped-when-disabled` · status verified · tests `bracketed-paste/events/paste-unwrapped-when-disabled#scored` ✅, `bracketed-paste/events/paste-unwrapped-when-disabled#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

## The numbers

**Det-score** is the share of behaviours with a definite answer that passed: passes divided by passes, failures, documented deviations and missing required features. It shows as — when fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead.

**Coverage** is the share of the behaviours that apply to this terminal whose outcome could be determined at all; the rest could not be observed or the test hit an error.

The **headline set** counts only behaviours whose sources have been checked and verified; the **provisional set** also counts behaviours still being verified, so it is less certain. Neither set counts behaviours awaiting re-verification.

Each table has one row for the whole standard and one row per standard its behaviours come from; *(own)* marks the behaviours that standard defines itself or changes for this one, and another standard appears only when it contributes behaviours to that set. The columns count behaviours: *n* in the set, then *pass*, *fail*, *dev* (deviates in a documented way), *unsup* (a required feature is missing), *unobs* (could not be observed), *n/a* (does not apply to this terminal) and *err* (the test could not run).

The **probe** records what the terminal said about itself when asked (its device attributes, version and screen size); it is reported, never scored.

### Headline set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm | 100% (16/16) | 100% (16/16) | 16 | 16 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm (own) | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-mouse (own) | — (9/9, n<10) | 100% (9/9) | 9 | 9 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-modified-keys (own) | — (3/3, n<10) | 100% (3/3) | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 |
| bracketed-paste (own) | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |

### Provisional set

Statuses counted: verified, verified-provisional, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm | 100% (16/16) | 100% (16/16) | 16 | 16 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm (own) | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-mouse (own) | — (9/9, n<10) | 100% (9/9) | 9 | 9 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-modified-keys (own) | — (3/3, n<10) | 100% (3/3) | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 |
| bracketed-paste (own) | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |

### Probe

| | |
|---|---|
| device attributes (DA1) | `?64;1;2;6;9;15;16;17;18;21;22;28;29c` |
| secondary device attributes (DA2) | `>41;412;0c` |
| version (XTVERSION) | `XTerm(412)` |
| screen size | 24 rows × 80 columns, found by asking the window size |
| DEC level claimed on the wire | Level 4 |
| mode report (DECRQM) | `:answered` |
| setting report (DECRQSS) | `:answered` |
| cursor and tab-stop report (DECRQPSR) | `:answered` |
| xterm policy (OSC 60/61) | `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))` |
| screen checksum (DECRQCRA) | `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)` |

<details><summary>About this capture</summary>

- Run `2026-11-20T233707Z-879c`, primary cold run of a paired acquisition, recorded 2026-11-20T23:37:07Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b576645924dfc688bca4e8dbf22de804fa25bfd6995166b4507341728ebb1f9c.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.

<sub>Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.</sub>

### Known-gap ratchet

The ratchet compares recorded outcomes, not just terminal defects. An unobservable case can differ from its expected outcome because a prerequisite failed; a missing case was not in this selection. Neither is a measured change in terminal behaviour.

| test | expected | got |
|---|---|---|
| `xterm/modes/xtsave-xtrestore-private-modes#restores-set` | pass | missing |
| `xterm/modes/xtsave-xtrestore-private-modes#restores-reset` | pass | missing |
| `xterm/modes/xtsave-xtrestore-private-modes#demo` | pass | missing |
| `xterm/queries/xtsmgraphics-answers-in-same-form#colour-registers` | pass | missing |
| `xterm/queries/xtsmgraphics-answers-in-same-form#sixel-geometry` | pass | missing |
| `xterm/queries/xtsmgraphics-answers-in-same-form#demo` | pass | missing |
| `xterm/queries/xtqallowed-lists-allowed-features#allowed` | pass | missing |
| `xterm/queries/xtqallowed-lists-allowed-features#disallowed` | pass | missing |
| `xterm/queries/xtqallowed-lists-allowed-features#demo` | pass | missing |
| `xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes#push-all` | pass | missing |
| `xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes#push-underline-only` | pass | missing |
| `xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes#demo` | pass | missing |
| `xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line#back-across-wrap` | pass | missing |
| `xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line#demo` | pass | missing |
| `xterm-mouse/modes/mouse-tracking-modes-are-stored#button-tracking` | pass | missing |
| `xterm-mouse/modes/mouse-tracking-modes-are-stored#button-motion` | pass | missing |
| `xterm-mouse/modes/mouse-tracking-modes-are-stored#any-motion` | pass | missing |
| `xterm-mouse/modes/mouse-tracking-modes-are-stored#demo` | pass | missing |
| `xterm-mouse/modes/mouse-protocols-are-mutually-exclusive#button-then-motion` | pass | missing |
| `xterm-mouse/modes/mouse-protocols-are-mutually-exclusive#motion-then-any` | pass | missing |
| `xterm-mouse/modes/mouse-protocols-are-mutually-exclusive#demo` | pass | missing |
| `xterm-mouse/modes/mouse-encodings-are-mutually-exclusive#sgr-stored` | pass | missing |
| `xterm-mouse/modes/mouse-encodings-are-mutually-exclusive#urxvt-replaces-sgr` | pass | missing |
| `xterm-mouse/modes/mouse-encodings-are-mutually-exclusive#demo` | pass | missing |
| `xterm-mouse/modes/focus-event-mode-is-stored#stored` | pass | missing |
| `xterm-mouse/modes/focus-event-mode-is-stored#demo` | pass | missing |
| `xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys#set-and-query` | pass | missing |
| `xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys#reset-to-initial` | pass | missing |
| `xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys#demo` | pass | missing |
| `xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss#reported` | pass | missing |
| `xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss#demo` | pass | missing |
| `bracketed-paste/modes/bracketed-paste-mode-is-stored#stored` | pass | missing |
| `bracketed-paste/modes/bracketed-paste-mode-is-stored#demo` | pass | missing |
| `osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection#clipboard` | pass | missing |
| `osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection#primary` | pass | missing |
| `osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection#demo` | pass | missing |
| `xterm-color-control/colour/osc-four-reports-palette-colour#colour-one` | pass | missing |
| `xterm-color-control/colour/osc-four-reports-palette-colour#bel-terminator` | pass | missing |
| `xterm-color-control/colour/osc-four-reports-palette-colour#colour-two-hundred` | pass | missing |
| `xterm-color-control/colour/osc-four-reports-palette-colour#demo` | pass | missing |
| `xterm-color-control/colour/osc-four-sets-palette-colour#hash-form` | pass | missing |
| `xterm-color-control/colour/osc-four-sets-palette-colour#rgb-form` | pass | missing |
| `xterm-color-control/colour/osc-four-sets-palette-colour#demo` | pass | missing |
| `xterm-color-control/colour/osc-ten-eleven-set-default-colours#foreground` | pass | missing |
| `xterm-color-control/colour/osc-ten-eleven-set-default-colours#background` | pass | missing |
| `xterm-color-control/colour/osc-ten-eleven-set-default-colours#demo` | pass | missing |
| `xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour#indexed-foreground` | pass | missing |
| `xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour#indexed-background` | pass | missing |
| `xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour#demo` | pass | missing |
| `xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour#direct-foreground` | pass | missing |
| `xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour#direct-background` | pass | missing |
| `xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour#demo` | pass | missing |
| `xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours#indexed-colon` | pass | missing |
| `xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours#direct-empty-colour-space` | pass | missing |
| `xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours#direct-colour-space-zero` | pass | missing |
| `xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours#demo` | pass | missing |
| `xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor#cursor-returns` | pass | missing |
| `xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor#demo` | pass | missing |
| `xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry#stale-text-cleared` | pass | missing |
| `xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry#demo` | pass | missing |
| `xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit#contents-return` | pass | missing |
| `xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit#mode-reported` | pass | missing |
| `xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit#demo` | pass | missing |
| `xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit#left-empty` | pass | missing |
| `xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit#demo` | pass | missing |
| `xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor#cursor-returns` | pass | missing |
| `xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor#demo` | pass | missing |
| `xterm-title/title/osc-two-sets-window-title#reported` | pass | missing |
| `xterm-title/title/osc-two-sets-window-title#demo` | pass | missing |
| `xterm-title/title/osc-zero-sets-title-and-icon-label#icon-label` | pass | missing |
| `xterm-title/title/osc-zero-sets-title-and-icon-label#window-title` | pass | missing |
| `xterm-title/title/osc-zero-sets-title-and-icon-label#demo` | pass | missing |
| `xterm-title/title/title-stack-push-and-pop#pop-restores` | pass | missing |
| `xterm-title/title/title-stack-push-and-pop#demo` | pass | missing |
| `xterm-title/title/xtsmtitle-reports-title-in-hexadecimal#hex-report` | pass | missing |
| `xterm-title/title/xtsmtitle-reports-title-in-hexadecimal#status-report` | pass | missing |
| `xterm-title/title/xtsmtitle-reports-title-in-hexadecimal#demo` | pass | missing |
| `xterm-queries/checksum/xtchecksum-bit-one-stops-negation#plain-total` | pass | missing |
| `xterm-queries/checksum/xtchecksum-bit-one-stops-negation#demo` | pass | missing |
| `xterm-queries/queries/xtversion-reports-name-and-version#no-parameter` | pass | missing |
| `xterm-queries/queries/xtversion-reports-name-and-version#zero-parameter` | pass | missing |
| `xterm-queries/queries/xtversion-reports-name-and-version#demo` | pass | missing |
| `xterm-queries/queries/xtgettcap-answers-known-capability#colours` | pass | missing |
| `xterm-queries/queries/xtgettcap-answers-known-capability#terminal-name` | pass | missing |
| `xterm-queries/queries/xtgettcap-answers-known-capability#demo` | pass | missing |
| `xterm-queries/queries/xtgettcap-rejects-unknown-capability#unknown-name` | pass | missing |
| `xterm-queries/queries/xtgettcap-rejects-unknown-capability#demo` | pass | missing |
| `xterm-queries/queries/xtreportsgr-reports-common-attributes#shared-attributes` | pass | missing |
| `xterm-queries/queries/xtreportsgr-reports-common-attributes#nothing-in-common` | pass | missing |
| `xterm-queries/queries/xtreportsgr-reports-common-attributes#demo` | pass | missing |
| `xterm-winops/winops/xtwinops-18-reports-text-area-in-characters#size` | pass | missing |
| `xterm-winops/winops/xtwinops-18-reports-text-area-in-characters#demo` | pass | missing |
| `xterm-winops/winops/xtwinops-19-reports-screen-in-characters#reply-form` | pass | missing |
| `xterm-winops/winops/xtwinops-19-reports-screen-in-characters#demo` | pass | missing |
| `xterm-winops/winops/xtwinops-14-16-report-pixel-sizes#text-area` | pass | missing |
| `xterm-winops/winops/xtwinops-14-16-report-pixel-sizes#character-cell` | pass | missing |
| `xterm-winops/winops/xtwinops-14-16-report-pixel-sizes#demo` | pass | missing |
| `xterm-winops/winops/xtwinops-11-reports-window-state#open-window` | pass | missing |
| `xterm-winops/winops/xtwinops-11-reports-window-state#demo` | pass | missing |
| `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics` | pass | missing |
| `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again` | pass | missing |
| `ecma-35/designation/scs-into-g0-takes-effect-at-once#demo` | pass | missing |
| `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so` | pass | missing |
| `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so` | pass | missing |
| `ecma-35/designation/scs-into-g1-waits-for-shift-out#demo` | pass | missing |
| `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si` | pass | missing |
| `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts` | pass | missing |
| `ecma-35/designation/locking-shifts-invoke-g0-and-g1#demo` | pass | missing |
| `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts` | pass | missing |
| `ecma-35/designation/designation-survives-locking-shifts#until-redesignated` | pass | missing |
| `ecma-35/designation/designation-survives-locking-shifts#demo` | pass | missing |
| `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored` | pass | missing |
| `ecma-35/invocation/ls2-invokes-g2-until-shift-in#demo` | pass | missing |
| `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored` | pass | missing |
| `ecma-35/invocation/ss2-invokes-g2-for-one-character#demo` | pass | missing |
| `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored` | pass | missing |
| `ecma-35/invocation/ls3-invokes-g3-until-shift-in#demo` | pass | missing |
| `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored` | pass | missing |
| `ecma-35/invocation/ss3-invokes-g3-for-one-character#demo` | pass | missing |
| `ecma-48/reports/cpr-reply#answered` | pass | missing |
| `ecma-48/reports/cpr-reply#home-is-one-one` | pass | missing |
| `ecma-48/reports/cpr-reply#reports-position` | pass | missing |
| `ecma-48/reports/cpr-reply#demo` | pass | missing |
| `ecma-48/cursor/cup#positions` | pass | missing |
| `ecma-48/cursor/cup#demo` | pass | missing |
| `ecma-48/cursor/cup-default-parameters#no-parameters` | pass | missing |
| `ecma-48/cursor/cup-default-parameters#empty-line` | pass | missing |
| `ecma-48/cursor/cup-default-parameters#empty-column` | pass | missing |
| `ecma-48/cursor/cup-default-parameters#trailing-column-omitted` | pass | missing |
| `ecma-48/cursor/cup-default-parameters#demo` | pass | missing |
| `ecma-48/sgr/sgr-one-selects-bold#sets-bold` | pass | missing |
| `ecma-48/sgr/sgr-one-selects-bold#demo` | pass | missing |
| `ecma-48/sgr/sgr-four-selects-underline#sets-underline` | pass | missing |
| `ecma-48/sgr/sgr-four-selects-underline#demo` | pass | missing |
| `ecma-48/sgr/sgr-five-selects-blink#sets-blink` | pass | missing |
| `ecma-48/sgr/sgr-five-selects-blink#demo` | pass | missing |
| `ecma-48/sgr/sgr-seven-selects-negative-image#sets-negative-image` | pass | missing |
| `ecma-48/sgr/sgr-seven-selects-negative-image#demo` | pass | missing |
| `ecma-48/sgr/sgr-zero-cancels-all-renditions#zero-parameter` | pass | missing |
| `ecma-48/sgr/sgr-zero-cancels-all-renditions#no-parameter` | pass | missing |
| `ecma-48/sgr/sgr-zero-cancels-all-renditions#demo` | pass | missing |
| `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-22` | pass | missing |
| `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-24` | pass | missing |
| `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-25` | pass | missing |
| `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-27` | pass | missing |
| `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#demo` | pass | missing |

Prerequisite-blocked: 0. These cases did not execute; they are neither passes nor measured terminal failures.
