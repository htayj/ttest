# How libghostty-vt, Ghostty's terminal library (no window) did against DEC VT520 / VT525 (DEC Level 5)

The terminal-emulation library from the Ghostty project, driven directly by ttest with no window and no tty. It is not the Ghostty application, so these results say nothing about Ghostty itself. Its pictures are drawn by ttest from the library's screen contents, not screenshots.

This run recorded outcomes for 8 behaviours: 5 pass, 3 fail.

<sub>ttest scorecard · terminal `ghostty-vt` 0.1.0-unstable-2026-08-06 · standard `dec-vt520`</sub>

Scope: cross-check only; this terminal does not declare this claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ✅ pass | [Saving and restoring the text style](#dec-vt100-cursor-decsc-saves-graphic-rendition) | Along with the cursor position, the terminal remembers the current text style, such as reverse video, when a program saves the cursor, and brings it back on restore. |
| ✅ pass | [Text styles add up](#dec-vt100-sgr-sgr-attributes-combine) | With the Advanced Video Option fitted, bold, underline, blinking and reverse video are separate switches. |
| ✅ pass | [A text style stays on when the cursor moves](#dec-vt100-sgr-sgr-persists-across-cursor-moves) | Once a style such as reverse video is on, every character written gets it until the program switches it off, even after the cursor jumps elsewhere or starts a new line. |
| ✅ pass | [Erasing leaves plain blanks, whatever the style](#dec-vt100-sgr-erase-leaves-cells-unattributed) | When part of the screen is erased while a style such as reverse video is on, the erased area becomes ordinary empty space, not a bar of reversed blanks. |
| ❌ fail | [Highlighting a block of text that is already on the screen](#dec-vt420-rectangles-deccara-changes-attributes) | A program can make text that is already on the screen bold, underlined, blinking or reversed, or turn those effects off, over a rectangular block, without sending the text again. |
| ❌ fail | [Flipping highlighting on and off over a block of text](#dec-vt420-rectangles-decrara-reverses-attributes) | A program can flip an effect such as bold or reverse video over a block of the screen: text that had the effect loses it and text that lacked it gains it. |
| ❌ fail | [Highlighting a rectangle or a run of text](#dec-vt420-rectangles-decsace-selects-rectangle-or-stream) | When a program highlights a block of text that is already on the screen, it can choose between an exact rectangle, as for a table column, and a run of text from one position to another that wraps from line to line, as for a selected passage of prose. |

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on libghostty-vt, Ghostty's terminal library (no window) (test demo)](run.lisp.evidence/instances/1/4/run.lisp.evidence/ecma-48/reports/cpr-reply--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 9, column 37
+--------------------------------------------------------------------------------+
|Asking the terminal where the cursor is                                         |
|                                                                                |
|The cursor was moved into the gap of the brackets below (row 6, column 20)      |
|and the terminal was asked to report where it is.                               |
|                                                                                |
|                  [ ]  <- the cursor was moved into this gap                    |
|                                                                                |
|Correct answer:      ESC [ 6 ; 2 0 R   (row 6, column 20)                       |
|Terminal answered:   ESC [ 6 ; 2 0 R                                            |
|                                                                                |
|The two lines above should match exactly.                                       |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T214012Z-7ed4`, whole run, recorded 2026-11-28T21:40:12Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `ec5a8ec463165ac3c983449b3a5f4231c193a7c5`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-graphic-rendition"></a>

## ✅ Saving and restoring the text style

Along with the cursor position, the terminal remembers the current text style, such as reverse video, when a program saves the cursor, and brings it back on restore. A program can therefore draw something in a different style elsewhere and return without having to remember how it was writing before.

**What you should see:** Row 6 shows REVERSE in reversed colours and row 8 shows normal in ordinary letters. Row 10 shows BLINKING flashing on and off. Each word was written after restoring a saved cursor and text style, with a different style selected in between. Missing reverse video, blinking, or plain text means a style was not restored.

No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.

![Saving and restoring the text style on libghostty-vt, Ghostty's terminal library (no window) (test demo)](run.lisp.evidence/instances/1/8/run.lisp.evidence/dec-vt100/cursor/decsc-saves-graphic-rendition--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 1
+--------------------------------------------------------------------------------+
|Saving and restoring the text style                                             |
|                                                                                |
|Each word was written right after restoring a saved cursor; the style was       |
|changed in between, so only the restore can bring the saved style back.         |
|                                                                                |
|saved with reverse video on  ->  REVERSE                                        |
|                                                                                |
|saved with no style          ->  normal                                         |
|                                                                                |
|saved with blinking on       ->  BLINKING                                       |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-graphic-rendition/README.md)

<sub>`dec-vt100/cursor/decsc-saves-graphic-rendition` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-blink` ✅, `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-reverse` ✅, `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-plain` ✅, `dec-vt100/cursor/decsc-saves-graphic-rendition#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T214012Z-7ed4`, whole run, recorded 2026-11-28T21:40:12Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `ec5a8ec463165ac3c983449b3a5f4231c193a7c5`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-blink`: (:route :grid-attributes)
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-reverse`: (:route :grid-attributes)
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-plain`: (:route :grid-attributes)
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#demo`: No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.
- Picture check for snapshot default: visual-unconfirmed (No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.).

</details>

<a id="dec-vt100-sgr-sgr-attributes-combine"></a>

## ✅ Text styles add up

With the Advanced Video Option fitted, bold, underline, blinking and reverse video are separate switches. Turning one on does not turn another off, so a program can show a word both bold and underlined. The base VT100 without that add-on cannot display these combinations.

**What you should see:** Row 6 shows ALL bold, underlined and reversed, flashing on and off. Row 8 shows BU bold and underlined, switched on one after the other, and staying steady. If styles replace each other rather than adding up, one or more of these effects is missing.

No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.

![Text styles add up on libghostty-vt, Ghostty's terminal library (no window) (test demo)](run.lisp.evidence/instances/1/14/run.lisp.evidence/dec-vt100/sgr/sgr-attributes-combine--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 1
+--------------------------------------------------------------------------------+
|Text styles add up                                                              |
|                                                                                |
|Bold, underline, blink and reverse video are separate switches.                 |
|                                                                                |
|                                                                                |
|all four switched on at once     -> ALL                                         |
|                                                                                |
|bold, then underline switched on -> BU                                          |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/sgr/sgr-attributes-combine/README.md)

<sub>`dec-vt100/sgr/sgr-attributes-combine` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/sgr/sgr-attributes-combine#one-sgr` ✅, `dec-vt100/sgr/sgr-attributes-combine#separate-sgrs` ✅, `dec-vt100/sgr/sgr-attributes-combine#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T214012Z-7ed4`, whole run, recorded 2026-11-28T21:40:12Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `ec5a8ec463165ac3c983449b3a5f4231c193a7c5`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt100/sgr/sgr-attributes-combine#one-sgr`: (:route :grid-attributes)
- Note from test `dec-vt100/sgr/sgr-attributes-combine#separate-sgrs`: (:route :grid-attributes)
- Note from test `dec-vt100/sgr/sgr-attributes-combine#demo`: No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.
- Picture check for snapshot default: visual-unconfirmed (No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.).

</details>

<a id="dec-vt100-sgr-sgr-persists-across-cursor-moves"></a>

## ✅ A text style stays on when the cursor moves

Once a style such as reverse video is on, every character written gets it until the program switches it off, even after the cursor jumps elsewhere or starts a new line. Programs that draw a highlighted block line by line depend on not having to repeat the style each time.

**What you should see:** The words one, two and three are all in reverse video: reverse video was switched on once before one, and the cursor then jumped to row 8 for two and started a new line for three. When the style is dropped on a cursor move, two or three comes out in ordinary letters.

![A text style stays on when the cursor moves on libghostty-vt, Ghostty's terminal library (no window) (test demo)](run.lisp.evidence/instances/1/17/run.lisp.evidence/dec-vt100/sgr/sgr-persists-across-cursor-moves--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 1
+--------------------------------------------------------------------------------+
|A text style stays on when the cursor moves                                     |
|                                                                                |
|Reverse video was switched on once, before "one". The cursor then jumped        |
|to row 8 for "two" and started a new line for "three". All three words          |
|should be in reverse video.                                                     |
|                                                                                |
|                   one                                                          |
|                   two                                                          |
|three                                                                           |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/sgr/sgr-persists-across-cursor-moves/README.md)

<sub>`dec-vt100/sgr/sgr-persists-across-cursor-moves` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cup` ✅, `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cr-lf` ✅, `dec-vt100/sgr/sgr-persists-across-cursor-moves#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T214012Z-7ed4`, whole run, recorded 2026-11-28T21:40:12Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `ec5a8ec463165ac3c983449b3a5f4231c193a7c5`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cup`: (:route :grid-attributes)
- Note from test `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cr-lf`: (:route :grid-attributes)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-sgr-erase-leaves-cells-unattributed"></a>

## ✅ Erasing leaves plain blanks, whatever the style

When part of the screen is erased while a style such as reverse video is on, the erased area becomes ordinary empty space, not a bar of reversed blanks. Programs that erase a line while highlighting is on rely on not leaving coloured bars behind.

**What you should see:** Rows 6 and 8 each show the word keep followed by empty space: the rest of each row was erased (with an erase-line and an erase-display command) while reverse video was on. When erasing uses the current style, the erased part shows as a long light bar.

![Erasing leaves plain blanks, whatever the style on libghostty-vt, Ghostty's terminal library (no window) (test demo)](run.lisp.evidence/instances/1/11/run.lisp.evidence/dec-vt100/sgr/erase-leaves-cells-unattributed--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 1, column 60
+--------------------------------------------------------------------------------+
|Erasing leaves plain blanks, whatever the style                                 |
|                                                                                |
|Rows 6 and 8 were full of x's. After "keep", the rest of row 6 was erased       |
|by erase-line and everything from row 8 on by erase-display, both with          |
|reverse video on. The erased space must be plain, not a light bar.              |
|keep                                                                            |
|                                                                                |
|keep                                                                            |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/sgr/erase-leaves-cells-unattributed/README.md)

<sub>`dec-vt100/sgr/erase-leaves-cells-unattributed` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/sgr/erase-leaves-cells-unattributed#el` ✅, `dec-vt100/sgr/erase-leaves-cells-unattributed#ed` ✅, `dec-vt100/sgr/erase-leaves-cells-unattributed#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T214012Z-7ed4`, whole run, recorded 2026-11-28T21:40:12Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `ec5a8ec463165ac3c983449b3a5f4231c193a7c5`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt100/sgr/erase-leaves-cells-unattributed#el`: (:route :grid-attributes)
- Note from test `dec-vt100/sgr/erase-leaves-cells-unattributed#ed`: (:route :grid-attributes)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-rectangles-deccara-changes-attributes"></a>

## ❌ Highlighting a block of text that is already on the screen

A program can make text that is already on the screen bold, underlined, blinking or reversed, or turn those effects off, over a rectangular block, without sending the text again. Menus and forms use it to highlight the current choice.

**What you should see:** Row 8 has THESE ARE REVERSED in reversed colours, with the words around it plain; the sentence was written plain and only the middle words were then highlighted. Row 14 was written blinking, then blinking was cleared only from STEADY: BLINKING flashes on and off while STEADY stays visible. Neither change rewrote the words.

No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.

![Highlighting a block of text that is already on the screen on libghostty-vt, Ghostty's terminal library (no window) (test demo)](run.lisp.evidence/instances/1/21/run.lisp.evidence/dec-vt420/rectangles/deccara-changes-attributes--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Highlighting a block of text that is already on the screen                      |
|                                                                                |
|The sentence on row 8 was written plain. Then the terminal was asked to         |
|reverse the colours of the block holding the three middle words.                |
|                                                                                |
|                                                                                |
|                                                                                |
|         These words stay plain, THESE ARE REVERSED, these stay plain.          |
|                                                                                |
|                                                                                |
|Only THESE ARE REVERSED should be highlighted.                                  |
|                                                                                |
|                                                                                |
|BLINKING STEADY                                                                 |
|                                                                                |
|                                                                                |
|Both words blinked; the block operation made only STEADY stop blinking.         |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *set-clear-blink*: expected the cell at row 5, column 10 to hold “A”; the cell at row 5, column 10 held “A”
- Test *bold*: expected the cell at row 5, column 10 to hold “A”; the cell at row 5, column 10 held “A”; expected the cell at row 5, column 11 to hold “B”; the cell at row 5, column 11 held “B”; expected the cell at row 5, column 12 to hold “C”; the cell at row 5, column 12 held “C”
- Test *clear-then-reverse*: expected the cell at row 5, column 10 to hold “A”; the cell at row 5, column 10 held “A”; expected the cell at row 5, column 12 to hold “C”; the cell at row 5, column 12 held “C”; expected the cell at row 5, column 14 to hold “E”; the cell at row 5, column 14 held “E”
- Test *demo*: expected the cell at row 8, column 34 to hold “T”; the cell at row 8, column 34 held “T”; expected the cell at row 8, column 51 to hold “D”; the cell at row 8, column 51 held “D”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/rectangles/deccara-changes-attributes/README.md)

<sub>`dec-vt420/rectangles/deccara-changes-attributes` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/rectangles/deccara-changes-attributes#set-clear-blink` ❌, `dec-vt420/rectangles/deccara-changes-attributes#bold` ❌, `dec-vt420/rectangles/deccara-changes-attributes#clear-then-reverse` ❌, `dec-vt420/rectangles/deccara-changes-attributes#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T214012Z-7ed4`, whole run, recorded 2026-11-28T21:40:12Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `ec5a8ec463165ac3c983449b3a5f4231c193a7c5`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt420/rectangles/deccara-changes-attributes#set-clear-blink`: (:route :grid-attributes)
- Note from test `dec-vt420/rectangles/deccara-changes-attributes#bold`: (:route :grid-attributes)
- Note from test `dec-vt420/rectangles/deccara-changes-attributes#clear-then-reverse`: (:route :grid-attributes)
- Note from test `dec-vt420/rectangles/deccara-changes-attributes#demo`: (:route :grid-attributes); No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.
- Picture check for snapshot default: visual-unconfirmed (No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.).

</details>

<a id="dec-vt420-rectangles-decrara-reverses-attributes"></a>

## ❌ Flipping highlighting on and off over a block of text

A program can flip an effect such as bold or reverse video over a block of the screen: text that had the effect loses it and text that lacked it gains it. It is a quick way to show a selection, and to undo the same flip later.

**What you should see:** Rows 8 and 10 contain the same sentence, but row 10 has the reverse effect flipped: the outer words are highlighted and REVERSED WORDS is plain. On row 15, STEADY stays visible and BLINKING flashes on and off: blinking was first selected only for STEADY, then flipped over both words, turning it off on the first and on on the second.

No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.

![Flipping highlighting on and off over a block of text on libghostty-vt, Ghostty's terminal library (no window) (test demo)](run.lisp.evidence/instances/1/24/run.lisp.evidence/dec-vt420/rectangles/decrara-reverses-attributes--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Flipping highlighting on and off over a block of text                           |
|                                                                                |
|Rows 8 and 10 were written the same way. Then the reverse effect was            |
|flipped over the whole sentence on row 10 only.                                 |
|                                                                                |
|                                                                                |
|                                                                                |
|         plain words, REVERSED WORDS, plain words                               |
|                                                                                |
|         plain words, REVERSED WORDS, plain words                               |
|                                                                                |
|                                                                                |
|Row 10 should be the opposite of row 8: highlighted where row 8 is plain.       |
|                                                                                |
|STEADY BLINKING                                                                 |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *toggle-blink*: expected the cell at row 5, column 10 to hold “A”; the cell at row 5, column 10 held “A”; expected the cell at row 5, column 11 to hold “B”; the cell at row 5, column 11 held “B”
- Test *toggle-bold*: expected the cell at row 5, column 10 to hold “A”; the cell at row 5, column 10 held “A”; expected the cell at row 5, column 11 to hold “B”; the cell at row 5, column 11 held “B”; expected the cell at row 5, column 12 to hold “C”; the cell at row 5, column 12 held “C”; expected the cell at row 5, column 13 to hold “D”; the cell at row 5, column 13 held “D”
- Test *demo*: expected the cell at row 10, column 10 to hold “p”; the cell at row 10, column 10 held “p”; expected the cell at row 10, column 23 to hold “R”; the cell at row 10, column 23 held “R”; expected the cell at row 10, column 36 to hold “S”; the cell at row 10, column 36 held “S”; expected the cell at row 10, column 49 to hold “s”; the cell at row 10, column 49 held “s”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/rectangles/decrara-reverses-attributes/README.md)

<sub>`dec-vt420/rectangles/decrara-reverses-attributes` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/rectangles/decrara-reverses-attributes#toggle-blink` ❌, `dec-vt420/rectangles/decrara-reverses-attributes#toggle-bold` ❌, `dec-vt420/rectangles/decrara-reverses-attributes#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T214012Z-7ed4`, whole run, recorded 2026-11-28T21:40:12Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `ec5a8ec463165ac3c983449b3a5f4231c193a7c5`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt420/rectangles/decrara-reverses-attributes#toggle-blink`: (:route :grid-attributes)
- Note from test `dec-vt420/rectangles/decrara-reverses-attributes#toggle-bold`: (:route :grid-attributes)
- Note from test `dec-vt420/rectangles/decrara-reverses-attributes#demo`: (:route :grid-attributes); No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.
- Picture check for snapshot default: visual-unconfirmed (No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.).

</details>

<a id="dec-vt420-rectangles-decsace-selects-rectangle-or-stream"></a>

## ❌ Highlighting a rectangle or a run of text

When a program highlights a block of text that is already on the screen, it can choose between an exact rectangle, as for a table column, and a run of text from one position to another that wraps from line to line, as for a selected passage of prose.

**What you should see:** Two blocks of three rows of letters, the left one higher up than the right one. In the left block a rectangle in the middle, the same width on all three rows, is in reverse video. In the right block the reverse video starts in the middle of the first row, covers the whole second row, and stops in the middle of the third row, like a selected passage. If both blocks show a rectangle, or both a passage, the choice was ignored.

![Highlighting a rectangle or a run of text on libghostty-vt, Ghostty's terminal library (no window) (test demo)](run.lisp.evidence/instances/1/27/run.lisp.evidence/dec-vt420/rectangles/decsace-selects-rectangle-or-stream--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Highlighting a rectangle or a run of text                                       |
|                                                                                |
|The same highlight request, from the 6th letter of the top row to the           |
|15th of the bottom row, went to each block: left as a rectangle, right          |
|as a run of text.                                                               |
|                                                                                |
|    abcdefghijklmnopqrst                                                        |
|    abcdefghijklmnopqrst                                                        |
|    abcdefghijklmnopqrst                                                        |
|                                                                                |
|                                            abcdefghijklmnopqrst                |
|                                            abcdefghijklmnopqrst                |
|                                            abcdefghijklmnopqrst                |
|                                                                                |
|Left: a reversed rectangle. Right: reversed from mid top row to mid bottom.     |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *rectangle*: expected the cell at row 5, column 4 to hold “D”; the cell at row 5, column 4 held “D”; expected the cell at row 5, column 6 to hold “F”; the cell at row 5, column 6 held “F”; expected the cell at row 6, column 5 to hold “E”; the cell at row 6, column 5 held “E”
- Test *stream*: expected the cell at row 5, column 4 to hold “D”; the cell at row 5, column 4 held “D”; expected the cell at row 5, column 8 to hold “H”; the cell at row 5, column 8 held “H”; expected the cell at row 6, column 2 to hold “B”; the cell at row 6, column 2 held “B”; expected the cell at row 6, column 6 to hold “F”; the cell at row 6, column 6 held “F”
- Test *demo*: expected the cell at row 8, column 12 to hold “h”; the cell at row 8, column 12 held “h”; expected the cell at row 12, column 46 to hold “b”; the cell at row 12, column 46 held “b”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/rectangles/decsace-selects-rectangle-or-stream/README.md)

<sub>`dec-vt420/rectangles/decsace-selects-rectangle-or-stream` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#rectangle` ❌, `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#stream` ❌, `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T214012Z-7ed4`, whole run, recorded 2026-11-28T21:40:12Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `ec5a8ec463165ac3c983449b3a5f4231c193a7c5`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#rectangle`: (:route :grid-attributes)
- Note from test `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#stream`: (:route :grid-attributes)
- Note from test `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#demo`: (:route :grid-attributes)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

## The numbers

**Det-score** is the share of behaviours with a definite answer that passed: passes divided by passes, failures, documented deviations and missing required features. It shows as — when fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead.

**Coverage** is the share of the behaviours that apply to this terminal whose outcome could be determined at all; the rest could not be observed or the test hit an error.

The **headline set** counts only behaviours whose sources have been checked and verified; the **provisional set** also counts behaviours still being verified, so it is less certain. Neither set counts behaviours awaiting re-verification.

Each table has one row for the whole standard and one row per standard its behaviours come from; *(own)* marks the behaviours that standard defines itself or changes for this one, and another standard appears only when it contributes behaviours to that set. The columns count behaviours: *n* in the set, then *pass*, *fail*, *dev* (deviates in a documented way), *unsup* (a required feature is missing), *unobs* (could not be observed), *n/a* (does not apply to this terminal) and *err* (the test could not run).

The **probe** records what the terminal said about itself when asked (its device attributes, version and screen size); it is reported, never scored.

The **by DEC level** tables count the same behaviours again, split by the DEC conformance level at which each first appears: Level 1 is the VT102, Level 2 the VT220, Level 3 the VT320, Level 4 the VT420 and Level 5 the VT520. The cumulative row adds the levels up. This terminal's device attributes claim Level 2; a row above that is marked *not claimed on the wire*. Passes on such a row show a terminal doing more than it claims; ttest reports that and draws no verdict from it.

### Headline set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt520 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt520 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

**Headline set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L2 dec-vt220 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L3 dec-vt320 (not claimed on the wire) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L4 dec-vt420 (not claimed on the wire) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L5 dec-vt520 (not claimed on the wire) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| cumulative L1–L5 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Provisional set

Statuses counted: verified, verified-provisional, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt520 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt520 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

**Provisional set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L2 dec-vt220 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L3 dec-vt320 (not claimed on the wire) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L4 dec-vt420 (not claimed on the wire) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L5 dec-vt520 (not claimed on the wire) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| cumulative L1–L5 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Probe

| | |
|---|---|
| device attributes (DA1) | `?62;22c` |
| secondary device attributes (DA2) | `>1;0;0c` |
| version (XTVERSION) | `libghostty` |
| screen size | 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is |
| DEC level claimed on the wire | Level 2 |
| mode report (DECRQM) | `:answered` |
| setting report (DECRQSS) | `:answered` |
| cursor and tab-stop report (DECRQPSR) | `:unanswered` |
| xterm policy (OSC 60/61) | `nil` |
| screen checksum (DECRQCRA) | `:unanswered` |

<details><summary>About this capture</summary>

- Run `2026-11-28T214012Z-7ed4`, whole run, recorded 2026-11-28T21:40:12Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `ec5a8ec463165ac3c983449b3a5f4231c193a7c5`
- Legacy capture: rendering environment unpinned.

</details>

**How ttest looked at the terminal**

- ttest reads the screen contents straight from the terminal library, so screen-content checks need no report from the terminal.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
