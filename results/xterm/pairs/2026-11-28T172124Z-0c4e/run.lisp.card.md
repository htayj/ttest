# How Native xterm in an isolated X11 window did against xterm, the terminal (default VT420 personality plus its own extensions)

Native xterm running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

This run recorded outcomes for 19 behaviours: 19 pass.

<sub>ttest scorecard · terminal `xterm` 412 · standard `xterm-terminal`</sub>

Scope: cross-check only; this terminal does not declare this claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ✅ pass | [Jumping past the edge of the screen stops at the edge](#dec-vt100-cursor-cup-clamps-to-screen) | If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. |
| ✅ pass | [With wrapping off, the last column is overwritten](#dec-vt100-wrap-decawm-reset-overwrites-last-column) | With automatic wrapping switched off, text that runs past the right edge does not continue on the next line: each further character replaces the one in the last column. |
| ✅ pass | [Three numbers in xterm's model and version answer](#xterm-queries-da2-has-three-parameters) | A program can ask xterm which model it is imitating and which version it runs. |
| ✅ pass | [xterm's unit number is eight zeros](#xterm-queries-da3-uses-zero-unit-id) | A physical terminal can have a factory identification number. |
| ✅ pass | [Saving terminal settings and putting them back later](#xterm-modes-xtsave-xtrestore-private-modes) | A program can save the current value of particular terminal settings, change them for its own needs, and put the saved values back when it is done, without knowing what they were. |
| ✅ pass | [Asking how many colours are available for pictures](#xterm-queries-xtsmgraphics-answers-in-same-form) | Terminals that can show pictures inside the text keep a set of colour slots for them. |
| ✅ pass | [Asking which risky features the user has allowed](#xterm-queries-xtqallowed-lists-allowed-features) | Some terminal features, such as reading the clipboard or the window title, can be misused, so users can switch them off. |
| ✅ pass | [Saving the text style and getting it back later](#xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes) | A program can save the current text style, such as bold or underlined, change it to write something, and then return to exactly the style it had, without having to remember what that style was. |
| ✅ pass | [Backspacing from the start of a line into the line above](#xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line) | When a long command wraps onto a second line, deleting characters with backspace must be able to go back up into the first line. |
| ✅ pass | [Reporting a mouse press and release](#xterm-mouse-events-normal-reports-press-release) | The terminal is asked to report clicks, then the left button is pressed and released at column 4, row 2. |
| ✅ pass | [Finishing a mouse selection handshake](#xterm-mouse-events-highlight-handshake-completes) | The left button is held at column 4, row 2 over a line of text. |
| ✅ pass | [Reporting motion only while a button is held](#xterm-mouse-events-button-motion-requires-button) | A move without a button produces no input. |
| ✅ pass | [Reporting motion without a held button](#xterm-mouse-events-any-motion-reports-movement) | After positioning the pointer, the terminal is asked for all motion events. |
| ✅ pass | [Encoding a distant mouse column as UTF-8](#xterm-mouse-events-utf8-encodes-coordinates) | The window is widened to 120 columns. |
| ✅ pass | [Distinguishing mouse press from release](#xterm-mouse-events-sgr-encodes-press-release) | A left click at column 4, row 2 uses decimal coordinates. |
| ✅ pass | [Writing mouse coordinates as decimal numbers](#xterm-mouse-events-urxvt-encodes-coordinates) | A left click at column 4, row 2 produces decimal button values 32 for press and 35 for release, followed by the column and row. |
| ✅ pass | [Reporting mouse position in pixels](#xterm-mouse-events-sgr-pixel-uses-text-pixels) | The left button is clicked at pixel x=20, y=12 relative to the text area. |
| ✅ pass | [Reporting when the window loses and regains focus](#xterm-mouse-events-focus-reports-transitions) | With mouse tracking disabled and focus notifications enabled independently, moving focus away reports ESC \[ O and bringing it back reports ESC \[ I. |

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T172124Z-0c4e/1/4/captures/ecma-48-reports-cpr-reply--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T172124Z-0c4e`, whole run, recorded 2026-11-28T17:21:24Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-clamps-to-screen"></a>

## ✅ Jumping past the edge of the screen stops at the edge

If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. Programs rely on this to find the size of the screen: they jump to row 999, column 999 and ask where the cursor ended up.

**What you should see:** The title stays on the top row, the letter R sits in the top-right corner, B in the bottom-left corner and C in the bottom-right corner, with the cursor on C; a legend below the title says where each letter belongs. When a jump past the edge is ignored or wraps around, its letter appears somewhere else; when the screen scrolls, the title and the legend move up or disappear.

![Jumping past the edge of the screen stops at the edge on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T172124Z-0c4e/1/8/captures/dec-vt100-cursor-cup-clamps-to-screen--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-clamps-to-screen/README.md)

<sub>`dec-vt100/cursor/cup-clamps-to-screen` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-clamps-to-screen#row-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#col-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#both-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T172124Z-0c4e`, whole run, recorded 2026-11-28T17:21:24Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#row-overflow`: (:route :checksum)
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#both-overflow`: (:route :checksum)
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#demo`: (:route :checksum)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-decawm-reset-overwrites-last-column"></a>

## ✅ With wrapping off, the last column is overwritten

With automatic wrapping switched off, text that runs past the right edge does not continue on the next line: each further character replaces the one in the last column. Programs switch wrapping off to write a long line without disturbing the rows below it.

**What you should see:** Row 5 ends with the letter Z in the last column: "XYZ" was written starting in that column with wrapping off, so Y replaced X and Z replaced Y. Row 6 starts with a dot that nothing covers. When the terminal wraps anyway, Y and Z appear at the start of row 6.

![With wrapping off, the last column is overwritten on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T172124Z-0c4e/1/11/captures/dec-vt100-wrap-decawm-reset-overwrites-last-column--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/wrap/decawm-reset-overwrites-last-column/README.md)

<sub>`dec-vt100/wrap/decawm-reset-overwrites-last-column` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/decawm-reset-overwrites-last-column#overwrites` ✅, `dec-vt100/wrap/decawm-reset-overwrites-last-column#long-line` ✅, `dec-vt100/wrap/decawm-reset-overwrites-last-column#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T172124Z-0c4e`, whole run, recorded 2026-11-28T17:21:24Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Note from test `dec-vt100/wrap/decawm-reset-overwrites-last-column#overwrites`: (:route :checksum)
- Note from test `dec-vt100/wrap/decawm-reset-overwrites-last-column#demo`: (:route :checksum)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-queries-da2-has-three-parameters"></a>

## ✅ Three numbers in xterm's model and version answer

A program can ask xterm which model it is imitating and which version it runs. xterm's answer contains three numbers. This checks the number of fields, not whether the model number proves that every feature of that model works.

**What you should see:** The page asks for model and version information. Expected shows ESC \[ &gt; followed by three numbers separated by semicolons and a final c. Observed shows the actual coded reply on row 7. The numbers may differ from the labels, but there must be exactly three.

![Three numbers in xterm's model and version answer on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T172124Z-0c4e/1/14/captures/xterm-queries-da2-has-three-parameters--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm/queries/da2-has-three-parameters/README.md)

<sub>`xterm/queries/da2-has-three-parameters` · status verified · tests `xterm/queries/da2-has-three-parameters#omitted` ✅, `xterm/queries/da2-has-three-parameters#zero` ✅, `xterm/queries/da2-has-three-parameters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T172124Z-0c4e`, whole run, recorded 2026-11-28T17:21:24Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-queries-da3-uses-zero-unit-id"></a>

## ✅ xterm's unit number is eight zeros

A physical terminal can have a factory identification number. xterm does not invent a unique serial number for this question: it answers with eight zeros. Programs must not use that answer to distinguish xterm windows.

**What you should see:** Expected shows ESC P ! | followed by eight zeros and ESC backslash. Observed on row 7 should show the same coded answer. A different unit number or no answer does not match xterm's documented policy.

![xterm's unit number is eight zeros on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T172124Z-0c4e/1/17/captures/xterm-queries-da3-uses-zero-unit-id--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm/queries/da3-uses-zero-unit-id/README.md)

<sub>`xterm/queries/da3-uses-zero-unit-id` · status verified · tests `xterm/queries/da3-uses-zero-unit-id#omitted` ✅, `xterm/queries/da3-uses-zero-unit-id#zero` ✅, `xterm/queries/da3-uses-zero-unit-id#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T172124Z-0c4e`, whole run, recorded 2026-11-28T17:21:24Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-modes-xtsave-xtrestore-private-modes"></a>

## ✅ Saving terminal settings and putting them back later

A program can save the current value of particular terminal settings, change them for its own needs, and put the saved values back when it is done, without knowing what they were. For example, a program can save whether lines wrap at the right edge, switch wrapping off while it draws, and restore it afterwards.

**What you should see:** Wrapping at the right edge (setting 7) was on; it was saved, switched off and then restored. Asked afterwards, the terminal must answer "DECRQM says ?7 is set (1)" on the line "Terminal answered:", like the line "Correct answer:" above it. "reset (2)" means the saved value was not put back.

![Saving terminal settings and putting them back later on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T172124Z-0c4e/1/20/captures/xterm-modes-xtsave-xtrestore-private-modes--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm/modes/xtsave-xtrestore-private-modes/README.md)

<sub>`xterm/modes/xtsave-xtrestore-private-modes` · status Awaiting re-verification (recorded: verified) · tests `xterm/modes/xtsave-xtrestore-private-modes#restores-set` ✅, `xterm/modes/xtsave-xtrestore-private-modes#restores-reset` ✅, `xterm/modes/xtsave-xtrestore-private-modes#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T172124Z-0c4e`, whole run, recorded 2026-11-28T17:21:24Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-queries-xtsmgraphics-answers-in-same-form"></a>

## ✅ Asking how many colours are available for pictures

Terminals that can show pictures inside the text keep a set of colour slots for them. A program that wants to draw a picture can ask how many slots there are, or whether pictures are available at all, and a terminal that supports this question answers either way. A terminal with picture support built in but switched off still answers that pictures are unavailable.

**What you should see:** The terminal was asked how many colour slots it has for pictures. The line "Terminal answered:" must have the form of the line "Correct answer:" above it: ESC \[ ? 1 ;, a status number, and possibly ; and the number of slots, then S. Status 0 means success; xterm set up as a VT420, which has no picture support, answers ESC \[ ? 1 ; 3 S, status 3 meaning "not available". "(no answer)" means the terminal ignored the question.

![Asking how many colours are available for pictures on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T172124Z-0c4e/1/23/captures/xterm-queries-xtsmgraphics-answers-in-same-form--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm/queries/xtsmgraphics-answers-in-same-form/README.md)

<sub>`xterm/queries/xtsmgraphics-answers-in-same-form` · status Awaiting re-verification (recorded: verified) · tests `xterm/queries/xtsmgraphics-answers-in-same-form#colour-registers` ✅, `xterm/queries/xtsmgraphics-answers-in-same-form#sixel-geometry` ✅, `xterm/queries/xtsmgraphics-answers-in-same-form#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T172124Z-0c4e`, whole run, recorded 2026-11-28T17:21:24Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-queries-xtqallowed-lists-allowed-features"></a>

## ✅ Asking which risky features the user has allowed

Some terminal features, such as reading the clipboard or the window title, can be misused, so users can switch them off. A program can ask which of these feature groups are allowed instead of trying each and waiting for answers that never come.

**What you should see:** The terminal was asked which feature groups are allowed. The line "Terminal answered:" (it may run over several lines) must start ESC \] 6 0 ; and continue with names separated by commas, such as a l l o w W i n d o w O p s, ending with ESC \\. xterm set up for ttest allows six groups. "(no answer)" means the terminal does not support the question.

![Asking which risky features the user has allowed on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T172124Z-0c4e/1/26/captures/xterm-queries-xtqallowed-lists-allowed-features--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm/queries/xtqallowed-lists-allowed-features/README.md)

<sub>`xterm/queries/xtqallowed-lists-allowed-features` · status Awaiting re-verification (recorded: verified) · tests `xterm/queries/xtqallowed-lists-allowed-features#allowed` ✅, `xterm/queries/xtqallowed-lists-allowed-features#disallowed` ✅, `xterm/queries/xtqallowed-lists-allowed-features#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T172124Z-0c4e`, whole run, recorded 2026-11-28T17:21:24Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes"></a>

## ✅ Saving the text style and getting it back later

A program can save the current text style, such as bold or underlined, change it to write something, and then return to exactly the style it had, without having to remember what that style was. This helps when one piece of a program writes inside text styled by another, such as a status line inside a coloured prompt.

**What you should see:** Row 6 shows three words written one after another: "bold" in bold letters, then "underlined-reverse" still bold but also underlined and in reverse colours, then "bold-again" in bold only, because the style was saved before the middle word and restored after it. If "bold-again" is underlined or reversed, the saved style was not restored. Below, the terminal was asked for its current style after the restore; the line "Terminal answered:" must match the line "Correct answer:" above it.

![Saving the text style and getting it back later on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T172124Z-0c4e/1/29/captures/xterm-sgr-xtpushsgr-xtpopsgr-restore-attributes--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes/README.md)

<sub>`xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes` · status Awaiting re-verification (recorded: verified) · tests `xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes#push-all` ✅, `xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes#push-underline-only` ✅, `xterm/sgr/xtpushsgr-xtpopsgr-restore-attributes#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T172124Z-0c4e`, whole run, recorded 2026-11-28T17:21:24Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line"></a>

## ✅ Backspacing from the start of a line into the line above

When a long command wraps onto a second line, deleting characters with backspace must be able to go back up into the first line. With this setting on, backspacing from the first column moves the cursor to the end of the line above, so line editors in shells can erase across the wrap.

**What you should see:** Row 6 was filled with dots ending in a | in the last column, and an x after it wrapped to the start of row 7. Two backspaces were then sent and a # written. The # must have replaced the | at the end of row 6, with the cursor waiting there, and the x must still be at the start of row 7. If the # sits at the start of row 7 instead of the x, the backspace stopped at the edge.

![Backspacing from the start of a line into the line above on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T172124Z-0c4e/1/31/captures/xterm-wrap-xtrevwrap-backspace-returns-to-wrapped-line--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line/README.md)

<sub>`xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line` · status Awaiting re-verification (recorded: verified) · tests `xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line#back-across-wrap` ✅, `xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T172124Z-0c4e`, whole run, recorded 2026-11-28T17:21:24Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Note from test `xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line#demo`: (:route :checksum)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-normal-reports-press-release"></a>

## ✅ Reporting a mouse press and release

The terminal is asked to report clicks, then the left button is pressed and released at column 4, row 2. Two reports identify the press and release at that cell.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting a mouse press and release on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T172124Z-0c4e/1/33/captures/xterm-mouse-events-normal-reports-press-release--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/normal-reports-press-release/README.md)

<sub>`xterm-mouse/events/normal-reports-press-release` · status verified · tests `xterm-mouse/events/normal-reports-press-release#scored` ✅, `xterm-mouse/events/normal-reports-press-release#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T172124Z-0c4e`, whole run, recorded 2026-11-28T17:21:24Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-highlight-handshake-completes"></a>

## ✅ Finishing a mouse selection handshake

The left button is held at column 4, row 2 over a line of text. After its press report, the program supplies the allowed selection rows and starting point, then drags to column 6 before release. The final short selection report identifies column 6, row 2.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Finishing a mouse selection handshake on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T172124Z-0c4e/1/35/captures/xterm-mouse-events-highlight-handshake-completes--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/highlight-handshake-completes/README.md)

<sub>`xterm-mouse/events/highlight-handshake-completes` · status verified · tests `xterm-mouse/events/highlight-handshake-completes#scored` ✅, `xterm-mouse/events/highlight-handshake-completes#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T172124Z-0c4e`, whole run, recorded 2026-11-28T17:21:24Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-button-motion-requires-button"></a>

## ✅ Reporting motion only while a button is held

A move without a button produces no input. Holding the left button while moving one cell right produces a press, a motion report, and a release. The pointer is positioned before reporting is enabled.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting motion only while a button is held on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T172124Z-0c4e/1/37/captures/xterm-mouse-events-button-motion-requires-button--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/button-motion-requires-button/README.md)

<sub>`xterm-mouse/events/button-motion-requires-button` · status verified · tests `xterm-mouse/events/button-motion-requires-button#scored` ✅, `xterm-mouse/events/button-motion-requires-button#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T172124Z-0c4e`, whole run, recorded 2026-11-28T17:21:24Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-any-motion-reports-movement"></a>

## ✅ Reporting motion without a held button

After positioning the pointer, the terminal is asked for all motion events. Moving one cell right with no button held reports the new cell, column 5, row 2.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting motion without a held button on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T172124Z-0c4e/1/39/captures/xterm-mouse-events-any-motion-reports-movement--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/any-motion-reports-movement/README.md)

<sub>`xterm-mouse/events/any-motion-reports-movement` · status verified · tests `xterm-mouse/events/any-motion-reports-movement#scored` ✅, `xterm-mouse/events/any-motion-reports-movement#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T172124Z-0c4e`, whole run, recorded 2026-11-28T17:21:24Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-utf8-encodes-coordinates"></a>

## ✅ Encoding a distant mouse column as UTF-8

The window is widened to 120 columns. Clicking column 100, row 2 reports its column plus 32 as the two UTF-8 bytes 0xC2 0x84, for both press and release.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Encoding a distant mouse column as UTF-8 on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T172124Z-0c4e/1/41/captures/xterm-mouse-events-utf8-encodes-coordinates--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/utf8-encodes-coordinates/README.md)

<sub>`xterm-mouse/events/utf8-encodes-coordinates` · status verified · tests `xterm-mouse/events/utf8-encodes-coordinates#scored` ✅, `xterm-mouse/events/utf8-encodes-coordinates#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T172124Z-0c4e`, whole run, recorded 2026-11-28T17:21:24Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-sgr-encodes-press-release"></a>

## ✅ Distinguishing mouse press from release

A left click at column 4, row 2 uses decimal coordinates. The press ends with uppercase M and the release with lowercase m, both identifying the left button as zero.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Distinguishing mouse press from release on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T172124Z-0c4e/1/43/captures/xterm-mouse-events-sgr-encodes-press-release--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/sgr-encodes-press-release/README.md)

<sub>`xterm-mouse/events/sgr-encodes-press-release` · status verified · tests `xterm-mouse/events/sgr-encodes-press-release#scored` ✅, `xterm-mouse/events/sgr-encodes-press-release#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T172124Z-0c4e`, whole run, recorded 2026-11-28T17:21:24Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-urxvt-encodes-coordinates"></a>

## ✅ Writing mouse coordinates as decimal numbers

A left click at column 4, row 2 produces decimal button values 32 for press and 35 for release, followed by the column and row. This spelling originated in rxvt-unicode; xterm is an adoption cross-check.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Writing mouse coordinates as decimal numbers on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T172124Z-0c4e/1/45/captures/xterm-mouse-events-urxvt-encodes-coordinates--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/urxvt-encodes-coordinates/README.md)

<sub>`xterm-mouse/events/urxvt-encodes-coordinates` · status verified · tests `xterm-mouse/events/urxvt-encodes-coordinates#scored` ✅, `xterm-mouse/events/urxvt-encodes-coordinates#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T172124Z-0c4e`, whole run, recorded 2026-11-28T17:21:24Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-sgr-pixel-uses-text-pixels"></a>

## ✅ Reporting mouse position in pixels

The left button is clicked at pixel x=20, y=12 relative to the text area. The reports use one-based pixel coordinates 21 and 13, rather than character cell positions.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting mouse position in pixels on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T172124Z-0c4e/1/47/captures/xterm-mouse-events-sgr-pixel-uses-text-pixels--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/sgr-pixel-uses-text-pixels/README.md)

<sub>`xterm-mouse/events/sgr-pixel-uses-text-pixels` · status verified · tests `xterm-mouse/events/sgr-pixel-uses-text-pixels#scored` ✅, `xterm-mouse/events/sgr-pixel-uses-text-pixels#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T172124Z-0c4e`, whole run, recorded 2026-11-28T17:21:24Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-focus-reports-transitions"></a>

## ✅ Reporting when the window loses and regains focus

With mouse tracking disabled and focus notifications enabled independently, moving focus away reports ESC \[ O and bringing it back reports ESC \[ I.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting when the window loses and regains focus on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T172124Z-0c4e/1/49/captures/xterm-mouse-events-focus-reports-transitions--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/focus-reports-transitions/README.md)

<sub>`xterm-mouse/events/focus-reports-transitions` · status verified · tests `xterm-mouse/events/focus-reports-transitions#scored` ✅, `xterm-mouse/events/focus-reports-transitions#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T172124Z-0c4e`, whole run, recorded 2026-11-28T17:21:24Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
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
| xterm-terminal | 100% (11/11) | 100% (11/11) | 11 | 11 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-terminal (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm (own) | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-mouse (own) | — (9/9, n<10) | 100% (9/9) | 9 | 9 | 0 | 0 | 0 | 0 | 0 | 0 |

### Provisional set

Statuses counted: verified, verified-provisional, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-terminal | 100% (11/11) | 100% (11/11) | 11 | 11 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-terminal (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm (own) | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-mouse (own) | — (9/9, n<10) | 100% (9/9) | 9 | 9 | 0 | 0 | 0 | 0 | 0 | 0 |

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

- Run `2026-11-28T172124Z-0c4e`, whole run, recorded 2026-11-28T17:21:24Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.

<sub>Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.</sub>
