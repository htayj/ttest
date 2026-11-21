# ttest

ttest is a terminal conformance suite. It sends a terminal the control sequences programs rely on — moving the cursor, asking the terminal what it is, wrapping at the end of a line — checks what the terminal does, and scores it against the standards and hardware terminals it claims to follow. Every behaviour is explained in plain language in the [behaviour library](library/README.md), next to a capture of how it looked on the system it comes from.

## Latest scorecards

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

Catalogue behaviours (each counted once): verified: 75; verified-provisional: 53; Awaiting re-verification: 155; draft: 70; disputed: 1.

| terminal | ECMA-48 Control Functions for Coded Character Sets (5th edition) `ecma-48` | ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition) `ecma-35` | DEC VT52 DECscope `dec-vt52` | DEC VT100 (strict; AVO optional) `dec-vt100` | DEC VT102 (DEC Level 1) `dec-vt102` | DEC VT220 (DEC Level 2) `dec-vt220` | DEC VT320 (DEC Level 3) `dec-vt320` | DEC VT420 (DEC Level 4) `dec-vt420` | DEC VT520 / VT525 (DEC Level 5) `dec-vt520` | XTerm extensions (xterm-originated control functions, modes and protocols) `xterm` | XTerm mouse tracking (9, 1000-1007, 1015, 1016, alternate scroll) `xterm-mouse` | XTerm keyboard encoding extensions (modifyOtherKeys, formatOtherKeys, PC-style keys) `xterm-modified-keys` | Bracketed paste (DECSET 2004) and xterm readline paste modes `bracketed-paste` | OSC 52 Manipulate Selection Data `osc-52-clipboard` | XTerm palette and dynamic colour control (OSC 4/5/6, 10-19, 104-119, XTPUSHCOLORS) `xterm-color-control` | Indexed (88/256) and direct-colour SGR 38/48 `xterm-extended-sgr-color` | XTerm alternate screen buffer (47, 1046-1049, ED 3) `xterm-alt-screen` | XTerm window and icon titles (OSC 0/1/2, title stack, title modes) `xterm-title` | XTerm identification and state queries (XTGETTCAP, XTVERSION, XTREPORTSGR, XTCHECKSUM) `xterm-queries` | XTWINOPS window manipulation (CSI Ps;Ps;Ps t) `xterm-winops` |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](#terminal-ghostty-vt) <sub>`ghostty-vt 0.1.0-unstable-2026-08-06`</sub> | [❌ det 100% (30/30) · cov 100% (30/30)](results/ghostty-vt/run-2026-11-16T010748Z.lisp.card.md) | [✅ det — (4/4, n<10) · cov 100% (4/4)](results/ghostty-vt/run-2026-11-15T220420Z.lisp.card.md) | [❌ det — (0/2, n<10) · cov 100% (2/2)](results/ghostty-vt/run-m2c1-vt52-2026-11-15T220547Z.lisp.card.md) | [❌ det 92% (23/25) · cov 86.2% (25/29)](results/ghostty-vt/run-2026-11-16T011123Z.lisp.card.md) | [❌ det 90.3% (28/31) · cov 88.6% (31/35)](results/ghostty-vt/run-m2c5-dec-vt102.lisp.card.md) | [❌ det 79.5% (31/39) · cov 88.6% (39/44)](results/ghostty-vt/run-2026-11-16T000529Z.lisp.card.md) | [❌ det 77.5% (31/40) · cov 85.1% (40/47)](results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md) | [❌ det 79.1% (34/43) · cov 82.7% (43/52)](results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md) | [❌ det 82.7% (43/52) · cov 83.9% (52/62)](results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md) | [❌ det 58.7% (27/46) · cov 97.9% (46/47)<br>headline: det 53.3% (16/30) · cov 96.8% (30/31)](results/ghostty-vt/run-2026-11-15T222054Z.lisp.card.md) | [❌ det — (2/4, n<10) · cov 100% (4/4)<br>headline: det — (2/4, n<10) · cov 100% (4/4)](results/ghostty-vt/run-2026-11-15T194439Z.lisp.card.md) | [🚫 det — (0/1, n<10) · cov 50% (1/2)<br>headline: det — (0/1, n<10) · cov 50% (1/2)](results/ghostty-vt/run-2026-11-15T194449Z.lisp.card.md) | [✅ det — (1/1, n<10) · cov 100% (1/1)<br>headline: det — (1/1, n<10) · cov 100% (1/1)](results/ghostty-vt/run-2026-11-15T194444Z.lisp.card.md) | [🚫 det — (0/1, n<10) · cov 100% (1/1)<br>headline: det — (0/1, n<10) · cov 100% (1/1)](results/ghostty-vt/run-2026-11-15T222123Z.lisp.card.md) | [✅ det — (3/3, n<10) · cov 100% (3/3)<br>headline: det — (3/3, n<10) · cov 100% (3/3)](results/ghostty-vt/run-2026-11-15T222112Z.lisp.card.md) | [✅ det — (3/3, n<10) · cov 100% (3/3)<br>headline: det — (2/2, n<10) · cov 100% (2/2)](results/ghostty-vt/run-2026-11-15T222118Z.lisp.card.md) | [✅ det — (5/5, n<10) · cov 100% (5/5)<br>headline: det — (5/5, n<10) · cov 100% (5/5)](results/ghostty-vt/run-2026-11-15T194433Z.lisp.card.md) | [🚫 det — (0/4, n<10) · cov 100% (4/4)<br>headline: det — (0/2, n<10) · cov 100% (2/2)](results/ghostty-vt/run-2026-11-15T222106Z.lisp.card.md) | [🚫 det — (1/5, n<10) · cov 100% (5/5)<br>headline: det — (1/5, n<10) · cov 100% (5/5)](results/ghostty-vt/run-2026-11-15T222101Z.lisp.card.md) | [🚫 det — (0/4, n<10) · cov 100% (4/4)<br>headline: det — (0/1, n<10) · cov 100% (1/1)](results/ghostty-vt/run-2026-11-15T194420Z.lisp.card.md) |
| [Genuine VT100 firmware (emulated)](#terminal-terminal-simulator-vt100) <sub>`terminal-simulator-vt100 0-unstable-2024-03-03`</sub> | [❌ det — (0/9, n<10) · cov 30% (9/30)](results/terminal-simulator-vt100/run-2026-11-15T235152Z.lisp.card.md) | [❔ det — · cov 0% (0/4)](results/terminal-simulator-vt100/run-2026-11-15T220406Z.lisp.card.md) | [❔ det — · cov 0% (0/2)](results/terminal-simulator-vt100/run-2026-11-15T220337Z.lisp.card.md) | [❌ det — (0/1, n<10) · cov 3.4% (1/29)](results/terminal-simulator-vt100/run-2026-11-16T010750Z.lisp.card.md) | · | · | · | · | · | · | · | · | · | · | · | · | · | · | · | · |
| [tmux inside xterm](#terminal-tmux-in-xterm) <sub>`tmux-in-xterm 3.8`</sub> | [❌ det — (6/9, n<10) · cov 30% (9/30)](results/tmux-in-xterm/run-2026-11-16T011021Z.lisp.card.md) | · | · | · | [❌ det — (1/2, n<10) · cov 6.5% (2/31)](results/tmux-in-xterm/run-2026-11-16T010844Z.lisp.card.md) | · | · | · | · | · | · | · | · | · | · | · | · | · | · | · |
| [xterm acting as a VT102](#terminal-xterm-102) <sub>`xterm-102 412`</sub> | [❔ det 100% (15/15) · cov 50% (15/30)](results/xterm-102/run-2026-11-16T010647Z.lisp.card.md) | [❔ det — · cov 0% (0/4)](results/xterm-102/run-2026-11-15T220510Z.lisp.card.md) | [❔ det — · cov 0% (0/2)](results/xterm-102/run-2026-11-15T220503Z.lisp.card.md) | [❌ det — (7/7, n<10) · cov 24.1% (7/29)](results/xterm-102/run-2026-11-15T235306Z.lisp.card.md) | [❌ det — (7/7, n<10) · cov 22.6% (7/31)](results/xterm-102/run-2026-11-16T010513Z.lisp.card.md) | · | · | · | · | · | · | · | · | · | · | · | · | · | · | · |
| [xterm acting as a VT220](#terminal-xterm-220) <sub>`xterm-220 412`</sub> | [❔ det 100% (15/15) · cov 50% (15/30)](results/xterm-220/run-2026-11-16T011127Z.lisp.card.md) | · | · | · | [❌ det — (7/7, n<10) · cov 22.6% (7/31)](results/xterm-220/run-2026-11-16T010951Z.lisp.card.md) | [❌ det — (8/8, n<10) · cov 23.5% (8/34)](results/xterm-220/run-2026-11-16T010752Z.lisp.card.md) | · | · | · | · | · | · | · | · | · | · | · | · | · | · |
| [xterm acting as an eight-bit VT220](#terminal-xterm-220-8bit) <sub>`xterm-220-8bit 412`</sub> | · | · | · | · | · | [❌ det — (8/8, n<10) · cov 23.5% (8/34)](results/xterm-220-8bit/run-2026-11-16T011852Z.lisp.card.md) | · | · | · | · | · | · | · | · | · | · | · | · | · | · |
| [xterm acting as a VT320](#terminal-xterm-320) <sub>`xterm-320 412`</sub> | [❔ det 100% (15/15) · cov 50% (15/30)](results/xterm-320/run-2026-11-16T013407Z.lisp.card.md) | · | · | · | [❌ det — (7/7, n<10) · cov 22.6% (7/31)](results/xterm-320/run-2026-11-16T013236Z.lisp.card.md) | [❌ det — (8/8, n<10) · cov 23.5% (8/34)](results/xterm-320/run-2026-11-16T013044Z.lisp.card.md) | [❌ det — (8/8, n<10) · cov 23.5% (8/34)](results/xterm-320/run-2026-11-16T012843Z.lisp.card.md) | · | · | · | · | · | · | · | · | · | · | · | · | · |
| [xterm acting as a VT420](#terminal-xterm-420) <sub>`xterm-420 412`</sub> | [✅ det 100% (30/30) · cov 100% (30/30)](results/xterm-420/run-2026-11-16T011327Z.lisp.card.md) | [❔ det — · cov 0% (0/4)](results/xterm-420/run-2026-11-15T220424Z.lisp.card.md) | [✅ det — (2/2, n<10) · cov 100% (2/2)](results/xterm-420/run-2026-11-15T220543Z.lisp.card.md) | [❌ det — (1/1, n<10) · cov 3.4% (1/29)](results/xterm-420/run-2026-11-16T011128Z.lisp.card.md) | [❌ det 100% (25/25) · cov 80.6% (25/31)](results/xterm-420/run-2026-11-16T011154Z.lisp.card.md) | [❌ det 100% (28/28) · cov 82.4% (28/34)](results/xterm-420/run-2026-11-16T010955Z.lisp.card.md) | [❌ det 100% (28/28) · cov 82.4% (28/34)](results/xterm-420/run-2026-11-16T010753Z.lisp.card.md) | [❌ det 100% (31/31) · cov 83.8% (31/37)](results/xterm-420/run-2026-11-16T010511Z.lisp.card.md) | · | [❔ det 100% (43/43) · cov 91.5% (43/47)<br>headline: det 100% (31/31) · cov 100% (31/31)](results/xterm-420/run-2026-11-16T011431Z.lisp.card.md) | [✅ det — (4/4, n<10) · cov 100% (4/4)<br>headline: det — (4/4, n<10) · cov 100% (4/4)](results/xterm-420/run-2026-11-15T194437Z.lisp.card.md) | [✅ det — (2/2, n<10) · cov 100% (2/2)<br>headline: det — (2/2, n<10) · cov 100% (2/2)](results/xterm-420/run-2026-11-15T194448Z.lisp.card.md) | [✅ det — (1/1, n<10) · cov 100% (1/1)<br>headline: det — (1/1, n<10) · cov 100% (1/1)](results/xterm-420/run-2026-11-15T194443Z.lisp.card.md) | [✅ det — (1/1, n<10) · cov 100% (1/1)<br>headline: det — (1/1, n<10) · cov 100% (1/1)](results/xterm-420/run-2026-11-15T222122Z.lisp.card.md) | [✅ det — (3/3, n<10) · cov 100% (3/3)<br>headline: det — (3/3, n<10) · cov 100% (3/3)](results/xterm-420/run-2026-11-15T222110Z.lisp.card.md) | [✅ det — (3/3, n<10) · cov 100% (3/3)<br>headline: det — (2/2, n<10) · cov 100% (2/2)](results/xterm-420/run-2026-11-15T222116Z.lisp.card.md) | [✅ det — (5/5, n<10) · cov 100% (5/5)<br>headline: det — (5/5, n<10) · cov 100% (5/5)](results/xterm-420/run-2026-11-15T194431Z.lisp.card.md) | [✅ det — (4/4, n<10) · cov 100% (4/4)<br>headline: det — (2/2, n<10) · cov 100% (2/2)](results/xterm-420/run-2026-11-15T222105Z.lisp.card.md) | [✅ det — (5/5, n<10) · cov 100% (5/5)<br>headline: det — (5/5, n<10) · cov 100% (5/5)](results/xterm-420/run-2026-11-15T222059Z.lisp.card.md) | [✅ det — (4/4, n<10) · cov 100% (4/4)<br>headline: det — (1/1, n<10) · cov 100% (1/1)](results/xterm-420/run-2026-11-15T194419Z.lisp.card.md) |
| [xterm acting as a VT520](#terminal-xterm-520) <sub>`xterm-520 412`</sub> | [✅ det 100% (30/30) · cov 100% (30/30)](results/xterm-520/run-2026-11-16T011656Z.lisp.card.md) | · | · | · | [❌ det 100% (25/25) · cov 80.6% (25/31)](results/xterm-520/run-2026-11-16T011525Z.lisp.card.md) | [❌ det 100% (28/28) · cov 82.4% (28/34)](results/xterm-520/run-2026-11-16T011330Z.lisp.card.md) | [❌ det 100% (28/28) · cov 82.4% (28/34)](results/xterm-520/run-2026-11-16T011131Z.lisp.card.md) | [❌ det 100% (31/31) · cov 83.8% (31/37)](results/xterm-520/run-2026-11-16T010846Z.lisp.card.md) | [❌ det 100% (40/40) · cov 87.0% (40/46)](results/xterm-520/run-2026-11-16T011023Z.lisp.card.md) | [❔ det 100% (43/43) · cov 91.5% (43/47)<br>headline: det 100% (31/31) · cov 100% (31/31)](results/xterm-520/run-2026-11-16T011758Z.lisp.card.md) | · | · | · | · | · | · | · | · | · | · |
| [xterm acting as a colour VT525](#terminal-xterm-525) <sub>`xterm-525 412`</sub> | · | · | · | · | · | · | · | · | [❌ det 76% (19/25) · cov 41.7% (25/60)](results/xterm-525/run-2026-11-16T001917Z.lisp.card.md) | · | · | · | · | · | · | · | · | · | · | · |

Each cell is the latest run of that terminal against that standard: the marker is its worst behaviour outcome, *det* (det-score) is the share of behaviours with a definite answer that passed, and *cov* (coverage) is the share of applicable behaviours whose outcome could be determined, both over the provisional set (verified plus still-being-verified behaviours); a *headline* line appears once verified behaviours exist. A det-score shows as — with the raw count, such as — (6/9, n<10), while fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead. Click a cell for the full scorecard, with a picture of every demo: a screenshot for terminals with a window, a drawing of the screen contents for libraries without one.

[Cold-run matrix](results/matrix/index.md) — selected cases, declared and cross-check families, both cold outcomes, and their captures. These are separate from the latest whole-run scorecards. A ratchet can match its known gaps without covering every case: the matrix lists how many cases were blocked by prerequisites and identifies them by case ID. They are not passes.

## The terminals

<a id="terminal-ghostty-vt"></a>

**libghostty-vt, Ghostty's terminal library (no window)** <sub>`ghostty-vt 0.1.0-unstable-2026-08-06`</sub> — The terminal-emulation library from the Ghostty project, driven directly by ttest with no window and no tty. It is not the Ghostty application, so these results say nothing about Ghostty itself. Its pictures are drawn by ttest from the library's screen contents, not screenshots.

<a id="terminal-terminal-simulator-vt100"></a>

**Genuine VT100 firmware (emulated)** <sub>`terminal-simulator-vt100 0-unstable-2024-03-03`</sub> — terminal-simulator running DEC's original VT100 firmware on an emulated VT100 board, a base VT100 without the Advanced Video Option. It is an emulator, not the physical terminal, and its picture comes through a CRT effect, so it is slightly curved and glows. ttest uses it only as the original to compare with, never scores it as a product.

<a id="terminal-tmux-in-xterm"></a>

**tmux inside xterm** <sub>`tmux-in-xterm 3.8`</sub> — The tmux terminal multiplexer running in the "xterm acting as a VT102" window. tmux keeps its own copy of the screen and redraws it through xterm, so these results show how tmux handles what programs send, not how xterm does.

<a id="terminal-xterm-102"></a>

**xterm acting as a VT102** <sub>`xterm-102 412`</sub> — xterm, the long-standing terminal for the X Window System, set to identify itself as a DEC VT102 (decTerminalID 102), in an 80×24 window.

<a id="terminal-xterm-220"></a>

**xterm acting as a VT220** <sub>`xterm-220 412`</sub> — xterm, the long-standing terminal for the X Window System, set to identify itself as a DEC VT220 (decTerminalID 220), in an 80×24 window. It stands in for a real VT220, which ttest cannot run.

<a id="terminal-xterm-220-8bit"></a>

**xterm acting as an eight-bit VT220** <sub>`xterm-220-8bit 412`</sub> — xterm set to identify itself as a DEC VT220, in an 80×24 window, with UTF-8 disabled so raw eight-bit control bytes work. It stands in for a real VT220, which ttest cannot run.

<a id="terminal-xterm-320"></a>

**xterm acting as a VT320** <sub>`xterm-320 412`</sub> — xterm, the long-standing terminal for the X Window System, set to identify itself as a DEC VT320 (decTerminalID 320), in an 80×24 window. It stands in for a real VT320, which ttest cannot run.

<a id="terminal-xterm-420"></a>

**xterm acting as a VT420** <sub>`xterm-420 412`</sub> — xterm, the long-standing terminal for the X Window System, set to identify itself as a DEC VT420 (decTerminalID 420), in an 80×24 window. It stands in for a real VT420, and it is also the reference for xterm's own features and for reading the screen back with checksums.

<a id="terminal-xterm-520"></a>

**xterm acting as a VT520** <sub>`xterm-520 412`</sub> — xterm, the long-standing terminal for the X Window System, set to identify itself as a DEC VT520 (decTerminalID 520), in an 80×24 window. It stands in for a real VT520, which ttest cannot run.

<a id="terminal-xterm-525"></a>

**xterm acting as a colour VT525** <sub>`xterm-525 412`</sub> — xterm set to identify itself as a DEC VT525, the colour member of the VT520 family, in an 80×24 window. It stands in for a real VT525, which ttest cannot run. Screen checksum requests are disabled.

## Find your way

- [Behaviour library](library/README.md) — every behaviour in plain language, with its original exemplar.
- [Standards](library/standards.md) — every standard, terminal and protocol in the catalog.

## Regenerating these pages

After a run, or after changing the catalog or a known file, refresh the generated pages and commit them (`bin/ttest report` also rewrites every scorecard):

```
bin/ttest library
bin/ttest report
```

Use `bin/ttest verify --stale` to list unresolved references separately from historical runs with valid replacements.

Preview obsolete runs with `bin/ttest prune-runs`; add `--delete` to remove them and their sidecars. Verification references, exemplar provenance and the latest run per terminal and standard are kept.

`nix flake check` (check `report`) fails while they are out of date.
