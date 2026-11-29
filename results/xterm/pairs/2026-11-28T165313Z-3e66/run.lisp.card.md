# How Native xterm in an isolated X11 window did against xterm, the terminal (default VT420 personality plus its own extensions)

Native xterm running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

This run recorded outcomes for 17 behaviours: 11 pass, 4 fail, 2 unobservable.

<sub>ttest scorecard · terminal `xterm` 412 · standard `xterm-terminal`</sub>

Scope: cross-check only; this terminal does not declare this claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ✅ pass | [Jumping past the edge of the screen stops at the edge](#dec-vt100-cursor-cup-clamps-to-screen) | If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. |
| ✅ pass | [Cursor jumps inside a scrolling region (origin mode)](#dec-vt100-cursor-cup-honours-origin-mode) | A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. |
| ✅ pass | [Vertical tab and form feed act as a line feed](#dec-vt100-cursor-vt-and-ff-act-as-line-feed) | Two old printer controls, vertical tab and form feed, mean "skip to the next marked line" and "start a new page" on a printer. |
| ✅ pass (animation not verified) | [Saving and restoring the text style](#dec-vt100-cursor-decsc-saves-graphic-rendition) | Along with the cursor position, the terminal remembers the current text style, such as reverse video, when a program saves the cursor, and brings it back on restore. |
| ❔ unobservable | [Saving and restoring the character set](#dec-vt100-cursor-decsc-saves-character-set) | The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore. |
| ✅ pass | [Saving and restoring origin mode](#dec-vt100-cursor-decsc-saves-origin-mode) | When origin mode is on, cursor jumps count from the top of the scrolling region. |
| ✅ pass | [Erasing part of the screen leaves the cursor where it is](#dec-vt100-erase-ed-leaves-cursor-in-place) | A program can erase everything after the cursor, or everything before it, to clear part of the screen before redrawing. |
| ✅ pass | [Clearing the whole screen does not move the cursor](#dec-vt100-erase-ed-two-leaves-cursor-in-place) | Clearing the whole screen on a DEC terminal does not send the cursor to the top-left corner; programs that want that send a separate "go home" command. |
| ✅ pass | [Erasing part of a line leaves the cursor where it is](#dec-vt100-erase-el-leaves-cursor-in-place) | A program can erase the rest of a line, the start of it, or all of it, for example to clear an old status message before writing a new one. |
| ✅ pass | [Arrow keys switch their reports](#dec-vt100-keyboard-decckm-selects-cursor-encoding) | The four arrow keys send cursor movements in normal mode and application reports in application mode. |
| ❌ fail | [The keypad can send application reports](#dec-vt100-keyboard-deckpam-selects-application-keypad) | The demo presses the physical-keypad identities KP\_1 and KP\_Enter after selecting application mode. |
| ❌ fail | [The keypad returns to numbers](#dec-vt100-keyboard-deckpnm-restores-numeric-keypad) | The demo presses the physical-keypad identities KP\_1 and KP\_Enter after selecting numeric mode. |
| ❌ fail | [Double-width lines hold half as many characters](#dec-vt100-lines-decdwl-halves-line-width) | A DEC terminal can show a whole line in characters twice as wide, for headings. |
| ❌ fail | [Double-height lines hold half as many characters](#dec-vt100-lines-decdhl-halves-line-width) | A DEC terminal can show a heading in characters twice as tall and twice as wide, drawn on two rows: one row shows the top half and the next row the bottom half. |
| ❔ unobservable | [Clearing the screen makes wide lines normal again](#dec-vt100-lines-erase-restores-single-width) | When the screen, or the part holding a double-width line, is erased, the line goes back to ordinary width. |
| ✅ pass | [Cursor reports inside a scrolling region (origin mode)](#dec-vt100-reports-cpr-honours-origin-mode) | With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. |

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T165313Z-3e66/1/4/captures/ecma-48-reports-cpr-reply--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T165313Z-3e66`, whole run, recorded 2026-11-28T16:53:13Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-clamps-to-screen"></a>

## ✅ Jumping past the edge of the screen stops at the edge

If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. Programs rely on this to find the size of the screen: they jump to row 999, column 999 and ask where the cursor ended up.

**What you should see:** The title stays on the top row, the letter R sits in the top-right corner, B in the bottom-left corner and C in the bottom-right corner, with the cursor on C; a legend below the title says where each letter belongs. When a jump past the edge is ignored or wraps around, its letter appears somewhere else; when the screen scrolls, the title and the legend move up or disappear.

![Jumping past the edge of the screen stops at the edge on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T165313Z-3e66/1/45/captures/dec-vt100-cursor-cup-clamps-to-screen--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-clamps-to-screen/README.md)

<sub>`dec-vt100/cursor/cup-clamps-to-screen` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-clamps-to-screen#row-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#col-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#both-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T165313Z-3e66`, whole run, recorded 2026-11-28T16:53:13Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#row-overflow`: (:route :checksum)
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#both-overflow`: (:route :checksum)
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#demo`: (:route :checksum)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-honours-origin-mode"></a>

## ✅ Cursor jumps inside a scrolling region (origin mode)

A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. A program that keeps a fixed header and footer on screen can then draw in the band between them as if it were a small screen of its own.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. Inside it the letter A covers the dot on row 7, column 4 (row 3 of the region), and B covers the dot at the start of row 10, the region's last row, although B was sent to row 99. When origin mode is ignored, A appears on row 3 of the screen and B on the bottom row of the screen, and both dots stay visible.

![Cursor jumps inside a scrolling region (origin mode) on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T165313Z-3e66/1/21/captures/dec-vt100-cursor-cup-honours-origin-mode--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-honours-origin-mode/README.md)

<sub>`dec-vt100/cursor/cup-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-honours-origin-mode#relative-line` ✅, `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region` ✅, `dec-vt100/cursor/cup-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T165313Z-3e66`, whole run, recorded 2026-11-28T16:53:13Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#relative-line`: cursor clauses skipped on the checksum route: CPR is relative to the margins unless DECRQM shows origin mode reset
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region`: cursor clauses skipped on the checksum route: CPR is relative to the margins unless DECRQM shows origin mode reset
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#demo`: (:route :checksum); cursor clauses skipped on the checksum route: CPR is relative to the margins unless DECRQM shows origin mode reset
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-vt-and-ff-act-as-line-feed"></a>

## ✅ Vertical tab and form feed act as a line feed

Two old printer controls, vertical tab and form feed, mean "skip to the next marked line" and "start a new page" on a printer. A DEC terminal simply moves the cursor down one row for each of them, as for an ordinary line feed, so text meant for a printer still comes out readable on the screen.

**What you should see:** The letters V and F cover the dots on rows 6 and 9, column 20: each was written after one vertical tab or form feed sent from the row above, column 20. The legend stays on screen. When form feed clears the screen, everything above F disappears; when either control jumps elsewhere, its letter lands on another row and its dot stays visible.

![Vertical tab and form feed act as a line feed on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T165313Z-3e66/1/7/captures/dec-vt100-cursor-vt-and-ff-act-as-line-feed--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/vt-and-ff-act-as-line-feed/README.md)

<sub>`dec-vt100/cursor/vt-and-ff-act-as-line-feed` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/vt-and-ff-act-as-line-feed#vt` ✅, `dec-vt100/cursor/vt-and-ff-act-as-line-feed#ff` ✅, `dec-vt100/cursor/vt-and-ff-act-as-line-feed#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T165313Z-3e66`, whole run, recorded 2026-11-28T16:53:13Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Note from test `dec-vt100/cursor/vt-and-ff-act-as-line-feed#ff`: (:route :checksum)
- Note from test `dec-vt100/cursor/vt-and-ff-act-as-line-feed#demo`: (:route :checksum)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-graphic-rendition"></a>

## ✅ (animation not verified) Saving and restoring the text style

Along with the cursor position, the terminal remembers the current text style, such as reverse video, when a program saves the cursor, and brings it back on restore. A program can therefore draw something in a different style elsewhere and return without having to remember how it was writing before.

**What you should see:** Row 6 shows REVERSE in reversed colours and row 8 shows normal in ordinary letters. Row 10 shows BLINKING flashing on and off. Each word was written after restoring a saved cursor and text style, with a different style selected in between. Missing reverse video, blinking, or plain text means a style was not restored.

![Saving and restoring the text style on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T165313Z-3e66/1/11/captures/dec-vt100-cursor-decsc-saves-graphic-rendition--demo.gif)

*Change seen during 4.0 seconds (target region).*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-graphic-rendition/README.md)

<sub>`dec-vt100/cursor/decsc-saves-graphic-rendition` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-blink` ✅, `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-reverse` ✅, `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-plain` ✅, `dec-vt100/cursor/decsc-saves-graphic-rendition#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T165313Z-3e66`, whole run, recorded 2026-11-28T16:53:13Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-blink`: (:route :checksum)
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-reverse`: (:route :checksum)
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-plain`: (:route :checksum)
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#demo`: (:route :checksum)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-character-set"></a>

## ❔ Saving and restoring the character set

The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore. A program can switch to plain letters to write a label and return to drawing lines just by restoring.

**What you should see:** Row 6 ends in a horizontal line of four line-drawing segments (────) and row 8 ends in the four letters qqqq. The line was written after restoring a cursor saved while the line-drawing set was selected (plain letters were selected in between); the letters after restoring a cursor saved with plain letters selected. When the set is not restored, row 6 shows qqqq, or row 8 shows a line.

![Saving and restoring the character set on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T165313Z-3e66/1/14/captures/dec-vt100-cursor-decsc-saves-character-set--demo.png)

**Why this could not be scored**

- Test *restores-line-drawing*: the test could not read the screen to check this
- Test *restores-ascii*: the test could not read the screen to check this

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-character-set/README.md)

<sub>`dec-vt100/cursor/decsc-saves-character-set` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/cursor/decsc-saves-character-set#restores-line-drawing` ❔, `dec-vt100/cursor/decsc-saves-character-set#restores-ascii` ❔, `dec-vt100/cursor/decsc-saves-character-set#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T165313Z-3e66`, whole run, recorded 2026-11-28T16:53:13Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Note from test `dec-vt100/cursor/decsc-saves-character-set#restores-line-drawing`: no route: needs one of :grid, :glyph; glyph calibration failed: no integral UTF-8 glyph capture profile
- Note from test `dec-vt100/cursor/decsc-saves-character-set#restores-ascii`: no route: needs one of :grid, :glyph; glyph calibration failed: no integral UTF-8 glyph capture profile
- Note from test `dec-vt100/cursor/decsc-saves-character-set#demo`: checksum route cannot read U+2500
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-origin-mode"></a>

## ✅ Saving and restoring origin mode

When origin mode is on, cursor jumps count from the top of the scrolling region. The terminal remembers whether that mode was on when a program saves the cursor and switches it back on restore, so a program that saved its place inside the region can return to it with its counting unchanged.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. The letter A covers the dot on row 10, the region's last row: it was written after restoring a cursor saved with origin mode on (origin mode was switched off in between) and jumping to row 99, which stops at the region's bottom only while origin mode is on. When origin mode is not restored, A lands on the bottom row of the screen and the dot stays visible.

![Saving and restoring origin mode on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T165313Z-3e66/1/24/captures/dec-vt100-cursor-decsc-saves-origin-mode--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-origin-mode/README.md)

<sub>`dec-vt100/cursor/decsc-saves-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/decsc-saves-origin-mode#restores-origin-mode-set` ✅, `dec-vt100/cursor/decsc-saves-origin-mode#restores-origin-mode-reset` ✅, `dec-vt100/cursor/decsc-saves-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T165313Z-3e66`, whole run, recorded 2026-11-28T16:53:13Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Note from test `dec-vt100/cursor/decsc-saves-origin-mode#restores-origin-mode-set`: cursor clauses skipped on the checksum route: CPR is relative to the margins unless DECRQM shows origin mode reset
- Note from test `dec-vt100/cursor/decsc-saves-origin-mode#demo`: (:route :checksum)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-erase-ed-leaves-cursor-in-place"></a>

## ✅ Erasing part of the screen leaves the cursor where it is

A program can erase everything after the cursor, or everything before it, to clear part of the screen before redrawing. The cursor does not move, so the program can carry on writing at the same place.

**What you should see:** The rows above row 8 and the start of row 8 were erased, then the letter B was written: it sits right after the arrow on row 8. Rows 9 to 15 still show their x's. Everything after row 16, column 40 was erased, then A was written: it sits right after the arrow on row 16. When an erase moves the cursor, B or A appears somewhere else, often in a corner.

![Erasing part of the screen leaves the cursor where it is on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T165313Z-3e66/1/28/captures/dec-vt100-erase-ed-leaves-cursor-in-place--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/erase/ed-leaves-cursor-in-place/README.md)

<sub>`dec-vt100/erase/ed-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/erase/ed-leaves-cursor-in-place#ed-default` ✅, `dec-vt100/erase/ed-leaves-cursor-in-place#ed-zero` ✅, `dec-vt100/erase/ed-leaves-cursor-in-place#ed-one` ✅, `dec-vt100/erase/ed-leaves-cursor-in-place#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T165313Z-3e66`, whole run, recorded 2026-11-28T16:53:13Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Note from test `dec-vt100/erase/ed-leaves-cursor-in-place#demo`: (:route :checksum)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-erase-ed-two-leaves-cursor-in-place"></a>

## ✅ Clearing the whole screen does not move the cursor

Clearing the whole screen on a DEC terminal does not send the cursor to the top-left corner; programs that want that send a separate "go home" command. Some other terminals (the IBM PC's ANSI.SYS, for one) do move it home, so a program that relies on either behaviour can draw in the wrong place.

**What you should see:** The screen was full of x's and was cleared while the cursor was on row 12, column 40; then the letter A was written. A sits right after the arrow on row 12. When clearing moves the cursor home, A appears in the top-left corner (overwriting the title's first letter) and nothing follows the arrow.

![Clearing the whole screen does not move the cursor on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T165313Z-3e66/1/31/captures/dec-vt100-erase-ed-two-leaves-cursor-in-place--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/erase/ed-two-leaves-cursor-in-place/README.md)

<sub>`dec-vt100/erase/ed-two-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/erase/ed-two-leaves-cursor-in-place#mid-screen` ✅, `dec-vt100/erase/ed-two-leaves-cursor-in-place#last-line` ✅, `dec-vt100/erase/ed-two-leaves-cursor-in-place#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T165313Z-3e66`, whole run, recorded 2026-11-28T16:53:13Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Note from test `dec-vt100/erase/ed-two-leaves-cursor-in-place#demo`: (:route :checksum)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-erase-el-leaves-cursor-in-place"></a>

## ✅ Erasing part of a line leaves the cursor where it is

A program can erase the rest of a line, the start of it, or all of it, for example to clear an old status message before writing a new one. The cursor stays where it was, so the program can write straight away.

**What you should see:** Rows 6, 8 and 10 were full of x's. On row 6 everything from column 40 on was erased, on row 8 everything up to column 40, and row 10 completely, each time with the cursor on column 40; then A, B and C were written. A follows the remaining x's on row 6; B and C sit right after their arrows on rows 8 and 10. When an erase moves the cursor, the letter appears at the start or end of its row instead.

![Erasing part of a line leaves the cursor where it is on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T165313Z-3e66/1/35/captures/dec-vt100-erase-el-leaves-cursor-in-place--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/erase/el-leaves-cursor-in-place/README.md)

<sub>`dec-vt100/erase/el-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/erase/el-leaves-cursor-in-place#el-zero` ✅, `dec-vt100/erase/el-leaves-cursor-in-place#el-one` ✅, `dec-vt100/erase/el-leaves-cursor-in-place#el-two` ✅, `dec-vt100/erase/el-leaves-cursor-in-place#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T165313Z-3e66`, whole run, recorded 2026-11-28T16:53:13Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Note from test `dec-vt100/erase/el-leaves-cursor-in-place#demo`: (:route :checksum)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-keyboard-decckm-selects-cursor-encoding"></a>

## ✅ Arrow keys switch their reports

The four arrow keys send cursor movements in normal mode and application reports in application mode. The demo taps Up, Down, Right and Left in that order in each mode.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![Arrow keys switch their reports on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T165313Z-3e66/1/37/captures/dec-vt100-keyboard-decckm-selects-cursor-encoding--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/keyboard/decckm-selects-cursor-encoding/README.md)

<sub>`dec-vt100/keyboard/decckm-selects-cursor-encoding` · status draft · tests `dec-vt100/keyboard/decckm-selects-cursor-encoding#scored` ✅, `dec-vt100/keyboard/decckm-selects-cursor-encoding#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T165313Z-3e66`, whole run, recorded 2026-11-28T16:53:13Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-keyboard-deckpam-selects-application-keypad"></a>

## ❌ The keypad can send application reports

The demo presses the physical-keypad identities KP\_1 and KP\_Enter after selecting application mode. They send short escape reports instead of a number and carriage return.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![The keypad can send application reports on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T165313Z-3e66/1/39/captures/dec-vt100-keyboard-deckpam-selects-application-keypad--demo.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC O q`; it sent `ESC [ F`
- Test *demo*: expected the terminal to send `ESC O q`; it sent `ESC [ F`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/keyboard/deckpam-selects-application-keypad/README.md)

<sub>`dec-vt100/keyboard/deckpam-selects-application-keypad` · status draft · tests `dec-vt100/keyboard/deckpam-selects-application-keypad#scored` ❌, `dec-vt100/keyboard/deckpam-selects-application-keypad#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T165313Z-3e66`, whole run, recorded 2026-11-28T16:53:13Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Exact check for test `dec-vt100/keyboard/deckpam-selects-application-keypad#scored`: expected `(:INPUT (:BYTES 27 79 113))`; input bytes `ESC [ F (fail) [hex: 1B 5B 46] (gui)`
- Exact check for test `dec-vt100/keyboard/deckpam-selects-application-keypad#demo`: expected `(:INPUT (:BYTES 27 79 113))`; input bytes `ESC [ F (fail) [hex: 1B 5B 46] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-keyboard-deckpnm-restores-numeric-keypad"></a>

## ❌ The keypad returns to numbers

The demo presses the physical-keypad identities KP\_1 and KP\_Enter after selecting numeric mode. They send the digit 1 and a carriage return instead of application reports.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![The keypad returns to numbers on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T165313Z-3e66/1/41/captures/dec-vt100-keyboard-deckpnm-restores-numeric-keypad--demo.png)

**What went wrong**

- Test *scored*: expected the terminal to send `1`; it sent `ESC [ F`
- Test *demo*: expected the terminal to send `1`; it sent `ESC [ F`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/keyboard/deckpnm-restores-numeric-keypad/README.md)

<sub>`dec-vt100/keyboard/deckpnm-restores-numeric-keypad` · status draft · tests `dec-vt100/keyboard/deckpnm-restores-numeric-keypad#scored` ❌, `dec-vt100/keyboard/deckpnm-restores-numeric-keypad#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T165313Z-3e66`, whole run, recorded 2026-11-28T16:53:13Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Exact check for test `dec-vt100/keyboard/deckpnm-restores-numeric-keypad#scored`: expected `(:INPUT (:BYTES 49))`; input bytes `ESC [ F (fail) [hex: 1B 5B 46] (gui)`
- Exact check for test `dec-vt100/keyboard/deckpnm-restores-numeric-keypad#demo`: expected `(:INPUT (:BYTES 49))`; input bytes `ESC [ F (fail) [hex: 1B 5B 46] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-lines-decdwl-halves-line-width"></a>

## ❌ Double-width lines hold half as many characters

A DEC terminal can show a whole line in characters twice as wide, for headings. Such a line holds only half as many characters, so the cursor cannot go past its middle; making the line single-width again restores the full width.

**What you should see:** Row 5 shows "WIDE LETTERS" in double-width characters, ending in a Z that sits in the line's last position, at the right edge of the screen. Row 7 is an ordinary line whose Z, written in its last column, is also at the right edge. When double width is not supported, row 5 has ordinary letters and its Z sits in the middle of the screen, in column 40.

![Double-width lines hold half as many characters on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T165313Z-3e66/1/49/captures/dec-vt100-lines-decdwl-halves-line-width--demo.png)

**What went wrong**

- Test *usable-width*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80
- Test *cursor-pulled-in*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 41
- Test *demo*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/lines/decdwl-halves-line-width/README.md)

<sub>`dec-vt100/lines/decdwl-halves-line-width` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/lines/decdwl-halves-line-width#usable-width` ❌, `dec-vt100/lines/decdwl-halves-line-width#cursor-pulled-in` ❌, `dec-vt100/lines/decdwl-halves-line-width#decswl-restores` ✅, `dec-vt100/lines/decdwl-halves-line-width#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T165313Z-3e66`, whole run, recorded 2026-11-28T16:53:13Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-lines-decdhl-halves-line-width"></a>

## ❌ Double-height lines hold half as many characters

A DEC terminal can show a heading in characters twice as tall and twice as wide, drawn on two rows: one row shows the top half and the next row the bottom half. Each of those rows holds only half as many characters as an ordinary line.

**What you should see:** Rows 5 and 6 together show "BIG" in double-height letters (the top halves on row 5, the bottom halves on row 6), each row ending in half of a big Z at the right edge of the screen. When double height is not supported, "BIG" appears twice in ordinary letters and each Z sits in column 40, the middle of the screen.

![Double-height lines hold half as many characters on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T165313Z-3e66/1/52/captures/dec-vt100-lines-decdhl-halves-line-width--demo.png)

**What went wrong**

- Test *top-half*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80
- Test *bottom-half*: expected the terminal to report the cursor at row 6, column 40; it reported row 6, column 80
- Test *demo*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/lines/decdhl-halves-line-width/README.md)

<sub>`dec-vt100/lines/decdhl-halves-line-width` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/lines/decdhl-halves-line-width#top-half` ❌, `dec-vt100/lines/decdhl-halves-line-width#bottom-half` ❌, `dec-vt100/lines/decdhl-halves-line-width#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T165313Z-3e66`, whole run, recorded 2026-11-28T16:53:13Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-lines-erase-restores-single-width"></a>

## ❔ Clearing the screen makes wide lines normal again

When the screen, or the part holding a double-width line, is erased, the line goes back to ordinary width. A program that clears the screen therefore starts with ordinary lines everywhere and does not inherit a heading's double width.

**What you should see:** Row 5 was a double-width line before the screen was cleared. After the clear, "ordinary again" on row 5 is in normal-width letters and a Z, written after a jump to column 999 on that row, is at the far right of the screen. When the line stays double-width, the text is wide and Z sits where column 40 ends.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Double-width lines hold half as many characters”](#dec-vt100-lines-decdwl-halves-line-width), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt100/lines/erase-restores-single-width/README.md)

<sub>`dec-vt100/lines/erase-restores-single-width` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/lines/erase-restores-single-width#ed-two` ❔, `dec-vt100/lines/erase-restores-single-width#ed-zero-from-above` ❔, `dec-vt100/lines/erase-restores-single-width#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T165313Z-3e66`, whole run, recorded 2026-11-28T16:53:13Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.

</details>

<a id="dec-vt100-reports-cpr-honours-origin-mode"></a>

## ✅ Cursor reports inside a scrolling region (origin mode)

With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. A program working inside the region gets the position back in the terms it used to move there.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10, and the cursor was moved into the gap of the brackets on row 7 before the terminal was asked where it is. The line "Terminal answered:" matches the line above it, "Correct answer: ESC \[ 3 ; 4 R": row 3 counted from the top of the region, column 4. A terminal that counts from the top of the screen shows ESC \[ 7 ; 4 R instead.

![Cursor reports inside a scrolling region (origin mode) on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T165313Z-3e66/1/18/captures/dec-vt100-reports-cpr-honours-origin-mode--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md)

<sub>`dec-vt100/reports/cpr-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reports/cpr-honours-origin-mode#home-of-region` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp` ✅, `dec-vt100/reports/cpr-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T165313Z-3e66`, whole run, recorded 2026-11-28T16:53:13Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#home-of-region`: cursor clauses skipped on the checksum route: CPR is relative to the margins unless DECRQM shows origin mode reset
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion`: cursor clauses skipped on the checksum route: CPR is relative to the margins unless DECRQM shows origin mode reset
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp`: cursor clauses skipped on the checksum route: CPR is relative to the margins unless DECRQM shows origin mode reset
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#demo`: cursor clauses skipped on the checksum route: CPR is relative to the margins unless DECRQM shows origin mode reset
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
| xterm-terminal | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-terminal (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Provisional set

Statuses counted: verified, verified-provisional, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-terminal | — (1/3, n<10) | 100% (3/3) | 3 | 1 | 2 | 0 | 0 | 0 | 0 | 0 |
| xterm-terminal (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | — (1/3, n<10) | 100% (3/3) | 3 | 1 | 2 | 0 | 0 | 0 | 0 | 0 |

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

- Run `2026-11-28T165313Z-3e66`, whole run, recorded 2026-11-28T16:53:13Z.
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
