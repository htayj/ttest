# How plink (PuTTY 0.85) as a TELNET client did against TELNET Network Virtual Terminal (RFC 854)

PuTTY's command-line connection tool, plink, connecting to the suite's TELNET server over loopback. Only its handshake is recorded: the options it agrees to, the window size and terminal type it reports. plink has no screen of its own, so nothing here is a terminal display result.

The newest results recorded outcomes for 3 behaviours: 2 pass, 1 unobservable. Of the unobservable ones: 1 not checked yet.

<sub>Verification of the rules themselves: 3 draft.</sub>

<sub>ttest scorecard · terminal `plink-telnet` 0.85 · standard `telnet-nvt`</sub>

Scope: transport validation of a connection client. It records what the client sent over the connection; it is not evidence from the system the protocol came from and is never an exemplar.

This card covers 3 of the 7 behaviours in [TELNET Network Virtual Terminal (RFC 854)](../../library/README.md#telnet-nvt). The other 4 have not been run on plink (PuTTY 0.85) as a TELNET client for this card.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [The client declines an option it cannot use](#telnet-nvt-negotiation-refuses-unsupported-option) | The host asks the client to enable a feature that the client does not support. |
| ❔ not checked yet | [Return sends a line break](#telnet-nvt-input-return-sends-nvt-newline) | When Return is set to end a line, the client sends the network's two-byte newline.<br>*The test could not confirm delivery of the input this check needs.* |
| ✅ pass | [A reserved byte travels as data](#telnet-nvt-input-doubles-iac-in-binary-data) | The client normally uses byte 255 to start a command. |

<a id="telnet-nvt-negotiation-refuses-unsupported-option"></a>

## ✅ The client declines an option it cannot use

The host asks the client to enable a feature that the client does not support. The client must say no instead of silently ignoring the request or saying yes.

**What you should see:** The connection record shows the client declining the same feature the host asked for. Nothing needs to change on screen.

<details><summary>The connection record (test demo)</summary>

```
Connection record (TELNET)
host sent:
  FF FD 63                                          |..c|
client sent:
  FF FC 63                                          |..c|
```

</details>

<details><summary>The connection record (test second-option)</summary>

```
Connection record (TELNET)
host sent:
  FF FD C8                                          |...|
client sent:
  FF FC C8                                          |...|
```

</details>

[Compare with the original](../../library/telnet-nvt/negotiation/refuses-unsupported-option/README.md)

<sub>`telnet-nvt/negotiation/refuses-unsupported-option` · status draft · tests `telnet-nvt/negotiation/refuses-unsupported-option#demo` ✅, `telnet-nvt/negotiation/refuses-unsupported-option#second-option` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T100910Z-b1ff`, primary cold run of a paired acquisition, recorded 2026-12-19T10:09:10Z.
- Terminal `plink-telnet 0.85` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: PLINK; no window, so no picture was taken; grid 24 × 80; environment ecd589843c1f9629b73498ad758d93079202fb3a56865e4d6b18a0f71a3e7589.

</details>

<a id="telnet-nvt-input-return-sends-nvt-newline"></a>

## ❔ Return sends a line break

When Return is set to end a line, the client sends the network's two-byte newline. The standard distinguishes a line break from merely moving back to the start of the same line.

**What you should see:** In the connection record, the text entered before and after Return is separated by a carriage return and line feed, with no extra byte between them.

<details><summary>The connection record (test demo)</summary>

```
Connection record (TELNET)
PTY before input  iflag=24 cflag=983231 lflag=35376
```

</details>

**Why this could not be scored**

- Test *demo*: the test could not confirm delivery of the input this check needs

[Compare with the original](../../library/telnet-nvt/input/return-sends-nvt-newline/README.md)

<sub>`telnet-nvt/input/return-sends-nvt-newline` · status draft · tests `telnet-nvt/input/return-sends-nvt-newline#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T032441Z-7691`, primary cold run of a paired acquisition, recorded 2026-12-23T03:24:41Z.
- Terminal `plink-telnet 0.85` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `036db1a414941392b11309d927b6ac56fb3d5215`
- Capture: PLINK; no window, so no picture was taken; grid 24 × 80; environment ecd589843c1f9629b73498ad758d93079202fb3a56865e4d6b18a0f71a3e7589.
- Note from test `telnet-nvt/input/return-sends-nvt-newline#demo`: the client's terminal passes Return as a bare carriage return, so no independent newline mapping exists

</details>

<a id="telnet-nvt-input-doubles-iac-in-binary-data"></a>

## ✅ A reserved byte travels as data

The client normally uses byte 255 to start a command. When the same byte is part of binary input, the client sends it twice so the host can recover one data byte.

**What you should see:** The wire record shows two adjacent copies of byte 255 between the surrounding input markers. After decoding, the host gets exactly one.

<details><summary>The connection record (test demo)</summary>

```
Connection record (TELNET)
Plink 0.85 decodes Linux PARMRK pairs before TELNET encoding.
PTY before input  iflag=24 cflag=983231 lflag=35376
PTY after input  iflag=24 cflag=983231 lflag=35376
host sent:
  FF FD 00                                          |...|
client sent:
  FF FB 00                                          |...|
typed at the client:
  50 47 51 56 FF 48 4E 4D 5A 0D                     |PGQV.HNMZ.|
client sent:
  50 47 51 56 FF FF 48 4E 4D 5A 0D                  |PGQV..HNMZ.|
```

</details>

[Compare with the original](../../library/telnet-nvt/input/doubles-iac-in-binary-data/README.md)

<sub>`telnet-nvt/input/doubles-iac-in-binary-data` · status draft · tests `telnet-nvt/input/doubles-iac-in-binary-data#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T032441Z-7691`, primary cold run of a paired acquisition, recorded 2026-12-23T03:24:41Z.
- Terminal `plink-telnet 0.85` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `036db1a414941392b11309d927b6ac56fb3d5215`
- Capture: PLINK; no window, so no picture was taken; grid 24 × 80; environment ecd589843c1f9629b73498ad758d93079202fb3a56865e4d6b18a0f71a3e7589.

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
| telnet-nvt | — (2/2, n<10) | 66.7% (2/3) | 3 | 2 | 0 | 0 | 0 | 1 | 0 | 0 |
| telnet-nvt (own) | — (2/2, n<10) | 66.7% (2/3) | 3 | 2 | 0 | 0 | 0 | 1 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| telnet-nvt | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| telnet-nvt (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-23T032441Z-7691`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): —
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: unknown
- Run `2026-12-19T100910Z-b1ff`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): —
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: unknown

</details>
