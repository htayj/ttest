# ttest

ttest is a terminal conformance suite. It sends a terminal the control sequences programs rely on — moving the cursor, asking the terminal what it is, wrapping at the end of a line — checks what the terminal does, and compares the results with standards and hardware terminals. A cross-check is a comparison, not a claim the terminal makes. Every behaviour is explained in plain language in the [behaviour library](library/README.md), next to a capture of how it looked on the system it comes from.

## Latest scorecards

Scores are **passed/total** for behaviours with a definite result, including drafts and rules awaiting re-verification. A dot (·) after a score means part of that target has no definite result yet. Where less than a tenth of the target has a definite result, the dot is followed by how many behaviours that apply gave one, out of how many apply. A double dagger (‡) means some behaviours cannot be run on this route and count in neither part of passed/total; the scorecard names them. The first table asks whether a terminal can stand in for another, whole terminal; the second asks which standards and protocols it follows.

### Can it stand in for these terminals?

Each column is a whole terminal: its own behaviour and what it takes from older terminals and standards. A score counts the behaviours measured for that target that gave a definite answer; the [test coverage](library/coverage.md) page says how much of each target that is. “xterm, the terminal” is xterm as it ships, in its default VT420 personality with its own extensions; “kitty, the terminal” is kitty's own protocols, since what kitty does as an ordinary VT-style terminal is not yet described.

| terminal | [VT52](library/compare/dec-vt52.md) | [VT100](library/compare/dec-vt100.md) | [VT102](library/compare/dec-vt102.md) | [VT220](library/compare/dec-vt220.md) | [VT320](library/compare/dec-vt320.md) | [VT420](library/compare/dec-vt420.md) | [VT520](library/compare/dec-vt520.md) | xterm, the terminal | urxvt | st | kitty, the terminal |
|---|---|---|---|---|---|---|---|---|---|---|---|
| [Alacritty](#terminal-alacritty) |  |  | [49/71·](results/alacritty/dec-vt102.card.md) |  |  |  |  |  |  |  |  |
| [contour](#terminal-contour) |  |  | [54/63·](results/contour/dec-vt102.card.md) |  |  |  |  |  |  |  |  |
| [foot](#terminal-foot) |  |  | [58/77·](results/foot/dec-vt102.card.md) |  |  |  |  |  |  |  |  |
| [Ghostty](#terminal-ghostty) |  |  | [86/102·‡](results/ghostty/dec-vt102.card.md) |  |  |  |  |  |  |  |  |
| [libghostty-vt](#terminal-ghostty-vt) | [0/8·](results/ghostty-vt/dec-vt52.card.md) | [86/102·](results/ghostty-vt/dec-vt100.card.md) | [99/116·](results/ghostty-vt/dec-vt102.card.md) | [113/144·](results/ghostty-vt/dec-vt220.card.md) | [116/152·](results/ghostty-vt/dec-vt320.card.md) | [131/182·](results/ghostty-vt/dec-vt420.card.md) | [143/198·](results/ghostty-vt/dec-vt520.card.md) |  |  |  |  |
| [kitty](#terminal-kitty) |  |  | [59/78·](results/kitty/dec-vt102.card.md) |  |  |  |  |  |  |  | [37/42†·](library/targets/kitty-terminal/kitty.md) |
| [rio](#terminal-rio) |  |  | [48/71·](results/rio/dec-vt102.card.md) |  |  |  |  |  |  |  |  |
| [st](#terminal-st) |  |  |  |  |  |  |  |  |  | [68/78·](results/st/st.card.md) |  |
| [VT100 (emulated)](#terminal-terminal-simulator-vt100) | [8/8·](results/terminal-simulator-vt100/dec-vt52.card.md) | [70/71·](results/terminal-simulator-vt100/dec-vt100.card.md) |  |  |  |  |  |  |  |  |  |
| [tmux in xterm](#terminal-tmux-in-xterm) |  |  | [75/90·](results/tmux-in-xterm/dec-vt102.card.md) |  |  |  |  |  |  |  |  |
| [rxvt-unicode](#terminal-urxvt) |  |  |  |  |  |  |  |  | [75/93·](results/urxvt/rxvt-unicode.card.md) |  |  |
| [WezTerm](#terminal-wezterm) |  |  | [59/76·](results/wezterm/dec-vt102.card.md) |  |  |  |  |  |  |  |  |
| [xterm](#terminal-xterm) |  | [4/4 · 4 of 111](results/xterm/dec-vt100.card.md) |  |  |  | [12/13 · 13 of 221](results/xterm/dec-vt420.card.md) |  | [253/265·](results/xterm/xterm-terminal.card.md) |  |  |  |
| [xterm VT102](#terminal-xterm-102) | [10/10](results/xterm-102/dec-vt52.card.md) | [98/106·](results/xterm-102/dec-vt100.card.md) | [113/121·](results/xterm-102/dec-vt102.card.md) |  |  |  |  |  |  |  |  |
| [xterm VT220](#terminal-xterm-220) |  | [5/5 · 5 of 111](results/xterm-220/dec-vt100.card.md) | [105/108·](results/xterm-220/dec-vt102.card.md) | [142/151·](results/xterm-220/dec-vt220.card.md) |  |  |  |  |  |  |  |
| [xterm VT220 (8-bit)](#terminal-xterm-220-8bit) |  | [1/1 · 1 of 111](results/xterm-220-8bit/dec-vt100.card.md) |  | [130/138·](results/xterm-220-8bit/dec-vt220.card.md) |  |  |  |  |  |  |  |
| [xterm VT220 (German)](#terminal-xterm-220-nrcs) |  |  |  | [1/1 · 1 of 164](results/xterm-220-nrcs/dec-vt220.card.md) |  |  |  |  |  |  |  |
| [xterm VT220 (UDK)](#terminal-xterm-220-udk) |  | [5/5 · 5 of 111](results/xterm-220-udk/dec-vt100.card.md) |  | [25/26·](results/xterm-220-udk/dec-vt220.card.md) |  |  |  |  |  |  |  |
| [xterm VT320](#terminal-xterm-320) |  | [5/5 · 5 of 111](results/xterm-320/dec-vt100.card.md) | [105/108·](results/xterm-320/dec-vt102.card.md) | [127/130·](results/xterm-320/dec-vt220.card.md) | [158/171·](results/xterm-320/dec-vt320.card.md) |  |  |  |  |  |  |
| [xterm VT420](#terminal-xterm-420) | [10/10](results/xterm-420/dec-vt52.card.md) | [100/106·](results/xterm-420/dec-vt100.card.md) | [119/125·](results/xterm-420/dec-vt102.card.md) | [147/156·](results/xterm-420/dec-vt220.card.md) | [142/145·](results/xterm-420/dec-vt320.card.md) | [199/212·](results/xterm-420/dec-vt420.card.md) |  |  |  |  |  |
| [xterm VT520](#terminal-xterm-520) |  | [5/5 · 5 of 111](results/xterm-520/dec-vt100.card.md) | [102/105·](results/xterm-520/dec-vt102.card.md) | [127/130·](results/xterm-520/dec-vt220.card.md) | [142/145·](results/xterm-520/dec-vt320.card.md) | [176/179·](results/xterm-520/dec-vt420.card.md) | [216/229·](results/xterm-520/dec-vt520.card.md) |  |  |  |  |
| [xterm VT525](#terminal-xterm-525) |  | [5/5 · 5 of 111](results/xterm-525/dec-vt100.card.md) |  |  |  | [4/4 · 4 of 220](results/xterm-525/dec-vt420.card.md) | [181/195·](results/xterm-525/dec-vt520.card.md) |  |  |  |  |

A dash (—) means the terminal was tested but no result counts toward a score yet; a blank cell means it has not been run against that terminal.

† Put together from this terminal's run of that target and from results it recorded for other targets whose tests are exactly the same, each checked against a direct run of the same test; part of the target may have no result. Open the cell for the count.

### Which standards does it follow?

Each column is one document or protocol, and counts only what that document defines. “xterm own” and “kitty own” are the control functions, modes and protocols xterm and kitty define themselves.

| terminal | [ECMA-48](library/compare/ecma-48.md) | [ECMA-35](library/compare/ecma-35.md) | [xterm own](library/compare/xterm.md) | [xterm mouse](library/compare/xterm-mouse.md) | [xterm keys](library/compare/xterm-modified-keys.md) | [bracketed paste](library/compare/bracketed-paste.md) | [OSC 52 clipboard](library/compare/osc-52-clipboard.md) | [xterm colours](library/compare/xterm-color-control.md) | [256/true colour](library/compare/xterm-extended-sgr-color.md) | [alt screen](library/compare/xterm-alt-screen.md) | [titles](library/compare/xterm-title.md) | [xterm queries](library/compare/xterm-queries.md) | [window ops](library/compare/xterm-winops.md) | [kitty own](library/compare/kitty.md) | [kitty keyboard](library/compare/kitty-keyboard-protocol.md) | [kitty graphics](library/compare/kitty-graphics-protocol.md) | [sync output](library/compare/synchronized-output-2026.md) | [in-band resize](library/compare/in-band-resize-2048.md) | [hyperlinks](library/compare/osc8-hyperlinks.md) | [wcwidth](library/compare/wcwidth-spec.md) | [Unicode core](library/compare/terminal-unicode-core.md) | [telnet-nvt](library/compare/telnet-nvt.md) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| [Alacritty](#terminal-alacritty) | [30/30·](results/alacritty/ecma-48.card.md) |  |  | [9/13](results/alacritty/xterm-mouse.card.md) | [0/4·](results/alacritty/xterm-modified-keys.card.md) | [3/3](results/alacritty/bracketed-paste.card.md) |  |  |  |  |  |  |  |  | [13/34·](results/alacritty/kitty-keyboard-protocol.card.md) | [0/8](results/alacritty/kitty-graphics-protocol.card.md) | [1/3](results/alacritty/synchronized-output-2026.card.md) | [0/5](results/alacritty/in-band-resize-2048.card.md) | [—](results/alacritty/osc8-hyperlinks.card.md) | [6/12](results/alacritty/wcwidth-spec.card.md) | [0/7](results/alacritty/terminal-unicode-core.card.md) |  |
| [common-term](#terminal-common-term) · cross-checks only | [1/1 · 1 of 51](results/common-term/ecma-48.card.md) |  |  | [2/13](results/common-term/xterm-mouse.card.md) | [0/5](results/common-term/xterm-modified-keys.card.md) | [3/3](results/common-term/bracketed-paste.card.md) |  |  |  |  |  |  |  |  | [1/19·](results/common-term/kitty-keyboard-protocol.card.md) | [0/7·](results/common-term/kitty-graphics-protocol.card.md) | [1/3](results/common-term/synchronized-output-2026.card.md) | [0/5](results/common-term/in-band-resize-2048.card.md) | [5/5](results/common-term/osc8-hyperlinks.card.md) | [3/12](results/common-term/wcwidth-spec.card.md) | [0/7](results/common-term/terminal-unicode-core.card.md) |  |
| [contour](#terminal-contour) | [51/51](results/contour/ecma-48.card.md) |  |  |  |  |  |  |  |  |  |  |  |  |  | [19/36·](results/contour/kitty-keyboard-protocol.card.md) |  |  |  |  |  |  |  |
| [foot](#terminal-foot) | [36/36·](results/foot/ecma-48.card.md) |  |  | [5/5·](results/foot/xterm-mouse.card.md) | [2/5](results/foot/xterm-modified-keys.card.md) | [3/3](results/foot/bracketed-paste.card.md) |  |  |  |  |  |  |  |  | [19/19·](results/foot/kitty-keyboard-protocol.card.md) | [0/8](results/foot/kitty-graphics-protocol.card.md) | [2/2·](results/foot/synchronized-output-2026.card.md) | [5/5](results/foot/in-band-resize-2048.card.md) | [—](results/foot/osc8-hyperlinks.card.md) | [7/12](results/foot/wcwidth-spec.card.md) | [5/6·](results/foot/terminal-unicode-core.card.md) |  |
| [Ghostty](#terminal-ghostty) | [51/51](results/ghostty/ecma-48.card.md) |  |  | [9/13](results/ghostty/xterm-mouse.card.md) | [1/4·](results/ghostty/xterm-modified-keys.card.md) | [3/3](results/ghostty/bracketed-paste.card.md) |  |  |  |  |  |  |  |  | [19/19·](results/ghostty/kitty-keyboard-protocol.card.md) | [8/8](results/ghostty/kitty-graphics-protocol.card.md) | [3/3](results/ghostty/synchronized-output-2026.card.md) | [5/5](results/ghostty/in-band-resize-2048.card.md) | [1/1·](results/ghostty/osc8-hyperlinks.card.md) | [6/12](results/ghostty/wcwidth-spec.card.md) | [5/6·](results/ghostty/terminal-unicode-core.card.md) |  |
| [libghostty-vt](#terminal-ghostty-vt) | [50/51](results/ghostty-vt/ecma-48.card.md) | [8/8](results/ghostty-vt/ecma-35.card.md) | [4/7](results/ghostty-vt/xterm.card.md#measured-set) | [9/13](results/ghostty-vt/xterm-mouse.card.md) | [0/4·](results/ghostty-vt/xterm-modified-keys.card.md) | [3/3](results/ghostty-vt/bracketed-paste.card.md) | [0/1](results/ghostty-vt/osc-52-clipboard.card.md) | [3/3](results/ghostty-vt/xterm-color-control.card.md) | [3/3](results/ghostty-vt/xterm-extended-sgr-color.card.md) | [5/5·](results/ghostty-vt/xterm-alt-screen.card.md) | [0/4](results/ghostty-vt/xterm-title.card.md) | [1/5](results/ghostty-vt/xterm-queries.card.md) | [0/4](results/ghostty-vt/xterm-winops.card.md) | [0/2](results/ghostty-vt/kitty.card.md#measured-set) | [20/20·](results/ghostty-vt/kitty-keyboard-protocol.card.md) |  |  | [3/5](results/ghostty-vt/in-band-resize-2048.card.md) | [5/5](results/ghostty-vt/osc8-hyperlinks.card.md) | [3/12](results/ghostty-vt/wcwidth-spec.card.md) | [6/7](results/ghostty-vt/terminal-unicode-core.card.md) |  |
| [inetutils-telnet](#terminal-inetutils-telnet) · transport validation only |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | [3/3·](results/inetutils-telnet/telnet-nvt.card.md) |
| [kitty](#terminal-kitty) | [34/36·](results/kitty/ecma-48.card.md) |  |  | [9/13](results/kitty/xterm-mouse.card.md) | [0/5](results/kitty/xterm-modified-keys.card.md) | [3/3](results/kitty/bracketed-paste.card.md) |  |  |  |  |  |  |  | [2/2](results/kitty/kitty.card.md#measured-set) | [26/35·](results/kitty/kitty-keyboard-protocol.card.md) | [8/8](results/kitty/kitty-graphics-protocol.card.md) | [3/3](results/kitty/synchronized-output-2026.card.md) | [5/5](results/kitty/in-band-resize-2048.card.md) | [5/5](results/kitty/osc8-hyperlinks.card.md) | [3/12](results/kitty/wcwidth-spec.card.md) | [0/7](results/kitty/terminal-unicode-core.card.md) |  |
| [plink-telnet](#terminal-plink-telnet) · transport validation only |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | [1/1·](results/plink-telnet/telnet-nvt.card.md) |
| [rio](#terminal-rio) | [30/30·](results/rio/ecma-48.card.md) |  |  |  |  |  |  |  |  |  |  |  |  |  | [23/34·](results/rio/kitty-keyboard-protocol.card.md) |  |  |  |  |  |  |  |
| [st](#terminal-st) |  |  |  | [5/9·](results/st/xterm-mouse.card.md) | [0/4·](results/st/xterm-modified-keys.card.md) | [2/2·](results/st/bracketed-paste.card.md) |  |  |  |  |  |  |  |  | [1/19·](results/st/kitty-keyboard-protocol.card.md) | [0/8](results/st/kitty-graphics-protocol.card.md) | [—](results/st/synchronized-output-2026.card.md) | [0/2·](results/st/in-band-resize-2048.card.md) | [1/5](results/st/osc8-hyperlinks.card.md) | [7/12](results/st/wcwidth-spec.card.md) | [—](results/st/terminal-unicode-core.card.md) |  |
| [VT100 (emulated)](#terminal-terminal-simulator-vt100) | [21/30·](results/terminal-simulator-vt100/ecma-48.card.md) | [—](results/terminal-simulator-vt100/ecma-35.card.md) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [tmux in xterm](#terminal-tmux-in-xterm) | [48/51](results/tmux-in-xterm/ecma-48.card.md) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [rxvt-unicode](#terminal-urxvt) |  |  |  | [9/13](results/urxvt/xterm-mouse.card.md) | [0/4·](results/urxvt/xterm-modified-keys.card.md) | [3/3](results/urxvt/bracketed-paste.card.md) |  |  |  |  |  |  |  |  | [2/19·](results/urxvt/kitty-keyboard-protocol.card.md) | [0/7·](results/urxvt/kitty-graphics-protocol.card.md) | [0/3](results/urxvt/synchronized-output-2026.card.md) | [0/5](results/urxvt/in-band-resize-2048.card.md) | [1/5](results/urxvt/osc8-hyperlinks.card.md) | [4/12](results/urxvt/wcwidth-spec.card.md) | [0/7](results/urxvt/terminal-unicode-core.card.md) |  |
| [WezTerm](#terminal-wezterm) | [30/30·](results/wezterm/ecma-48.card.md) |  |  | [9/13](results/wezterm/xterm-mouse.card.md) | [2/5](results/wezterm/xterm-modified-keys.card.md) | [3/3](results/wezterm/bracketed-paste.card.md) |  |  |  |  |  |  |  |  | [1/19·](results/wezterm/kitty-keyboard-protocol.card.md) | [2/8](results/wezterm/kitty-graphics-protocol.card.md) | [—](results/wezterm/synchronized-output-2026.card.md) | [0/5](results/wezterm/in-band-resize-2048.card.md) | [5/5](results/wezterm/osc8-hyperlinks.card.md) | [10/12](results/wezterm/wcwidth-spec.card.md) | [0/7](results/wezterm/terminal-unicode-core.card.md) |  |
| [wezterm-kitty-keyboard](#terminal-wezterm-kitty-keyboard) |  |  |  |  |  |  |  |  |  |  |  |  |  |  | [2/17·](results/wezterm-kitty-keyboard/kitty-keyboard-protocol.card.md) |  |  |  |  |  |  |  |
| [xterm](#terminal-xterm) | [3/3 · 3 of 51](results/xterm/ecma-48.card.md) | [4/4·](results/xterm/ecma-35.card.md) | [7/7](results/xterm/xterm.card.md#measured-set) | [13/13](results/xterm/xterm-mouse.card.md) | [5/5](results/xterm/xterm-modified-keys.card.md) | [3/3](results/xterm/bracketed-paste.card.md) |  |  |  |  |  |  |  |  | [1/19·](results/xterm/kitty-keyboard-protocol.card.md) | [0/8](results/xterm/kitty-graphics-protocol.card.md) | [0/3](results/xterm/synchronized-output-2026.card.md) | [0/5](results/xterm/in-band-resize-2048.card.md) | [1/5](results/xterm/osc8-hyperlinks.card.md) | [4/12](results/xterm/wcwidth-spec.card.md) | [0/7](results/xterm/terminal-unicode-core.card.md) |  |
| [xterm VT102](#terminal-xterm-102) | [51/51](results/xterm-102/ecma-48.card.md) | [4/8](results/xterm-102/ecma-35.card.md) |  | [9/9·](results/xterm-102/xterm-mouse.card.md) | [4/4·](results/xterm-102/xterm-modified-keys.card.md) | [2/2·](results/xterm-102/bracketed-paste.card.md) |  |  |  |  |  |  |  |  | [1/19·](results/xterm-102/kitty-keyboard-protocol.card.md) | [0/8](results/xterm-102/kitty-graphics-protocol.card.md) | [—](results/xterm-102/synchronized-output-2026.card.md) | [0/2·](results/xterm-102/in-band-resize-2048.card.md) | [1/5](results/xterm-102/osc8-hyperlinks.card.md) | [8/12](results/xterm-102/wcwidth-spec.card.md) | [—](results/xterm-102/terminal-unicode-core.card.md) |  |
| [xterm VT220](#terminal-xterm-220) | [51/51](results/xterm-220/ecma-48.card.md) |  |  | [9/9·](results/xterm-220/xterm-mouse.card.md) | [4/4·](results/xterm-220/xterm-modified-keys.card.md) | [2/2·](results/xterm-220/bracketed-paste.card.md) |  |  |  |  |  |  |  |  | [1/19·](results/xterm-220/kitty-keyboard-protocol.card.md) | [0/8](results/xterm-220/kitty-graphics-protocol.card.md) | [—](results/xterm-220/synchronized-output-2026.card.md) | [0/2·](results/xterm-220/in-band-resize-2048.card.md) | [1/5](results/xterm-220/osc8-hyperlinks.card.md) | [8/12](results/xterm-220/wcwidth-spec.card.md) | [—](results/xterm-220/terminal-unicode-core.card.md) |  |
| [xterm VT220 (8-bit)](#terminal-xterm-220-8bit) | [1/1 · 1 of 51](results/xterm-220-8bit/ecma-48.card.md) |  |  | [9/9·](results/xterm-220-8bit/xterm-mouse.card.md) | [4/4·](results/xterm-220-8bit/xterm-modified-keys.card.md) | [2/2·](results/xterm-220-8bit/bracketed-paste.card.md) |  |  |  |  |  |  |  |  | [1/19·](results/xterm-220-8bit/kitty-keyboard-protocol.card.md) | [0/8](results/xterm-220-8bit/kitty-graphics-protocol.card.md) | [—](results/xterm-220-8bit/synchronized-output-2026.card.md) | [0/2·](results/xterm-220-8bit/in-band-resize-2048.card.md) | [1/5](results/xterm-220-8bit/osc8-hyperlinks.card.md) | [—](results/xterm-220-8bit/wcwidth-spec.card.md) |  |  |
| [xterm VT220 (UDK)](#terminal-xterm-220-udk) | [1/1 · 1 of 51](results/xterm-220-udk/ecma-48.card.md) |  |  | [9/9·](results/xterm-220-udk/xterm-mouse.card.md) | [4/4·](results/xterm-220-udk/xterm-modified-keys.card.md) | [2/2·](results/xterm-220-udk/bracketed-paste.card.md) |  |  |  |  |  |  |  |  | [1/19·](results/xterm-220-udk/kitty-keyboard-protocol.card.md) | [0/8](results/xterm-220-udk/kitty-graphics-protocol.card.md) | [—](results/xterm-220-udk/synchronized-output-2026.card.md) | [0/2·](results/xterm-220-udk/in-band-resize-2048.card.md) | [1/5](results/xterm-220-udk/osc8-hyperlinks.card.md) | [8/12](results/xterm-220-udk/wcwidth-spec.card.md) | [—](results/xterm-220-udk/terminal-unicode-core.card.md) |  |
| [xterm VT320](#terminal-xterm-320) | [51/51](results/xterm-320/ecma-48.card.md) |  |  | [13/13](results/xterm-320/xterm-mouse.card.md) | [5/5](results/xterm-320/xterm-modified-keys.card.md) | [3/3](results/xterm-320/bracketed-paste.card.md) |  |  |  |  |  |  |  |  | [1/19·](results/xterm-320/kitty-keyboard-protocol.card.md) | [0/8](results/xterm-320/kitty-graphics-protocol.card.md) | [0/3](results/xterm-320/synchronized-output-2026.card.md) | [0/5](results/xterm-320/in-band-resize-2048.card.md) | [1/5](results/xterm-320/osc8-hyperlinks.card.md) | [8/12](results/xterm-320/wcwidth-spec.card.md) | [0/7](results/xterm-320/terminal-unicode-core.card.md) |  |
| [xterm VT420](#terminal-xterm-420) | [51/51](results/xterm-420/ecma-48.card.md) | [8/8](results/xterm-420/ecma-35.card.md) | [7/7](results/xterm-420/xterm.card.md#measured-set) | [13/13](results/xterm-420/xterm-mouse.card.md) | [3/3·](results/xterm-420/xterm-modified-keys.card.md) | [3/3](results/xterm-420/bracketed-paste.card.md) | [1/1](results/xterm-420/osc-52-clipboard.card.md) | [3/3](results/xterm-420/xterm-color-control.card.md) | [3/3](results/xterm-420/xterm-extended-sgr-color.card.md) | [5/5·](results/xterm-420/xterm-alt-screen.card.md) | [4/4](results/xterm-420/xterm-title.card.md) | [5/5](results/xterm-420/xterm-queries.card.md) | [4/4](results/xterm-420/xterm-winops.card.md) |  | [1/19·](results/xterm-420/kitty-keyboard-protocol.card.md) | [0/8](results/xterm-420/kitty-graphics-protocol.card.md) | [0/3](results/xterm-420/synchronized-output-2026.card.md) | [0/5](results/xterm-420/in-band-resize-2048.card.md) | [1/5](results/xterm-420/osc8-hyperlinks.card.md) | [8/12](results/xterm-420/wcwidth-spec.card.md) | [0/7](results/xterm-420/terminal-unicode-core.card.md) |  |
| [xterm VT520](#terminal-xterm-520) | [51/51](results/xterm-520/ecma-48.card.md) |  | [7/7](results/xterm-520/xterm.card.md#measured-set) | [4/4·](results/xterm-520/xterm-mouse.card.md) | [2/2·](results/xterm-520/xterm-modified-keys.card.md) | [1/1·](results/xterm-520/bracketed-paste.card.md) |  |  |  |  |  |  |  |  | [1/19·](results/xterm-520/kitty-keyboard-protocol.card.md) | [0/8](results/xterm-520/kitty-graphics-protocol.card.md) | [0/3](results/xterm-520/synchronized-output-2026.card.md) | [0/5](results/xterm-520/in-band-resize-2048.card.md) | [1/5](results/xterm-520/osc8-hyperlinks.card.md) | [8/12](results/xterm-520/wcwidth-spec.card.md) | [0/7](results/xterm-520/terminal-unicode-core.card.md) |  |
| [xterm VT525](#terminal-xterm-525) | [1/1 · 1 of 51](results/xterm-525/ecma-48.card.md) |  | [2/2·](results/xterm-525/xterm.card.md#measured-set) | [4/4·](results/xterm-525/xterm-mouse.card.md) | [2/2·](results/xterm-525/xterm-modified-keys.card.md) | [1/1·](results/xterm-525/bracketed-paste.card.md) |  |  |  |  |  |  |  |  | [1/19·](results/xterm-525/kitty-keyboard-protocol.card.md) | [0/8](results/xterm-525/kitty-graphics-protocol.card.md) | [0/3](results/xterm-525/synchronized-output-2026.card.md) | [0/5](results/xterm-525/in-band-resize-2048.card.md) | [0/4·](results/xterm-525/osc8-hyperlinks.card.md) | [8/12](results/xterm-525/wcwidth-spec.card.md) | [0/7](results/xterm-525/terminal-unicode-core.card.md) |  |

A dash (—) means the terminal was tested but no result counts toward a score yet; a blank cell means it has not been run against that standard.

Click a score for the full scorecard, with a picture of every demo. How much of each target ttest can measure yet is on the [test coverage](library/coverage.md) page.

[Cold-run matrix](results/matrix/index.md) — selected cases, declared and cross-check families, both cold outcomes, and their captures. These are separate from the scorecards above. A ratchet can match its known gaps without covering every case: the matrix lists how many cases were blocked by prerequisites and identifies them by case ID. They are not passes.

## The terminals

<a id="terminal-alacritty"></a>

**Alacritty in an isolated X11 window** <sub>`alacritty 0.17.0`</sub> — Alacritty running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

<a id="terminal-common-term"></a>

**common-term in an isolated X11 window** <sub>`common-term 0-unstable-2026-11-24-8bfc651`</sub> — common-term, a Common Lisp terminal, running on a private display with its built-in Terminus bitmap font, its own colour palette and its CPU renderer. Screenshots are its own output. common-term declares no standard, so every result here is a cross-check. Asked for its primary device attributes (DA1) it answers CSI ? 1 ; 2 c, which reads as a VT100 with the Advanced Video Option; asked for its secondary device attributes (DA2) it answers CSI &gt; 1 ; 10 ; 0 c, whose first parameter xterm's table reads as a VT220-class terminal. The two replies disagree; both are shown and neither is treated as a claim. Colours are scored as common-term draws them. When asked for its colours it reports different values (it draws dark red as aa0000 but reports 800000, and draws its default text colour as aaaaaa but reports ffffff); the reported values are recorded separately as a finding. The protocol roster does not cover the full DEC or ECMA suites. The separate ECMA-48 cross-check covers cursor-position reports only. The same person owns and maintains ttest and common-term.

<a id="terminal-contour"></a>

**Contour in an isolated X11 window** <sub>`contour 0.8.0.9335`</sub> — Contour running on a private display with a fixed font and a fresh configuration, with its tab bar, status line, scrollbar and animations turned off. Screenshots show this application's own output; they are not borrowed from another terminal.

<a id="terminal-foot"></a>

**foot on an isolated Wayland display** <sub>`foot 1.28.0`</sub> — foot running in a private headless sway display, with an 80-column, 24-row text area and fixed DejaVu Sans Mono fonts. Keys and primary-selection paste are delivered through Wayland; screenshots show the text area without window borders.

<a id="terminal-ghostty"></a>

**Ghostty GUI in an isolated X11 window** <sub>`ghostty 1.4.0`</sub> — Ghostty GUI running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

<a id="terminal-ghostty-vt"></a>

**libghostty-vt, Ghostty's terminal library (no window)** <sub>`ghostty-vt 0.1.0-unstable-2026-08-06`</sub> — The terminal-emulation library from the Ghostty project, driven directly by ttest with no window and no tty. It is not the Ghostty application, so these results say nothing about Ghostty itself. Its pictures are drawn by ttest from the library's screen contents, not screenshots.

<a id="terminal-inetutils-telnet"></a>

**GNU inetutils 2.7 telnet** <sub>`inetutils-telnet 2.7`</sub> — The telnet client from GNU inetutils, connecting to the suite's TELNET server over loopback. Only its handshake is recorded: the options it agrees to, the window size and terminal type it reports. It has no screen of its own, so nothing here is a terminal display result.

<a id="terminal-kitty"></a>

**kitty in an isolated X11 window** <sub>`kitty 0.50.0`</sub> — kitty running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

<a id="terminal-plink-telnet"></a>

**plink (PuTTY 0.85) as a TELNET client** <sub>`plink-telnet 0.85`</sub> — PuTTY's command-line connection tool, plink, connecting to the suite's TELNET server over loopback. Only its handshake is recorded: the options it agrees to, the window size and terminal type it reports. plink has no screen of its own, so nothing here is a terminal display result.

<a id="terminal-rio"></a>

**Rio in an isolated X11 window** <sub>`rio 0.5.28`</sub> — Rio running on a private display with a fixed font and a fresh configuration, drawn by the software Vulkan driver. Screenshots show this application's own output; they are not borrowed from another terminal.

<a id="terminal-st"></a>

**st in an isolated X11 window** <sub>`st 0.9.3`</sub> — st running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

<a id="terminal-terminal-simulator-vt100"></a>

**Genuine VT100 firmware (emulated)** <sub>`terminal-simulator-vt100 0-unstable-2024-03-03`</sub> — terminal-simulator running DEC's original VT100 firmware on an emulated VT100 board, a base VT100 without the Advanced Video Option. It is an emulator, not the physical terminal, and its picture comes through a CRT effect, so it is slightly curved and glows. ttest uses it only as the original to compare with, never scores it as a product.

<a id="terminal-tmux-in-xterm"></a>

**tmux inside xterm** <sub>`tmux-in-xterm 3.8`</sub> — The tmux terminal multiplexer running in the "xterm acting as a VT102" window. tmux keeps its own copy of the screen and redraws it through xterm, so these results show how tmux handles what programs send, not how xterm does.

<a id="terminal-urxvt"></a>

**rxvt-unicode in an isolated X11 window** <sub>`urxvt 9.31`</sub> — rxvt-unicode running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

<a id="terminal-wezterm"></a>

**WezTerm in an isolated X11 window** <sub>`wezterm 0-unstable-2026-11-08`</sub> — WezTerm running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

<a id="terminal-wezterm-kitty-keyboard"></a>

**WezTerm with the kitty keyboard protocol turned on** <sub>`wezterm-kitty-keyboard 0-unstable-2026-11-08`</sub> — The same WezTerm program as the default WezTerm subject, on a private display with a fixed font and a fresh configuration, except that its configuration turns on enable\_kitty\_keyboard. WezTerm leaves that protocol off unless asked, so this subject shows what WezTerm does when it is enabled. Results here are never merged with the default WezTerm subject.

<a id="terminal-xterm"></a>

**Native xterm in an isolated X11 window** <sub>`xterm 412`</sub> — Native xterm running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

<a id="terminal-xterm-102"></a>

**xterm acting as a VT102** <sub>`xterm-102 412`</sub> — xterm, the long-standing terminal for the X Window System, set to identify itself as a DEC VT102 (decTerminalID 102), in an 80×24 window.

<a id="terminal-xterm-220"></a>

**xterm acting as a VT220** <sub>`xterm-220 412`</sub> — xterm, the long-standing terminal for the X Window System, set to identify itself as a DEC VT220 (decTerminalID 220), in an 80×24 window. It stands in for a real VT220, which ttest cannot run.

<a id="terminal-xterm-220-8bit"></a>

**xterm acting as an eight-bit VT220** <sub>`xterm-220-8bit 412`</sub> — xterm set to identify itself as a DEC VT220, in an 80×24 window, with UTF-8 disabled so raw eight-bit control bytes work. It stands in for a real VT220, which ttest cannot run.

<a id="terminal-xterm-220-nrcs"></a>

**xterm requesting an eight-bit German VT220 dialect** <sub>`xterm-220-nrcs 412`</sub> — xterm identifying as a VT220 with UTF-8 disabled and the German keyboard dialect requested. This is a diagnostic configuration for national alphabets, not proof that the dialect works or the correct letters are drawn. It is a modern stand-in, not DEC firmware.

<a id="terminal-xterm-220-udk"></a>

**xterm with a VT220 programmable keyboard** <sub>`xterm-220-udk 412`</sub> — xterm identifying as a VT220 with its VT220 keyboard compatibility selected. Programs can load text into a shifted function key, then read that text when the key is pressed. This is a modern stand-in, not DEC firmware.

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
- [Where terminals disagree](library/gaps.md) — for people writing programs that run in a terminal: the behaviours on which terminals as they ship give different results.
- [Test coverage](library/coverage.md) — for people working on ttest: how much of each scorecard has been measured so far.
- [Getting started](docs/getting-started.md) — for people working on ttest: preparing the development shell, the `dev` and `check` loops, exit codes, where runs are written, and what ttest cannot do yet.

## Regenerating these pages

After a run, or after changing the catalog or a known file, refresh the generated pages and commit them (`bin/ttest report` also rewrites every scorecard):

```
bin/ttest library
bin/ttest report
```

Use `bin/ttest verify --stale` to list unresolved references separately from historical runs with valid replacements.

Preview obsolete runs with `bin/ttest prune-runs`; add `--delete` to remove them and their sidecars. Verification references, exemplar provenance and the latest run per terminal and standard are kept.

`nix flake check` (check `report`) fails while they are out of date.

For tests and iteration, `scripts/dev-env -- COMMAND` runs a command in the development shell's environment without copying the repository into the Nix store. The environment is cached under `${XDG_CACHE_HOME:-~/.cache}/ttest-dev-env` and rebuilt only when flake.nix, flake.lock or a file the shell reads changes; `--refresh` rebuilds it and `--print-key` prints the current key.

### Exit status

`bin/ttest run` exits 0 once it has written the run and its scorecards, whatever `--known` finds. The gate is `bin/ttest score RUN --known FILE`: it exits 1 on any mismatch, improvements included (update the known file with `bin/ttest known RUN --out FILE`), and 2 on a usage or known-file error. `bin/ttest e2e` exits the same way as `score`. The run scripts call `score` like this when a known file exists.

### Where runs go

The run scripts (`scripts/run-xterm.sh`, `run-tmux.sh`, `run-ghostty-vt.sh` and `reference-runs.sh`) write each run to scratch, in `$TTEST_RUN_DIR/SUBJECT/` or by default `${XDG_STATE_HOME:-~/.local/state}/ttest-runs/SUBJECT/`, never under `results/`. Without `--out`, `bin/ttest run` prints its destination to standard error and writes to `$TTEST_RUN_DIR/SUBJECT/RUN-ID.lisp` or by default `${XDG_STATE_HOME:-~/.local/state}/ttest/runs/SUBJECT/RUN-ID.lisp`, outside the checkout's `results/`. `results/` holds bundles, and every reader (`score`, `report`, `library` and the rest) refuses the whole checkout while a loose run sits there, until it is moved out or packed.

A run reaches the repository in one of three separate ways. Run the commands from the checkout root; `scripts/evidence.py` needs Python 3.14 or later, which the development shell has.

#### Exemplar pictures from a run

`bin/ttest library --import-exemplars RUN --site DIR` reads RUN where the run script left it, in scratch, and copies the pictures the library uses into `library/`. DIR is a built site (`bin/ttest site` writes `_site/`), used to check the storage budget. Nothing is copied into `results/`; regenerate and commit the pages as above.

#### Storing a loose run on purpose

Run with `--out results/SUBJECT/RUN.lisp` or move an existing run file and its `.lisp.evidence/` directory into `results/SUBJECT/`. Pack it, write its plain files back, stage the new bundle and pictures, and check that everything the checkout needs is tracked:

```
python3 -IB scripts/evidence.py pack results/SUBJECT/RUN.lisp
python3 -IB scripts/evidence.py materialize
git add results/SUBJECT/RUN.lisp.tar.zst results/media
python3 -IB scripts/evidence.py check --materialized --git
```

The plain run file stays out of git; only the bundle and the pictures are committed.

#### Pairs and references

The e2e routes write pairs and references straight into `results/SUBJECT/pairs/ID/` and `results/SUBJECT/references/ID/`. Pack the unit first:

```
python3 -IB scripts/evidence.py pack results/SUBJECT/pairs/ID
```

Then add its line to `results/acquisitions.lisp`, for example `("SUBJECT/pairs/ID/run.lisp" :pair :cross-check)`; the existing lines show the other kinds. `materialize` refuses a unit that has no line there. Then write the plain files back, stage the bundle, the pictures and the index, and check:

```
python3 -IB scripts/evidence.py materialize
git add results/SUBJECT/pairs/ID.tar.zst results/media results/acquisitions.lisp
python3 -IB scripts/evidence.py check --materialized --git
```

A reference is the same with `references` in place of `pairs`, except that its line in `results/acquisitions.lisp` has only the kind, for example `("SUBJECT/references/ID/run.lisp" :single)`.

## License

Copyright (C) 2026 ttest contributors. ttest is free software: you can redistribute it and/or modify it under the terms of the GNU General Public License as published by the Free Software Foundation, either version 3 of the License, or (at your option) any later version. It is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; see `LICENSE` for details. Third-party data under `third_party/` keeps its own licence.
