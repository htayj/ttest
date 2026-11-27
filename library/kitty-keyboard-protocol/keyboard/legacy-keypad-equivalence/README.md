# Typing with the keypad in legacy mode

In legacy mode, keypad 4 with Num Lock on should type the same character as the 4 on the top row. With Num Lock off it acts like the left arrow instead.

## What you should see

The demo names the Num Lock-on gesture, shows 4 on the reference line, then shows what the terminal actually sent on the captured line.

## The original

No exemplar has been captured yet; it will come from **kitty in an isolated X11 window**.

*Caveat:* Kitty runs on an owned virtual display with a US keyboard layout, not physical hardware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [kitty in an isolated X11 window](../../../../results/kitty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence) | kitty comprehensive keyboard protocol (CSI u progressive enhancement) | ❔ unobservable | <a href="../../../../results/kitty/kitty-keyboard-protocol.card.md#kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence"><img src="../../../../results/kitty/pairs/2026-11-27T140808Z-4186/run.lisp.evidence/2026-11-27T140808Z-4186/1/7/captures/kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [kitty--kitty-keyboard-protocol](../../../../results/matrix/kitty--kitty-keyboard-protocol.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Documented: written down in its manual or standard.

- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Legacy functional keys, lines 542–543: “Without disambiguation a keypad key reports like its non-keypad counterpart. It need not match another terminal’s encoding.”

<sub>Audited 2026-11-27</sub>

## Sources

- [kitty: Comprehensive keyboard handling in terminals](https://github.com/kovidgoyal/kitty/blob/fa1d1b40ab8612d4bb244002f9482aff30584401/docs/keyboard-protocol.rst), fa1d1b40ab8612d4bb244002f9482aff30584401; GPLv3 research reference; paraphrase only — Legacy functional keys

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence` · status draft · origin kitty · home `kitty-keyboard-protocol` · sequences `KITTY-KEYBOARD-FLAGS: CSI =flags;mode u`</sub>
