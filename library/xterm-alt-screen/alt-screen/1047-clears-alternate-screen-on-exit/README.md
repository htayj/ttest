# Leaving the second screen wipes it behind you

One of the ways to switch to the second screen wipes it on the way out. Whatever a program left there is gone, so the next program that shows the second screen without wiping it first does not reveal the last program's text.

## What you should see

The picture shows the second screen. A line was written on row 8 of the second screen and the terminal then left it with the wiping switch; now the second screen is shown again without wiping. Only the title and explanation should be visible: if row 8 says "If you can read this line, leaving the second screen did not wipe it", the wipe did not happen.

## The original

![Leaving the second screen wipes it behind you as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T222042Z-aef4`, 2026-11-15T22:20:42Z, test `xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where mode 1047 comes from, so it is the reference itself; the picture is xterm's own window.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/xterm.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit)<br><sub>Earlier runs: [2026-11-15T222055Z-ee70](../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit), [2026-11-15T200418Z-1f4e](../../../../results/ghostty-vt/run-2026-11-15T200417Z.lisp.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/ghostty-vt/xterm.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit"><img src="../../../../results/media/b8/b88cab4818361847fd0f6a233a16043d443483c30e933e4138c070446d8147c9.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/d1/d15257eae2db9b326ab5d61fb2101ec2a791dba6c03774ba9786ffd5cb987e14.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit)<br><sub>Earlier runs: [2026-11-20T210211Z-06b1](../../../../results/ghostty-vt/references/2026-11-20T210211Z-06b1.tar.zst), [2026-11-15T194433Z-b4bb](../../../../results/ghostty-vt/run-2026-11-15T194433Z.lisp.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit), [2026-11-15T193247Z-2cb8](../../../../results/ghostty-vt/run-2026-11-15T193247Z.lisp.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit)</sub> | XTerm alternate screen buffer (47, 1046-1049, ED 3) | ✅ pass | <a href="../../../../results/ghostty-vt/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit"><img src="../../../../results/media/b8/b88cab4818361847fd0f6a233a16043d443483c30e933e4138c070446d8147c9.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/d1/d15257eae2db9b326ab5d61fb2101ec2a791dba6c03774ba9786ffd5cb987e14.txt) |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit)<br><sub>Earlier runs: [2026-11-20T225630Z-0b22](../../../../results/xterm/pairs/2026-11-20T225630Z-0b22.tar.zst), [2026-11-18T224619Z-d5a8](../../../../results/xterm/pairs/2026-11-18T224619Z-d5a8.tar.zst), [2026-11-17T003617Z-ac90](../../../../results/xterm/pairs/2026-11-17T003617Z-ac90.tar.zst), [2026-11-16T232723Z-5bc6](../../../../results/xterm/pairs/2026-11-16T232723Z-5bc6.tar.zst)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm/xterm.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit"><img src="../../../../results/media/7c/7cf30c9a8d07451de7a45ba60ef68b2ffcd3aac9519f5fdad0e34c719e10df64.png" alt="screenshot demo" width="240"></a> |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-terminal.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) | xterm, the terminal (default VT420 personality plus its own extensions) | ✅ pass | <a href="../../../../results/xterm/xterm-terminal.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit"><img src="../../../../results/media/7c/7cf30c9a8d07451de7a45ba60ef68b2ffcd3aac9519f5fdad0e34c719e10df64.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/xterm.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit)<br><sub>Earlier runs: [2026-11-16T011432Z-47b7](../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit), [2026-11-15T222042Z-aef4](../../../../results/xterm-420/run-2026-11-15T222042Z.lisp.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit), [2026-11-15T200405Z-a330](../../../../results/xterm-420/run-2026-11-15T200405Z.lisp.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-420/xterm.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit"><img src="../../../../results/media/7c/7cf30c9a8d07451de7a45ba60ef68b2ffcd3aac9519f5fdad0e34c719e10df64.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit)<br><sub>Earlier runs: [2026-11-15T194431Z-3802](../../../../results/xterm-420/run-2026-11-15T194431Z.lisp.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit), [2026-11-15T193245Z-5601](../../../../results/xterm-420/run-2026-11-15T193245Z.lisp.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit)</sub> | XTerm alternate screen buffer (47, 1046-1049, ED 3) | ✅ pass | <a href="../../../../results/xterm-420/xterm-alt-screen.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit"><img src="../../../../results/media/7c/7cf30c9a8d07451de7a45ba60ef68b2ffcd3aac9519f5fdad0e34c719e10df64.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/xterm.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit) | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-520/xterm.card.md#xterm-alt-screen-alt-screen-1047-clears-alternate-screen-on-exit"><img src="../../../../results/media/cb/cb6b63cf2d132d0b6545bc393a3319c9cf96fdf97209f13b145fe41e9f90e469.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm--xterm-terminal](../../../../results/matrix/xterm--xterm-terminal.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md), [xterm-420--xterm-alt-screen](../../../../results/matrix/xterm-420--xterm-alt-screen.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Functions using CSI, CSI ? Pm l, DECRST, Ps = 1 0 4 7, Use Normal Screen Buffer, xterm. Clear the screen first if in the Alternate Screen Buffer

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit` · status Awaiting re-verification (recorded: verified) · origin xterm · home `xterm-alt-screen` · sequences `?1047: CSI ?1047 l`, `?47: CSI ?47 h`</sub>
