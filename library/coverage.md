# Test coverage

For people working on ttest. A behaviour is *measured* when it passes, fails, deviates in a documented way, or shows that a required feature is missing. The scores on the [overview](../README.md) are the *passed* column, which includes behaviours still being verified and draft tests.

See also: [overview](../README.md) · [behaviour library](README.md) · [all standards](standards.md)

Catalogue behaviours (each counted once): verified: 49; verified-provisional: 1; Awaiting re-verification: 238; draft: 118; disputed: 1.

How we know (each behaviour as its home states it, and each change a standard makes to a behaviour's tests or description, counted once): 163 documented · 1 test-suite convention · 13 no support found · 13 sources disagree · 225 not yet audited. “Not yet audited” means nobody has checked whether a document, the original or a test suite supports the rule; it is not a finding against it.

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
| Native xterm in an isolated X11 window | [xterm, the terminal](../results/xterm/xterm-terminal.card.md) | 54 | 2 | 0 | 6 | 46 of 52 (88.5%) | 37 of 46 passed (80.4%)<br>scaled glyph class: 4 pass, 0 fail | measured 16 of 16 (100%); 16 of 16 passed (100%) |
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
| kitty in an isolated X11 window | [kitty, the terminal†](targets/kitty-terminal/kitty.md) | 49 | 0 | 4 | 9 | 36 of 49 (73.5%) | 36 of 36 passed (100%) | measured 33 of 33 (100%); 33 of 33 passed (100%) |

† Put together from this terminal's run of that target and from results it recorded for other targets whose tests are exactly the same, each checked against a direct run of the same test; part of the target may have no result. Open the cell for the count.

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

## Basis audit worklist

These checks flag assertions to read, not verdicts. A recorded pass is a lead; only a current witness covering the assertion can support an observation. A row stays on the list after review so the reason it was checked remains visible.

| behaviour | in | why flagged | review state |
|---|---|---|---|
| [`dec-vt100/charset/special-graphics-draws-lines`](dec-vt100/charset/special-graphics-draws-lines/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt100/charset/scs-uk-set-shows-pound`](dec-vt100/charset/scs-uk-set-shows-pound/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt100/cursor/cup-clamps-to-screen`](dec-vt100/cursor/cup-clamps-to-screen/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt100/cursor/cup-zero-parameter-means-one`](dec-vt100/cursor/cup-zero-parameter-means-one/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt100/cursor/cup-honours-origin-mode`](dec-vt100/cursor/cup-honours-origin-mode/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt100/cursor/cuu-stops-at-top-margin`](dec-vt100/cursor/cuu-stops-at-top-margin/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt100/cursor/cud-stops-at-bottom-margin`](dec-vt100/cursor/cud-stops-at-bottom-margin/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt100/cursor/cuf-stops-at-right-margin`](dec-vt100/cursor/cuf-stops-at-right-margin/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt100/cursor/cub-stops-at-left-margin`](dec-vt100/cursor/cub-stops-at-left-margin/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt100/cursor/cursor-moves-treat-zero-as-one`](dec-vt100/cursor/cursor-moves-treat-zero-as-one/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt100/cursor/bs-stops-at-left-margin`](dec-vt100/cursor/bs-stops-at-left-margin/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt100/cursor/vt-and-ff-act-as-line-feed`](dec-vt100/cursor/vt-and-ff-act-as-line-feed/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt100/cursor/decsc-saves-cursor-position`](dec-vt100/cursor/decsc-saves-cursor-position/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt100/cursor/decsc-saves-character-set`](dec-vt100/cursor/decsc-saves-character-set/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt100/cursor/decsc-saves-origin-mode`](dec-vt100/cursor/decsc-saves-origin-mode/README.md) | home | R1: no manual for this DEC model; R5: suite agreement without clear documentary support; R7: active pass recorded on the planned original | documented |
| [`dec-vt100/erase/ed-leaves-cursor-in-place`](dec-vt100/erase/ed-leaves-cursor-in-place/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt100/erase/ed-two-leaves-cursor-in-place`](dec-vt100/erase/ed-two-leaves-cursor-in-place/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt100/erase/el-leaves-cursor-in-place`](dec-vt100/erase/el-leaves-cursor-in-place/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt100/lines/decdwl-halves-line-width`](dec-vt100/lines/decdwl-halves-line-width/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt100/lines/decdhl-halves-line-width`](dec-vt100/lines/decdhl-halves-line-width/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt100/lines/erase-restores-single-width`](dec-vt100/lines/erase-restores-single-width/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt100/modes/deccolm-selects-column-count`](dec-vt100/modes/deccolm-selects-column-count/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt100/modes/deccolm-clears-screen-and-homes`](dec-vt100/modes/deccolm-clears-screen-and-homes/README.md) | home | R1: no manual for this DEC model; R5: suite agreement without clear documentary support | documented |
| [`dec-vt100/modes/lnm-applies-to-vt-and-ff`](dec-vt100/modes/lnm-applies-to-vt-and-ff/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt100/modes/decanm-reset-enters-vt52-mode`](dec-vt100/modes/decanm-reset-enters-vt52-mode/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt100/reports/cpr-honours-origin-mode`](dec-vt100/reports/cpr-honours-origin-mode/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt100/reports/da1-vt100-parameters`](dec-vt100/reports/da1-vt100-parameters/README.md) | home | R2: cites xterm for a DEC model; R7: active pass recorded on the planned original | documented |
| [`dec-vt100/reports/decreqtparm-reply-shape`](dec-vt100/reports/decreqtparm-reply-shape/README.md) | home | R2: cites xterm for a DEC model; R7: active pass recorded on the planned original | documented |
| [`dec-vt100/reset/decaln-resets-margins-and-origin-mode`](dec-vt100/reset/decaln-resets-margins-and-origin-mode/README.md) | home | R1: no manual for this DEC model; R5: suite agreement without clear documentary support; R7: active pass recorded on the planned original | documented |
| [`dec-vt100/scroll/decstbm-homes-cursor`](dec-vt100/scroll/decstbm-homes-cursor/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt100/scroll/decstbm-rejects-single-line-region`](dec-vt100/scroll/decstbm-rejects-single-line-region/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt100/scroll/decstbm-defaults-to-full-screen`](dec-vt100/scroll/decstbm-defaults-to-full-screen/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt100/scroll/ind-moves-down-one-line`](dec-vt100/scroll/ind-moves-down-one-line/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt100/scroll/ind-stays-on-bottom-margin`](dec-vt100/scroll/ind-stays-on-bottom-margin/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt100/scroll/ri-stays-on-top-margin`](dec-vt100/scroll/ri-stays-on-top-margin/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt100/scroll/index-outside-region-never-scrolls`](dec-vt100/scroll/index-outside-region-never-scrolls/README.md) | home | R1: no manual for this DEC model; R5: suite agreement without clear documentary support; R7: active pass recorded on the planned original | documented |
| [`dec-vt100/sgr/erase-leaves-cells-unattributed`](dec-vt100/sgr/erase-leaves-cells-unattributed/README.md) | home | R1: no manual for this DEC model; R5: suite agreement without clear documentary support; R6: text mentions missing documentation or a suite/capability | documented |
| [`dec-vt100/tabs/ht-stops-at-last-column`](dec-vt100/tabs/ht-stops-at-last-column/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt100/wrap/decawm-pending-wrap`](dec-vt100/wrap/decawm-pending-wrap/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion`](dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt100/wrap/pending-wrap-survives-sgr`](dec-vt100/wrap/pending-wrap-survives-sgr/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt100/wrap/decawm-reset-overwrites-last-column`](dec-vt100/wrap/decawm-reset-overwrites-last-column/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`dec-vt102/edit/dch-il-dl-zero-means-one`](dec-vt102/edit/dch-il-dl-zero-means-one/README.md) | home | R6: text mentions missing documentation or a suite/capability | documented |
| [`dec-vt102/edit/il-dl-move-cursor-to-column-one`](dec-vt102/edit/il-dl-move-cursor-to-column-one/README.md) | home | R4: adverse source audit | sources disagree |
| [`dec-vt102/edit/dl-stays-inside-scrolling-region`](dec-vt102/edit/dl-stays-inside-scrolling-region/README.md) | home | R6: text mentions missing documentation or a suite/capability | documented |
| [`dec-vt102/printer/mc-zero-prints-screen`](dec-vt102/printer/mc-zero-prints-screen/README.md) | home | R2: cites xterm for a DEC model | sources disagree |
| [`dec-vt102/printer/mc-five-routes-to-printer`](dec-vt102/printer/mc-five-routes-to-printer/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt102/printer/mc-four-resumes-display`](dec-vt102/printer/mc-four-resumes-display/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt102/printer/decpex-selects-print-extent`](dec-vt102/printer/decpex-selects-print-extent/README.md) | home | R2: cites xterm for a DEC model | sources disagree |
| [`dec-vt102/printer/decpff-controls-form-feed`](dec-vt102/printer/decpff-controls-form-feed/README.md) | home | R2: cites xterm for a DEC model | sources disagree |
| [`dec-vt220/erase/decsed-skips-protected-cells`](dec-vt220/erase/decsed-skips-protected-cells/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt220/erase/decsel-skips-protected-cells`](dec-vt220/erase/decsel-skips-protected-cells/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt220/erase/ed-and-el-ignore-protection`](dec-vt220/erase/ed-and-el-ignore-protection/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt220/level/decscl-performs-soft-reset`](dec-vt220/level/decscl-performs-soft-reset/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt220/level/decscl-ignores-unsupported-level`](dec-vt220/level/decscl-ignores-unsupported-level/README.md) | home | R1: no manual for this DEC model; R2: cites xterm for a DEC model | documented |
| [`dec-vt220/modes/dectcem-is-a-mode`](dec-vt220/modes/dectcem-is-a-mode/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt220/modes/decnrcm-is-a-mode`](dec-vt220/modes/decnrcm-is-a-mode/README.md) | home | R2: cites xterm for a DEC model | sources disagree |
| [`dec-vt220/rendering/decdld-loads-custom-glyph`](dec-vt220/rendering/decdld-loads-custom-glyph/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt220/reports/da2-reply-shape`](dec-vt220/reports/da2-reply-shape/README.md) | home | R2: cites xterm for a DEC model; R6: text mentions missing documentation or a suite/capability | documented |
| [`dec-vt220/reports/dsr-printer-status-answered`](dec-vt220/reports/dsr-printer-status-answered/README.md) | home | R2: cites xterm for a DEC model; R6: text mentions missing documentation or a suite/capability | documented |
| [`dec-vt220/reports/dsr-udk-status-answered`](dec-vt220/reports/dsr-udk-status-answered/README.md) | home | R2: cites xterm for a DEC model; R6: text mentions missing documentation or a suite/capability | documented |
| [`dec-vt220/reports/dsr-keyboard-language-answered`](dec-vt220/reports/dsr-keyboard-language-answered/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt220/reset/decstr-keeps-cursor-position`](dec-vt220/reset/decstr-keeps-cursor-position/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt320/keyboard/decnkm-selects-keypad-encoding`](dec-vt320/keyboard/decnkm-selects-keypad-encoding/README.md) | home | R1: no manual for this DEC model; R5: suite agreement without clear documentary support | documented |
| [`dec-vt320/level/da1-keeps-level-three-after-decscl`](dec-vt320/level/da1-keeps-level-three-after-decscl/README.md) | home | R2: cites xterm for a DEC model | sources disagree |
| [`dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset`](dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset`](dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt320/reports/decrqm-unknown-mode-answers-zero`](dec-vt320/reports/decrqm-unknown-mode-answers-zero/README.md) | home | R2: cites xterm for a DEC model; R6: text mentions missing documentation or a suite/capability | documented |
| [`dec-vt320/reports/decrqm-hem-answers-permanently-reset`](dec-vt320/reports/decrqm-hem-answers-permanently-reset/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt320/reports/decrqss-reports-top-and-bottom-margins`](dec-vt320/reports/decrqss-reports-top-and-bottom-margins/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt320/reports/decrqss-reports-graphic-rendition`](dec-vt320/reports/decrqss-reports-graphic-rendition/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt320/reports/decrqss-reports-conformance-level`](dec-vt320/reports/decrqss-reports-conformance-level/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt320/reports/decrqss-reports-character-protection`](dec-vt320/reports/decrqss-reports-character-protection/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt320/reports/decrqss-unknown-request-has-no-data`](dec-vt320/reports/decrqss-unknown-request-has-no-data/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt320/reports/decrpss-valid-flag-is-zero`](dec-vt320/reports/decrpss-valid-flag-is-zero/README.md) | home | R2: cites xterm for a DEC model; R6: text mentions missing documentation or a suite/capability | sources disagree |
| [`dec-vt320/reports/deccir-reports-cursor-position`](dec-vt320/reports/deccir-reports-cursor-position/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt320/reports/deccir-reports-origin-and-wrap-flags`](dec-vt320/reports/deccir-reports-origin-and-wrap-flags/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt320/reports/deccir-reports-graphic-rendition`](dec-vt320/reports/deccir-reports-graphic-rendition/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt320/reports/deccir-reports-character-sets`](dec-vt320/reports/deccir-reports-character-sets/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt320/reports/dectabsr-lists-tab-stops`](dec-vt320/reports/dectabsr-lists-tab-stops/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt320/reports/decrsps-restores-tab-stops`](dec-vt320/reports/decrsps-restores-tab-stops/README.md) | home | R2: cites xterm for a DEC model | sources disagree |
| [`dec-vt320/reports/decrqupss-reports-supplemental-set`](dec-vt320/reports/decrqupss-reports-supplemental-set/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt320/reports/deccir-reports-character-protection`](dec-vt320/reports/deccir-reports-character-protection/README.md) | home | R1: no manual for this DEC model | documented |
| [`dec-vt420/checksum/decrqcra-echoes-request-id`](dec-vt420/checksum/decrqcra-echoes-request-id/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt420/geometry/decscpp-selects-132-columns`](dec-vt420/geometry/decscpp-selects-132-columns/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt420/geometry/decslpp-sets-lines-per-page`](dec-vt420/geometry/decslpp-sets-lines-per-page/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt420/geometry/decsnls-sets-lines-per-screen`](dec-vt420/geometry/decsnls-sets-lines-per-screen/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt420/rectangles/decsace-selects-rectangle-or-stream`](dec-vt420/rectangles/decsace-selects-rectangle-or-stream/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt420/reports/decrqde-reports-displayed-extent`](dec-vt420/reports/decrqde-reports-displayed-extent/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt420/reports/decxcpr-reports-page`](dec-vt420/reports/decxcpr-reports-page/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt420/reports/da3-reports-unit-id`](dec-vt420/reports/da3-reports-unit-id/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt52/cursor/cursor-moves-stop-at-edges`](dec-vt52/cursor/cursor-moves-stop-at-edges/README.md) | home | R1: no manual for this DEC model; R5: suite agreement without clear documentary support | documented |
| [`dec-vt52/cursor/esc-h-homes-cursor`](dec-vt52/cursor/esc-h-homes-cursor/README.md) | home | R1: no manual for this DEC model; R5: suite agreement without clear documentary support | documented |
| [`dec-vt52/cursor/esc-y-addresses-line-and-column`](dec-vt52/cursor/esc-y-addresses-line-and-column/README.md) | home | R1: no manual for this DEC model; R5: suite agreement without clear documentary support | documented |
| [`dec-vt52/cursor/esc-y-ignores-out-of-range-values`](dec-vt52/cursor/esc-y-ignores-out-of-range-values/README.md) | home | R1: no manual for this DEC model; R5: suite agreement without clear documentary support | documented |
| [`dec-vt52/cursor/esc-i-moves-cursor-up`](dec-vt52/cursor/esc-i-moves-cursor-up/README.md) | home | R1: no manual for this DEC model; R5: suite agreement without clear documentary support | documented |
| [`dec-vt52/erase/esc-j-erases-to-end-of-screen`](dec-vt52/erase/esc-j-erases-to-end-of-screen/README.md) | home | R1: no manual for this DEC model; R5: suite agreement without clear documentary support | documented |
| [`dec-vt52/erase/esc-k-erases-to-end-of-line`](dec-vt52/erase/esc-k-erases-to-end-of-line/README.md) | home | R1: no manual for this DEC model; R5: suite agreement without clear documentary support | documented |
| [`dec-vt52/modes/esc-less-than-returns-to-ansi-mode`](dec-vt52/modes/esc-less-than-returns-to-ansi-mode/README.md) | home | R1: no manual for this DEC model | documented |
| [`dec-vt52/reports/esc-z-identifies-as-vt52`](dec-vt52/reports/esc-z-identifies-as-vt52/README.md) | home | R1: no manual for this DEC model | documented |
| [`dec-vt52/scroll/esc-i-at-top-scrolls-down`](dec-vt52/scroll/esc-i-at-top-scrolls-down/README.md) | home | R1: no manual for this DEC model; R5: suite agreement without clear documentary support | documented |
| [`dec-vt520/colour/decac-assigns-normal-text-colours`](dec-vt520/colour/decac-assigns-normal-text-colours/README.md) | home | R2: cites xterm for a DEC model; R6: text mentions missing documentation or a suite/capability | documented |
| [`dec-vt520/colour/decatc-assigns-attribute-colours`](dec-vt520/colour/decatc-assigns-attribute-colours/README.md) | home | R2: cites xterm for a DEC model; R6: text mentions missing documentation or a suite/capability | documented |
| [`dec-vt520/cursor/decscusr-zero-selects-blinking-block`](dec-vt520/cursor/decscusr-zero-selects-blinking-block/README.md) | home | R2: cites xterm for a DEC model; R6: text mentions missing documentation or a suite/capability | no support found |
| [`dec-vt520/cursor/decscusr-selects-block-styles`](dec-vt520/cursor/decscusr-selects-block-styles/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt520/cursor/decscusr-selects-underline-styles`](dec-vt520/cursor/decscusr-selects-underline-styles/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt520/level/decscl-sixty-five-selects-level-five`](dec-vt520/level/decscl-sixty-five-selects-level-five/README.md) | home | R2: cites xterm for a DEC model | documented |
| [`dec-vt520/modes/decncsm-keeps-screen-on-column-change`](dec-vt520/modes/decncsm-keeps-screen-on-column-change/README.md) | home | R2: cites xterm for a DEC model; R6: text mentions missing documentation or a suite/capability | documented |
| [`dec-vt520/rendering/decscusr-selects-visible-shape`](dec-vt520/rendering/decscusr-selects-visible-shape/README.md) | home | R1: no manual for this DEC model; R5: suite agreement without clear documentary support | documented |
| [`dec-vt520/reports/da2-identifies-vt520`](dec-vt520/reports/da2-identifies-vt520/README.md) | home | R2: cites xterm for a DEC model; R6: text mentions missing documentation or a suite/capability | documented |
| [`dec-vt520/tabs/decst8c-sets-stops-every-eight-columns`](dec-vt520/tabs/decst8c-sets-stops-every-eight-columns/README.md) | home | R2: cites xterm for a DEC model; R6: text mentions missing documentation or a suite/capability | documented |
| [`ecma-48/controls/crlf-retained-text-comparison`](ecma-48/controls/crlf-retained-text-comparison/README.md) | home | R3: cites implementation code | no support found |
| [`ecma-48/controls/bs-moves-back-one-position`](ecma-48/controls/bs-moves-back-one-position/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`ecma-48/controls/cr-moves-to-line-home`](ecma-48/controls/cr-moves-to-line-home/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`ecma-48/controls/lf-moves-to-following-line`](ecma-48/controls/lf-moves-to-following-line/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`ecma-48/controls/vt-preserves-character-position`](ecma-48/controls/vt-preserves-character-position/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`ecma-48/controls/ff-preserves-character-position`](ecma-48/controls/ff-preserves-character-position/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`ecma-48/cursor/cup`](ecma-48/cursor/cup/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`ecma-48/cursor/cup-default-parameters`](ecma-48/cursor/cup-default-parameters/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`ecma-48/cursor/cuu-moves-cursor-up`](ecma-48/cursor/cuu-moves-cursor-up/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`ecma-48/cursor/cud-moves-cursor-down`](ecma-48/cursor/cud-moves-cursor-down/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`ecma-48/cursor/cuf-moves-cursor-right`](ecma-48/cursor/cuf-moves-cursor-right/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`ecma-48/cursor/cub-moves-cursor-left`](ecma-48/cursor/cub-moves-cursor-left/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`ecma-48/cursor/hvp-moves-cursor-to-line-and-column`](ecma-48/cursor/hvp-moves-cursor-to-line-and-column/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`ecma-48/cursor/cht-moves-to-later-tab-stop`](ecma-48/cursor/cht-moves-to-later-tab-stop/README.md) | home | R6: text mentions missing documentation or a suite/capability | documented |
| [`ecma-48/reports/cpr-reply`](ecma-48/reports/cpr-reply/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`ecma-48/reports/da-request-answered`](ecma-48/reports/da-request-answered/README.md) | home | R7: active pass recorded on the planned original | sources disagree |
| [`ecma-48/reports/dsr-five-answered-with-status`](ecma-48/reports/dsr-five-answered-with-status/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`ecma-48/scroll/su-moves-content-up`](ecma-48/scroll/su-moves-content-up/README.md) | home | R6: text mentions missing documentation or a suite/capability | test-suite convention |
| [`ecma-48/scroll/nel-moves-to-start-of-next-line`](ecma-48/scroll/nel-moves-to-start-of-next-line/README.md) | home | R6: text mentions missing documentation or a suite/capability; R7: active pass recorded on the planned original | documented |
| [`ecma-48/scroll/ri-moves-cursor-up-one-line`](ecma-48/scroll/ri-moves-cursor-up-one-line/README.md) | home | R6: text mentions missing documentation or a suite/capability; R7: active pass recorded on the planned original | documented |
| [`ecma-48/tabs/hts-sets-tab-stop`](ecma-48/tabs/hts-sets-tab-stop/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`ecma-48/tabs/tbc-zero-clears-stop-at-cursor`](ecma-48/tabs/tbc-zero-clears-stop-at-cursor/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`ecma-48/tabs/tbc-no-parameter-means-zero`](ecma-48/tabs/tbc-no-parameter-means-zero/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`ecma-48/tabs/tbc-three-clears-all-stops`](ecma-48/tabs/tbc-three-clears-all-stops/README.md) | home | R7: active pass recorded on the planned original | documented |
| [`kitty/sgr/sgr-221-resets-only-bold`](kitty/sgr/sgr-221-resets-only-bold/README.md) | home | R6: text mentions missing documentation or a suite/capability | documented |
| [`kitty/sgr/sgr-222-resets-only-faint`](kitty/sgr/sgr-222-resets-only-faint/README.md) | home | R6: text mentions missing documentation or a suite/capability | documented |
| [`kitty-keyboard-protocol/keyboard/modifier-as-key`](kitty-keyboard-protocol/keyboard/modifier-as-key/README.md) | home | R6: text mentions missing documentation or a suite/capability | documented |
| [`linux-console/alt-screen/1049-clears-alternate-screen-on-entry`](linux-console/alt-screen/1049-clears-alternate-screen-on-entry/README.md) | home | R3: cites implementation code | documented |
| [`linux-console/alt-screen/1049-restores-visible-screen-on-exit`](linux-console/alt-screen/1049-restores-visible-screen-on-exit/README.md) | home | R3: cites implementation code | no support found |
| [`linux-console/alt-screen/1049-saves-and-restores-cursor`](linux-console/alt-screen/1049-saves-and-restores-cursor/README.md) | home | R3: cites implementation code | no support found |
| [`linux-console/colour/colon-rgb-background`](linux-console/colour/colon-rgb-background/README.md) | home | R3: cites implementation code | no support found |
| [`linux-console/colour/colon-rgb-foreground`](linux-console/colour/colon-rgb-foreground/README.md) | home | R3: cites implementation code | no support found |
| [`linux-console/setterm/csi-bracket-controls`](linux-console/setterm/csi-bracket-controls/README.md) | home | R3: cites implementation code | documented |
| [`linux-console/reports/da1-identifies-vt102`](linux-console/reports/da1-identifies-vt102/README.md) | home | R3: cites implementation code | documented |
| [`linux-console/keyboard/f1-f5-bracket-forms`](linux-console/keyboard/f1-f5-bracket-forms/README.md) | home | R3: cites implementation code | documented |
| [`linux-console/paste/mode-2004-is-stored`](linux-console/paste/mode-2004-is-stored/README.md) | home | R3: cites implementation code | documented |
| [`linux-console/palette/osc-p-sets-palette-entry`](linux-console/palette/osc-p-sets-palette-entry/README.md) | home | R3: cites implementation code | documented |
| [`linux-console/palette/osc-r-resets-palette`](linux-console/palette/osc-r-resets-palette/README.md) | home | R3: cites implementation code | documented |
| [`linux-console/paste/paste-unwrapped-when-disabled`](linux-console/paste/paste-unwrapped-when-disabled/README.md) | home | R3: cites implementation code | documented |
| [`linux-console/paste/paste-wrapped-when-enabled`](linux-console/paste/paste-wrapped-when-enabled/README.md) | home | R3: cites implementation code | documented |
| [`linux-console/colour/rgb-quantised-to-palette`](linux-console/colour/rgb-quantised-to-palette/README.md) | home | R3: cites implementation code | no support found |
| [`linux-console/sgr/sgr-10-11-12-mapping`](linux-console/sgr/sgr-10-11-12-mapping/README.md) | home | R3: cites implementation code | documented |
| [`plan9-rio-text/output/backspace-deletes-preceding-rune`](plan9-rio-text/output/backspace-deletes-preceding-rune/README.md) | home | R3: cites implementation code | no support found |
| [`plan9-rio-text/output/nul-dropped`](plan9-rio-text/output/nul-dropped/README.md) | home | R3: cites implementation code | no support found |
| [`plan9-rio-text/output/control-retained-as-rune`](plan9-rio-text/output/control-retained-as-rune/README.md) | home | R3: cites implementation code | no support found |
| [`plan9-utf/decode/valid-sequences-round-trip`](plan9-utf/decode/valid-sequences-round-trip/README.md) | home | R3: cites implementation code | documented |
| [`plan9-utf/decode/invalid-sequence-becomes-rune-error`](plan9-utf/decode/invalid-sequence-becomes-rune-error/README.md) | home | R3: cites implementation code | documented |
| [`plan9-utf/decode/split-sequence-completes`](plan9-utf/decode/split-sequence-completes/README.md) | home | R3: cites implementation code | no support found |
| [`plan9-utf/decode/surrogate-handling`](plan9-utf/decode/surrogate-handling/README.md) | home | R3: cites implementation code | no support found |
| [`xterm-mouse/events/highlight-handshake-completes`](xterm-mouse/events/highlight-handshake-completes/README.md) | home | R3: cites implementation code | sources disagree |
| [`xterm-mouse/events/sgr-pixel-uses-text-pixels`](xterm-mouse/events/sgr-pixel-uses-text-pixels/README.md) | home | R3: cites implementation code | documented |
| [`xterm-queries/queries/xtgettcap-answers-known-capability`](xterm-queries/queries/xtgettcap-answers-known-capability/README.md) | home | R6: text mentions missing documentation or a suite/capability | documented |
| [`dec-vt100/reports/da1-vt100-parameters`](dec-vt100/reports/da1-vt100-parameters/README.md#in-dec-vt102) | `dec-vt102` | R2: cites xterm for a DEC model | documented |
| [`dec-vt100/reports/da1-vt100-parameters`](dec-vt100/reports/da1-vt100-parameters/README.md#in-dec-vt220) | `dec-vt220` | R2: cites xterm for a DEC model | documented |
| [`dec-vt100/reports/da1-vt100-parameters`](dec-vt100/reports/da1-vt100-parameters/README.md#in-dec-vt320) | `dec-vt320` | R2: cites xterm for a DEC model | documented |
| [`dec-vt100/reports/da1-vt100-parameters`](dec-vt100/reports/da1-vt100-parameters/README.md#in-dec-vt420) | `dec-vt420` | R2: cites xterm for a DEC model | documented |
| [`dec-vt320/level/da1-keeps-level-three-after-decscl`](dec-vt320/level/da1-keeps-level-three-after-decscl/README.md#in-dec-vt420) | `dec-vt420` | R2: cites xterm for a DEC model | sources disagree |
| [`dec-vt100/reports/da1-vt100-parameters`](dec-vt100/reports/da1-vt100-parameters/README.md#in-dec-vt520) | `dec-vt520` | R2: cites xterm for a DEC model | documented |
| [`dec-vt320/level/da1-keeps-level-three-after-decscl`](dec-vt320/level/da1-keeps-level-three-after-decscl/README.md#in-dec-vt520) | `dec-vt520` | R2: cites xterm for a DEC model | documented |
| [`plan9-rio-text/output/backspace-deletes-preceding-rune`](plan9-rio-text/output/backspace-deletes-preceding-rune/README.md#in-plan9port-win-text) | `plan9port-win-text` | R3: cites implementation code | no support found |

## Basis findings

Rules reviewed without support, rules whose sources disagree, and recorded bases whose evidence no longer holds. The owner is the work lane that decides what happens to the rule; a finding changes no status and no score.

| behaviour | in | finding | owner | reference |
|---|---|---|---|---|
| [`dec-vt102/edit/il-dl-move-cursor-to-column-one`](dec-vt102/edit/il-dl-move-cursor-to-column-one/README.md) | home | sources disagree | M5 C9 | The VT102 User Guide §5.5.2.21 says insert/delete line leaves the cursor in place; DEC STD 070 Chapter 5 IL and DL note 2 instead puts it at the left margin. The verification source audit is contradicted. |
| [`dec-vt102/printer/mc-zero-prints-screen`](dec-vt102/printer/mc-zero-prints-screen/README.md) | home | sources disagree | M5 C10 | The VT102 User Guide §5.5.2.23 specifies CR LF after a printed line. The exact MC0 sink assertion accepts SCREEN followed by bare LFs, the pinned xterm setting, not those VT102 bytes. |
| [`dec-vt102/printer/decpex-selects-print-extent`](dec-vt102/printer/decpex-selects-print-extent/README.md) | home | sources disagree | M5 C10 | The VT102 User Guide §5.5.2.24 states the tested extent switch, but both exact sink comparisons additionally require LF-only lines. Section 5.5.2.23 specifies CR LF. The extent rule does not document the whole byte assertion. |
| [`dec-vt102/printer/decpff-controls-form-feed`](dec-vt102/printer/decpff-controls-form-feed/README.md) | home | sources disagree | M5 C10 | The VT102 User Guide §5.5.2.25 documents the optional final form feed. Both exact comparisons also require LF-only printed lines, whereas §5.5.2.23 specifies CR LF before the optional terminator. |
| [`dec-vt220/modes/decnrcm-is-a-mode`](dec-vt220/modes/decnrcm-is-a-mode/README.md) | home | sources disagree | M5 C9 | VT220 RM §4.6.19 describes mode 42 selection. DEC STD 070 p. 5-126, note 3, specifies that the sequence is ignored for North American and Dutch keyboard dialects. The scored round trip requires both state changes without selecting a dialect. The later VT320 query cannot remove that exception. |
| [`dec-vt320/level/da1-keeps-level-three-after-decscl`](dec-vt320/level/da1-keeps-level-three-after-decscl/README.md) | home | sources disagree | M5b hardware reference | VT320 Appendix E lists a Level 1 service class for VT100 mode. VT300 Text Programming p. 197 instead describes the maximum supported level, as does DEC STD 070 chapter 4. A configured xterm answer does not settle what VT320 firmware sends. |
| [`dec-vt320/reports/decrpss-valid-flag-is-zero`](dec-vt320/reports/decrpss-valid-flag-is-zero/README.md) | home | sources disagree | M5b hardware reference | VT320 Programming Summary Appendix E and VT300 Text Programming p. 228 assign 0 to success. DEC STD 070 p. 5-197 assigns 1 to success. A VT420 observation cannot decide the VT320 case. |
| [`dec-vt320/reports/decrsps-restores-tab-stops`](dec-vt320/reports/decrsps-restores-tab-stops/README.md) | home | sources disagree | M5b hardware reference | VT300 Text Programming pp. 217–218 says to restore the identical tab-stop data, but its example changes both the separator and the final byte. DEC STD 070 p. 5-205 supports the identical-data interpretation; the published example does not. |
| [`dec-vt520/cursor/decscusr-zero-selects-blinking-block`](dec-vt520/cursor/decscusr-zero-selects-blinking-block/README.md) | home | no support found | M5b hardware reference | The VT520 manual p. 5-127 equates omitted, 0 and 1 visually, not their serialized reply. vttest 2.7 vt520.c rpt\_DECSCUSR expects 1 after explicit 0 but does not send the omitted form. Neither proves the whole readback assertion. |
| [`ecma-48/controls/crlf-retained-text-comparison`](ecma-48/controls/crlf-retained-text-comparison/README.md) | home | no support found | M5 B3 | ECMA-48 §8.3.15 defines a change of active position, not two retained newline bytes separated by read boundaries. The plan9port output routines explain the host-only comparison, not an ECMA rule. |
| [`ecma-48/reports/da-request-answered`](ecma-48/reports/da-request-answered/README.md) | home | sources disagree | M5 C9 | ECMA-48 §8.3.24 assigns zero to the request and nonzero to the identifying reply. The assertion accepts any numeric first parameter, including a request echoed back as its own reply. A valid DEC private example does not justify that wider acceptance. |
| [`kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map`](kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map/README.md) | home | sources disagree | Kitty keyboard protocol | KB0 origin and comparison columns |
| [`kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix`](kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix/README.md) | home | sources disagree | Kitty keyboard protocol | KB0 origin and comparison columns |
| [`linux-console/alt-screen/1049-restores-visible-screen-on-exit`](linux-console/alt-screen/1049-restores-visible-screen-on-exit/README.md) | home | no support found | M5 L3 | Change 23743ba64709 documents the switch, and leave\_alt\_screen copies saved visible cells back. Neither the description nor console\_codes(4) specifies the distinction from the still-alternate Unicode shadow; the entry is not a current original verification witness. |
| [`linux-console/alt-screen/1049-saves-and-restores-cursor`](linux-console/alt-screen/1049-saves-and-restores-cursor/README.md) | home | no support found | M5 L3 | Change 23743ba64709 documents entering and leaving a second screen. Cursor saving and restoration appear in enter\_alt\_screen and leave\_alt\_screen, not as a documented cursor-position contract. An xterm rule is not evidence for a Linux VT. |
| [`linux-console/colour/colon-rgb-background`](linux-console/colour/colon-rgb-background/README.md) | home | no support found | M5 L3 | Change fa4268cfe899 describes colon subparameters; console\_codes(4) documents background reduction to eight colors. The exact no-colorspace operand parse and resulting green cell attribute are implementation details, not an explicit published mapping for that vector. |
| [`linux-console/colour/colon-rgb-foreground`](linux-console/colour/colon-rgb-foreground/README.md) | home | no support found | M5 L3 | The fa4268cfe899 change describes colon subparameters. console\_codes(4) documents foreground reduction to sixteen colors but not which cell attribute this precise no-colorspace operand selects. |
| [`linux-console/colour/rgb-quantised-to-palette`](linux-console/colour/rgb-quantised-to-palette/README.md) | home | no support found | M5 L3 | console\_codes(4), SGR 38, specifies reduction to the basic palette but does not name the exact match for this RGB input. The v5.15.226 rgb\_foreground algorithm explains the choice; that implementation alone is not a documentary or original-run witness for the exact comparison. |
| [`plan9-rio-text/output/backspace-deletes-preceding-rune`](plan9-rio-text/output/backspace-deletes-preceding-rune/README.md) | home | no support found | M5 B3 | rio(1) describes the BS editing key, not a program writing BS after a multibyte character. WCwrite in plan9port 9term processes output by rune; that port is not a native rio observation or manual for this rule. |
| [`plan9-rio-text/output/nul-dropped`](plan9-rio-text/output/nul-dropped/README.md) | home | no support found | M5 B3 | rio(1) describes asynchronous output but does not say that NUL is discarded. The plan9port WCwrite and win stdout filters discard it, which explains the host result but does not establish a native rio rule. |
| [`plan9-rio-text/output/control-retained-as-rune`](plan9-rio-text/output/control-retained-as-rune/README.md) | home | no support found | M5 B3 | The rio(1) text interface does not promise retention of this C0 rune in output. The host WCwrite default arm is not a native rio specification, and retention is not evidence of an audible or visual effect. |
| [`plan9-utf/decode/split-sequence-completes`](plan9-utf/decode/split-sequence-completes/README.md) | home | no support found | M5 B3 | rune(2) describes testing whether a full rune is available. It does not require a terminal to publish a complete prefix before the next read while retaining the partial suffix. The pinned 9term and win buffering paths explain the host test, not a general late UTF requirement. |
| [`plan9-utf/decode/surrogate-handling`](plan9-utf/decode/surrogate-handling/README.md) | home | no support found | M5 B3 | The plan9port chartorune three-byte path does not reject surrogate values. That explains the host comparison, not a requirement of the Plan 9 UTF encoding to accept non-scalars. |
| [`xterm-mouse/events/highlight-handshake-completes`](xterm-mouse/events/highlight-handshake-completes/README.md) | home | sources disagree | M5 catalogue lane C / xterm mouse input | xterm ctlseqs, Highlight tracking, describes the short form for equal start and end coordinates. The tested drag has different coordinates. button.c selects the short report using selection endpoints versus raw endpoints; the prose alone predicts a different packet here. |
| [`dec-vt320/level/da1-keeps-level-three-after-decscl`](dec-vt320/level/da1-keeps-level-three-after-decscl/README.md#in-dec-vt420) | `dec-vt420` | sources disagree | M5b hardware reference | VT420 Reference Manual p. 229 assigns class 61 to Level 1 operation. DEC STD 070 chapter 4 p. 18 says to retain the highest supported class. The native Level 4 example does not resolve the lower-mode reply. |
| [`plan9-rio-text/output/backspace-deletes-preceding-rune`](plan9-rio-text/output/backspace-deletes-preceding-rune/README.md#in-plan9port-win-text) | `plan9port-win-text` | no support found | M5 B4 | In the pinned plan9port implementation win stdoutproc calls dropcrnl, which strips the output BS rather than deleting a previously displayed rune. The cited source explains the host-specific comparison but supplies neither a written interface promise nor a current original reference. |
