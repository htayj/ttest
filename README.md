# ttest

ttest is a terminal conformance suite. It sends a terminal the control sequences programs rely on — moving the cursor, asking the terminal what it is, wrapping at the end of a line — checks what the terminal does, and scores it against the standards and hardware terminals it claims to follow. Every behaviour is explained in plain language in the [behaviour library](library/README.md), next to a capture of how it looked on the system it comes from.

## Latest scorecards

| terminal | DEC VT102 (DEC Level 1) `dec-vt102` |
|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](#terminal-ghostty-vt) <sub>`ghostty-vt 0.1.0-unstable-2026-08-06`</sub> | [❌ det 90% (9/10) · cov 100% (10/10)](results/ghostty-vt/run-2026-11-15T140326Z.lisp.card.md) |
| [tmux inside xterm](#terminal-tmux-in-xterm) <sub>`tmux-in-xterm 3.8`</sub> | [❌ det — (6/9, n<10) · cov 90% (9/10)](results/tmux-in-xterm/run-2026-11-15T140322Z.lisp.card.md) |
| [xterm acting as a VT102](#terminal-xterm-102) <sub>`xterm-102 412`</sub> | [✅ det 100% (10/10) · cov 100% (10/10)](results/xterm-102/run-2026-11-15T140309Z.lisp.card.md) |

Each cell is the latest run of that terminal against that standard: the marker is its worst behaviour outcome, *det* (det-score) is the share of behaviours with a definite answer that passed, and *cov* (coverage) is the share of applicable behaviours whose outcome could be determined, both over the provisional set (verified plus still-being-verified behaviours); a *headline* line appears once verified behaviours exist. A det-score shows as — with the raw count, such as — (6/9, n<10), while fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead. Click a cell for the full scorecard, with a picture of every demo: a screenshot for terminals with a window, a drawing of the screen contents for libraries without one.

## The terminals

<a id="terminal-ghostty-vt"></a>

**libghostty-vt, Ghostty's terminal library (no window)** <sub>`ghostty-vt 0.1.0-unstable-2026-08-06`</sub> — The terminal-emulation library from the Ghostty project, driven directly by ttest with no window and no tty. It is not the Ghostty application, so these results say nothing about Ghostty itself. Its pictures are drawn by ttest from the library's screen contents, not screenshots.

<a id="terminal-tmux-in-xterm"></a>

**tmux inside xterm** <sub>`tmux-in-xterm 3.8`</sub> — The tmux terminal multiplexer running in the "xterm acting as a VT102" window. tmux keeps its own copy of the screen and redraws it through xterm, so these results show how tmux handles what programs send, not how xterm does.

<a id="terminal-xterm-102"></a>

**xterm acting as a VT102** <sub>`xterm-102 412`</sub> — xterm, the long-standing terminal for the X Window System, set to identify itself as a DEC VT102 (decTerminalID 102), in an 80×24 window.

## Find your way

- [Behaviour library](library/README.md) — every behaviour in plain language, with its original exemplar.
- [Standards](library/standards.md) — every standard, terminal and protocol in the catalog.

## Regenerating these pages

After a run, or after changing the catalog or a known file, refresh the generated pages and commit them (`bin/ttest report` also rewrites every scorecard):

```
bin/ttest library
bin/ttest report
```

`nix flake check` (check `report`) fails while they are out of date.
