# Test coverage

For people working on ttest. A behaviour is *measured* when it passes, fails, deviates in a documented way, or shows that a required feature is missing. The scores on the [overview](../README.md) are the *passed* column, which includes behaviours still being verified and draft tests.

See also: [overview](../README.md) · [behaviour library](README.md) · [all standards](standards.md)

Catalogue behaviours (each counted once): verified: 49; verified-provisional: 1; Awaiting re-verification: 238; draft: 118; disputed: 1.

How we know (each behaviour as its home states it, and each change a standard makes to a behaviour's tests or description, counted once): 18 documented · 2 sources disagree · 395 not yet audited. “Not yet audited” means nobody has checked whether a document, the original or a test suite supports the rule; it is not a finding against it.

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

Each scorecard uses the newest result recorded for each behaviour on that terminal, whichever test run it came from.

Each row is one cell of the overview, counted the same way. *Selected* is every behaviour the catalogue gives that target on that terminal (verified, still being verified or draft), whether or not it has been run. Of those, *do not apply* are left out of every share; *never run* have no result yet; *could not be decided* were run but could not be observed, need a person, or hit an error. *Measured* counts the behaviours that gave a definite answer, out of those that apply. *Passed* is the score on the overview. *Verified only* repeats the measured and passed counts for verified behaviours alone.

## Compatibility targets

Whole terminals, as in the overview's first table. Each row counts everything the target includes.

| terminal | scorecard | selected | do not apply | never run | could not be decided | measured | passed | verified only |
|---|---|--:|--:|--:|--:|---|---|---|
| Alacritty in an isolated X11 window | [VT102](../results/alacritty/dec-vt102.card.md) | 21 | 0 | 17 | 4 | 0 of 21 (0%) | none passed or failed yet | no verified behaviours yet |
| foot on an isolated Wayland display | [VT102](../results/foot/dec-vt102.card.md) | 21 | 0 | 17 | 4 | 0 of 21 (0%) | none passed or failed yet | no verified behaviours yet |
| Ghostty GUI in an isolated X11 window | [VT102](../results/ghostty/dec-vt102.card.md) | 21 | 0 | 17 | 4 | 0 of 21 (0%) | none passed or failed yet | no verified behaviours yet |
| libghostty-vt, Ghostty's terminal library (no window) | [VT52](../results/ghostty-vt/dec-vt52.card.md) | 2 | 0 | 0 | 0 | 2 of 2 (100%) | 0 of 2 passed (too few for a percentage) | no verified behaviours yet |
| libghostty-vt, Ghostty's terminal library (no window) | [VT100](../results/ghostty-vt/dec-vt100.card.md) | 14 | 0 | 2 | 3 | 9 of 14 (64.3%) | 6 of 9 passed (too few for a percentage) | no verified behaviours yet |
| libghostty-vt, Ghostty's terminal library (no window) | [VT102](../results/ghostty-vt/dec-vt102.card.md) | 21 | 0 | 2 | 8 | 11 of 21 (52.4%) | 7 of 11 passed (63.6%) | no verified behaviours yet |
| libghostty-vt, Ghostty's terminal library (no window) | [VT220](../results/ghostty-vt/dec-vt220.card.md) | 30 | 0 | 2 | 11 | 17 of 30 (56.7%) | 7 of 17 passed (41.2%) | no verified behaviours yet |
| libghostty-vt, Ghostty's terminal library (no window) | [VT320](../results/ghostty-vt/dec-vt320.card.md) | 34 | 0 | 2 | 13 | 19 of 34 (55.9%) | 7 of 19 passed (36.8%) | no verified behaviours yet |
| libghostty-vt, Ghostty's terminal library (no window) | [VT420](../results/ghostty-vt/dec-vt420.card.md) | 37 | 0 | 2 | 15 | 20 of 37 (54.1%) | 8 of 20 passed (40%) | no verified behaviours yet |
| libghostty-vt, Ghostty's terminal library (no window) | [VT520](../results/ghostty-vt/dec-vt520.card.md) | 39 | 0 | 2 | 17 | 20 of 39 (51.3%) | 8 of 20 passed (40%) | no verified behaviours yet |
| kitty in an isolated X11 window | [VT102](../results/kitty/dec-vt102.card.md) | 21 | 0 | 17 | 4 | 0 of 21 (0%) | none passed or failed yet | no verified behaviours yet |
| st in an isolated X11 window | [st](../results/st/st.card.md) | 15 | 0 | 2 | 8 | 5 of 15 (33.3%) | 2 of 5 passed (too few for a percentage) | no verified behaviours yet |
| Genuine VT100 firmware (emulated) | [VT52](../results/terminal-simulator-vt100/dec-vt52.card.md) | 2 | 0 | 0 | 2 | 0 of 2 (0%) | none passed or failed yet | no verified behaviours yet |
| Genuine VT100 firmware (emulated) | [VT100](../results/terminal-simulator-vt100/dec-vt100.card.md) | 14 | 0 | 12 | 2 | 0 of 14 (0%) | none passed or failed yet | no verified behaviours yet |
| tmux inside xterm | [VT102](../results/tmux-in-xterm/dec-vt102.card.md) | 21 | 0 | 21 | 0 | 0 of 21 (0%) | none passed or failed yet | no verified behaviours yet |
| rxvt-unicode in an isolated X11 window | [urxvt](../results/urxvt/rxvt-unicode.card.md) | 21 | 0 | 5 | 12 | 4 of 21 (19.0%) | 3 of 4 passed (too few for a percentage) | no verified behaviours yet |
| WezTerm in an isolated X11 window | [VT102](../results/wezterm/dec-vt102.card.md) | 21 | 0 | 17 | 4 | 0 of 21 (0%) | none passed or failed yet | no verified behaviours yet |
| Native xterm in an isolated X11 window | [VT100](../results/xterm/dec-vt100.card.md) | 14 | 0 | 10 | 0 | 4 of 14 (28.6%) | 4 of 4 passed (too few for a percentage)<br>scaled glyph class: 4 pass, 0 fail | no verified behaviours yet |
| Native xterm in an isolated X11 window | [VT420](../results/xterm/dec-vt420.card.md) | 37 | 0 | 32 | 2 | 3 of 37 (8.1%) | 3 of 3 passed (too few for a percentage) | no verified behaviours yet |
| xterm acting as a VT102 | [VT52](../results/xterm-102/dec-vt52.card.md) | 2 | 0 | 0 | 2 | 0 of 2 (0%) | none passed or failed yet | no verified behaviours yet |
| xterm acting as a VT102 | [VT100](../results/xterm-102/dec-vt100.card.md) | 14 | 0 | 0 | 5 | 9 of 14 (64.3%) | 5 of 9 passed (too few for a percentage)<br>scaled glyph class: 4 pass, 0 fail | no verified behaviours yet |
| xterm acting as a VT102 | [VT102](../results/xterm-102/dec-vt102.card.md) | 21 | 0 | 2 | 7 | 12 of 21 (57.1%) | 8 of 12 passed (66.7%)<br>scaled glyph class: 2 pass, 0 fail | no verified behaviours yet |
| xterm acting as a VT220 | [VT100](../results/xterm-220/dec-vt100.card.md) | 14 | 0 | 9 | 0 | 5 of 14 (35.7%) | 5 of 5 passed (too few for a percentage)<br>scaled glyph class: 4 pass, 0 fail | no verified behaviours yet |
| xterm acting as a VT220 | [VT102](../results/xterm-220/dec-vt102.card.md) | 21 | 0 | 21 | 0 | 0 of 21 (0%) | none passed or failed yet | no verified behaviours yet |
| xterm acting as a VT220 | [VT220](../results/xterm-220/dec-vt220.card.md) | 30 | 0 | 2 | 11 | 17 of 30 (56.7%) | 12 of 17 passed (70.6%)<br>scaled glyph class: 2 pass, 0 fail | no verified behaviours yet |
| xterm acting as an eight-bit VT220 | [VT100](../results/xterm-220-8bit/dec-vt100.card.md) | 14 | 0 | 13 | 0 | 1 of 14 (7.1%) | 1 of 1 passed (too few for a percentage) | no verified behaviours yet |
| xterm acting as an eight-bit VT220 | [VT220](../results/xterm-220-8bit/dec-vt220.card.md) | 30 | 0 | 2 | 16 | 12 of 30 (40%) | 7 of 12 passed (58.3%) | no verified behaviours yet |
| xterm requesting an eight-bit German VT220 dialect | [VT220](../results/xterm-220-nrcs/dec-vt220.card.md) | 30 | 0 | 30 | 0 | 0 of 30 (0%) | none passed or failed yet | no verified behaviours yet |
| xterm with a VT220 programmable keyboard | [VT100](../results/xterm-220-udk/dec-vt100.card.md) | 14 | 0 | 9 | 0 | 5 of 14 (35.7%) | 5 of 5 passed (too few for a percentage)<br>scaled glyph class: 4 pass, 0 fail | no verified behaviours yet |
| xterm with a VT220 programmable keyboard | [VT220](../results/xterm-220-udk/dec-vt220.card.md) | 30 | 0 | 11 | 6 | 13 of 30 (43.3%) | 13 of 13 passed (100%)<br>scaled glyph class: 2 pass, 0 fail | no verified behaviours yet |
| xterm acting as a VT320 | [VT100](../results/xterm-320/dec-vt100.card.md) | 14 | 0 | 9 | 0 | 5 of 14 (35.7%) | 5 of 5 passed (too few for a percentage)<br>scaled glyph class: 4 pass, 0 fail | no verified behaviours yet |
| xterm acting as a VT320 | [VT102](../results/xterm-320/dec-vt102.card.md) | 21 | 0 | 21 | 0 | 0 of 21 (0%) | none passed or failed yet | no verified behaviours yet |
| xterm acting as a VT320 | [VT220](../results/xterm-320/dec-vt220.card.md) | 30 | 0 | 30 | 0 | 0 of 30 (0%) | none passed or failed yet | no verified behaviours yet |
| xterm acting as a VT320 | [VT320](../results/xterm-320/dec-vt320.card.md) | 34 | 0 | 2 | 11 | 21 of 34 (61.8%) | 12 of 21 passed (57.1%)<br>scaled glyph class: 2 pass, 0 fail | no verified behaviours yet |
| xterm acting as a VT420 | [VT52](../results/xterm-420/dec-vt52.card.md) | 2 | 0 | 0 | 0 | 2 of 2 (100%) | 2 of 2 passed (too few for a percentage) | no verified behaviours yet |
| xterm acting as a VT420 | [VT100](../results/xterm-420/dec-vt100.card.md) | 14 | 0 | 0 | 5 | 9 of 14 (64.3%) | 7 of 9 passed (too few for a percentage)<br>scaled glyph class: 4 pass, 0 fail | no verified behaviours yet |
| xterm acting as a VT420 | [VT102](../results/xterm-420/dec-vt102.card.md) | 21 | 0 | 2 | 3 | 16 of 21 (76.2%) | 14 of 16 passed (87.5%)<br>scaled glyph class: 2 pass, 0 fail | no verified behaviours yet |
| xterm acting as a VT420 | [VT220](../results/xterm-420/dec-vt220.card.md) | 30 | 0 | 2 | 6 | 22 of 30 (73.3%) | 17 of 22 passed (77.3%)<br>scaled glyph class: 2 pass, 0 fail | no verified behaviours yet |
| xterm acting as a VT420 | [VT320](../results/xterm-420/dec-vt320.card.md) | 34 | 0 | 34 | 0 | 0 of 34 (0%) | none passed or failed yet | no verified behaviours yet |
| xterm acting as a VT420 | [VT420](../results/xterm-420/dec-vt420.card.md) | 37 | 2 | 2 | 5 | 28 of 35 (80%) | 19 of 28 passed (67.9%)<br>scaled glyph class: 2 pass, 0 fail | no verified behaviours yet |
| xterm acting as a VT520 | [VT100](../results/xterm-520/dec-vt100.card.md) | 14 | 0 | 9 | 0 | 5 of 14 (35.7%) | 5 of 5 passed (too few for a percentage)<br>scaled glyph class: 4 pass, 0 fail | no verified behaviours yet |
| xterm acting as a VT520 | [VT102](../results/xterm-520/dec-vt102.card.md) | 21 | 0 | 21 | 0 | 0 of 21 (0%) | none passed or failed yet | no verified behaviours yet |
| xterm acting as a VT520 | [VT220](../results/xterm-520/dec-vt220.card.md) | 30 | 0 | 30 | 0 | 0 of 30 (0%) | none passed or failed yet | no verified behaviours yet |
| xterm acting as a VT520 | [VT320](../results/xterm-520/dec-vt320.card.md) | 34 | 0 | 34 | 0 | 0 of 34 (0%) | none passed or failed yet | no verified behaviours yet |
| xterm acting as a VT520 | [VT420](../results/xterm-520/dec-vt420.card.md) | 37 | 0 | 37 | 0 | 0 of 37 (0%) | none passed or failed yet | no verified behaviours yet |
| xterm acting as a VT520 | [VT520](../results/xterm-520/dec-vt520.card.md) | 39 | 3 | 2 | 6 | 28 of 36 (77.8%) | 19 of 28 passed (67.9%)<br>scaled glyph class: 2 pass, 0 fail | no verified behaviours yet |
| xterm acting as a colour VT525 | [VT100](../results/xterm-525/dec-vt100.card.md) | 14 | 0 | 9 | 0 | 5 of 14 (35.7%) | 5 of 5 passed (too few for a percentage)<br>scaled glyph class: 4 pass, 0 fail | no verified behaviours yet |
| xterm acting as a colour VT525 | [VT420](../results/xterm-525/dec-vt420.card.md) | 37 | 0 | 37 | 0 | 0 of 37 (0%) | none passed or failed yet | no verified behaviours yet |
| xterm acting as a colour VT525 | [VT520](../results/xterm-525/dec-vt520.card.md) | 39 | 2 | 2 | 12 | 23 of 37 (62.2%) | 13 of 23 passed (56.5%)<br>scaled glyph class: 2 pass, 0 fail | no verified behaviours yet |

## Standards

Documents, protocols and extension sets, as in the overview's second table. Each row counts only what that standard defines; for xterm and kitty that is their own row on the scorecard.

| terminal | scorecard | selected | do not apply | never run | could not be decided | measured | passed | verified only |
|---|---|--:|--:|--:|--:|---|---|---|
| Alacritty in an isolated X11 window | [xterm mouse](../results/alacritty/xterm-mouse.card.md) | 9 | 0 | 0 | 0 | 9 of 9 (100%) | 6 of 9 passed (too few for a percentage) | measured 9 of 9 (100%); 6 of 9 passed (too few for a percentage) |
| Alacritty in an isolated X11 window | [xterm keys](../results/alacritty/xterm-modified-keys.card.md) | 3 | 0 | 0 | 0 | 3 of 3 (100%) | 0 of 3 passed (too few for a percentage) | measured 3 of 3 (100%); 0 of 3 passed (too few for a percentage) |
| Alacritty in an isolated X11 window | [bracketed paste](../results/alacritty/bracketed-paste.card.md) | 2 | 0 | 0 | 0 | 2 of 2 (100%) | 2 of 2 passed (too few for a percentage) | measured 2 of 2 (100%); 2 of 2 passed (too few for a percentage) |
| Alacritty in an isolated X11 window | [kitty keyboard](../results/alacritty/kitty-keyboard-protocol.card.md) | 39 | 0 | 2 | 13 | 24 of 39 (61.5%) | 13 of 24 passed (54.2%) | measured 24 of 24 (100%); 13 of 24 passed (54.2%) |
| Alacritty in an isolated X11 window | [kitty graphics](../results/alacritty/kitty-graphics-protocol.card.md) | 8 | 0 | 0 | 1 | 7 of 8 (87.5%) | 0 of 7 passed (too few for a percentage) | measured 7 of 7 (100%); 0 of 7 passed (too few for a percentage) |
| Alacritty in an isolated X11 window | [sync output](../results/alacritty/synchronized-output-2026.card.md) | 3 | 0 | 0 | 0 | 3 of 3 (100%) | 1 of 3 passed (too few for a percentage) | no verified behaviours yet |
| Alacritty in an isolated X11 window | [in-band resize](../results/alacritty/in-band-resize-2048.card.md) | 5 | 0 | 0 | 0 | 5 of 5 (100%) | 0 of 5 passed (too few for a percentage) | no verified behaviours yet |
| Alacritty in an isolated X11 window | [hyperlinks](../results/alacritty/osc8-hyperlinks.card.md) | 5 | 0 | 0 | 5 | 0 of 5 (0%) | none passed or failed yet | no verified behaviours yet |
| Alacritty in an isolated X11 window | [wcwidth](../results/alacritty/wcwidth-spec.card.md) | 12 | 0 | 0 | 0 | 12 of 12 (100%) | 6 of 12 passed (50%) | no verified behaviours yet |
| Alacritty in an isolated X11 window | [Unicode core](../results/alacritty/terminal-unicode-core.card.md) | 7 | 0 | 0 | 0 | 7 of 7 (100%) | 0 of 7 passed (too few for a percentage) | no verified behaviours yet |
| common-term in an isolated X11 window | [ECMA-48](../results/common-term/ecma-48.card.md) | 0 | 0 | 0 | 0 | nothing selected | none passed or failed yet | no verified behaviours yet |
| common-term in an isolated X11 window | [xterm mouse](../results/common-term/xterm-mouse.card.md) | 9 | 0 | 0 | 0 | 9 of 9 (100%) | 1 of 9 passed (too few for a percentage) | measured 9 of 9 (100%); 1 of 9 passed (too few for a percentage) |
| common-term in an isolated X11 window | [xterm keys](../results/common-term/xterm-modified-keys.card.md) | 3 | 0 | 0 | 0 | 3 of 3 (100%) | 0 of 3 passed (too few for a percentage) | measured 3 of 3 (100%); 0 of 3 passed (too few for a percentage) |
| common-term in an isolated X11 window | [bracketed paste](../results/common-term/bracketed-paste.card.md) | 2 | 0 | 0 | 0 | 2 of 2 (100%) | 2 of 2 passed (too few for a percentage) | measured 2 of 2 (100%); 2 of 2 passed (too few for a percentage) |
| common-term in an isolated X11 window | [kitty keyboard](../results/common-term/kitty-keyboard-protocol.card.md) | 39 | 0 | 19 | 1 | 19 of 39 (48.7%) | 1 of 19 passed (5.3%) | measured 19 of 24 (79.2%); 1 of 19 passed (5.3%) |
| common-term in an isolated X11 window | [kitty graphics](../results/common-term/kitty-graphics-protocol.card.md) | 8 | 0 | 0 | 1 | 7 of 8 (87.5%) | 0 of 7 passed (too few for a percentage) | measured 7 of 7 (100%); 0 of 7 passed (too few for a percentage) |
| common-term in an isolated X11 window | [sync output](../results/common-term/synchronized-output-2026.card.md) | 3 | 0 | 0 | 0 | 3 of 3 (100%) | 1 of 3 passed (too few for a percentage) | no verified behaviours yet |
| common-term in an isolated X11 window | [in-band resize](../results/common-term/in-band-resize-2048.card.md) | 5 | 0 | 0 | 0 | 5 of 5 (100%) | 0 of 5 passed (too few for a percentage) | no verified behaviours yet |
| common-term in an isolated X11 window | [hyperlinks](../results/common-term/osc8-hyperlinks.card.md) | 5 | 0 | 0 | 5 | 0 of 5 (0%) | none passed or failed yet | no verified behaviours yet |
| common-term in an isolated X11 window | [wcwidth](../results/common-term/wcwidth-spec.card.md) | 12 | 0 | 0 | 0 | 12 of 12 (100%) | 3 of 12 passed (25%) | no verified behaviours yet |
| common-term in an isolated X11 window | [Unicode core](../results/common-term/terminal-unicode-core.card.md) | 7 | 0 | 0 | 0 | 7 of 7 (100%) | 0 of 7 passed (too few for a percentage) | no verified behaviours yet |
| Contour in an isolated X11 window | [kitty keyboard](../results/contour/kitty-keyboard-protocol.card.md) | 39 | 1 | 0 | 14 | 24 of 38 (63.2%) | 19 of 24 passed (79.2%) | measured 23 of 24 (95.8%); 18 of 23 passed (78.3%) |
| foot on an isolated Wayland display | [xterm mouse](../results/foot/xterm-mouse.card.md) | 9 | 0 | 0 | 8 | 1 of 9 (11.1%) | 1 of 1 passed (too few for a percentage) | measured 1 of 9 (11.1%); 1 of 1 passed (too few for a percentage) |
| foot on an isolated Wayland display | [xterm keys](../results/foot/xterm-modified-keys.card.md) | 3 | 0 | 0 | 0 | 3 of 3 (100%) | 2 of 3 passed (too few for a percentage) | measured 3 of 3 (100%); 2 of 3 passed (too few for a percentage) |
| foot on an isolated Wayland display | [bracketed paste](../results/foot/bracketed-paste.card.md) | 2 | 0 | 0 | 0 | 2 of 2 (100%) | 2 of 2 passed (too few for a percentage) | measured 2 of 2 (100%); 2 of 2 passed (too few for a percentage) |
| foot on an isolated Wayland display | [kitty keyboard](../results/foot/kitty-keyboard-protocol.card.md) | 39 | 0 | 2 | 18 | 19 of 39 (48.7%) | 19 of 19 passed (100%) | measured 19 of 24 (79.2%); 19 of 19 passed (100%) |
| foot on an isolated Wayland display | [kitty graphics](../results/foot/kitty-graphics-protocol.card.md) | 8 | 0 | 0 | 1 | 7 of 8 (87.5%) | 0 of 7 passed (too few for a percentage) | measured 7 of 7 (100%); 0 of 7 passed (too few for a percentage) |
| foot on an isolated Wayland display | [sync output](../results/foot/synchronized-output-2026.card.md) | 3 | 0 | 1 | 0 | 2 of 3 (66.7%) | 2 of 2 passed (too few for a percentage) | no verified behaviours yet |
| foot on an isolated Wayland display | [in-band resize](../results/foot/in-band-resize-2048.card.md) | 5 | 0 | 0 | 0 | 5 of 5 (100%) | 5 of 5 passed (too few for a percentage) | no verified behaviours yet |
| foot on an isolated Wayland display | [hyperlinks](../results/foot/osc8-hyperlinks.card.md) | 5 | 0 | 0 | 5 | 0 of 5 (0%) | none passed or failed yet | no verified behaviours yet |
| foot on an isolated Wayland display | [wcwidth](../results/foot/wcwidth-spec.card.md) | 12 | 0 | 0 | 0 | 12 of 12 (100%) | 7 of 12 passed (58.3%) | no verified behaviours yet |
| foot on an isolated Wayland display | [Unicode core](../results/foot/terminal-unicode-core.card.md) | 7 | 0 | 0 | 1 | 6 of 7 (85.7%) | 5 of 6 passed (too few for a percentage) | no verified behaviours yet |
| Ghostty GUI in an isolated X11 window | [xterm mouse](../results/ghostty/xterm-mouse.card.md) | 9 | 0 | 0 | 0 | 9 of 9 (100%) | 7 of 9 passed (too few for a percentage) | measured 9 of 9 (100%); 7 of 9 passed (too few for a percentage) |
| Ghostty GUI in an isolated X11 window | [xterm keys](../results/ghostty/xterm-modified-keys.card.md) | 3 | 0 | 0 | 0 | 3 of 3 (100%) | 1 of 3 passed (too few for a percentage) | measured 3 of 3 (100%); 1 of 3 passed (too few for a percentage) |
| Ghostty GUI in an isolated X11 window | [bracketed paste](../results/ghostty/bracketed-paste.card.md) | 2 | 0 | 0 | 0 | 2 of 2 (100%) | 2 of 2 passed (too few for a percentage) | measured 2 of 2 (100%); 2 of 2 passed (too few for a percentage) |
| Ghostty GUI in an isolated X11 window | [kitty keyboard](../results/ghostty/kitty-keyboard-protocol.card.md) | 39 | 0 | 19 | 1 | 19 of 39 (48.7%) | 19 of 19 passed (100%) | measured 19 of 24 (79.2%); 19 of 19 passed (100%) |
| Ghostty GUI in an isolated X11 window | [kitty graphics](../results/ghostty/kitty-graphics-protocol.card.md) | 8 | 0 | 0 | 1 | 7 of 8 (87.5%) | 7 of 7 passed (too few for a percentage) | measured 7 of 7 (100%); 7 of 7 passed (too few for a percentage) |
| Ghostty GUI in an isolated X11 window | [sync output](../results/ghostty/synchronized-output-2026.card.md) | 3 | 0 | 0 | 0 | 3 of 3 (100%) | 3 of 3 passed (too few for a percentage) | no verified behaviours yet |
| Ghostty GUI in an isolated X11 window | [in-band resize](../results/ghostty/in-band-resize-2048.card.md) | 5 | 0 | 0 | 0 | 5 of 5 (100%) | 5 of 5 passed (too few for a percentage) | no verified behaviours yet |
| Ghostty GUI in an isolated X11 window | [hyperlinks](../results/ghostty/osc8-hyperlinks.card.md) | 5 | 0 | 0 | 4 | 1 of 5 (20%) | 1 of 1 passed (too few for a percentage) | no verified behaviours yet |
| Ghostty GUI in an isolated X11 window | [wcwidth](../results/ghostty/wcwidth-spec.card.md) | 12 | 0 | 0 | 0 | 12 of 12 (100%) | 6 of 12 passed (50%) | no verified behaviours yet |
| Ghostty GUI in an isolated X11 window | [Unicode core](../results/ghostty/terminal-unicode-core.card.md) | 7 | 0 | 0 | 1 | 6 of 7 (85.7%) | 5 of 6 passed (too few for a percentage) | no verified behaviours yet |
| libghostty-vt, Ghostty's terminal library (no window) | [ECMA-48](../results/ghostty-vt/ecma-48.card.md) | 0 | 0 | 0 | 0 | nothing selected | none passed or failed yet | no verified behaviours yet |
| libghostty-vt, Ghostty's terminal library (no window) | [ECMA-35](../results/ghostty-vt/ecma-35.card.md) | 4 | 0 | 0 | 0 | 4 of 4 (100%) | 4 of 4 passed (too few for a percentage) | no verified behaviours yet |
| libghostty-vt, Ghostty's terminal library (no window) | [xterm own](../results/ghostty-vt/xterm.card.md#provisional-set) | 2 | 0 | 0 | 0 | 2 of 2 (100%) | 2 of 2 passed (too few for a percentage) | measured 2 of 2 (100%); 2 of 2 passed (too few for a percentage) |
| libghostty-vt, Ghostty's terminal library (no window) | [xterm mouse](../results/ghostty-vt/xterm-mouse.card.md) | 9 | 0 | 0 | 0 | 9 of 9 (100%) | 7 of 9 passed (too few for a percentage) | measured 9 of 9 (100%); 7 of 9 passed (too few for a percentage) |
| libghostty-vt, Ghostty's terminal library (no window) | [xterm keys](../results/ghostty-vt/xterm-modified-keys.card.md) | 3 | 0 | 0 | 0 | 3 of 3 (100%) | 0 of 3 passed (too few for a percentage) | measured 3 of 3 (100%); 0 of 3 passed (too few for a percentage) |
| libghostty-vt, Ghostty's terminal library (no window) | [bracketed paste](../results/ghostty-vt/bracketed-paste.card.md) | 2 | 0 | 0 | 0 | 2 of 2 (100%) | 2 of 2 passed (too few for a percentage) | measured 2 of 2 (100%); 2 of 2 passed (too few for a percentage) |
| libghostty-vt, Ghostty's terminal library (no window) | [OSC 52 clipboard](../results/ghostty-vt/osc-52-clipboard.card.md) | 0 | 0 | 0 | 0 | nothing selected | none passed or failed yet | no verified behaviours yet |
| libghostty-vt, Ghostty's terminal library (no window) | [xterm colours](../results/ghostty-vt/xterm-color-control.card.md) | 0 | 0 | 0 | 0 | nothing selected | none passed or failed yet | no verified behaviours yet |
| libghostty-vt, Ghostty's terminal library (no window) | [256/true colour](../results/ghostty-vt/xterm-extended-sgr-color.card.md) | 0 | 0 | 0 | 0 | nothing selected | none passed or failed yet | no verified behaviours yet |
| libghostty-vt, Ghostty's terminal library (no window) | [alt screen](../results/ghostty-vt/xterm-alt-screen.card.md) | 1 | 0 | 1 | 0 | 0 of 1 (0%) | none passed or failed yet | no verified behaviours yet |
| libghostty-vt, Ghostty's terminal library (no window) | [titles](../results/ghostty-vt/xterm-title.card.md) | 0 | 0 | 0 | 0 | nothing selected | none passed or failed yet | no verified behaviours yet |
| libghostty-vt, Ghostty's terminal library (no window) | [xterm queries](../results/ghostty-vt/xterm-queries.card.md) | 0 | 0 | 0 | 0 | nothing selected | none passed or failed yet | no verified behaviours yet |
| libghostty-vt, Ghostty's terminal library (no window) | [window ops](../results/ghostty-vt/xterm-winops.card.md) | 0 | 0 | 0 | 0 | nothing selected | none passed or failed yet | no verified behaviours yet |
| libghostty-vt, Ghostty's terminal library (no window) | [kitty own](../results/ghostty-vt/kitty.card.md#provisional-set) | 2 | 0 | 0 | 0 | 2 of 2 (100%) | 0 of 2 passed (too few for a percentage) | measured 2 of 2 (100%); 0 of 2 passed (too few for a percentage) |
| libghostty-vt, Ghostty's terminal library (no window) | [kitty keyboard](../results/ghostty-vt/kitty-keyboard-protocol.card.md) | 39 | 0 | 19 | 0 | 20 of 39 (51.3%) | 20 of 20 passed (100%) | measured 19 of 24 (79.2%); 19 of 19 passed (100%) |
| libghostty-vt, Ghostty's terminal library (no window) | [in-band resize](../results/ghostty-vt/in-band-resize-2048.card.md) | 5 | 0 | 0 | 0 | 5 of 5 (100%) | 3 of 5 passed (too few for a percentage) | no verified behaviours yet |
| libghostty-vt, Ghostty's terminal library (no window) | [hyperlinks](../results/ghostty-vt/osc8-hyperlinks.card.md) | 5 | 0 | 0 | 0 | 5 of 5 (100%) | 5 of 5 passed (too few for a percentage) | no verified behaviours yet |
| libghostty-vt, Ghostty's terminal library (no window) | [wcwidth](../results/ghostty-vt/wcwidth-spec.card.md) | 12 | 0 | 0 | 0 | 12 of 12 (100%) | 3 of 12 passed (25%) | no verified behaviours yet |
| libghostty-vt, Ghostty's terminal library (no window) | [Unicode core](../results/ghostty-vt/terminal-unicode-core.card.md) | 7 | 0 | 0 | 0 | 7 of 7 (100%) | 6 of 7 passed (too few for a percentage) | no verified behaviours yet |
| kitty in an isolated X11 window | [xterm mouse](../results/kitty/xterm-mouse.card.md) | 9 | 0 | 0 | 0 | 9 of 9 (100%) | 6 of 9 passed (too few for a percentage) | measured 9 of 9 (100%); 6 of 9 passed (too few for a percentage) |
| kitty in an isolated X11 window | [xterm keys](../results/kitty/xterm-modified-keys.card.md) | 3 | 0 | 0 | 0 | 3 of 3 (100%) | 0 of 3 passed (too few for a percentage) | measured 3 of 3 (100%); 0 of 3 passed (too few for a percentage) |
| kitty in an isolated X11 window | [bracketed paste](../results/kitty/bracketed-paste.card.md) | 2 | 0 | 0 | 0 | 2 of 2 (100%) | 2 of 2 passed (too few for a percentage) | measured 2 of 2 (100%); 2 of 2 passed (too few for a percentage) |
| kitty in an isolated X11 window | [kitty own](../results/kitty/kitty.card.md#provisional-set) | 2 | 0 | 0 | 0 | 2 of 2 (100%) | 2 of 2 passed (too few for a percentage) | measured 2 of 2 (100%); 2 of 2 passed (too few for a percentage) |
| kitty in an isolated X11 window | [kitty keyboard](../results/kitty/kitty-keyboard-protocol.card.md) | 39 | 0 | 0 | 13 | 26 of 39 (66.7%) | 26 of 26 passed (100%) | measured 24 of 24 (100%); 24 of 24 passed (100%) |
| kitty in an isolated X11 window | [kitty graphics](../results/kitty/kitty-graphics-protocol.card.md) | 8 | 0 | 0 | 1 | 7 of 8 (87.5%) | 7 of 7 passed (too few for a percentage) | measured 7 of 7 (100%); 7 of 7 passed (too few for a percentage) |
| kitty in an isolated X11 window | [sync output](../results/kitty/synchronized-output-2026.card.md) | 3 | 0 | 0 | 0 | 3 of 3 (100%) | 3 of 3 passed (too few for a percentage) | no verified behaviours yet |
| kitty in an isolated X11 window | [in-band resize](../results/kitty/in-band-resize-2048.card.md) | 5 | 0 | 0 | 0 | 5 of 5 (100%) | 5 of 5 passed (too few for a percentage) | no verified behaviours yet |
| kitty in an isolated X11 window | [hyperlinks](../results/kitty/osc8-hyperlinks.card.md) | 5 | 0 | 0 | 5 | 0 of 5 (0%) | none passed or failed yet | no verified behaviours yet |
| kitty in an isolated X11 window | [wcwidth](../results/kitty/wcwidth-spec.card.md) | 12 | 0 | 0 | 0 | 12 of 12 (100%) | 3 of 12 passed (25%) | no verified behaviours yet |
| kitty in an isolated X11 window | [Unicode core](../results/kitty/terminal-unicode-core.card.md) | 7 | 0 | 0 | 0 | 7 of 7 (100%) | 0 of 7 passed (too few for a percentage) | no verified behaviours yet |
| Rio in an isolated X11 window | [kitty keyboard](../results/rio/kitty-keyboard-protocol.card.md) | 39 | 1 | 0 | 14 | 24 of 38 (63.2%) | 23 of 24 passed (95.8%) | measured 23 of 24 (95.8%); 22 of 23 passed (95.7%) |
| st in an isolated X11 window | [xterm mouse](../results/st/xterm-mouse.card.md) | 9 | 0 | 0 | 0 | 9 of 9 (100%) | 5 of 9 passed (too few for a percentage) | measured 9 of 9 (100%); 5 of 9 passed (too few for a percentage) |
| st in an isolated X11 window | [xterm keys](../results/st/xterm-modified-keys.card.md) | 3 | 0 | 0 | 0 | 3 of 3 (100%) | 0 of 3 passed (too few for a percentage) | measured 3 of 3 (100%); 0 of 3 passed (too few for a percentage) |
| st in an isolated X11 window | [bracketed paste](../results/st/bracketed-paste.card.md) | 2 | 0 | 0 | 0 | 2 of 2 (100%) | 2 of 2 passed (too few for a percentage) | measured 2 of 2 (100%); 2 of 2 passed (too few for a percentage) |
| st in an isolated X11 window | [kitty keyboard](../results/st/kitty-keyboard-protocol.card.md) | 39 | 0 | 19 | 1 | 19 of 39 (48.7%) | 1 of 19 passed (5.3%) | measured 19 of 24 (79.2%); 1 of 19 passed (5.3%) |
| st in an isolated X11 window | [kitty graphics](../results/st/kitty-graphics-protocol.card.md) | 8 | 0 | 0 | 1 | 7 of 8 (87.5%) | 0 of 7 passed (too few for a percentage) | measured 7 of 7 (100%); 0 of 7 passed (too few for a percentage) |
| st in an isolated X11 window | [sync output](../results/st/synchronized-output-2026.card.md) | 3 | 0 | 0 | 3 | 0 of 3 (0%) | none passed or failed yet | no verified behaviours yet |
| st in an isolated X11 window | [in-band resize](../results/st/in-band-resize-2048.card.md) | 5 | 0 | 0 | 3 | 2 of 5 (40%) | 0 of 2 passed (too few for a percentage) | no verified behaviours yet |
| st in an isolated X11 window | [hyperlinks](../results/st/osc8-hyperlinks.card.md) | 5 | 0 | 0 | 5 | 0 of 5 (0%) | none passed or failed yet | no verified behaviours yet |
| st in an isolated X11 window | [wcwidth](../results/st/wcwidth-spec.card.md) | 12 | 0 | 0 | 0 | 12 of 12 (100%) | 7 of 12 passed (58.3%) | no verified behaviours yet |
| st in an isolated X11 window | [Unicode core](../results/st/terminal-unicode-core.card.md) | 7 | 0 | 0 | 7 | 0 of 7 (0%) | none passed or failed yet | no verified behaviours yet |
| Genuine VT100 firmware (emulated) | [ECMA-48](../results/terminal-simulator-vt100/ecma-48.card.md) | 0 | 0 | 0 | 0 | nothing selected | none passed or failed yet | no verified behaviours yet |
| Genuine VT100 firmware (emulated) | [ECMA-35](../results/terminal-simulator-vt100/ecma-35.card.md) | 4 | 0 | 4 | 0 | 0 of 4 (0%) | none passed or failed yet | no verified behaviours yet |
| tmux inside xterm | [ECMA-48](../results/tmux-in-xterm/ecma-48.card.md) | 0 | 0 | 0 | 0 | nothing selected | none passed or failed yet | no verified behaviours yet |
| rxvt-unicode in an isolated X11 window | [xterm mouse](../results/urxvt/xterm-mouse.card.md) | 9 | 0 | 0 | 0 | 9 of 9 (100%) | 6 of 9 passed (too few for a percentage) | measured 9 of 9 (100%); 6 of 9 passed (too few for a percentage) |
| rxvt-unicode in an isolated X11 window | [xterm keys](../results/urxvt/xterm-modified-keys.card.md) | 3 | 0 | 0 | 0 | 3 of 3 (100%) | 0 of 3 passed (too few for a percentage) | measured 3 of 3 (100%); 0 of 3 passed (too few for a percentage) |
| rxvt-unicode in an isolated X11 window | [bracketed paste](../results/urxvt/bracketed-paste.card.md) | 2 | 0 | 0 | 0 | 2 of 2 (100%) | 2 of 2 passed (too few for a percentage) | measured 2 of 2 (100%); 2 of 2 passed (too few for a percentage) |
| rxvt-unicode in an isolated X11 window | [kitty keyboard](../results/urxvt/kitty-keyboard-protocol.card.md) | 39 | 0 | 19 | 1 | 19 of 39 (48.7%) | 2 of 19 passed (10.5%) | measured 19 of 24 (79.2%); 2 of 19 passed (10.5%) |
| rxvt-unicode in an isolated X11 window | [kitty graphics](../results/urxvt/kitty-graphics-protocol.card.md) | 8 | 0 | 0 | 1 | 7 of 8 (87.5%) | 0 of 7 passed (too few for a percentage) | measured 7 of 7 (100%); 0 of 7 passed (too few for a percentage) |
| rxvt-unicode in an isolated X11 window | [sync output](../results/urxvt/synchronized-output-2026.card.md) | 3 | 0 | 0 | 0 | 3 of 3 (100%) | 0 of 3 passed (too few for a percentage) | no verified behaviours yet |
| rxvt-unicode in an isolated X11 window | [in-band resize](../results/urxvt/in-band-resize-2048.card.md) | 5 | 0 | 0 | 0 | 5 of 5 (100%) | 0 of 5 passed (too few for a percentage) | no verified behaviours yet |
| rxvt-unicode in an isolated X11 window | [hyperlinks](../results/urxvt/osc8-hyperlinks.card.md) | 5 | 0 | 0 | 5 | 0 of 5 (0%) | none passed or failed yet | no verified behaviours yet |
| rxvt-unicode in an isolated X11 window | [wcwidth](../results/urxvt/wcwidth-spec.card.md) | 12 | 0 | 0 | 0 | 12 of 12 (100%) | 4 of 12 passed (33.3%) | no verified behaviours yet |
| rxvt-unicode in an isolated X11 window | [Unicode core](../results/urxvt/terminal-unicode-core.card.md) | 7 | 0 | 0 | 0 | 7 of 7 (100%) | 0 of 7 passed (too few for a percentage) | no verified behaviours yet |
| WezTerm in an isolated X11 window | [xterm mouse](../results/wezterm/xterm-mouse.card.md) | 9 | 0 | 0 | 0 | 9 of 9 (100%) | 7 of 9 passed (too few for a percentage) | measured 9 of 9 (100%); 7 of 9 passed (too few for a percentage) |
| WezTerm in an isolated X11 window | [xterm keys](../results/wezterm/xterm-modified-keys.card.md) | 3 | 0 | 0 | 0 | 3 of 3 (100%) | 2 of 3 passed (too few for a percentage) | measured 3 of 3 (100%); 2 of 3 passed (too few for a percentage) |
| WezTerm in an isolated X11 window | [bracketed paste](../results/wezterm/bracketed-paste.card.md) | 2 | 0 | 0 | 0 | 2 of 2 (100%) | 2 of 2 passed (too few for a percentage) | measured 2 of 2 (100%); 2 of 2 passed (too few for a percentage) |
| WezTerm in an isolated X11 window | [kitty keyboard](../results/wezterm/kitty-keyboard-protocol.card.md) | 39 | 0 | 19 | 1 | 19 of 39 (48.7%) | 1 of 19 passed (5.3%) | measured 19 of 24 (79.2%); 1 of 19 passed (5.3%) |
| WezTerm in an isolated X11 window | [kitty graphics](../results/wezterm/kitty-graphics-protocol.card.md) | 8 | 0 | 0 | 1 | 7 of 8 (87.5%) | 1 of 7 passed (too few for a percentage) | measured 7 of 7 (100%); 1 of 7 passed (too few for a percentage) |
| WezTerm in an isolated X11 window | [sync output](../results/wezterm/synchronized-output-2026.card.md) | 3 | 0 | 1 | 2 | 0 of 3 (0%) | none passed or failed yet | no verified behaviours yet |
| WezTerm in an isolated X11 window | [in-band resize](../results/wezterm/in-band-resize-2048.card.md) | 5 | 0 | 0 | 0 | 5 of 5 (100%) | 0 of 5 passed (too few for a percentage) | no verified behaviours yet |
| WezTerm in an isolated X11 window | [hyperlinks](../results/wezterm/osc8-hyperlinks.card.md) | 5 | 0 | 0 | 5 | 0 of 5 (0%) | none passed or failed yet | no verified behaviours yet |
| WezTerm in an isolated X11 window | [wcwidth](../results/wezterm/wcwidth-spec.card.md) | 12 | 0 | 0 | 0 | 12 of 12 (100%) | 10 of 12 passed (83.3%) | no verified behaviours yet |
| WezTerm in an isolated X11 window | [Unicode core](../results/wezterm/terminal-unicode-core.card.md) | 7 | 0 | 0 | 0 | 7 of 7 (100%) | 0 of 7 passed (too few for a percentage) | no verified behaviours yet |
| WezTerm with the kitty keyboard protocol turned on | [kitty keyboard](../results/wezterm-kitty-keyboard/kitty-keyboard-protocol.card.md) | 39 | 0 | 22 | 15 | 2 of 39 (5.1%) | 2 of 2 passed (too few for a percentage) | measured 2 of 24 (8.3%); 2 of 2 passed (too few for a percentage) |
| Native xterm in an isolated X11 window | [ECMA-48](../results/xterm/ecma-48.card.md) | 0 | 0 | 0 | 0 | nothing selected | none passed or failed yet | no verified behaviours yet |
| Native xterm in an isolated X11 window | [ECMA-35](../results/xterm/ecma-35.card.md) | 4 | 0 | 0 | 2 | 2 of 4 (50%) | 2 of 2 passed (too few for a percentage) | no verified behaviours yet |
| Native xterm in an isolated X11 window | [xterm own](../results/xterm/xterm.card.md#provisional-set) | 2 | 0 | 0 | 0 | 2 of 2 (100%) | 2 of 2 passed (too few for a percentage) | measured 2 of 2 (100%); 2 of 2 passed (too few for a percentage) |
| Native xterm in an isolated X11 window | [xterm mouse](../results/xterm/xterm-mouse.card.md) | 9 | 0 | 0 | 0 | 9 of 9 (100%) | 9 of 9 passed (too few for a percentage) | measured 9 of 9 (100%); 9 of 9 passed (too few for a percentage) |
| Native xterm in an isolated X11 window | [xterm keys](../results/xterm/xterm-modified-keys.card.md) | 3 | 0 | 0 | 0 | 3 of 3 (100%) | 3 of 3 passed (too few for a percentage) | measured 3 of 3 (100%); 3 of 3 passed (too few for a percentage) |
| Native xterm in an isolated X11 window | [bracketed paste](../results/xterm/bracketed-paste.card.md) | 2 | 0 | 0 | 0 | 2 of 2 (100%) | 2 of 2 passed (too few for a percentage) | measured 2 of 2 (100%); 2 of 2 passed (too few for a percentage) |
| Native xterm in an isolated X11 window | [kitty keyboard](../results/xterm/kitty-keyboard-protocol.card.md) | 39 | 0 | 19 | 1 | 19 of 39 (48.7%) | 1 of 19 passed (5.3%) | measured 19 of 24 (79.2%); 1 of 19 passed (5.3%) |
| Native xterm in an isolated X11 window | [kitty graphics](../results/xterm/kitty-graphics-protocol.card.md) | 8 | 0 | 0 | 1 | 7 of 8 (87.5%) | 0 of 7 passed (too few for a percentage) | measured 7 of 7 (100%); 0 of 7 passed (too few for a percentage) |
| Native xterm in an isolated X11 window | [sync output](../results/xterm/synchronized-output-2026.card.md) | 3 | 0 | 0 | 0 | 3 of 3 (100%) | 0 of 3 passed (too few for a percentage) | no verified behaviours yet |
| Native xterm in an isolated X11 window | [in-band resize](../results/xterm/in-band-resize-2048.card.md) | 5 | 0 | 0 | 0 | 5 of 5 (100%) | 0 of 5 passed (too few for a percentage) | no verified behaviours yet |
| Native xterm in an isolated X11 window | [hyperlinks](../results/xterm/osc8-hyperlinks.card.md) | 5 | 0 | 0 | 4 | 1 of 5 (20%) | 1 of 1 passed (too few for a percentage) | no verified behaviours yet |
| Native xterm in an isolated X11 window | [wcwidth](../results/xterm/wcwidth-spec.card.md) | 12 | 0 | 0 | 0 | 12 of 12 (100%) | 4 of 12 passed (33.3%) | no verified behaviours yet |
| Native xterm in an isolated X11 window | [Unicode core](../results/xterm/terminal-unicode-core.card.md) | 7 | 0 | 0 | 0 | 7 of 7 (100%) | 0 of 7 passed (too few for a percentage) | no verified behaviours yet |
| xterm acting as a VT102 | [ECMA-48](../results/xterm-102/ecma-48.card.md) | 0 | 0 | 0 | 0 | nothing selected | none passed or failed yet | no verified behaviours yet |
| xterm acting as a VT102 | [ECMA-35](../results/xterm-102/ecma-35.card.md) | 4 | 0 | 0 | 2 | 2 of 4 (50%) | 0 of 2 passed (too few for a percentage) | no verified behaviours yet |
| xterm acting as a VT102 | [xterm mouse](../results/xterm-102/xterm-mouse.card.md) | 9 | 0 | 0 | 0 | 9 of 9 (100%) | 9 of 9 passed (too few for a percentage) | measured 9 of 9 (100%); 9 of 9 passed (too few for a percentage) |
| xterm acting as a VT102 | [xterm keys](../results/xterm-102/xterm-modified-keys.card.md) | 3 | 0 | 0 | 0 | 3 of 3 (100%) | 3 of 3 passed (too few for a percentage) | measured 3 of 3 (100%); 3 of 3 passed (too few for a percentage) |
| xterm acting as a VT102 | [bracketed paste](../results/xterm-102/bracketed-paste.card.md) | 2 | 0 | 0 | 0 | 2 of 2 (100%) | 2 of 2 passed (too few for a percentage) | measured 2 of 2 (100%); 2 of 2 passed (too few for a percentage) |
| xterm acting as a VT102 | [kitty keyboard](../results/xterm-102/kitty-keyboard-protocol.card.md) | 39 | 0 | 19 | 1 | 19 of 39 (48.7%) | 1 of 19 passed (5.3%) | measured 19 of 24 (79.2%); 1 of 19 passed (5.3%) |
| xterm acting as a VT102 | [kitty graphics](../results/xterm-102/kitty-graphics-protocol.card.md) | 8 | 0 | 0 | 1 | 7 of 8 (87.5%) | 0 of 7 passed (too few for a percentage) | measured 7 of 7 (100%); 0 of 7 passed (too few for a percentage) |
| xterm acting as a VT102 | [sync output](../results/xterm-102/synchronized-output-2026.card.md) | 3 | 0 | 0 | 3 | 0 of 3 (0%) | none passed or failed yet | no verified behaviours yet |
| xterm acting as a VT102 | [in-band resize](../results/xterm-102/in-band-resize-2048.card.md) | 5 | 0 | 0 | 3 | 2 of 5 (40%) | 0 of 2 passed (too few for a percentage) | no verified behaviours yet |
| xterm acting as a VT102 | [hyperlinks](../results/xterm-102/osc8-hyperlinks.card.md) | 5 | 0 | 0 | 5 | 0 of 5 (0%) | none passed or failed yet | no verified behaviours yet |
| xterm acting as a VT102 | [wcwidth](../results/xterm-102/wcwidth-spec.card.md) | 12 | 0 | 0 | 0 | 12 of 12 (100%) | 8 of 12 passed (66.7%) | no verified behaviours yet |
| xterm acting as a VT102 | [Unicode core](../results/xterm-102/terminal-unicode-core.card.md) | 7 | 0 | 0 | 7 | 0 of 7 (0%) | none passed or failed yet | no verified behaviours yet |
| xterm acting as a VT220 | [ECMA-48](../results/xterm-220/ecma-48.card.md) | 0 | 0 | 0 | 0 | nothing selected | none passed or failed yet | no verified behaviours yet |
| xterm acting as a VT220 | [xterm mouse](../results/xterm-220/xterm-mouse.card.md) | 9 | 0 | 0 | 0 | 9 of 9 (100%) | 9 of 9 passed (too few for a percentage) | measured 9 of 9 (100%); 9 of 9 passed (too few for a percentage) |
| xterm acting as a VT220 | [xterm keys](../results/xterm-220/xterm-modified-keys.card.md) | 3 | 0 | 0 | 0 | 3 of 3 (100%) | 3 of 3 passed (too few for a percentage) | measured 3 of 3 (100%); 3 of 3 passed (too few for a percentage) |
| xterm acting as a VT220 | [bracketed paste](../results/xterm-220/bracketed-paste.card.md) | 2 | 0 | 0 | 0 | 2 of 2 (100%) | 2 of 2 passed (too few for a percentage) | measured 2 of 2 (100%); 2 of 2 passed (too few for a percentage) |
| xterm acting as a VT220 | [kitty keyboard](../results/xterm-220/kitty-keyboard-protocol.card.md) | 39 | 0 | 19 | 1 | 19 of 39 (48.7%) | 1 of 19 passed (5.3%) | measured 19 of 24 (79.2%); 1 of 19 passed (5.3%) |
| xterm acting as a VT220 | [kitty graphics](../results/xterm-220/kitty-graphics-protocol.card.md) | 8 | 0 | 0 | 1 | 7 of 8 (87.5%) | 0 of 7 passed (too few for a percentage) | measured 7 of 7 (100%); 0 of 7 passed (too few for a percentage) |
| xterm acting as a VT220 | [sync output](../results/xterm-220/synchronized-output-2026.card.md) | 3 | 0 | 0 | 3 | 0 of 3 (0%) | none passed or failed yet | no verified behaviours yet |
| xterm acting as a VT220 | [in-band resize](../results/xterm-220/in-band-resize-2048.card.md) | 5 | 0 | 0 | 3 | 2 of 5 (40%) | 0 of 2 passed (too few for a percentage) | no verified behaviours yet |
| xterm acting as a VT220 | [hyperlinks](../results/xterm-220/osc8-hyperlinks.card.md) | 5 | 0 | 0 | 5 | 0 of 5 (0%) | none passed or failed yet | no verified behaviours yet |
| xterm acting as a VT220 | [wcwidth](../results/xterm-220/wcwidth-spec.card.md) | 12 | 0 | 0 | 0 | 12 of 12 (100%) | 8 of 12 passed (66.7%) | no verified behaviours yet |
| xterm acting as a VT220 | [Unicode core](../results/xterm-220/terminal-unicode-core.card.md) | 7 | 0 | 0 | 7 | 0 of 7 (0%) | none passed or failed yet | no verified behaviours yet |
| xterm acting as an eight-bit VT220 | [ECMA-48](../results/xterm-220-8bit/ecma-48.card.md) | 0 | 0 | 0 | 0 | nothing selected | none passed or failed yet | no verified behaviours yet |
| xterm acting as an eight-bit VT220 | [xterm mouse](../results/xterm-220-8bit/xterm-mouse.card.md) | 9 | 0 | 0 | 0 | 9 of 9 (100%) | 9 of 9 passed (too few for a percentage) | measured 9 of 9 (100%); 9 of 9 passed (too few for a percentage) |
| xterm acting as an eight-bit VT220 | [xterm keys](../results/xterm-220-8bit/xterm-modified-keys.card.md) | 3 | 0 | 0 | 0 | 3 of 3 (100%) | 3 of 3 passed (too few for a percentage) | measured 3 of 3 (100%); 3 of 3 passed (too few for a percentage) |
| xterm acting as an eight-bit VT220 | [bracketed paste](../results/xterm-220-8bit/bracketed-paste.card.md) | 2 | 0 | 0 | 0 | 2 of 2 (100%) | 2 of 2 passed (too few for a percentage) | measured 2 of 2 (100%); 2 of 2 passed (too few for a percentage) |
| xterm acting as an eight-bit VT220 | [kitty keyboard](../results/xterm-220-8bit/kitty-keyboard-protocol.card.md) | 39 | 0 | 19 | 1 | 19 of 39 (48.7%) | 1 of 19 passed (5.3%) | measured 19 of 24 (79.2%); 1 of 19 passed (5.3%) |
| xterm acting as an eight-bit VT220 | [kitty graphics](../results/xterm-220-8bit/kitty-graphics-protocol.card.md) | 8 | 0 | 0 | 1 | 7 of 8 (87.5%) | 0 of 7 passed (too few for a percentage) | measured 7 of 7 (100%); 0 of 7 passed (too few for a percentage) |
| xterm acting as an eight-bit VT220 | [sync output](../results/xterm-220-8bit/synchronized-output-2026.card.md) | 3 | 0 | 0 | 3 | 0 of 3 (0%) | none passed or failed yet | no verified behaviours yet |
| xterm acting as an eight-bit VT220 | [in-band resize](../results/xterm-220-8bit/in-band-resize-2048.card.md) | 5 | 0 | 0 | 3 | 2 of 5 (40%) | 0 of 2 passed (too few for a percentage) | no verified behaviours yet |
| xterm acting as an eight-bit VT220 | [hyperlinks](../results/xterm-220-8bit/osc8-hyperlinks.card.md) | 5 | 0 | 0 | 5 | 0 of 5 (0%) | none passed or failed yet | no verified behaviours yet |
| xterm acting as an eight-bit VT220 | [wcwidth](../results/xterm-220-8bit/wcwidth-spec.card.md) | 12 | 1 | 11 | 0 | 0 of 11 (0%) | none passed or failed yet | no verified behaviours yet |
| xterm with a VT220 programmable keyboard | [ECMA-48](../results/xterm-220-udk/ecma-48.card.md) | 0 | 0 | 0 | 0 | nothing selected | none passed or failed yet | no verified behaviours yet |
| xterm with a VT220 programmable keyboard | [xterm mouse](../results/xterm-220-udk/xterm-mouse.card.md) | 9 | 0 | 0 | 0 | 9 of 9 (100%) | 9 of 9 passed (too few for a percentage) | measured 9 of 9 (100%); 9 of 9 passed (too few for a percentage) |
| xterm with a VT220 programmable keyboard | [xterm keys](../results/xterm-220-udk/xterm-modified-keys.card.md) | 3 | 0 | 0 | 0 | 3 of 3 (100%) | 3 of 3 passed (too few for a percentage) | measured 3 of 3 (100%); 3 of 3 passed (too few for a percentage) |
| xterm with a VT220 programmable keyboard | [bracketed paste](../results/xterm-220-udk/bracketed-paste.card.md) | 2 | 0 | 0 | 0 | 2 of 2 (100%) | 2 of 2 passed (too few for a percentage) | measured 2 of 2 (100%); 2 of 2 passed (too few for a percentage) |
| xterm with a VT220 programmable keyboard | [kitty keyboard](../results/xterm-220-udk/kitty-keyboard-protocol.card.md) | 39 | 0 | 19 | 1 | 19 of 39 (48.7%) | 1 of 19 passed (5.3%) | measured 19 of 24 (79.2%); 1 of 19 passed (5.3%) |
| xterm with a VT220 programmable keyboard | [kitty graphics](../results/xterm-220-udk/kitty-graphics-protocol.card.md) | 8 | 0 | 0 | 1 | 7 of 8 (87.5%) | 0 of 7 passed (too few for a percentage) | measured 7 of 7 (100%); 0 of 7 passed (too few for a percentage) |
| xterm with a VT220 programmable keyboard | [sync output](../results/xterm-220-udk/synchronized-output-2026.card.md) | 3 | 0 | 0 | 3 | 0 of 3 (0%) | none passed or failed yet | no verified behaviours yet |
| xterm with a VT220 programmable keyboard | [in-band resize](../results/xterm-220-udk/in-band-resize-2048.card.md) | 5 | 0 | 0 | 3 | 2 of 5 (40%) | 0 of 2 passed (too few for a percentage) | no verified behaviours yet |
| xterm with a VT220 programmable keyboard | [hyperlinks](../results/xterm-220-udk/osc8-hyperlinks.card.md) | 5 | 0 | 0 | 5 | 0 of 5 (0%) | none passed or failed yet | no verified behaviours yet |
| xterm with a VT220 programmable keyboard | [wcwidth](../results/xterm-220-udk/wcwidth-spec.card.md) | 12 | 0 | 0 | 0 | 12 of 12 (100%) | 8 of 12 passed (66.7%) | no verified behaviours yet |
| xterm with a VT220 programmable keyboard | [Unicode core](../results/xterm-220-udk/terminal-unicode-core.card.md) | 7 | 0 | 0 | 7 | 0 of 7 (0%) | none passed or failed yet | no verified behaviours yet |
| xterm acting as a VT320 | [ECMA-48](../results/xterm-320/ecma-48.card.md) | 0 | 0 | 0 | 0 | nothing selected | none passed or failed yet | no verified behaviours yet |
| xterm acting as a VT320 | [xterm mouse](../results/xterm-320/xterm-mouse.card.md) | 9 | 0 | 0 | 0 | 9 of 9 (100%) | 9 of 9 passed (too few for a percentage) | measured 9 of 9 (100%); 9 of 9 passed (too few for a percentage) |
| xterm acting as a VT320 | [xterm keys](../results/xterm-320/xterm-modified-keys.card.md) | 3 | 0 | 0 | 0 | 3 of 3 (100%) | 3 of 3 passed (too few for a percentage) | measured 3 of 3 (100%); 3 of 3 passed (too few for a percentage) |
| xterm acting as a VT320 | [bracketed paste](../results/xterm-320/bracketed-paste.card.md) | 2 | 0 | 0 | 0 | 2 of 2 (100%) | 2 of 2 passed (too few for a percentage) | measured 2 of 2 (100%); 2 of 2 passed (too few for a percentage) |
| xterm acting as a VT320 | [kitty keyboard](../results/xterm-320/kitty-keyboard-protocol.card.md) | 39 | 0 | 19 | 1 | 19 of 39 (48.7%) | 1 of 19 passed (5.3%) | measured 19 of 24 (79.2%); 1 of 19 passed (5.3%) |
| xterm acting as a VT320 | [kitty graphics](../results/xterm-320/kitty-graphics-protocol.card.md) | 8 | 0 | 0 | 1 | 7 of 8 (87.5%) | 0 of 7 passed (too few for a percentage) | measured 7 of 7 (100%); 0 of 7 passed (too few for a percentage) |
| xterm acting as a VT320 | [sync output](../results/xterm-320/synchronized-output-2026.card.md) | 3 | 0 | 0 | 0 | 3 of 3 (100%) | 0 of 3 passed (too few for a percentage) | no verified behaviours yet |
| xterm acting as a VT320 | [in-band resize](../results/xterm-320/in-band-resize-2048.card.md) | 5 | 0 | 0 | 0 | 5 of 5 (100%) | 0 of 5 passed (too few for a percentage) | no verified behaviours yet |
| xterm acting as a VT320 | [hyperlinks](../results/xterm-320/osc8-hyperlinks.card.md) | 5 | 0 | 0 | 5 | 0 of 5 (0%) | none passed or failed yet | no verified behaviours yet |
| xterm acting as a VT320 | [wcwidth](../results/xterm-320/wcwidth-spec.card.md) | 12 | 0 | 0 | 0 | 12 of 12 (100%) | 8 of 12 passed (66.7%) | no verified behaviours yet |
| xterm acting as a VT320 | [Unicode core](../results/xterm-320/terminal-unicode-core.card.md) | 7 | 0 | 0 | 0 | 7 of 7 (100%) | 0 of 7 passed (too few for a percentage) | no verified behaviours yet |
| xterm acting as a VT420 | [ECMA-48](../results/xterm-420/ecma-48.card.md) | 0 | 0 | 0 | 0 | nothing selected | none passed or failed yet | no verified behaviours yet |
| xterm acting as a VT420 | [ECMA-35](../results/xterm-420/ecma-35.card.md) | 4 | 0 | 0 | 2 | 2 of 4 (50%) | 2 of 2 passed (too few for a percentage) | no verified behaviours yet |
| xterm acting as a VT420 | [xterm own](../results/xterm-420/xterm.card.md#provisional-set) | 2 | 0 | 0 | 0 | 2 of 2 (100%) | 2 of 2 passed (too few for a percentage) | measured 2 of 2 (100%); 2 of 2 passed (too few for a percentage) |
| xterm acting as a VT420 | [xterm mouse](../results/xterm-420/xterm-mouse.card.md) | 9 | 0 | 0 | 0 | 9 of 9 (100%) | 9 of 9 passed (too few for a percentage) | measured 9 of 9 (100%); 9 of 9 passed (too few for a percentage) |
| xterm acting as a VT420 | [xterm keys](../results/xterm-420/xterm-modified-keys.card.md) | 3 | 0 | 2 | 0 | 1 of 3 (33.3%) | 1 of 1 passed (too few for a percentage) | measured 1 of 3 (33.3%); 1 of 1 passed (too few for a percentage) |
| xterm acting as a VT420 | [bracketed paste](../results/xterm-420/bracketed-paste.card.md) | 2 | 0 | 0 | 0 | 2 of 2 (100%) | 2 of 2 passed (too few for a percentage) | measured 2 of 2 (100%); 2 of 2 passed (too few for a percentage) |
| xterm acting as a VT420 | [OSC 52 clipboard](../results/xterm-420/osc-52-clipboard.card.md) | 0 | 0 | 0 | 0 | nothing selected | none passed or failed yet | no verified behaviours yet |
| xterm acting as a VT420 | [xterm colours](../results/xterm-420/xterm-color-control.card.md) | 0 | 0 | 0 | 0 | nothing selected | none passed or failed yet | no verified behaviours yet |
| xterm acting as a VT420 | [256/true colour](../results/xterm-420/xterm-extended-sgr-color.card.md) | 0 | 0 | 0 | 0 | nothing selected | none passed or failed yet | no verified behaviours yet |
| xterm acting as a VT420 | [alt screen](../results/xterm-420/xterm-alt-screen.card.md) | 1 | 0 | 1 | 0 | 0 of 1 (0%) | none passed or failed yet | no verified behaviours yet |
| xterm acting as a VT420 | [titles](../results/xterm-420/xterm-title.card.md) | 0 | 0 | 0 | 0 | nothing selected | none passed or failed yet | no verified behaviours yet |
| xterm acting as a VT420 | [xterm queries](../results/xterm-420/xterm-queries.card.md) | 0 | 0 | 0 | 0 | nothing selected | none passed or failed yet | no verified behaviours yet |
| xterm acting as a VT420 | [window ops](../results/xterm-420/xterm-winops.card.md) | 0 | 0 | 0 | 0 | nothing selected | none passed or failed yet | no verified behaviours yet |
| xterm acting as a VT420 | [kitty keyboard](../results/xterm-420/kitty-keyboard-protocol.card.md) | 39 | 0 | 19 | 1 | 19 of 39 (48.7%) | 1 of 19 passed (5.3%) | measured 19 of 24 (79.2%); 1 of 19 passed (5.3%) |
| xterm acting as a VT420 | [kitty graphics](../results/xterm-420/kitty-graphics-protocol.card.md) | 8 | 0 | 0 | 1 | 7 of 8 (87.5%) | 0 of 7 passed (too few for a percentage) | measured 7 of 7 (100%); 0 of 7 passed (too few for a percentage) |
| xterm acting as a VT420 | [sync output](../results/xterm-420/synchronized-output-2026.card.md) | 3 | 0 | 0 | 0 | 3 of 3 (100%) | 0 of 3 passed (too few for a percentage) | no verified behaviours yet |
| xterm acting as a VT420 | [in-band resize](../results/xterm-420/in-band-resize-2048.card.md) | 5 | 0 | 0 | 0 | 5 of 5 (100%) | 0 of 5 passed (too few for a percentage) | no verified behaviours yet |
| xterm acting as a VT420 | [hyperlinks](../results/xterm-420/osc8-hyperlinks.card.md) | 5 | 0 | 0 | 4 | 1 of 5 (20%) | 1 of 1 passed (too few for a percentage) | no verified behaviours yet |
| xterm acting as a VT420 | [wcwidth](../results/xterm-420/wcwidth-spec.card.md) | 12 | 0 | 0 | 0 | 12 of 12 (100%) | 8 of 12 passed (66.7%) | no verified behaviours yet |
| xterm acting as a VT420 | [Unicode core](../results/xterm-420/terminal-unicode-core.card.md) | 7 | 0 | 0 | 0 | 7 of 7 (100%) | 0 of 7 passed (too few for a percentage) | no verified behaviours yet |
| xterm acting as a VT520 | [ECMA-48](../results/xterm-520/ecma-48.card.md) | 0 | 0 | 0 | 0 | nothing selected | none passed or failed yet | no verified behaviours yet |
| xterm acting as a VT520 | [xterm own](../results/xterm-520/xterm.card.md#provisional-set) | 2 | 0 | 0 | 0 | 2 of 2 (100%) | 2 of 2 passed (too few for a percentage) | measured 2 of 2 (100%); 2 of 2 passed (too few for a percentage) |
| xterm acting as a VT520 | [xterm mouse](../results/xterm-520/xterm-mouse.card.md) | 9 | 0 | 9 | 0 | 0 of 9 (0%) | none passed or failed yet | measured 0 of 9 (0%); none passed or failed yet |
| xterm acting as a VT520 | [xterm keys](../results/xterm-520/xterm-modified-keys.card.md) | 3 | 0 | 3 | 0 | 0 of 3 (0%) | none passed or failed yet | measured 0 of 3 (0%); none passed or failed yet |
| xterm acting as a VT520 | [bracketed paste](../results/xterm-520/bracketed-paste.card.md) | 2 | 0 | 2 | 0 | 0 of 2 (0%) | none passed or failed yet | measured 0 of 2 (0%); none passed or failed yet |
| xterm acting as a VT520 | [kitty keyboard](../results/xterm-520/kitty-keyboard-protocol.card.md) | 39 | 0 | 19 | 1 | 19 of 39 (48.7%) | 1 of 19 passed (5.3%) | measured 19 of 24 (79.2%); 1 of 19 passed (5.3%) |
| xterm acting as a VT520 | [kitty graphics](../results/xterm-520/kitty-graphics-protocol.card.md) | 8 | 0 | 0 | 1 | 7 of 8 (87.5%) | 0 of 7 passed (too few for a percentage) | measured 7 of 7 (100%); 0 of 7 passed (too few for a percentage) |
| xterm acting as a VT520 | [sync output](../results/xterm-520/synchronized-output-2026.card.md) | 3 | 0 | 0 | 0 | 3 of 3 (100%) | 0 of 3 passed (too few for a percentage) | no verified behaviours yet |
| xterm acting as a VT520 | [in-band resize](../results/xterm-520/in-band-resize-2048.card.md) | 5 | 0 | 0 | 0 | 5 of 5 (100%) | 0 of 5 passed (too few for a percentage) | no verified behaviours yet |
| xterm acting as a VT520 | [hyperlinks](../results/xterm-520/osc8-hyperlinks.card.md) | 5 | 0 | 0 | 4 | 1 of 5 (20%) | 1 of 1 passed (too few for a percentage) | no verified behaviours yet |
| xterm acting as a VT520 | [wcwidth](../results/xterm-520/wcwidth-spec.card.md) | 12 | 0 | 0 | 0 | 12 of 12 (100%) | 8 of 12 passed (66.7%) | no verified behaviours yet |
| xterm acting as a VT520 | [Unicode core](../results/xterm-520/terminal-unicode-core.card.md) | 7 | 0 | 0 | 0 | 7 of 7 (100%) | 0 of 7 passed (too few for a percentage) | no verified behaviours yet |
| xterm acting as a colour VT525 | [ECMA-48](../results/xterm-525/ecma-48.card.md) | 0 | 0 | 0 | 0 | nothing selected | none passed or failed yet | no verified behaviours yet |
| xterm acting as a colour VT525 | [xterm own](../results/xterm-525/xterm.card.md#provisional-set) | 2 | 0 | 0 | 0 | 2 of 2 (100%) | 2 of 2 passed (too few for a percentage) | measured 2 of 2 (100%); 2 of 2 passed (too few for a percentage) |
| xterm acting as a colour VT525 | [xterm mouse](../results/xterm-525/xterm-mouse.card.md) | 9 | 0 | 9 | 0 | 0 of 9 (0%) | none passed or failed yet | measured 0 of 9 (0%); none passed or failed yet |
| xterm acting as a colour VT525 | [xterm keys](../results/xterm-525/xterm-modified-keys.card.md) | 3 | 0 | 3 | 0 | 0 of 3 (0%) | none passed or failed yet | measured 0 of 3 (0%); none passed or failed yet |
| xterm acting as a colour VT525 | [bracketed paste](../results/xterm-525/bracketed-paste.card.md) | 2 | 0 | 2 | 0 | 0 of 2 (0%) | none passed or failed yet | measured 0 of 2 (0%); none passed or failed yet |
| xterm acting as a colour VT525 | [kitty keyboard](../results/xterm-525/kitty-keyboard-protocol.card.md) | 39 | 0 | 19 | 1 | 19 of 39 (48.7%) | 1 of 19 passed (5.3%) | measured 19 of 24 (79.2%); 1 of 19 passed (5.3%) |
| xterm acting as a colour VT525 | [kitty graphics](../results/xterm-525/kitty-graphics-protocol.card.md) | 8 | 0 | 0 | 1 | 7 of 8 (87.5%) | 0 of 7 passed (too few for a percentage) | measured 7 of 7 (100%); 0 of 7 passed (too few for a percentage) |
| xterm acting as a colour VT525 | [sync output](../results/xterm-525/synchronized-output-2026.card.md) | 3 | 0 | 0 | 0 | 3 of 3 (100%) | 0 of 3 passed (too few for a percentage) | no verified behaviours yet |
| xterm acting as a colour VT525 | [in-band resize](../results/xterm-525/in-band-resize-2048.card.md) | 5 | 0 | 0 | 0 | 5 of 5 (100%) | 0 of 5 passed (too few for a percentage) | no verified behaviours yet |
| xterm acting as a colour VT525 | [hyperlinks](../results/xterm-525/osc8-hyperlinks.card.md) | 5 | 0 | 0 | 5 | 0 of 5 (0%) | none passed or failed yet | no verified behaviours yet |
| xterm acting as a colour VT525 | [wcwidth](../results/xterm-525/wcwidth-spec.card.md) | 12 | 0 | 0 | 0 | 12 of 12 (100%) | 8 of 12 passed (66.7%) | no verified behaviours yet |
| xterm acting as a colour VT525 | [Unicode core](../results/xterm-525/terminal-unicode-core.card.md) | 7 | 0 | 0 | 0 | 7 of 7 (100%) | 0 of 7 passed (too few for a percentage) | no verified behaviours yet |

## Basis findings

Rules reviewed without support, rules whose sources disagree, and recorded bases whose evidence no longer holds. The owner is the work lane that decides what happens to the rule; a finding changes no status and no score.

| behaviour | in | finding | owner | reference |
|---|---|---|---|---|
| [`kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map`](kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map/README.md) | home | sources disagree | Kitty keyboard protocol | KB0 origin and comparison columns |
| [`kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix`](kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix/README.md) | home | sources disagree | Kitty keyboard protocol | KB0 origin and comparison columns |
