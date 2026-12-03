# How xterm acting as a VT520 did against DEC VT520 / VT525 (DEC Level 5)

xterm, the long-standing terminal for the X Window System, set to identify itself as a DEC VT520 (decTerminalID 520), in an 80×24 window. It stands in for a real VT520, which ttest cannot run.

This run recorded outcomes for 12 behaviours: 12 pass.

<sub>Verification of the rules themselves: 12 awaiting re-verification.</sub>

<sub>ttest scorecard · terminal `xterm-520` 412 · standard `dec-vt520`</sub>

Scope: declared claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ✅ pass (animation not verified) | [Text styles add up](#dec-vt100-sgr-sgr-attributes-combine) | With the Advanced Video Option fitted, bold, underline, blinking and reverse video are separate switches. |
| ✅ pass | [A text style stays on when the cursor moves](#dec-vt100-sgr-sgr-persists-across-cursor-moves) | Once a style such as reverse video is on, every character written gets it until the program switches it off, even after the cursor jumps elsewhere or starts a new line. |
| ✅ pass | [Erasing leaves plain blanks, whatever the style](#dec-vt100-sgr-erase-leaves-cells-unattributed) | When part of the screen is erased while a style such as reverse video is on, the erased area becomes ordinary empty space, not a bar of reversed blanks. |
| ✅ pass | [Selective erase of the screen spares protected text](#dec-vt220-erase-decsed-skips-protected-cells) | A program can mark text as protected as it writes it, for example the labels of a form, and later ask the terminal to erase everything else on the screen. |
| ✅ pass | [Copying a block of text to another place](#dec-vt420-rectangles-deccra-copies-rectangle) | A program can ask the terminal to copy a rectangular block of the screen to another spot, without sending the text again. |
| ✅ pass | [Filling a block of the screen with one character](#dec-vt420-rectangles-decfra-fills-rectangle) | A program can ask the terminal to fill a rectangular block of the screen with one repeated character, such as a shading pattern or the background of a window, by sending a single short request instead of every character. |
| ✅ pass | [Erasing a block of the screen](#dec-vt420-rectangles-decera-erases-rectangle) | A program can blank out a rectangular block of the screen, such as the inside of a window, in one request, leaving everything around it as it was. |
| ✅ pass | [Erasing a block but keeping protected text](#dec-vt420-rectangles-decsera-skips-protected-cells) | Text can be marked as protected when it is written. |
| ✅ pass (animation not verified) | [Highlighting a block of text that is already on the screen](#dec-vt420-rectangles-deccara-changes-attributes) | A program can make text that is already on the screen bold, underlined, blinking or reversed, or turn those effects off, over a rectangular block, without sending the text again. |
| ✅ pass (animation not verified) | [Flipping highlighting on and off over a block of text](#dec-vt420-rectangles-decrara-reverses-attributes) | A program can flip an effect such as bold or reverse video over a block of the screen: text that had the effect loses it and text that lacked it gains it. |
| ✅ pass | [Highlighting a rectangle or a run of text](#dec-vt420-rectangles-decsace-selects-rectangle-or-stream) | When a program highlights a block of text that is already on the screen, it can choose between an exact rectangle, as for a table column, and a run of text from one position to another that wraps from line to line, as for a selected passage of prose. |

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on xterm acting as a VT520 (test demo)](run.lisp.evidence/2026-12-03T000816Z-a817/1/26/captures/ecma-48-reports-cpr-reply--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T000816Z-a817`, whole run, recorded 2026-12-03T00:08:16Z, level limit 5.
- Terminal `xterm-520 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f672d8b9bb61a75d0bdbe4a007f8d9317a608e545d1191df289cc081efc1a747.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-sgr-sgr-attributes-combine"></a>

## ✅ (animation not verified) Text styles add up

With the Advanced Video Option fitted, bold, underline, blinking and reverse video are separate switches. Turning one on does not turn another off, so a program can show a word both bold and underlined. The base VT100 without that add-on cannot display these combinations.

**What you should see:** Row 6 shows ALL bold, underlined and reversed, flashing on and off. Row 8 shows BU bold and underlined, switched on one after the other, and staying steady. If styles replace each other rather than adding up, one or more of these effects is missing.

![Text styles add up on xterm acting as a VT520 (test demo)](run.lisp.evidence/2026-12-03T000816Z-a817/1/29/captures/dec-vt100-sgr-sgr-attributes-combine--demo.gif)

*No change seen during 4.0 seconds (target region).*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/sgr/sgr-attributes-combine/README.md)

<sub>`dec-vt100/sgr/sgr-attributes-combine` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/sgr/sgr-attributes-combine#one-sgr` ✅, `dec-vt100/sgr/sgr-attributes-combine#separate-sgrs` ✅, `dec-vt100/sgr/sgr-attributes-combine#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T000816Z-a817`, whole run, recorded 2026-12-03T00:08:16Z, level limit 5.
- Terminal `xterm-520 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f672d8b9bb61a75d0bdbe4a007f8d9317a608e545d1191df289cc081efc1a747.
- Note from test `dec-vt100/sgr/sgr-attributes-combine#one-sgr`: Readback: screen checksum (DECRQCRA)
- Note from test `dec-vt100/sgr/sgr-attributes-combine#separate-sgrs`: Readback: screen checksum (DECRQCRA)
- Note from test `dec-vt100/sgr/sgr-attributes-combine#demo`: Readback: screen checksum (DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-sgr-sgr-persists-across-cursor-moves"></a>

## ✅ A text style stays on when the cursor moves

Once a style such as reverse video is on, every character written gets it until the program switches it off, even after the cursor jumps elsewhere or starts a new line. Programs that draw a highlighted block line by line depend on not having to repeat the style each time.

**What you should see:** The words one, two and three are all in reverse video: reverse video was switched on once before one, and the cursor then jumped to row 8 for two and started a new line for three. When the style is dropped on a cursor move, two or three comes out in ordinary letters.

![A text style stays on when the cursor moves on xterm acting as a VT520 (test demo)](run.lisp.evidence/2026-12-03T000816Z-a817/1/32/captures/dec-vt100-sgr-sgr-persists-across-cursor-moves--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/sgr/sgr-persists-across-cursor-moves/README.md)

<sub>`dec-vt100/sgr/sgr-persists-across-cursor-moves` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cup` ✅, `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cr-lf` ✅, `dec-vt100/sgr/sgr-persists-across-cursor-moves#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T000816Z-a817`, whole run, recorded 2026-12-03T00:08:16Z, level limit 5.
- Terminal `xterm-520 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f672d8b9bb61a75d0bdbe4a007f8d9317a608e545d1191df289cc081efc1a747.
- Note from test `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cup`: Readback: screen checksum (DECRQCRA)
- Note from test `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cr-lf`: Readback: screen checksum (DECRQCRA)
- Note from test `dec-vt100/sgr/sgr-persists-across-cursor-moves#demo`: Readback: screen checksum (DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-sgr-erase-leaves-cells-unattributed"></a>

## ✅ Erasing leaves plain blanks, whatever the style

When part of the screen is erased while a style such as reverse video is on, the erased area becomes ordinary empty space, not a bar of reversed blanks. Programs that erase a line while highlighting is on rely on not leaving coloured bars behind.

**What you should see:** Rows 6 and 8 each show the word keep followed by empty space: the rest of each row was erased (with an erase-line and an erase-display command) while reverse video was on. When erasing uses the current style, the erased part shows as a long light bar.

![Erasing leaves plain blanks, whatever the style on xterm acting as a VT520 (test demo)](run.lisp.evidence/2026-12-03T000816Z-a817/1/35/captures/dec-vt100-sgr-erase-leaves-cells-unattributed--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/sgr/erase-leaves-cells-unattributed/README.md)

<sub>`dec-vt100/sgr/erase-leaves-cells-unattributed` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/sgr/erase-leaves-cells-unattributed#el` ✅, `dec-vt100/sgr/erase-leaves-cells-unattributed#ed` ✅, `dec-vt100/sgr/erase-leaves-cells-unattributed#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T000816Z-a817`, whole run, recorded 2026-12-03T00:08:16Z, level limit 5.
- Terminal `xterm-520 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f672d8b9bb61a75d0bdbe4a007f8d9317a608e545d1191df289cc081efc1a747.
- Note from test `dec-vt100/sgr/erase-leaves-cells-unattributed#el`: Readback: screen checksum (DECRQCRA)
- Note from test `dec-vt100/sgr/erase-leaves-cells-unattributed#ed`: Readback: screen checksum (DECRQCRA)
- Note from test `dec-vt100/sgr/erase-leaves-cells-unattributed#demo`: Readback: screen checksum (DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-erase-decsed-skips-protected-cells"></a>

## ✅ Selective erase of the screen spares protected text

A program can mark text as protected as it writes it, for example the labels of a form, and later ask the terminal to erase everything else on the screen. This lets a form-filling program clear the user's answers in one step while the labels stay on screen.

**What you should see:** The title, the explanation and the form labels "Name:" and "City:" were written as protected text; the answers after them were written unprotected. Then the whole screen was selectively erased. Everything protected is still there and the answers are gone, so the two labels stand alone with nothing after the colons. If the answers "Ada Lovelace" and "London" are still visible, the terminal ignored the selective erase; if the screen is blank, it erased the protected text too.

![Selective erase of the screen spares protected text on xterm acting as a VT520 (test demo)](run.lisp.evidence/2026-12-03T000816Z-a817/1/10/captures/dec-vt220-erase-decsed-skips-protected-cells--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/erase/decsed-skips-protected-cells/README.md)

<sub>`dec-vt220/erase/decsed-skips-protected-cells` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/erase/decsed-skips-protected-cells#below` ✅, `dec-vt220/erase/decsed-skips-protected-cells#above` ✅, `dec-vt220/erase/decsed-skips-protected-cells#all` ✅, `dec-vt220/erase/decsed-skips-protected-cells#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T000816Z-a817`, whole run, recorded 2026-12-03T00:08:16Z, level limit 5.
- Terminal `xterm-520 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f672d8b9bb61a75d0bdbe4a007f8d9317a608e545d1191df289cc081efc1a747.
- Note from test `dec-vt220/erase/decsed-skips-protected-cells#below`: Readback: screen checksum (DECRQCRA)
- Note from test `dec-vt220/erase/decsed-skips-protected-cells#above`: Readback: screen checksum (DECRQCRA)
- Note from test `dec-vt220/erase/decsed-skips-protected-cells#all`: Readback: screen checksum (DECRQCRA)
- Note from test `dec-vt220/erase/decsed-skips-protected-cells#demo`: Readback: screen checksum (DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-rectangles-deccra-copies-rectangle"></a>

## ✅ Copying a block of text to another place

A program can ask the terminal to copy a rectangular block of the screen to another spot, without sending the text again. Full-screen programs use it to move or duplicate panels and boxes quickly, especially over slow connections.

**What you should see:** Two identical small boxes, each a frame of + - and | around the letters ABCDE: the one on the left was drawn, the one on the right was copied from it onto a patch of dots. No dots may remain on the right. If the copy did not happen, the right side still shows three rows of dots; if it landed in the wrong place, the dots show around a misplaced box.

![Copying a block of text to another place on xterm acting as a VT520 (test demo)](run.lisp.evidence/2026-12-03T000816Z-a817/1/2/captures/dec-vt420-rectangles-deccra-copies-rectangle--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/rectangles/deccra-copies-rectangle/README.md)

<sub>`dec-vt420/rectangles/deccra-copies-rectangle` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/rectangles/deccra-copies-rectangle#copy` ✅, `dec-vt420/rectangles/deccra-copies-rectangle#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T000816Z-a817`, whole run, recorded 2026-12-03T00:08:16Z, level limit 5.
- Terminal `xterm-520 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f672d8b9bb61a75d0bdbe4a007f8d9317a608e545d1191df289cc081efc1a747.
- Note from test `dec-vt420/rectangles/deccra-copies-rectangle#copy`: Readback: screen checksum (DECRQCRA)
- Note from test `dec-vt420/rectangles/deccra-copies-rectangle#demo`: Readback: screen checksum (DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-rectangles-decfra-fills-rectangle"></a>

## ✅ Filling a block of the screen with one character

A program can ask the terminal to fill a rectangular block of the screen with one repeated character, such as a shading pattern or the background of a window, by sending a single short request instead of every character.

**What you should see:** A frame of + - and | characters is filled solid with # signs, from edge to edge and top to bottom. Before the fill, the inside of the frame held rows of dots; any dot still visible, or # signs outside the frame, means the fill missed its rectangle.

![Filling a block of the screen with one character on xterm acting as a VT520 (test demo)](run.lisp.evidence/2026-12-03T000816Z-a817/1/4/captures/dec-vt420-rectangles-decfra-fills-rectangle--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/rectangles/decfra-fills-rectangle/README.md)

<sub>`dec-vt420/rectangles/decfra-fills-rectangle` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/rectangles/decfra-fills-rectangle#fill` ✅, `dec-vt420/rectangles/decfra-fills-rectangle#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T000816Z-a817`, whole run, recorded 2026-12-03T00:08:16Z, level limit 5.
- Terminal `xterm-520 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f672d8b9bb61a75d0bdbe4a007f8d9317a608e545d1191df289cc081efc1a747.
- Note from test `dec-vt420/rectangles/decfra-fills-rectangle#fill`: Readback: screen checksum (DECRQCRA)
- Note from test `dec-vt420/rectangles/decfra-fills-rectangle#demo`: Readback: screen checksum (DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-rectangles-decera-erases-rectangle"></a>

## ✅ Erasing a block of the screen

A program can blank out a rectangular block of the screen, such as the inside of a window, in one request, leaving everything around it as it was. Ordinary erase requests can only clear whole lines or parts of lines.

**What you should see:** A hollow frame of # signs: a solid block of # signs, 41 columns wide and 5 rows high, was drawn and its middle then erased, so a border of # signs ten columns thick at the sides and one row deep at the top and bottom surrounds a blank middle. If the erase did not happen, the block is still solid; if it hit the wrong place, the blank part is off centre or the border is broken.

![Erasing a block of the screen on xterm acting as a VT520 (test demo)](run.lisp.evidence/2026-12-03T000816Z-a817/1/6/captures/dec-vt420-rectangles-decera-erases-rectangle--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/rectangles/decera-erases-rectangle/README.md)

<sub>`dec-vt420/rectangles/decera-erases-rectangle` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/rectangles/decera-erases-rectangle#erase` ✅, `dec-vt420/rectangles/decera-erases-rectangle#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T000816Z-a817`, whole run, recorded 2026-12-03T00:08:16Z, level limit 5.
- Terminal `xterm-520 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f672d8b9bb61a75d0bdbe4a007f8d9317a608e545d1191df289cc081efc1a747.
- Note from test `dec-vt420/rectangles/decera-erases-rectangle#erase`: Readback: screen checksum (DECRQCRA)
- Note from test `dec-vt420/rectangles/decera-erases-rectangle#demo`: Readback: screen checksum (DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-rectangles-decsera-skips-protected-cells"></a>

## ✅ Erasing a block but keeping protected text

Text can be marked as protected when it is written. A selective block erase then clears a rectangle of the screen but leaves protected text in place, which is how forms keep their labels while the answers typed into them are cleared.

**What you should see:** Row 8 shows only the words THESE WORDS WERE PROTECTED; the rows of x's on rows 8 and 10 have been erased. The words were written as protected text between unprotected x's, and the whole area was then selectively erased. If the protected words are gone too, protection was ignored; if x's remain, the erase did not happen.

![Erasing a block but keeping protected text on xterm acting as a VT520 (test demo)](run.lisp.evidence/2026-12-03T000816Z-a817/1/12/captures/dec-vt420-rectangles-decsera-skips-protected-cells--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/rectangles/decsera-skips-protected-cells/README.md)

<sub>`dec-vt420/rectangles/decsera-skips-protected-cells` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/rectangles/decsera-skips-protected-cells#selective` ✅, `dec-vt420/rectangles/decsera-skips-protected-cells#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T000816Z-a817`, whole run, recorded 2026-12-03T00:08:16Z, level limit 5.
- Terminal `xterm-520 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f672d8b9bb61a75d0bdbe4a007f8d9317a608e545d1191df289cc081efc1a747.
- Note from test `dec-vt420/rectangles/decsera-skips-protected-cells#selective`: Readback: screen checksum (DECRQCRA)
- Note from test `dec-vt420/rectangles/decsera-skips-protected-cells#demo`: Readback: screen checksum (DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-rectangles-deccara-changes-attributes"></a>

## ✅ (animation not verified) Highlighting a block of text that is already on the screen

A program can make text that is already on the screen bold, underlined, blinking or reversed, or turn those effects off, over a rectangular block, without sending the text again. Menus and forms use it to highlight the current choice.

**What you should see:** Row 8 has THESE ARE REVERSED in reversed colours, with the words around it plain; the sentence was written plain and only the middle words were then highlighted. Row 14 was written blinking, then blinking was cleared only from STEADY: BLINKING flashes on and off while STEADY stays visible. Neither change rewrote the words.

![Highlighting a block of text that is already on the screen on xterm acting as a VT520 (test demo)](run.lisp.evidence/2026-12-03T000816Z-a817/1/16/captures/dec-vt420-rectangles-deccara-changes-attributes--demo.gif)

*No change seen during 4.0 seconds (target region).*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/rectangles/deccara-changes-attributes/README.md)

<sub>`dec-vt420/rectangles/deccara-changes-attributes` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/rectangles/deccara-changes-attributes#set-clear-blink` ✅, `dec-vt420/rectangles/deccara-changes-attributes#bold` ✅, `dec-vt420/rectangles/deccara-changes-attributes#clear-then-reverse` ✅, `dec-vt420/rectangles/deccara-changes-attributes#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T000816Z-a817`, whole run, recorded 2026-12-03T00:08:16Z, level limit 5.
- Terminal `xterm-520 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f672d8b9bb61a75d0bdbe4a007f8d9317a608e545d1191df289cc081efc1a747.
- Note from test `dec-vt420/rectangles/deccara-changes-attributes#set-clear-blink`: Readback: screen checksum (DECRQCRA)
- Note from test `dec-vt420/rectangles/deccara-changes-attributes#bold`: Readback: screen checksum (DECRQCRA)
- Note from test `dec-vt420/rectangles/deccara-changes-attributes#clear-then-reverse`: Readback: screen checksum (DECRQCRA)
- Note from test `dec-vt420/rectangles/deccara-changes-attributes#demo`: Readback: screen checksum (DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-rectangles-decrara-reverses-attributes"></a>

## ✅ (animation not verified) Flipping highlighting on and off over a block of text

A program can flip an effect such as bold or reverse video over a block of the screen: text that had the effect loses it and text that lacked it gains it. It is a quick way to show a selection, and to undo the same flip later.

**What you should see:** Rows 8 and 10 contain the same sentence, but row 10 has the reverse effect flipped: the outer words are highlighted and REVERSED WORDS is plain. On row 15, STEADY stays visible and BLINKING flashes on and off: blinking was first selected only for STEADY, then flipped over both words, turning it off on the first and on on the second.

![Flipping highlighting on and off over a block of text on xterm acting as a VT520 (test demo)](run.lisp.evidence/2026-12-03T000816Z-a817/1/19/captures/dec-vt420-rectangles-decrara-reverses-attributes--demo.gif)

*No change seen during 4.0 seconds (target region).*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/rectangles/decrara-reverses-attributes/README.md)

<sub>`dec-vt420/rectangles/decrara-reverses-attributes` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/rectangles/decrara-reverses-attributes#toggle-blink` ✅, `dec-vt420/rectangles/decrara-reverses-attributes#toggle-bold` ✅, `dec-vt420/rectangles/decrara-reverses-attributes#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T000816Z-a817`, whole run, recorded 2026-12-03T00:08:16Z, level limit 5.
- Terminal `xterm-520 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f672d8b9bb61a75d0bdbe4a007f8d9317a608e545d1191df289cc081efc1a747.
- Note from test `dec-vt420/rectangles/decrara-reverses-attributes#toggle-blink`: Readback: screen checksum (DECRQCRA)
- Note from test `dec-vt420/rectangles/decrara-reverses-attributes#toggle-bold`: Readback: screen checksum (DECRQCRA)
- Note from test `dec-vt420/rectangles/decrara-reverses-attributes#demo`: Readback: screen checksum (DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-rectangles-decsace-selects-rectangle-or-stream"></a>

## ✅ Highlighting a rectangle or a run of text

When a program highlights a block of text that is already on the screen, it can choose between an exact rectangle, as for a table column, and a run of text from one position to another that wraps from line to line, as for a selected passage of prose.

**What you should see:** Two blocks of three rows of letters, the left one higher up than the right one. In the left block a rectangle in the middle, the same width on all three rows, is in reverse video. In the right block the reverse video starts in the middle of the first row, covers the whole second row, and stops in the middle of the third row, like a selected passage. If both blocks show a rectangle, or both a passage, the choice was ignored.

![Highlighting a rectangle or a run of text on xterm acting as a VT520 (test demo)](run.lisp.evidence/2026-12-03T000816Z-a817/1/22/captures/dec-vt420-rectangles-decsace-selects-rectangle-or-stream--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/rectangles/decsace-selects-rectangle-or-stream/README.md)

<sub>`dec-vt420/rectangles/decsace-selects-rectangle-or-stream` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#rectangle` ✅, `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#stream` ✅, `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T000816Z-a817`, whole run, recorded 2026-12-03T00:08:16Z, level limit 5.
- Terminal `xterm-520 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f672d8b9bb61a75d0bdbe4a007f8d9317a608e545d1191df289cc081efc1a747.
- Note from test `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#rectangle`: Readback: screen checksum (DECRQCRA)
- Note from test `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#stream`: Readback: screen checksum (DECRQCRA)
- Note from test `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#demo`: Readback: screen checksum (DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

## The numbers

**Det-score** is the share of behaviours with a definite answer that passed: passes divided by passes, failures, documented deviations and missing required features. It shows as — when fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead.

**Coverage** is the share of the behaviours that apply to this terminal whose outcome could be determined at all; the rest could not be observed or the test hit an error.

The **measured set** counts every behaviour whose rule can be scored: verified rules, rules still being verified, rules awaiting re-verification and drafts. A measurement records what the terminal did, not how recently the rule was checked. Results for a rule that is disputed or unsettled are shown but never scored. The **verified-only set** counts only the behaviours whose rule is verified today.

Each table has one row for the whole standard and one row per standard its behaviours come from; *(own)* marks the behaviours that standard defines itself or changes for this one, and another standard appears only when it contributes behaviours to that set. The columns count behaviours: *n* in the set, then *pass*, *fail*, *dev* (deviates in a documented way), *unsup* (a required feature is missing), *unobs* (could not be observed), *n/a* (does not apply to this terminal) and *err* (the test could not run).

The **probe** records what the terminal said about itself when asked (its device attributes, version and screen size); it is reported, never scored.

The **by DEC level** tables count the same behaviours again, split by the DEC conformance level at which each first appears: Level 1 is the VT102, Level 2 the VT220, Level 3 the VT320, Level 4 the VT420 and Level 5 the VT520. The cumulative row adds the levels up. This terminal's device attributes claim Level 5; a row above that is marked *not claimed on the wire*. Passes on such a row show a terminal doing more than it claims; ttest reports that and draws no verdict from it.

### Measured set

Statuses counted: verified, verified-provisional, awaiting-reverification, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt520 | 100% (12/12) | 100% (12/12) | 12 | 12 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt520 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt420 (own) | — (7/7, n<10) | 100% (7/7) | 7 | 7 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt220 (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | — (3/3, n<10) | 100% (3/3) | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |

**Measured set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | — (4/4, n<10) | 100% (4/4) | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 |
| L2 dec-vt220 | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| L3 dec-vt320 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L4 dec-vt420 | — (7/7, n<10) | 100% (7/7) | 7 | 7 | 0 | 0 | 0 | 0 | 0 | 0 |
| L5 dec-vt520 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| cumulative L1–L5 | 100% (12/12) | 100% (12/12) | 12 | 12 | 0 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt520 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt520 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

**Verified-only set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L2 dec-vt220 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L3 dec-vt320 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L4 dec-vt420 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L5 dec-vt520 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| cumulative L1–L5 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Probe

| | |
|---|---|
| device attributes (DA1) | `?65;1;2;6;9;15;16;17;18;21;22;28;29c` |
| secondary device attributes (DA2) | `>64;412;0c` |
| version (XTVERSION) | `XTerm(412)` |
| screen size | 24 rows × 80 columns, found by asking the window size |
| DEC level claimed on the wire | Level 5 |
| mode report (DECRQM) | `:answered` |
| setting report (DECRQSS) | `:answered` |
| cursor and tab-stop report (DECRQPSR) | `:answered` |
| xterm policy (OSC 60/61) | `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))` |
| screen checksum (DECRQCRA) | `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)` |
| screen print (Media Copy) | `(:calibrated :format :attributed :attributes (:bold :underline :blink :reverse :invisible) :rows 24 :dumps ("c4a77fe90b6d25f4046fd218778fa1d8069a699f717749cf6464c0230f2dbd2c" "12d4710156b73c1d7ca34bd4253663fcfe2e144d2bd0cc0a3f875e263fcaf02e"))` |
| level limit (--max-level) | `5` |

<details><summary>About this capture</summary>

- Run `2026-12-03T000816Z-a817`, whole run, recorded 2026-12-03T00:08:16Z, level limit 5.
- Terminal `xterm-520 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f672d8b9bb61a75d0bdbe4a007f8d9317a608e545d1191df289cc081efc1a747.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints, with bold, underline, blink, reverse and invisible. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- This run was limited to what a genuine DEC Level 5 terminal can answer (--max-level 5), whatever this terminal answers beyond that.

<sub>Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.</sub>
