# Copying to the clipboard from a program, and reading it back

A program running in the terminal, even on another computer over ssh, can put text on the desktop's clipboard by sending it through the terminal, so that copying in a remote editor lands in the local clipboard. A program can also ask what is on the clipboard. Because this lets programs read the clipboard, many terminals switch the reading half off by default.

## What you should see

The word ttest was put on the clipboard (sent as dHRlc3Q=, its base64 spelling), then the terminal was asked what the clipboard holds. The line "Terminal answered:" must read ESC \] 5 2 ; c ; d H R l c 3 Q = ESC \\, like the line "Correct answer:" above it. Other letters after c ; mean the clipboard holds something else; "(no answer)" means the terminal does not let programs read the clipboard, so the copy could not be checked.

## The original

![Copying to the clipboard from a program, and reading it back as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T222122Z-cdd2`, 2026-11-15T22:21:22Z, test `osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed, which xterm requires before it lets programs set or read selections. xterm is where OSC 52 comes from, so it is the reference itself; the picture is xterm's own window.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/xterm.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection)<br><sub>Earlier runs: [2026-11-15T222055Z-ee70](../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection), [2026-11-15T200418Z-1f4e](../../../../results/ghostty-vt/run-2026-11-15T200417Z.lisp.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | 🚫 unsupported | <a href="../../../../results/ghostty-vt/xterm.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection"><img src="../../../../results/ghostty-vt/references/2026-11-19T004352Z-717d/xterm.lisp.evidence/osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004352Z-717d/xterm.lisp.evidence/osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/osc-52-clipboard.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection)<br><sub>Earlier runs: [2026-11-20T203737Z-5e86](../../../../results/ghostty-vt/references/2026-11-20T203737Z-5e86/run.lisp.card.md), [2026-11-15T222123Z-c269](../../../../results/ghostty-vt/run-2026-11-15T222123Z.lisp.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection)</sub> | OSC 52 Manipulate Selection Data | 🚫 unsupported | <a href="../../../../results/ghostty-vt/osc-52-clipboard.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection"><img src="../../../../results/ghostty-vt/references/2026-11-20T203755Z-713e/run.lisp.evidence/osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-20T203755Z-713e/run.lisp.evidence/osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection--demo.txt) |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection)<br><sub>Earlier runs: [2026-11-20T225630Z-0b22](../../../../results/xterm/pairs/2026-11-20T225630Z-0b22/run.lisp.card.md), [2026-11-18T224619Z-d5a8](../../../../results/xterm/pairs/2026-11-18T224619Z-d5a8/run.lisp.card.md), [2026-11-17T003617Z-ac90](../../../../results/xterm/pairs/2026-11-17T003617Z-ac90/xterm-lowmem-ratchet.lisp.card.md), [2026-11-16T232723Z-5bc6](../../../../results/xterm/pairs/2026-11-16T232723Z-5bc6/xterm-lowmem-declared.lisp.card.md)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm/xterm.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection"><img src="../../../../results/xterm/pairs/2026-11-20T233707Z-879c/run.lisp.evidence/2026-11-20T233707Z-879c/1/70/captures/osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection--demo.png" alt="screenshot demo" width="240"></a> |
| [Native xterm in an isolated X11 window](../../../../results/xterm/xterm-terminal.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection) | xterm, the terminal (default VT420 personality plus its own extensions) | ✅ pass | <a href="../../../../results/xterm/xterm-terminal.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection"><img src="../../../../results/xterm/pairs/2026-11-28T172839Z-5c75/run.lisp.evidence/2026-11-28T172839Z-5c75/1/32/captures/osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/xterm.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection)<br><sub>Earlier runs: [2026-11-16T011432Z-47b7](../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection), [2026-11-15T222042Z-aef4](../../../../results/xterm-420/run-2026-11-15T222042Z.lisp.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection), [2026-11-15T200405Z-a330](../../../../results/xterm-420/run-2026-11-15T200405Z.lisp.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection)</sub> | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-420/xterm.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection"><img src="../../../../results/xterm-420/pairs/2026-11-21T131619Z-5e6f/run.lisp.evidence/2026-11-21T131619Z-5e6f/1/70/captures/osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/osc-52-clipboard.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection)<br><sub>Earlier runs: [2026-11-15T222122Z-cdd2](../../../../results/xterm-420/run-2026-11-15T222122Z.lisp.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection)</sub> | OSC 52 Manipulate Selection Data | ✅ pass | <a href="../../../../results/xterm-420/osc-52-clipboard.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection"><img src="../../../../results/xterm-420/pairs/2026-11-21T125815Z-860b/run.lisp.evidence/2026-11-21T125815Z-860b/1/3/captures/osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/xterm.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection) | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-520/xterm.card.md#osc-52-clipboard-clipboard-osc-fifty-two-sets-and-reads-selection"><img src="../../../../results/xterm-520/run-2026-11-16T011758Z.lisp.evidence/osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm--xterm-terminal](../../../../results/matrix/xterm--xterm-terminal.md), [xterm-420--osc-52-clipboard](../../../../results/matrix/xterm-420--osc-52-clipboard.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Operating System Commands, OSC Ps ; Pt ST, Ps = 5 2, Manipulate Selection Data; "If the second parameter is a ? , xterm replies to the host with the selection data encoded using the same protocol"
- [xterm(1) manual page](https://invisible-island.net/xterm/manpage/xterm.html), XTerm Patch #412 source snapshot (2026-10-11) — RESOURCES, VT100 Widget Resources, allowWindowOps; disallowedWindowOps, GetSelection and SetSelection

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection` · status Awaiting re-verification (recorded: verified) · origin xterm · home `osc-52-clipboard` · sequences `OSC 52;Pc;Pd ST`</sub>
