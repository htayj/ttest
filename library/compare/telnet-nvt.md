# TELNET Network Virtual Terminal (RFC 854)

[About](#about) · [Behaviours](#behaviours) · [Results for 2 terminals](#results)

<a id="about"></a>

## About

Telnet defines a common language for a client and a remote host. Each end translates its own conventions into those of an imaginary device called the Network Virtual Terminal (NVT).

### History

In September 1969, RFC 15 proposed a way to use a time-sharing host across the ARPANET. Jon Postel and Joyce Reynolds published the Telnet specification in RFC 854 in May 1983.

### Why it matters

Different computers used different conventions for ending a line and interpreting control characters. With the NVT, each system needed one translation to a common format. The two ends could then negotiate extra features such as binary transmission.

### In use today

The tests follow the bytes across the connection. They cover a newline, a data byte that also introduces Telnet commands, and the reply to an option the client does not support.

### References

- [RFC 854 Telnet Protocol Specification](https://www.rfc-editor.org/rfc/rfc854)
- [RFC 15 Network Subsystem for Time Sharing Hosts](https://www.rfc-editor.org/rfc/rfc15)
- [Telnet (Wikipedia)](https://en.wikipedia.org/wiki/Telnet)

<a id="behaviours"></a>

## Tested behaviours

The tests cover 3 behaviours. Captures come from passing runs. Illustrations show the expected screen or the messages exchanged.

<a id="from-telnet-nvt"></a>

### Defined in TELNET Network Virtual Terminal (RFC 854)

[Input](#from-telnet-nvt-area-input) · [Negotiation](#from-telnet-nvt-area-negotiation)

<a id="from-telnet-nvt-area-input"></a>

#### Input

- [Return sends a line break](#b-telnet-nvt-input-return-sends-nvt-newline)
- [A reserved byte travels as data](#b-telnet-nvt-input-doubles-iac-in-binary-data)

<a id="b-telnet-nvt-input-return-sends-nvt-newline"></a>

##### [Return sends a line break](../telnet-nvt/input/return-sends-nvt-newline/README.md)

When Return is set to end a line, the client sends the network's two-byte newline. The standard distinguishes a line break from merely moving back to the start of the same line.

**In practice.** When you press Return at a remote login prompt, the client sends the network's carriage-return and line-feed pair so the remote server accepts the finished line.

**Expected result.** In the connection record, the text entered before and after Return is separated by a carriage return and line feed, with no extra byte between them.

1. **Person types** Characters, Return, then further characters
2. **Client sends** `text 0D 0A text`. Separates the two lines with the two-byte NVT CR LF newline

**Illustration.** The carriage-return and line-feed octets appear in hexadecimal as 0D and 0A.

[Compare terminals on 1 test](telnet-nvt/_tests-1.md#c-2eb258126636)

<a id="b-telnet-nvt-input-doubles-iac-in-binary-data"></a>

##### [A reserved byte travels as data](../telnet-nvt/input/doubles-iac-in-binary-data/README.md)

The client normally uses byte 255 to start a command. When the same byte is part of binary input, the client sends it twice so the host can recover one data byte.

**In practice.** A file might contain a run of white pixels encoded with byte 255. The receiving program must get the original pixel values even though Telnet also uses 255 to introduce a command.

**Expected result.** The wire record shows two adjacent copies of byte 255 between the surrounding input markers. After decoding, the host gets exactly one.

1. **Client receives as input** `text FF text`. Input contains a single data byte 255
2. **Client sends** `text FF FF text`. Doubles FF on the wire so it travels as data
3. **Server reads** `text FF text`. Collapses the FF FF pair back into one byte 255

**Illustration.** Octets appear in hexadecimal. A lone FF byte on the wire introduces a Telnet command.

[Compare terminals on 1 test](telnet-nvt/_tests-1.md#c-c1cbfba8304e)

<a id="from-telnet-nvt-area-negotiation"></a>

#### Negotiation

<a id="b-telnet-nvt-negotiation-refuses-unsupported-option"></a>

##### [The client declines an option it cannot use](../telnet-nvt/negotiation/refuses-unsupported-option/README.md)

The host asks the client to enable a feature that the client does not support. The client must say no instead of silently ignoring the request or saying yes.

**In practice.** If a server asks for an option the client lacks, an explicit refusal lets the server decide whether the session can continue without it.

**Expected result.** The connection record shows the client declining the same feature the host asked for. Nothing needs to change on screen.

1. **Server sends** `FF FD 63`. IAC DO 99 asks the client to enable option 99
2. **Client answers** `FF FC 63`. IAC WONT 99 declines the unsupported option

**Illustration.** Octets appear in hexadecimal, where FF is IAC and 63 is decimal 99.

[Compare terminals on 2 tests](telnet-nvt/_tests-1.md#c-a7ef669ef90b)

<a id="not-tested"></a>

### Inherited behaviours outside the test

These clients carry the connection and leave the display to the terminal they run inside. The four inherited display behaviours therefore stay outside the totals.

- **Output** [Wrapping at the right edge](../dumb/output/auto-margin-wraps/README.md) · [Leaving unfamiliar controls uninterpreted](../dumb/output/unknown-controls-have-no-effect/README.md)
- **Control characters** [Returning to the start of a line](../ecma-48/controls/cr-moves-to-line-home/README.md) · [Moving down without returning left](../ecma-48/controls/lf-moves-to-following-line/README.md)

<a id="results"></a>

## Results

**[Compare individual tests](telnet-nvt/_tests-1.md)** · [All targets](../../README.md). Select a terminal for its results or a count to see those tests.

| Terminal | Passed / applicable | Failed | Unsupported | Inconclusive | Blocked |
|---|--:|--:|--:|--:|--:|
| [GNU Telnet](telnet-nvt/inetutils-telnet.md) | [4/4](telnet-nvt/inetutils-telnet.md) | 0 | 0 | 0 | 0 |
| [Plink](telnet-nvt/plink-telnet.md) | [3/4](telnet-nvt/plink-telnet.md) | 0 | 0 | 0 | [1](telnet-nvt/plink-telnet.md#tests-blocked) |

The total includes unsupported, blocked and inconclusive tests. Unsupported applies to the requested feature or report. A blocked test lacked a prerequisite, confirmed input or a usable run. An inconclusive test ran without enough evidence for a verdict. Tests that do not apply to a configuration are excluded.

<details><summary>Compare whole behaviours from direct runs</summary>

A behaviour can involve several tests. This table groups them by behaviour and shows runs made for this standard. The totals above also count identical tests that the same terminal ran for other standards.

Each row is one behaviour that the TELNET Network Virtual Terminal (RFC 854) scorecard counts, and each column is a terminal with its own scorecard for it, in the order of the [overview](../../README.md). A mark opens that terminal's scorecard at the behaviour; the behaviour's name opens its page in the [behaviour library](../README.md). Every cell comes from that column's own scorecard; nothing is taken from another terminal or another standard.

✅ passed · ❌ failed · 🚫 not supported · ➖ does not apply · ❔ no definite result, followed by the reason. A blank cell has no result on that behaviour scorecard. The last row, “gave a definite result”, counts for each terminal how many of the behaviours that apply gave a definite result, out of how many apply.

| behaviour | [inetutils-telnet · transport validation only](../../results/inetutils-telnet/telnet-nvt.card.md) | [plink-telnet · transport validation only](../../results/plink-telnet/telnet-nvt.card.md) |
|---|---|---|
| [The client declines an option it cannot use](../telnet-nvt/negotiation/refuses-unsupported-option/README.md) <sub>`telnet-nvt/negotiation/refuses-unsupported-option`</sub> | [✅](../../results/inetutils-telnet/telnet-nvt.card.md#telnet-nvt-negotiation-refuses-unsupported-option) | [✅](../../results/plink-telnet/telnet-nvt.card.md#telnet-nvt-negotiation-refuses-unsupported-option) |
| [Return sends a line break](../telnet-nvt/input/return-sends-nvt-newline/README.md) <sub>`telnet-nvt/input/return-sends-nvt-newline`</sub> | [✅](../../results/inetutils-telnet/telnet-nvt.card.md#telnet-nvt-input-return-sends-nvt-newline) | [❔ not checked yet](../../results/plink-telnet/telnet-nvt.card.md#telnet-nvt-input-return-sends-nvt-newline) |
| [A reserved byte travels as data](../telnet-nvt/input/doubles-iac-in-binary-data/README.md) <sub>`telnet-nvt/input/doubles-iac-in-binary-data`</sub> | [✅](../../results/inetutils-telnet/telnet-nvt.card.md#telnet-nvt-input-doubles-iac-in-binary-data) | [✅](../../results/plink-telnet/telnet-nvt.card.md#telnet-nvt-input-doubles-iac-in-binary-data) |
| [Wrapping at the right edge](../dumb/output/auto-margin-wraps/README.md) <sub>`dumb/output/auto-margin-wraps`</sub> |  |  |
| [Leaving unfamiliar controls uninterpreted](../dumb/output/unknown-controls-have-no-effect/README.md) <sub>`dumb/output/unknown-controls-have-no-effect`</sub> |  |  |
| [Returning to the start of a line](../ecma-48/controls/cr-moves-to-line-home/README.md) <sub>`ecma-48/controls/cr-moves-to-line-home`</sub> |  |  |
| [Moving down without returning left](../ecma-48/controls/lf-moves-to-following-line/README.md) <sub>`ecma-48/controls/lf-moves-to-following-line`</sub> |  |  |
| gave a definite result | 3 of 7 | 2 of 7 |

See also: [the behaviours of TELNET Network Virtual Terminal (RFC 854)](../README.md#telnet-nvt) · [overview](../../README.md) · [test coverage](../coverage.md)

</details>
