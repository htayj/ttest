# Asking to have pasted text marked as pasted

Shells and editors can ask the terminal to mark text that is pasted, as opposed to typed, with an invisible code before and after it. The program can then insert pasted text as it is, instead of running each pasted line as a command or re-indenting it. Programs switch this on when they start and off when they exit.

## What you should see

Marking of pasted text (setting 2004) was switched on, then the terminal was asked whether it is on. The line "Terminal answered:" must read "DECRQM says ?2004 is set (1)", like the line "Correct answer:" above it. "reset (2)" means the switch was ignored, "not recognised (0)" that the terminal has no such setting, and "(no answer)" that it cannot report settings at all.

## The original

![Asking to have pasted text marked as pasted as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420**.

<details><summary>About this capture</summary>

- `xterm-420 412` · run `2026-11-15T222042Z-aef4`, 2026-11-15T22:20:42Z, test `bracketed-paste/modes/bracketed-paste-mode-is-stored#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* xterm 412 on a virtual X display, set to identify as a VT420 (decTerminalID 420) with window operations allowed. xterm is where bracketed paste comes from, so it is the reference itself; the picture is xterm's own window.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.card.md#bracketed-paste-modes-bracketed-paste-mode-is-stored) | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.evidence/bracketed-paste/modes/bracketed-paste-mode-is-stored--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.evidence/bracketed-paste/modes/bracketed-paste-mode-is-stored--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T222054Z.lisp.evidence/bracketed-paste/modes/bracketed-paste-mode-is-stored--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T194444Z.lisp.card.md#bracketed-paste-modes-bracketed-paste-mode-is-stored)<br><sub>Earlier runs: [2026-11-15T194444Z-8d44](../../../../results/ghostty-vt/run-2026-11-15T194444Z.lisp.card.md#bracketed-paste-modes-bracketed-paste-mode-is-stored), [2026-11-15T193258Z-6ba2](../../../../results/ghostty-vt/run-2026-11-15T193258Z.lisp.card.md)</sub> | Bracketed paste (DECSET 2004) and xterm readline paste modes | ✅ pass | <a href="../../../../results/ghostty-vt/references/2026-11-20T192352Z-5fc5/run.lisp.evidence/bracketed-paste/modes/bracketed-paste-mode-is-stored--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-20T192352Z-5fc5/run.lisp.evidence/bracketed-paste/modes/bracketed-paste-mode-is-stored--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-20T192352Z-5fc5/run.lisp.evidence/bracketed-paste/modes/bracketed-paste-mode-is-stored--demo.txt) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.card.md#bracketed-paste-modes-bracketed-paste-mode-is-stored) | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.evidence/bracketed-paste/modes/bracketed-paste-mode-is-stored--demo.png"><img src="../../../../results/xterm-420/run-2026-11-16T011431Z.lisp.evidence/bracketed-paste/modes/bracketed-paste-mode-is-stored--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T194443Z.lisp.card.md#bracketed-paste-modes-bracketed-paste-mode-is-stored)<br><sub>Earlier runs: [2026-11-15T194443Z-f8eb](../../../../results/xterm-420/run-2026-11-15T194443Z.lisp.card.md#bracketed-paste-modes-bracketed-paste-mode-is-stored), [2026-11-15T193257Z-287a](../../../../results/xterm-420/run-2026-11-15T193257Z.lisp.card.md)</sub> | Bracketed paste (DECSET 2004) and xterm readline paste modes | ✅ pass | <a href="../../../../results/xterm-420/pairs/2026-11-21T014246Z-0049/run.lisp.evidence/2026-11-21T014246Z-0049/1/6/captures/bracketed-paste-modes-bracketed-paste-mode-is-stored--demo.png"><img src="../../../../results/xterm-420/pairs/2026-11-21T014246Z-0049/run.lisp.evidence/2026-11-21T014246Z-0049/1/6/captures/bracketed-paste-modes-bracketed-paste-mode-is-stored--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011758Z.lisp.card.md#bracketed-paste-modes-bracketed-paste-mode-is-stored) | XTerm extensions (xterm-originated control functions, modes and protocols) | ✅ pass | <a href="../../../../results/xterm-520/run-2026-11-16T011758Z.lisp.evidence/bracketed-paste/modes/bracketed-paste-mode-is-stored--demo.png"><img src="../../../../results/xterm-520/run-2026-11-16T011758Z.lisp.evidence/bracketed-paste/modes/bracketed-paste-mode-is-stored--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [alacritty--bracketed-paste](../../../../results/matrix/alacritty--bracketed-paste.md), [foot--bracketed-paste](../../../../results/matrix/foot--bracketed-paste.md), [ghostty--bracketed-paste](../../../../results/matrix/ghostty--bracketed-paste.md), [kitty--bracketed-paste](../../../../results/matrix/kitty--bracketed-paste.md), [st--bracketed-paste](../../../../results/matrix/st--bracketed-paste.md), [urxvt--bracketed-paste](../../../../results/matrix/urxvt--bracketed-paste.md), [wezterm--bracketed-paste](../../../../results/matrix/wezterm--bracketed-paste.md), [xterm--bracketed-paste](../../../../results/matrix/xterm--bracketed-paste.md), [xterm--xterm](../../../../results/matrix/xterm--xterm.md), [xterm-102--bracketed-paste](../../../../results/matrix/xterm-102--bracketed-paste.md), [xterm-220--bracketed-paste](../../../../results/matrix/xterm-220--bracketed-paste.md), [xterm-220-8bit--bracketed-paste](../../../../results/matrix/xterm-220-8bit--bracketed-paste.md), [xterm-220-udk--bracketed-paste](../../../../results/matrix/xterm-220-udk--bracketed-paste.md), [xterm-320--bracketed-paste](../../../../results/matrix/xterm-320--bracketed-paste.md), [xterm-420--bracketed-paste](../../../../results/matrix/xterm-420--bracketed-paste.md), [xterm-420--xterm](../../../../results/matrix/xterm-420--xterm.md), [xterm-520--bracketed-paste](../../../../results/matrix/xterm-520--bracketed-paste.md), [xterm-525--bracketed-paste](../../../../results/matrix/xterm-525--bracketed-paste.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Functions using CSI, CSI ? Pm h, DECSET, Ps = 2 0 0 4, Set bracketed paste mode
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — Bracketed Paste Mode

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`bracketed-paste/modes/bracketed-paste-mode-is-stored` · status verified · origin xterm · home `bracketed-paste` · sequences `?2004: CSI ?2004 h`</sub>
