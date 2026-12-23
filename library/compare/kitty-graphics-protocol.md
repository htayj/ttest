# kitty terminal graphics protocol (APC G)

[About](#about) · [Behaviours](#behaviours) · [Results for 24 terminals](#results)

<a id="about"></a>

## About

The kitty graphics protocol lets a program send an image to a terminal and place it at a text cell. The program can keep the image in the terminal and show it again elsewhere.

### History

Kovid Goyal introduced the protocol in kitty 0.4.0 in October 2017. It supports raw pixel data and PNG images. A program can transmit and display a picture in one step or upload it under a number and refer to it later.

### Why it matters

Consider a file browser that displays thumbnails beside file names. When a row moves, the browser can ask the terminal to place the same image at a new position. Sending the pixels once saves traffic over a remote connection.

### In use today

The tests separate acceptance from drawing. One asks whether the terminal understands a tiny image. Another checks the positions and colours of three squares on the screen.

### References

- [Terminal graphics protocol](https://sw.kovidgoyal.net/kitty/graphics-protocol/)

<a id="behaviours"></a>

## Tested behaviours

The tests cover 8 behaviours. Captures come from passing runs. Illustrations show the expected screen or the messages exchanged.

<a id="from-kitty-graphics-protocol"></a>

### Defined in kitty terminal graphics protocol (APC G)

- [Red, green and blue squares on an otherwise blank screen](#b-kitty-graphics-protocol-graphics-opaque-rgb-placement)
- [Trying a tiny picture without keeping it](#b-kitty-graphics-protocol-graphics-query-rgb-replies)
- [Rejecting two conflicting picture identifiers](#b-kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix)
- [A trial picture is not saved for later display](#b-kitty-graphics-protocol-graphics-query-does-not-store)
- [Saving a picture without asking to show it](#b-kitty-graphics-protocol-graphics-transmission-acknowledged)
- [Acknowledging a request to show a saved red square](#b-kitty-graphics-protocol-graphics-placement-acknowledged)
- [Asking for a picture that was never saved](#b-kitty-graphics-protocol-graphics-missing-image-enoent)
- [Removing a saved picture so it cannot be shown again](#b-kitty-graphics-protocol-graphics-delete-frees-image)

<a id="b-kitty-graphics-protocol-graphics-opaque-rgb-placement"></a>

#### [Red, green and blue squares on an otherwise blank screen](../kitty-graphics-protocol/graphics/opaque-rgb-placement/README.md)

Programs can draw pictures at the text cursor. This test clears the screen, hides the cursor and puts one solid red, one solid green and one solid blue square in a row, using small raw pictures rather than image files. Nothing else is written on the screen, so the squares carry no labels there; the labelled illustration on this page shows where each one belongs. A reply from the terminal only confirms that it accepted a picture, so the squares themselves are checked.

**In practice.** A file browser can put a thumbnail beside each file name. Even a one-cell offset could make a picture appear beside the wrong file.

**Expected result.** Three solid squares, each 16 pixels across and 16 pixels high, start on row 12. Red starts in column 10, green in column 20 and blue in column 30. The rest of the screen stays blank.

```
        Column 10 Column 20 Column 30
        ↓         ↓         ↓
Row 12  Red       Green     Blue
```

**Illustration.** Each arrow marks the top left corner of a square. Only the squares appear on the terminal.

![Correct result for “Red, green and blue squares on an otherwise blank screen”](../../results/media/3b/3b0bbef841ff809b1af7c8099cfccda4773c9de7d70202c0431622817bab5977.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-graphics-protocol/_tests-1.md#c-8e0cc3f3e0e5)

<a id="b-kitty-graphics-protocol-graphics-query-rgb-replies"></a>

#### [Trying a tiny picture without keeping it](../kitty-graphics-protocol/graphics/query-rgb-replies/README.md)

A program can send one red dot as a trial picture. The terminal should report that it understood the dot without keeping an image. Here replies are explicitly enabled.

**In practice.** At startup, a file manager sends a tiny one-pixel trial image with the query action to check whether inline graphics work before falling back to block characters.

**Expected result.** The picture trial is invisible. Expected reply and Observed reply should both identify the trial image and end in OK. The terminal is also asked to identify itself after the trial so a missing graphics reply cannot leave the program waiting indefinitely.

![Correct result for “Trying a tiny picture without keeping it”](../kitty-graphics-protocol/graphics/query-rgb-replies/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-graphics-protocol/_tests-1.md#c-04963d68f4ee)

<a id="b-kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix"></a>

#### [Rejecting two conflicting picture identifiers](../kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix/README.md)

A picture request cannot name both an exact image and an image number. This trial deliberately supplies both and checks the standard error name, not the terminal-specific explanation.

**In practice.** If a picture request contains two conflicting identifiers, the error tells the viewer to correct the request before trying again.

**Expected result.** No picture should be drawn. Expected reply names EINVAL, and Observed reply should begin with the same identifier fields and EINVAL error name. Any explanation after the error name can differ or be absent.

![Correct result for “Rejecting two conflicting picture identifiers”](../kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-graphics-protocol/_tests-1.md#c-5bb32351f9d7)

<a id="b-kitty-graphics-protocol-graphics-query-does-not-store"></a>

#### [A trial picture is not saved for later display](../kitty-graphics-protocol/graphics/query-does-not-store/README.md)

Trying a picture is different from saving it. After a successful trial, this program asks to display that same image; the terminal should say that there is no saved image.

**In practice.** A thumbnail viewer can try out the protocol without leaving a test image in the terminal. It must upload the real picture before asking to show it.

**Expected result.** No picture should be drawn. The trial first receives OK. Expected reply then names ENOENT for the attempted display, and Observed reply should start with that same image, placement and error name.

![Correct result for “A trial picture is not saved for later display”](../kitty-graphics-protocol/graphics/query-does-not-store/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-graphics-protocol/_tests-1.md#c-c7996172f037)

<a id="b-kitty-graphics-protocol-graphics-transmission-acknowledged"></a>

#### [Saving a picture without asking to show it](../kitty-graphics-protocol/graphics/transmission-acknowledged/README.md)

Programs can upload a small picture now and display it later. This trial sends a two-by-two red picture using the save-only action and asks for an acknowledgement.

**In practice.** A slide viewer can upload the next picture in advance and wait for confirmation before changing slides.

**Expected result.** Only the text labels should be visible; this is a save-only request, not a display request. Expected reply and Observed reply should identify the saved image and end in OK. This reply check does not prove that a picture can be drawn.

![Correct result for “Saving a picture without asking to show it”](../kitty-graphics-protocol/graphics/transmission-acknowledged/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-graphics-protocol/_tests-1.md#c-6b3d5c90b553)

<a id="b-kitty-graphics-protocol-graphics-placement-acknowledged"></a>

#### [Acknowledging a request to show a saved red square](../kitty-graphics-protocol/graphics/placement-acknowledged/README.md)

After saving a two-by-two red picture, the program asks to put it at a labelled location. The reply should name both the picture and this particular placement.

**In practice.** A program can put the same status icon in four pane headers. The placement number tells it which copy each reply refers to.

**Expected result.** A tiny red square should sit at row 12, column 10, immediately below the location label. Expected reply and Observed reply should end in OK and name the same image and placement. The scored claim here is the reply, not the square appearance.

![Correct result for “Acknowledging a request to show a saved red square”](../kitty-graphics-protocol/graphics/placement-acknowledged/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-graphics-protocol/_tests-1.md#c-ff725e9d47af)

<a id="b-kitty-graphics-protocol-graphics-missing-image-enoent"></a>

#### [Asking for a picture that was never saved](../kitty-graphics-protocol/graphics/missing-image-enoent/README.md)

An application may accidentally request an image the terminal does not have. The terminal should report a missing image rather than pretend the display request succeeded.

**In practice.** If the terminal discarded an older cached thumbnail to free memory, a missing-image reply tells the file manager to upload those pixels again.

**Expected result.** No picture should be drawn. Expected reply names ENOENT for the requested picture and placement, and Observed reply should begin with those same identifiers and error name. The explanation after the colon is not prescribed.

![Correct result for “Asking for a picture that was never saved”](../kitty-graphics-protocol/graphics/missing-image-enoent/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-graphics-protocol/_tests-1.md#c-e6fb0c0f2aac)

<a id="b-kitty-graphics-protocol-graphics-delete-frees-image"></a>

#### [Removing a saved picture so it cannot be shown again](../kitty-graphics-protocol/graphics/delete-frees-image/README.md)

The program saves a red picture, then deletes its stored data, not just a visible placement. A later attempt to show it should report that the picture is missing.

**In practice.** After you scroll past a directory of large photographs, a file viewer deletes the stored images by ID so the terminal frees their pixel memory.

**Expected result.** No picture should remain or appear. The upload first receives OK. After deletion, Expected reply names ENOENT for the display attempt, and Observed reply should begin with the same identifiers and error name.

![Correct result for “Removing a saved picture so it cannot be shown again”](../kitty-graphics-protocol/graphics/delete-frees-image/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-graphics-protocol/_tests-1.md#c-77b7ecc4fafc)

<a id="results"></a>

## Results

**[Compare individual tests](kitty-graphics-protocol/_tests-1.md)** · [All targets](../../README.md). Select a terminal for its results or a count to see those tests.

| Terminal | Passed / applicable | Failed | Unsupported | Inconclusive | Blocked |
|---|--:|--:|--:|--:|--:|
| [Alacritty](kitty-graphics-protocol/alacritty.md) | [0/16](kitty-graphics-protocol/alacritty.md) | 0 | [16](kitty-graphics-protocol/alacritty.md#tests-unsupported) | 0 | 0 |
| [common-term (cross-check)](kitty-graphics-protocol/common-term.md) | [0/16](kitty-graphics-protocol/common-term.md) | 0 | [14](kitty-graphics-protocol/common-term.md#tests-unsupported) | [2](kitty-graphics-protocol/common-term.md#tests-inconclusive) | 0 |
| [contour](kitty-graphics-protocol/contour.md) | [4/16](kitty-graphics-protocol/contour.md) | [12](kitty-graphics-protocol/contour.md#tests-failed) | 0 | 0 | 0 |
| [foot](kitty-graphics-protocol/foot.md) | [0/16](kitty-graphics-protocol/foot.md) | 0 | [16](kitty-graphics-protocol/foot.md#tests-unsupported) | 0 | 0 |
| [Ghostty](kitty-graphics-protocol/ghostty.md) | [16/16](kitty-graphics-protocol/ghostty.md) | 0 | 0 | 0 | 0 |
| [libghostty-vt (engine)](kitty-graphics-protocol/ghostty-vt.md) | [12/16](kitty-graphics-protocol/ghostty-vt.md) | 0 | [2](kitty-graphics-protocol/ghostty-vt.md#tests-unsupported) | [2](kitty-graphics-protocol/ghostty-vt.md#tests-inconclusive) | 0 |
| [kitty](kitty-graphics-protocol/kitty.md) | [16/16](kitty-graphics-protocol/kitty.md) | 0 | 0 | 0 | 0 |
| [rio](kitty-graphics-protocol/rio.md) | [16/16](kitty-graphics-protocol/rio.md) | 0 | 0 | 0 | 0 |
| [st](kitty-graphics-protocol/st.md) | [0/16](kitty-graphics-protocol/st.md) | 0 | [16](kitty-graphics-protocol/st.md#tests-unsupported) | 0 | 0 |
| [VT100 (emulated)](kitty-graphics-protocol/terminal-simulator-vt100.md) | [0/16](kitty-graphics-protocol/terminal-simulator-vt100.md) | 0 | [16](kitty-graphics-protocol/terminal-simulator-vt100.md#tests-unsupported) | 0 | 0 |
| [tmux in xterm](kitty-graphics-protocol/tmux-in-xterm.md) | [0/16](kitty-graphics-protocol/tmux-in-xterm.md) | 0 | [16](kitty-graphics-protocol/tmux-in-xterm.md#tests-unsupported) | 0 | 0 |
| [rxvt-unicode](kitty-graphics-protocol/urxvt.md) | [0/16](kitty-graphics-protocol/urxvt.md) | 0 | [16](kitty-graphics-protocol/urxvt.md#tests-unsupported) | 0 | 0 |
| [WezTerm](kitty-graphics-protocol/wezterm.md) | [4/16](kitty-graphics-protocol/wezterm.md) | 0 | [12](kitty-graphics-protocol/wezterm.md#tests-unsupported) | 0 | 0 |
| [WezTerm (kitty keys)](kitty-graphics-protocol/wezterm-kitty-keyboard.md) | [4/16](kitty-graphics-protocol/wezterm-kitty-keyboard.md) | 0 | [12](kitty-graphics-protocol/wezterm-kitty-keyboard.md#tests-unsupported) | 0 | 0 |
| [xterm](kitty-graphics-protocol/xterm.md) | [0/16](kitty-graphics-protocol/xterm.md) | 0 | [16](kitty-graphics-protocol/xterm.md#tests-unsupported) | 0 | 0 |
| [xterm VT102](kitty-graphics-protocol/xterm-102.md) | [0/16](kitty-graphics-protocol/xterm-102.md) | 0 | [16](kitty-graphics-protocol/xterm-102.md#tests-unsupported) | 0 | 0 |
| [xterm VT220](kitty-graphics-protocol/xterm-220.md) | [0/16](kitty-graphics-protocol/xterm-220.md) | 0 | [16](kitty-graphics-protocol/xterm-220.md#tests-unsupported) | 0 | 0 |
| [xterm VT220 (8-bit)](kitty-graphics-protocol/xterm-220-8bit.md) | [0/16](kitty-graphics-protocol/xterm-220-8bit.md) | 0 | [16](kitty-graphics-protocol/xterm-220-8bit.md#tests-unsupported) | 0 | 0 |
| [xterm VT220 (German)](kitty-graphics-protocol/xterm-220-nrcs.md) | [0/16](kitty-graphics-protocol/xterm-220-nrcs.md) | 0 | [16](kitty-graphics-protocol/xterm-220-nrcs.md#tests-unsupported) | 0 | 0 |
| [xterm VT220 (UDK)](kitty-graphics-protocol/xterm-220-udk.md) | [0/16](kitty-graphics-protocol/xterm-220-udk.md) | 0 | [16](kitty-graphics-protocol/xterm-220-udk.md#tests-unsupported) | 0 | 0 |
| [xterm VT320](kitty-graphics-protocol/xterm-320.md) | [0/16](kitty-graphics-protocol/xterm-320.md) | 0 | [16](kitty-graphics-protocol/xterm-320.md#tests-unsupported) | 0 | 0 |
| [xterm VT420](kitty-graphics-protocol/xterm-420.md) | [0/16](kitty-graphics-protocol/xterm-420.md) | 0 | [16](kitty-graphics-protocol/xterm-420.md#tests-unsupported) | 0 | 0 |
| [xterm VT520](kitty-graphics-protocol/xterm-520.md) | [0/16](kitty-graphics-protocol/xterm-520.md) | 0 | [16](kitty-graphics-protocol/xterm-520.md#tests-unsupported) | 0 | 0 |
| [xterm VT525](kitty-graphics-protocol/xterm-525.md) | [0/16](kitty-graphics-protocol/xterm-525.md) | 0 | [16](kitty-graphics-protocol/xterm-525.md#tests-unsupported) | 0 | 0 |

The total includes unsupported, blocked and inconclusive tests. Unsupported applies to the requested feature or report. A blocked test lacked a prerequisite, confirmed input or a usable run. An inconclusive test ran without enough evidence for a verdict. Tests that do not apply to a configuration are excluded.

<details><summary>Compare whole behaviours from direct runs</summary>

A behaviour can involve several tests. This table groups them by behaviour and shows runs made for this standard. The totals above also count identical tests that the same terminal ran for other standards.

Each row is one behaviour that the kitty terminal graphics protocol (APC G) scorecard counts, and each column is a terminal with its own scorecard for it, in the order of the [overview](../../README.md). A mark opens that terminal's scorecard at the behaviour; the behaviour's name opens its page in the [behaviour library](../README.md). Every cell comes from that column's own scorecard; nothing is taken from another terminal or another standard.

✅ passed · ❌ failed · 🚫 not supported · ➖ does not apply · ❔ no definite result, followed by the reason. A blank cell has no result on that behaviour scorecard. The last row, “gave a definite result”, counts for each terminal how many of the behaviours that apply gave a definite result, out of how many apply.

| behaviour | [Alacritty](../../results/alacritty/kitty-graphics-protocol.card.md) | [common-term · cross-checks only](../../results/common-term/kitty-graphics-protocol.card.md) | [contour](../../results/contour/kitty-graphics-protocol.card.md) | [foot](../../results/foot/kitty-graphics-protocol.card.md) | [Ghostty](../../results/ghostty/kitty-graphics-protocol.card.md) | [libghostty-vt](../../results/ghostty-vt/kitty-graphics-protocol.card.md) | [kitty](../../results/kitty/kitty-graphics-protocol.card.md) | [rio](../../results/rio/kitty-graphics-protocol.card.md) | [st](../../results/st/kitty-graphics-protocol.card.md) | [VT100 (emulated)](../../results/terminal-simulator-vt100/kitty-graphics-protocol.card.md) | [tmux in xterm](../../results/tmux-in-xterm/kitty-graphics-protocol.card.md) | [rxvt-unicode](../../results/urxvt/kitty-graphics-protocol.card.md) | [WezTerm](../../results/wezterm/kitty-graphics-protocol.card.md) | [wezterm-kitty-keyboard](../../results/wezterm-kitty-keyboard/kitty-graphics-protocol.card.md) | [xterm](../../results/xterm/kitty-graphics-protocol.card.md) | [xterm VT102](../../results/xterm-102/kitty-graphics-protocol.card.md) | [xterm VT220](../../results/xterm-220/kitty-graphics-protocol.card.md) | [xterm VT220 (8-bit)](../../results/xterm-220-8bit/kitty-graphics-protocol.card.md) | [xterm VT220 (German)](../../results/xterm-220-nrcs/kitty-graphics-protocol.card.md) | [xterm VT220 (UDK)](../../results/xterm-220-udk/kitty-graphics-protocol.card.md) | [xterm VT320](../../results/xterm-320/kitty-graphics-protocol.card.md) | [xterm VT420](../../results/xterm-420/kitty-graphics-protocol.card.md) | [xterm VT520](../../results/xterm-520/kitty-graphics-protocol.card.md) | [xterm VT525](../../results/xterm-525/kitty-graphics-protocol.card.md) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| [Red, green and blue squares on an otherwise blank screen](../kitty-graphics-protocol/graphics/opaque-rgb-placement/README.md) <sub>`kitty-graphics-protocol/graphics/opaque-rgb-placement`</sub> | [🚫](../../results/alacritty/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-opaque-rgb-placement) | [❔ not checked yet](../../results/common-term/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-opaque-rgb-placement) | [❌](../../results/contour/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-opaque-rgb-placement) | [🚫](../../results/foot/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-opaque-rgb-placement) | [✅](../../results/ghostty/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-opaque-rgb-placement) | [❔ cannot be checked here](../../results/ghostty-vt/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-opaque-rgb-placement) | [✅](../../results/kitty/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-opaque-rgb-placement) | [✅](../../results/rio/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-opaque-rgb-placement) | [🚫](../../results/st/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-opaque-rgb-placement) | [🚫](../../results/terminal-simulator-vt100/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-opaque-rgb-placement) | [🚫](../../results/tmux-in-xterm/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-opaque-rgb-placement) | [🚫](../../results/urxvt/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-opaque-rgb-placement) | [✅](../../results/wezterm/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-opaque-rgb-placement) | [✅](../../results/wezterm-kitty-keyboard/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-opaque-rgb-placement) | [🚫](../../results/xterm/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-opaque-rgb-placement) | [🚫](../../results/xterm-102/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-opaque-rgb-placement) | [🚫](../../results/xterm-220/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-opaque-rgb-placement) | [🚫](../../results/xterm-220-8bit/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-opaque-rgb-placement) | [🚫](../../results/xterm-220-nrcs/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-opaque-rgb-placement) | [🚫](../../results/xterm-220-udk/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-opaque-rgb-placement) | [🚫](../../results/xterm-320/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-opaque-rgb-placement) | [🚫](../../results/xterm-420/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-opaque-rgb-placement) | [🚫](../../results/xterm-520/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-opaque-rgb-placement) | [🚫](../../results/xterm-525/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-opaque-rgb-placement) |
| [Trying a tiny picture without keeping it](../kitty-graphics-protocol/graphics/query-rgb-replies/README.md) <sub>`kitty-graphics-protocol/graphics/query-rgb-replies`</sub> | [🚫](../../results/alacritty/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-rgb-replies) | [🚫](../../results/common-term/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-rgb-replies) | [✅](../../results/contour/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-rgb-replies) | [🚫](../../results/foot/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-rgb-replies) | [✅](../../results/ghostty/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-rgb-replies) | [✅](../../results/ghostty-vt/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-rgb-replies) | [✅](../../results/kitty/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-rgb-replies) | [✅](../../results/rio/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-rgb-replies) | [🚫](../../results/st/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-rgb-replies) | [🚫](../../results/terminal-simulator-vt100/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-rgb-replies) | [🚫](../../results/tmux-in-xterm/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-rgb-replies) | [🚫](../../results/urxvt/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-rgb-replies) | [✅](../../results/wezterm/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-rgb-replies) | [✅](../../results/wezterm-kitty-keyboard/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-rgb-replies) | [🚫](../../results/xterm/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-rgb-replies) | [🚫](../../results/xterm-102/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-rgb-replies) | [🚫](../../results/xterm-220/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-rgb-replies) | [🚫](../../results/xterm-220-8bit/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-rgb-replies) | [🚫](../../results/xterm-220-nrcs/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-rgb-replies) | [🚫](../../results/xterm-220-udk/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-rgb-replies) | [🚫](../../results/xterm-320/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-rgb-replies) | [🚫](../../results/xterm-420/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-rgb-replies) | [🚫](../../results/xterm-520/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-rgb-replies) | [🚫](../../results/xterm-525/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-rgb-replies) |
| [Rejecting two conflicting picture identifiers](../kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix/README.md) <sub>`kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix`</sub> | [🚫](../../results/alacritty/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/common-term/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [❌](../../results/contour/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/foot/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [✅](../../results/ghostty/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/ghostty-vt/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [✅](../../results/kitty/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [✅](../../results/rio/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/st/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/terminal-simulator-vt100/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/tmux-in-xterm/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/urxvt/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/wezterm/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/wezterm-kitty-keyboard/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/xterm/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/xterm-102/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/xterm-220/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/xterm-220-8bit/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/xterm-220-nrcs/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/xterm-220-udk/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/xterm-320/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/xterm-420/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/xterm-520/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/xterm-525/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) |
| [A trial picture is not saved for later display](../kitty-graphics-protocol/graphics/query-does-not-store/README.md) <sub>`kitty-graphics-protocol/graphics/query-does-not-store`</sub> | [🚫](../../results/alacritty/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-does-not-store) | [🚫](../../results/common-term/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-does-not-store) | [❌](../../results/contour/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-does-not-store) | [🚫](../../results/foot/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-does-not-store) | [✅](../../results/ghostty/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-does-not-store) | [✅](../../results/ghostty-vt/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-does-not-store) | [✅](../../results/kitty/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-does-not-store) | [✅](../../results/rio/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-does-not-store) | [🚫](../../results/st/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-does-not-store) | [🚫](../../results/terminal-simulator-vt100/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-does-not-store) | [🚫](../../results/tmux-in-xterm/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-does-not-store) | [🚫](../../results/urxvt/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-does-not-store) | [🚫](../../results/wezterm/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-does-not-store) | [🚫](../../results/wezterm-kitty-keyboard/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-does-not-store) | [🚫](../../results/xterm/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-does-not-store) | [🚫](../../results/xterm-102/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-does-not-store) | [🚫](../../results/xterm-220/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-does-not-store) | [🚫](../../results/xterm-220-8bit/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-does-not-store) | [🚫](../../results/xterm-220-nrcs/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-does-not-store) | [🚫](../../results/xterm-220-udk/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-does-not-store) | [🚫](../../results/xterm-320/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-does-not-store) | [🚫](../../results/xterm-420/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-does-not-store) | [🚫](../../results/xterm-520/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-does-not-store) | [🚫](../../results/xterm-525/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-query-does-not-store) |
| [Saving a picture without asking to show it](../kitty-graphics-protocol/graphics/transmission-acknowledged/README.md) <sub>`kitty-graphics-protocol/graphics/transmission-acknowledged`</sub> | [🚫](../../results/alacritty/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-transmission-acknowledged) | [🚫](../../results/common-term/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-transmission-acknowledged) | [✅](../../results/contour/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-transmission-acknowledged) | [🚫](../../results/foot/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-transmission-acknowledged) | [✅](../../results/ghostty/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-transmission-acknowledged) | [✅](../../results/ghostty-vt/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-transmission-acknowledged) | [✅](../../results/kitty/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-transmission-acknowledged) | [✅](../../results/rio/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-transmission-acknowledged) | [🚫](../../results/st/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-transmission-acknowledged) | [🚫](../../results/terminal-simulator-vt100/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-transmission-acknowledged) | [🚫](../../results/tmux-in-xterm/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-transmission-acknowledged) | [🚫](../../results/urxvt/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-transmission-acknowledged) | [🚫](../../results/wezterm/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-transmission-acknowledged) | [🚫](../../results/wezterm-kitty-keyboard/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-transmission-acknowledged) | [🚫](../../results/xterm/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-transmission-acknowledged) | [🚫](../../results/xterm-102/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-transmission-acknowledged) | [🚫](../../results/xterm-220/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-transmission-acknowledged) | [🚫](../../results/xterm-220-8bit/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-transmission-acknowledged) | [🚫](../../results/xterm-220-nrcs/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-transmission-acknowledged) | [🚫](../../results/xterm-220-udk/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-transmission-acknowledged) | [🚫](../../results/xterm-320/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-transmission-acknowledged) | [🚫](../../results/xterm-420/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-transmission-acknowledged) | [🚫](../../results/xterm-520/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-transmission-acknowledged) | [🚫](../../results/xterm-525/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-transmission-acknowledged) |
| [Acknowledging a request to show a saved red square](../kitty-graphics-protocol/graphics/placement-acknowledged/README.md) <sub>`kitty-graphics-protocol/graphics/placement-acknowledged`</sub> | [🚫](../../results/alacritty/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-placement-acknowledged) | [🚫](../../results/common-term/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-placement-acknowledged) | [❌](../../results/contour/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-placement-acknowledged) | [🚫](../../results/foot/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-placement-acknowledged) | [✅](../../results/ghostty/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-placement-acknowledged) | [✅](../../results/ghostty-vt/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-placement-acknowledged) | [✅](../../results/kitty/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-placement-acknowledged) | [✅](../../results/rio/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-placement-acknowledged) | [🚫](../../results/st/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-placement-acknowledged) | [🚫](../../results/terminal-simulator-vt100/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-placement-acknowledged) | [🚫](../../results/tmux-in-xterm/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-placement-acknowledged) | [🚫](../../results/urxvt/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-placement-acknowledged) | [🚫](../../results/wezterm/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-placement-acknowledged) | [🚫](../../results/wezterm-kitty-keyboard/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-placement-acknowledged) | [🚫](../../results/xterm/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-placement-acknowledged) | [🚫](../../results/xterm-102/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-placement-acknowledged) | [🚫](../../results/xterm-220/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-placement-acknowledged) | [🚫](../../results/xterm-220-8bit/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-placement-acknowledged) | [🚫](../../results/xterm-220-nrcs/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-placement-acknowledged) | [🚫](../../results/xterm-220-udk/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-placement-acknowledged) | [🚫](../../results/xterm-320/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-placement-acknowledged) | [🚫](../../results/xterm-420/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-placement-acknowledged) | [🚫](../../results/xterm-520/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-placement-acknowledged) | [🚫](../../results/xterm-525/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-placement-acknowledged) |
| [Asking for a picture that was never saved](../kitty-graphics-protocol/graphics/missing-image-enoent/README.md) <sub>`kitty-graphics-protocol/graphics/missing-image-enoent`</sub> | [🚫](../../results/alacritty/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-missing-image-enoent) | [🚫](../../results/common-term/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-missing-image-enoent) | [❌](../../results/contour/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-missing-image-enoent) | [🚫](../../results/foot/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-missing-image-enoent) | [✅](../../results/ghostty/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-missing-image-enoent) | [✅](../../results/ghostty-vt/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-missing-image-enoent) | [✅](../../results/kitty/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-missing-image-enoent) | [✅](../../results/rio/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-missing-image-enoent) | [🚫](../../results/st/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-missing-image-enoent) | [🚫](../../results/terminal-simulator-vt100/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-missing-image-enoent) | [🚫](../../results/tmux-in-xterm/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-missing-image-enoent) | [🚫](../../results/urxvt/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-missing-image-enoent) | [🚫](../../results/wezterm/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-missing-image-enoent) | [🚫](../../results/wezterm-kitty-keyboard/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-missing-image-enoent) | [🚫](../../results/xterm/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-missing-image-enoent) | [🚫](../../results/xterm-102/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-missing-image-enoent) | [🚫](../../results/xterm-220/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-missing-image-enoent) | [🚫](../../results/xterm-220-8bit/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-missing-image-enoent) | [🚫](../../results/xterm-220-nrcs/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-missing-image-enoent) | [🚫](../../results/xterm-220-udk/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-missing-image-enoent) | [🚫](../../results/xterm-320/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-missing-image-enoent) | [🚫](../../results/xterm-420/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-missing-image-enoent) | [🚫](../../results/xterm-520/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-missing-image-enoent) | [🚫](../../results/xterm-525/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-missing-image-enoent) |
| [Removing a saved picture so it cannot be shown again](../kitty-graphics-protocol/graphics/delete-frees-image/README.md) <sub>`kitty-graphics-protocol/graphics/delete-frees-image`</sub> | [🚫](../../results/alacritty/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-delete-frees-image) | [🚫](../../results/common-term/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-delete-frees-image) | [❌](../../results/contour/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-delete-frees-image) | [🚫](../../results/foot/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-delete-frees-image) | [✅](../../results/ghostty/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-delete-frees-image) | [✅](../../results/ghostty-vt/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-delete-frees-image) | [✅](../../results/kitty/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-delete-frees-image) | [✅](../../results/rio/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-delete-frees-image) | [🚫](../../results/st/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-delete-frees-image) | [🚫](../../results/terminal-simulator-vt100/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-delete-frees-image) | [🚫](../../results/tmux-in-xterm/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-delete-frees-image) | [🚫](../../results/urxvt/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-delete-frees-image) | [🚫](../../results/wezterm/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-delete-frees-image) | [🚫](../../results/wezterm-kitty-keyboard/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-delete-frees-image) | [🚫](../../results/xterm/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-delete-frees-image) | [🚫](../../results/xterm-102/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-delete-frees-image) | [🚫](../../results/xterm-220/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-delete-frees-image) | [🚫](../../results/xterm-220-8bit/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-delete-frees-image) | [🚫](../../results/xterm-220-nrcs/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-delete-frees-image) | [🚫](../../results/xterm-220-udk/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-delete-frees-image) | [🚫](../../results/xterm-320/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-delete-frees-image) | [🚫](../../results/xterm-420/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-delete-frees-image) | [🚫](../../results/xterm-520/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-delete-frees-image) | [🚫](../../results/xterm-525/kitty-graphics-protocol.card.md#kitty-graphics-protocol-graphics-delete-frees-image) |
| gave a definite result | 8 of 8 | 7 of 8 | 8 of 8 | 8 of 8 | 8 of 8 | 7 of 8 | 8 of 8 | 8 of 8 | 8 of 8 | 8 of 8 | 8 of 8 | 8 of 8 | 8 of 8 | 8 of 8 | 8 of 8 | 8 of 8 | 8 of 8 | 8 of 8 | 8 of 8 | 8 of 8 | 8 of 8 | 8 of 8 | 8 of 8 | 8 of 8 |

See also: [the behaviours of kitty terminal graphics protocol (APC G)](../README.md#kitty-graphics-protocol) · [overview](../../README.md) · [test coverage](../coverage.md)

</details>
