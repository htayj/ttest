# Behaviour library

Every behaviour ttest checks, explained in plain language. Each page shows what you should see when a terminal gets it right, a capture of how it looked on the system it comes from (its *exemplar*), and how every scored terminal did, so you can compare the original with each one.

See also: [all standards](standards.md) · [overview](../README.md)

<a id="ecma-48"></a>

## ECMA-48 Control Functions for Coded Character Sets (5th edition) <sub>`ecma-48`</sub>

| behaviour | what it is | exemplar |
|---|---|---|
| [Jumping the cursor to a row and column](ecma-48/cursor/cup/README.md) <sub>`ecma-48/cursor/cup`</sub> | A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. | Genuine VT100 firmware (emulated) |
| [Leaving out the row or column of a cursor jump](ecma-48/cursor/cup-default-parameters/README.md) <sub>`ecma-48/cursor/cup-default-parameters`</sub> | When a program leaves a number out of a cursor jump, the terminal uses 1 in its place: with no numbers at all the cursor goes to the top-left corner, and with no column it goes to column 1. | Genuine VT100 firmware (emulated) |
| [Asking the terminal where the cursor is](ecma-48/reports/cpr-reply/README.md) <sub>`ecma-48/reports/cpr-reply`</sub> | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. | Genuine VT100 firmware (emulated) |
| [Asking the terminal what kind of device it is](ecma-48/reports/da-request-answered/README.md) <sub>`ecma-48/reports/da-request-answered`</sub> | A program can ask the terminal to identify itself, and the terminal answers with a short coded reply describing what kind of device it is. | Genuine VT100 firmware (emulated) |

<a id="dec-vt100"></a>

## DEC VT100 (strict; AVO optional) <sub>`dec-vt100`</sub>

| behaviour | what it is | exemplar |
|---|---|---|
| [Jumping past the edge of the screen stops at the edge](dec-vt100/cursor/cup-clamps-to-screen/README.md) <sub>`dec-vt100/cursor/cup-clamps-to-screen`</sub> | If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. | Genuine VT100 firmware (emulated) |
| [A zero row or column in a cursor jump means 1](dec-vt100/cursor/cup-zero-parameter-means-one/README.md) <sub>`dec-vt100/cursor/cup-zero-parameter-means-one`</sub> | DEC terminals read a 0 in a cursor jump as 1, so row 0 is the top row and column 0 the first column. | Genuine VT100 firmware (emulated) |
| [Cursor jumps inside a scrolling region (origin mode)](dec-vt100/cursor/cup-honours-origin-mode/README.md) <sub>`dec-vt100/cursor/cup-honours-origin-mode`</sub> | A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. | Genuine VT100 firmware (emulated) |
| [Cursor reports inside a scrolling region (origin mode)](dec-vt100/reports/cpr-honours-origin-mode/README.md) <sub>`dec-vt100/reports/cpr-honours-origin-mode`</sub> | With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. | Genuine VT100 firmware (emulated) |
| [Identifying as a VT100](dec-vt100/reports/da1-vt100-parameters/README.md) <sub>`dec-vt100/reports/da1-vt100-parameters`</sub> | Asked what kind of device it is, a VT100 answers with the code for a VT100 followed by its options: 0 for none, 2 for the Advanced Video Option, an add-on board that gives more character styles. | Genuine VT100 firmware (emulated) |
| [Writing in the last column waits before wrapping](dec-vt100/wrap/decawm-pending-wrap/README.md) <sub>`dec-vt100/wrap/decawm-pending-wrap`</sub> | With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. | Genuine VT100 firmware (emulated) |

<a id="dec-vt102"></a>

## DEC VT102 (DEC Level 1) <sub>`dec-vt102`</sub>

| behaviour | what it is | exemplar |
|---|---|---|
| [Identifying as a VT102](dec-vt100/reports/da1-vt100-parameters/README.md#in-dec-vt102) <sub>replaces “Identifying as a VT100” from DEC VT100 (strict; AVO optional) for this standard · `dec-vt100/reports/da1-vt100-parameters`</sub> | Asked what kind of device it is, a VT102 answers with the code for a VT102. | xterm acting as a VT102 (stand-in) |

