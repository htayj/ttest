# ttest

ttest is a terminal conformance suite. It checks how terminals handle text, cursor movement, graphics and input.

## Compare terminals

**Tests passed / applicable tests**. Select a score to see individual tests. Select a column heading for an illustrated guide and a comparison table. [How to read the scores](#test-counts).

[DEC terminals](#compare-dec-vt52) · [Terminal emulators](#compare-xterm-terminal) · [Text and character width](#compare-ecma-48) · [Keyboard, mouse and clipboard](#compare-kitty-keyboard-protocol) · [Colour, graphics and links](#compare-xterm-color-control) · [Screen and window controls](#compare-xterm-alt-screen) · [Terminal extensions and queries](#compare-xterm) · [Telnet clients](#compare-telnet-nvt)

<a id="compare-dec-vt52"></a>

### DEC terminals

| Terminal | [VT52](library/compare/dec-vt52.md) | [VT100](library/compare/dec-vt100.md) | [VT102](library/compare/dec-vt102.md) | [VT220](library/compare/dec-vt220.md) | [VT320](library/compare/dec-vt320.md) | [VT420](library/compare/dec-vt420.md) | [VT520](library/compare/dec-vt520.md) |
|---|---|---|---|---|---|---|---|
| [Alacritty](#terminal-alacritty) | [0/30](library/compare/dec-vt52/alacritty.md) | [220/329](library/compare/dec-vt100/alacritty.md) | [262/382](library/compare/dec-vt102/alacritty.md) | [290/472](library/compare/dec-vt220/alacritty.md) | [299/534](library/compare/dec-vt320/alacritty.md) | [316/633](library/compare/dec-vt420/alacritty.md) | [347/684](library/compare/dec-vt520/alacritty.md) |
| [common-term (cross-check)](#terminal-common-term) | [30/30](library/compare/dec-vt52/common-term.md) | [323/329](library/compare/dec-vt100/common-term.md) | [359/382](library/compare/dec-vt102/common-term.md) | [407/472](library/compare/dec-vt220/common-term.md) | [425/534](library/compare/dec-vt320/common-term.md) | [451/633](library/compare/dec-vt420/common-term.md) | [484/684](library/compare/dec-vt520/common-term.md) |
| [contour](#terminal-contour) | [16/30](library/compare/dec-vt52/contour.md) | [285/329](library/compare/dec-vt100/contour.md) | [323/382](library/compare/dec-vt102/contour.md) | [399/472](library/compare/dec-vt220/contour.md) | [445/534](library/compare/dec-vt320/contour.md) | [538/637](library/compare/dec-vt420/contour.md) | [583/692](library/compare/dec-vt520/contour.md) |
| [foot](#terminal-foot) | [0/30](library/compare/dec-vt52/foot.md) | [242/329](library/compare/dec-vt100/foot.md) | [289/382](library/compare/dec-vt102/foot.md) | [337/472](library/compare/dec-vt220/foot.md) | [348/534](library/compare/dec-vt320/foot.md) | [381/633](library/compare/dec-vt420/foot.md) | [417/684](library/compare/dec-vt520/foot.md) |
| [Ghostty](#terminal-ghostty) | [0/30](library/compare/dec-vt52/ghostty.md) | [258/329](library/compare/dec-vt100/ghostty.md) | [301/382](library/compare/dec-vt102/ghostty.md) | [364/472](library/compare/dec-vt220/ghostty.md) | [383/534](library/compare/dec-vt320/ghostty.md) | [439/633](library/compare/dec-vt420/ghostty.md) | [478/688](library/compare/dec-vt520/ghostty.md) |
| [libghostty-vt (engine)](#terminal-ghostty-vt) | [0/30](library/compare/dec-vt52/ghostty-vt.md) | [259/329](library/compare/dec-vt100/ghostty-vt.md) | [302/382](library/compare/dec-vt102/ghostty-vt.md) | [346/472](library/compare/dec-vt220/ghostty-vt.md) | [357/534](library/compare/dec-vt320/ghostty-vt.md) | [406/633](library/compare/dec-vt420/ghostty-vt.md) | [443/688](library/compare/dec-vt520/ghostty-vt.md) |
| [kitty](#terminal-kitty) | [0/30](library/compare/dec-vt52/kitty.md) | [240/329](library/compare/dec-vt100/kitty.md) | [286/382](library/compare/dec-vt102/kitty.md) | [333/472](library/compare/dec-vt220/kitty.md) | [347/534](library/compare/dec-vt320/kitty.md) | [371/633](library/compare/dec-vt420/kitty.md) | [410/684](library/compare/dec-vt520/kitty.md) |
| [rio](#terminal-rio) | [0/30](library/compare/dec-vt52/rio.md) | [219/329](library/compare/dec-vt100/rio.md) | [259/382](library/compare/dec-vt102/rio.md) | [287/472](library/compare/dec-vt220/rio.md) | [294/534](library/compare/dec-vt320/rio.md) | [311/633](library/compare/dec-vt420/rio.md) | [339/688](library/compare/dec-vt520/rio.md) |
| [st](#terminal-st) | [0/30](library/compare/dec-vt52/st.md) | [231/329](library/compare/dec-vt100/st.md) | [275/382](library/compare/dec-vt102/st.md) | [301/472](library/compare/dec-vt220/st.md) | [301/534](library/compare/dec-vt320/st.md) | [318/637](library/compare/dec-vt420/st.md) | [349/688](library/compare/dec-vt520/st.md) |
| [VT100 (emulated)](#terminal-terminal-simulator-vt100) | [30/30](library/compare/dec-vt52/terminal-simulator-vt100.md) | [304/329](library/compare/dec-vt100/terminal-simulator-vt100.md) | [311/380](library/compare/dec-vt102/terminal-simulator-vt100.md) | [321/470](library/compare/dec-vt220/terminal-simulator-vt100.md) | [321/529](library/compare/dec-vt320/terminal-simulator-vt100.md) | [327/632](library/compare/dec-vt420/terminal-simulator-vt100.md) | [327/683](library/compare/dec-vt520/terminal-simulator-vt100.md) |
| [tmux in xterm](#terminal-tmux-in-xterm) | [0/30](library/compare/dec-vt52/tmux-in-xterm.md) | [235/329](library/compare/dec-vt100/tmux-in-xterm.md) | [271/382](library/compare/dec-vt102/tmux-in-xterm.md) | [304/472](library/compare/dec-vt220/tmux-in-xterm.md) | [315/534](library/compare/dec-vt320/tmux-in-xterm.md) | [332/633](library/compare/dec-vt420/tmux-in-xterm.md) | [352/684](library/compare/dec-vt520/tmux-in-xterm.md) |
| [rxvt-unicode](#terminal-urxvt) | [27/30](library/compare/dec-vt52/urxvt.md) | [267/329](library/compare/dec-vt100/urxvt.md) | [301/382](library/compare/dec-vt102/urxvt.md) | [337/472](library/compare/dec-vt220/urxvt.md) | [341/534](library/compare/dec-vt320/urxvt.md) | [361/633](library/compare/dec-vt420/urxvt.md) | [390/684](library/compare/dec-vt520/urxvt.md) |
| [WezTerm](#terminal-wezterm) | [0/30](library/compare/dec-vt52/wezterm.md) | [264/329](library/compare/dec-vt100/wezterm.md) | [299/382](library/compare/dec-vt102/wezterm.md) | [344/472](library/compare/dec-vt220/wezterm.md) | [359/534](library/compare/dec-vt320/wezterm.md) | [406/633](library/compare/dec-vt420/wezterm.md) | [438/684](library/compare/dec-vt520/wezterm.md) |
| [WezTerm (kitty keys)](#terminal-wezterm-kitty-keyboard) | [0/30](library/compare/dec-vt52/wezterm-kitty-keyboard.md) | [264/329](library/compare/dec-vt100/wezterm-kitty-keyboard.md) | [299/382](library/compare/dec-vt102/wezterm-kitty-keyboard.md) | [344/472](library/compare/dec-vt220/wezterm-kitty-keyboard.md) | [359/534](library/compare/dec-vt320/wezterm-kitty-keyboard.md) | [406/633](library/compare/dec-vt420/wezterm-kitty-keyboard.md) | [438/684](library/compare/dec-vt520/wezterm-kitty-keyboard.md) |
| [xterm](#terminal-xterm) | [30/30](library/compare/dec-vt52/xterm.md) | [311/329](library/compare/dec-vt100/xterm.md) | [368/382](library/compare/dec-vt102/xterm.md) | [450/472](library/compare/dec-vt220/xterm.md) | [498/534](library/compare/dec-vt320/xterm.md) | [602/633](library/compare/dec-vt420/xterm.md) | [635/684](library/compare/dec-vt520/xterm.md) |
| [xterm VT102](#terminal-xterm-102) | [30/30](library/compare/dec-vt52/xterm-102.md) | [307/327](library/compare/dec-vt100/xterm-102.md) | [362/382](library/compare/dec-vt102/xterm-102.md) | [421/470](library/compare/dec-vt220/xterm-102.md) | [437/529](library/compare/dec-vt320/xterm-102.md) | [458/628](library/compare/dec-vt420/xterm-102.md) | [498/679](library/compare/dec-vt520/xterm-102.md) |
| [xterm VT220](#terminal-xterm-220) | [30/30](library/compare/dec-vt52/xterm-220.md) | [311/327](library/compare/dec-vt100/xterm-220.md) | [368/380](library/compare/dec-vt102/xterm-220.md) | [452/472](library/compare/dec-vt220/xterm-220.md) | [466/529](library/compare/dec-vt320/xterm-220.md) | [487/628](library/compare/dec-vt420/xterm-220.md) | [526/679](library/compare/dec-vt520/xterm-220.md) |
| [xterm VT220 (8-bit)](#terminal-xterm-220-8bit) | [30/30](library/compare/dec-vt52/xterm-220-8bit.md) | [311/327](library/compare/dec-vt100/xterm-220-8bit.md) | [368/380](library/compare/dec-vt102/xterm-220-8bit.md) | [455/475](library/compare/dec-vt220/xterm-220-8bit.md) | [469/532](library/compare/dec-vt320/xterm-220-8bit.md) | [490/631](library/compare/dec-vt420/xterm-220-8bit.md) | [529/682](library/compare/dec-vt520/xterm-220-8bit.md) |
| [xterm VT220 (German)](#terminal-xterm-220-nrcs) | [30/30](library/compare/dec-vt52/xterm-220-nrcs.md) | [311/327](library/compare/dec-vt100/xterm-220-nrcs.md) | [368/380](library/compare/dec-vt102/xterm-220-nrcs.md) | [455/475](library/compare/dec-vt220/xterm-220-nrcs.md) | [469/532](library/compare/dec-vt320/xterm-220-nrcs.md) | [490/631](library/compare/dec-vt420/xterm-220-nrcs.md) | [529/682](library/compare/dec-vt520/xterm-220-nrcs.md) |
| [xterm VT220 (UDK)](#terminal-xterm-220-udk) | [30/30](library/compare/dec-vt52/xterm-220-udk.md) | [315/327](library/compare/dec-vt100/xterm-220-udk.md) | [372/380](library/compare/dec-vt102/xterm-220-udk.md) | [458/472](library/compare/dec-vt220/xterm-220-udk.md) | [474/529](library/compare/dec-vt320/xterm-220-udk.md) | [495/628](library/compare/dec-vt420/xterm-220-udk.md) | [534/679](library/compare/dec-vt520/xterm-220-udk.md) |
| [xterm VT320](#terminal-xterm-320) | [30/30](library/compare/dec-vt52/xterm-320.md) | [311/327](library/compare/dec-vt100/xterm-320.md) | [368/380](library/compare/dec-vt102/xterm-320.md) | [450/470](library/compare/dec-vt220/xterm-320.md) | [503/534](library/compare/dec-vt320/xterm-320.md) | [524/628](library/compare/dec-vt420/xterm-320.md) | [562/679](library/compare/dec-vt520/xterm-320.md) |
| [xterm VT420](#terminal-xterm-420) | [30/30](library/compare/dec-vt52/xterm-420.md) | [311/327](library/compare/dec-vt100/xterm-420.md) | [368/380](library/compare/dec-vt102/xterm-420.md) | [450/470](library/compare/dec-vt220/xterm-420.md) | [498/529](library/compare/dec-vt320/xterm-420.md) | [602/633](library/compare/dec-vt420/xterm-420.md) | [635/679](library/compare/dec-vt520/xterm-420.md) |
| [xterm VT520](#terminal-xterm-520) | [30/30](library/compare/dec-vt52/xterm-520.md) | [311/327](library/compare/dec-vt100/xterm-520.md) | [368/380](library/compare/dec-vt102/xterm-520.md) | [450/470](library/compare/dec-vt220/xterm-520.md) | [498/529](library/compare/dec-vt320/xterm-520.md) | [597/628](library/compare/dec-vt420/xterm-520.md) | [653/684](library/compare/dec-vt520/xterm-520.md) |
| [xterm VT525](#terminal-xterm-525) | [30/30](library/compare/dec-vt52/xterm-525.md) | [311/327](library/compare/dec-vt100/xterm-525.md) | [368/380](library/compare/dec-vt102/xterm-525.md) | [450/470](library/compare/dec-vt220/xterm-525.md) | [498/529](library/compare/dec-vt320/xterm-525.md) | [589/628](library/compare/dec-vt420/xterm-525.md) | [647/688](library/compare/dec-vt520/xterm-525.md) |

<a id="compare-xterm-terminal"></a>

### Terminal emulators

The xterm target includes its VT420 behaviour and extensions. The kitty target covers kitty’s own protocols.

| Terminal | [xterm (VT420)](library/compare/xterm-terminal.md) | [urxvt](library/compare/rxvt-unicode.md) | [st](library/compare/st.md) | [kitty protocols](library/compare/kitty-terminal.md) |
|---|---|---|---|---|
| [Alacritty](#terminal-alacritty) | [364/762](library/compare/xterm-terminal/alacritty.md) | [262/382](library/compare/rxvt-unicode/alacritty.md) | [256/323](library/compare/st/alacritty.md) | [203/343](library/compare/kitty-terminal/alacritty.md) |
| [common-term (cross-check)](#terminal-common-term) | [500/762](library/compare/xterm-terminal/common-term.md) | [359/382](library/compare/rxvt-unicode/common-term.md) | [304/323](library/compare/st/common-term.md) | [64/343](library/compare/kitty-terminal/common-term.md) |
| [contour](#terminal-contour) | [629/766](library/compare/xterm-terminal/contour.md) | [323/382](library/compare/rxvt-unicode/contour.md) | [295/323](library/compare/st/contour.md) | [202/343](library/compare/kitty-terminal/contour.md) |
| [foot](#terminal-foot) | [473/762](library/compare/xterm-terminal/foot.md) | [289/382](library/compare/rxvt-unicode/foot.md) | [287/323](library/compare/st/foot.md) | [219/345](library/compare/kitty-terminal/foot.md) |
| [Ghostty](#terminal-ghostty) | [516/762](library/compare/xterm-terminal/ghostty.md) | [301/382](library/compare/rxvt-unicode/ghostty.md) | [299/323](library/compare/st/ghostty.md) | [220/345](library/compare/kitty-terminal/ghostty.md) |
| [libghostty-vt (engine)](#terminal-ghostty-vt) | [472/762](library/compare/xterm-terminal/ghostty-vt.md) | [302/382](library/compare/rxvt-unicode/ghostty-vt.md) | [300/323](library/compare/st/ghostty-vt.md) | [204/345](library/compare/kitty-terminal/ghostty-vt.md) |
| [kitty](#terminal-kitty) | [444/762](library/compare/xterm-terminal/kitty.md) | [286/382](library/compare/rxvt-unicode/kitty.md) | [282/323](library/compare/st/kitty.md) | [248/345](library/compare/kitty-terminal/kitty.md) |
| [rio](#terminal-rio) | [372/762](library/compare/xterm-terminal/rio.md) | [259/382](library/compare/rxvt-unicode/rio.md) | [253/323](library/compare/st/rio.md) | [242/345](library/compare/kitty-terminal/rio.md) |
| [st](#terminal-st) | [343/766](library/compare/xterm-terminal/st.md) | [275/382](library/compare/rxvt-unicode/st.md) | [273/323](library/compare/st/st.md) | [88/343](library/compare/kitty-terminal/st.md) |
| [VT100 (emulated)](#terminal-terminal-simulator-vt100) | [327/761](library/compare/xterm-terminal/terminal-simulator-vt100.md) | [311/380](library/compare/rxvt-unicode/terminal-simulator-vt100.md) | [256/321](library/compare/st/terminal-simulator-vt100.md) | [50/343](library/compare/kitty-terminal/terminal-simulator-vt100.md) |
| [tmux in xterm](#terminal-tmux-in-xterm) | [392/762](library/compare/xterm-terminal/tmux-in-xterm.md) | [271/382](library/compare/rxvt-unicode/tmux-in-xterm.md) | [267/323](library/compare/st/tmux-in-xterm.md) | [109/343](library/compare/kitty-terminal/tmux-in-xterm.md) |
| [rxvt-unicode](#terminal-urxvt) | [418/762](library/compare/xterm-terminal/urxvt.md) | [301/382](library/compare/rxvt-unicode/urxvt.md) | [270/323](library/compare/st/urxvt.md) | [102/343](library/compare/kitty-terminal/urxvt.md) |
| [WezTerm](#terminal-wezterm) | [471/762](library/compare/xterm-terminal/wezterm.md) | [299/382](library/compare/rxvt-unicode/wezterm.md) | [288/323](library/compare/st/wezterm.md) | [111/343](library/compare/kitty-terminal/wezterm.md) |
| [WezTerm (kitty keys)](#terminal-wezterm-kitty-keyboard) | [471/762](library/compare/xterm-terminal/wezterm-kitty-keyboard.md) | [299/382](library/compare/rxvt-unicode/wezterm-kitty-keyboard.md) | [288/323](library/compare/st/wezterm-kitty-keyboard.md) | [96/343](library/compare/kitty-terminal/wezterm-kitty-keyboard.md) |
| [xterm](#terminal-xterm) | [731/762](library/compare/xterm-terminal/xterm.md) | [368/382](library/compare/rxvt-unicode/xterm.md) | [315/323](library/compare/st/xterm.md) | [116/343](library/compare/kitty-terminal/xterm.md) |
| [xterm VT102](#terminal-xterm-102) | [585/757](library/compare/xterm-terminal/xterm-102.md) | [362/382](library/compare/rxvt-unicode/xterm-102.md) | [309/323](library/compare/st/xterm-102.md) | [116/343](library/compare/kitty-terminal/xterm-102.md) |
| [xterm VT220](#terminal-xterm-220) | [614/757](library/compare/xterm-terminal/xterm-220.md) | [368/380](library/compare/rxvt-unicode/xterm-220.md) | [315/321](library/compare/st/xterm-220.md) | [116/343](library/compare/kitty-terminal/xterm-220.md) |
| [xterm VT220 (8-bit)](#terminal-xterm-220-8bit) | [617/760](library/compare/xterm-terminal/xterm-220-8bit.md) | [368/380](library/compare/rxvt-unicode/xterm-220-8bit.md) | [315/321](library/compare/st/xterm-220-8bit.md) | [116/343](library/compare/kitty-terminal/xterm-220-8bit.md) |
| [xterm VT220 (German)](#terminal-xterm-220-nrcs) | [617/760](library/compare/xterm-terminal/xterm-220-nrcs.md) | [368/380](library/compare/rxvt-unicode/xterm-220-nrcs.md) | [315/321](library/compare/st/xterm-220-nrcs.md) | [116/343](library/compare/kitty-terminal/xterm-220-nrcs.md) |
| [xterm VT220 (UDK)](#terminal-xterm-220-udk) | [622/757](library/compare/xterm-terminal/xterm-220-udk.md) | [372/380](library/compare/rxvt-unicode/xterm-220-udk.md) | [319/321](library/compare/st/xterm-220-udk.md) | [78/343](library/compare/kitty-terminal/xterm-220-udk.md) |
| [xterm VT320](#terminal-xterm-320) | [651/757](library/compare/xterm-terminal/xterm-320.md) | [368/380](library/compare/rxvt-unicode/xterm-320.md) | [315/321](library/compare/st/xterm-320.md) | [116/343](library/compare/kitty-terminal/xterm-320.md) |
| [xterm VT420](#terminal-xterm-420) | [731/762](library/compare/xterm-terminal/xterm-420.md) | [368/380](library/compare/rxvt-unicode/xterm-420.md) | [315/321](library/compare/st/xterm-420.md) | [116/343](library/compare/kitty-terminal/xterm-420.md) |
| [xterm VT520](#terminal-xterm-520) | [726/757](library/compare/xterm-terminal/xterm-520.md) | [368/380](library/compare/rxvt-unicode/xterm-520.md) | [315/321](library/compare/st/xterm-520.md) | [116/343](library/compare/kitty-terminal/xterm-520.md) |
| [xterm VT525](#terminal-xterm-525) | [704/757](library/compare/xterm-terminal/xterm-525.md) | [368/380](library/compare/rxvt-unicode/xterm-525.md) | [315/321](library/compare/st/xterm-525.md) | [116/343](library/compare/kitty-terminal/xterm-525.md) |

<a id="compare-ecma-48"></a>

### Text and character width

| Terminal | [ECMA-48](library/compare/ecma-48.md) | [ECMA-35](library/compare/ecma-35.md) | [wcwidth](library/compare/wcwidth-spec.md) | [Unicode core](library/compare/terminal-unicode-core.md) |
|---|---|---|---|---|
| [Alacritty](#terminal-alacritty) | [134/142](library/compare/ecma-48/alacritty.md) | [12/20](library/compare/ecma-35/alacritty.md) | [258/298](library/compare/wcwidth-spec/alacritty.md) | [0/14](library/compare/terminal-unicode-core/alacritty.md) |
| [common-term (cross-check)](#terminal-common-term) | [142/142](library/compare/ecma-48/common-term.md) | [20/20](library/compare/ecma-35/common-term.md) | [255/298](library/compare/wcwidth-spec/common-term.md) | [0/14](library/compare/terminal-unicode-core/common-term.md) |
| [contour](#terminal-contour) | [142/142](library/compare/ecma-48/contour.md) | [20/20](library/compare/ecma-35/contour.md) | [275/298](library/compare/wcwidth-spec/contour.md) | [14/14](library/compare/terminal-unicode-core/contour.md) |
| [foot](#terminal-foot) | [142/142](library/compare/ecma-48/foot.md) | [20/20](library/compare/ecma-35/foot.md) | [279/298](library/compare/wcwidth-spec/foot.md) | [12/14](library/compare/terminal-unicode-core/foot.md) |
| [Ghostty](#terminal-ghostty) | [142/142](library/compare/ecma-48/ghostty.md) | [20/20](library/compare/ecma-35/ghostty.md) | [270/298](library/compare/wcwidth-spec/ghostty.md) | [12/14](library/compare/terminal-unicode-core/ghostty.md) |
| [libghostty-vt (engine)](#terminal-ghostty-vt) | [140/142](library/compare/ecma-48/ghostty-vt.md) | [20/20](library/compare/ecma-35/ghostty-vt.md) | [258/298](library/compare/wcwidth-spec/ghostty-vt.md) | [12/14](library/compare/terminal-unicode-core/ghostty-vt.md) |
| [kitty](#terminal-kitty) | [137/142](library/compare/ecma-48/kitty.md) | [12/20](library/compare/ecma-35/kitty.md) | [270/298](library/compare/wcwidth-spec/kitty.md) | [0/14](library/compare/terminal-unicode-core/kitty.md) |
| [rio](#terminal-rio) | [132/142](library/compare/ecma-48/rio.md) | [12/20](library/compare/ecma-35/rio.md) | [259/298](library/compare/wcwidth-spec/rio.md) | [12/14](library/compare/terminal-unicode-core/rio.md) |
| [st](#terminal-st) | [142/142](library/compare/ecma-48/st.md) | [16/20](library/compare/ecma-35/st.md) | [260/298](library/compare/wcwidth-spec/st.md) | [0/14](library/compare/terminal-unicode-core/st.md) |
| [VT100 (emulated)](#terminal-terminal-simulator-vt100) | [75/142](library/compare/ecma-48/terminal-simulator-vt100.md) | [12/20](library/compare/ecma-35/terminal-simulator-vt100.md) | [n/a](library/compare/wcwidth-spec/terminal-simulator-vt100.md) | [n/a](library/compare/terminal-unicode-core/terminal-simulator-vt100.md) |
| [tmux in xterm](#terminal-tmux-in-xterm) | [133/142](library/compare/ecma-48/tmux-in-xterm.md) | [12/20](library/compare/ecma-35/tmux-in-xterm.md) | [287/298](library/compare/wcwidth-spec/tmux-in-xterm.md) | [0/14](library/compare/terminal-unicode-core/tmux-in-xterm.md) |
| [rxvt-unicode](#terminal-urxvt) | [142/142](library/compare/ecma-48/urxvt.md) | [16/20](library/compare/ecma-35/urxvt.md) | [260/298](library/compare/wcwidth-spec/urxvt.md) | [0/14](library/compare/terminal-unicode-core/urxvt.md) |
| [WezTerm](#terminal-wezterm) | [142/142](library/compare/ecma-48/wezterm.md) | [12/20](library/compare/ecma-35/wezterm.md) | [271/298](library/compare/wcwidth-spec/wezterm.md) | [0/14](library/compare/terminal-unicode-core/wezterm.md) |
| [WezTerm (kitty keys)](#terminal-wezterm-kitty-keyboard) | [142/142](library/compare/ecma-48/wezterm-kitty-keyboard.md) | [12/20](library/compare/ecma-35/wezterm-kitty-keyboard.md) | [271/298](library/compare/wcwidth-spec/wezterm-kitty-keyboard.md) | [0/14](library/compare/terminal-unicode-core/wezterm-kitty-keyboard.md) |
| [xterm](#terminal-xterm) | [142/142](library/compare/ecma-48/xterm.md) | [20/20](library/compare/ecma-35/xterm.md) | [260/298](library/compare/wcwidth-spec/xterm.md) | [0/14](library/compare/terminal-unicode-core/xterm.md) |
| [xterm VT102](#terminal-xterm-102) | [142/142](library/compare/ecma-48/xterm-102.md) | [12/20](library/compare/ecma-35/xterm-102.md) | [260/298](library/compare/wcwidth-spec/xterm-102.md) | [0/14](library/compare/terminal-unicode-core/xterm-102.md) |
| [xterm VT220](#terminal-xterm-220) | [142/142](library/compare/ecma-48/xterm-220.md) | [20/20](library/compare/ecma-35/xterm-220.md) | [260/298](library/compare/wcwidth-spec/xterm-220.md) | [0/14](library/compare/terminal-unicode-core/xterm-220.md) |
| [xterm VT220 (8-bit)](#terminal-xterm-220-8bit) | [142/142](library/compare/ecma-48/xterm-220-8bit.md) | [20/20](library/compare/ecma-35/xterm-220-8bit.md) | [n/a](library/compare/wcwidth-spec/xterm-220-8bit.md) | [n/a](library/compare/terminal-unicode-core/xterm-220-8bit.md) |
| [xterm VT220 (German)](#terminal-xterm-220-nrcs) | [142/142](library/compare/ecma-48/xterm-220-nrcs.md) | [20/20](library/compare/ecma-35/xterm-220-nrcs.md) | [n/a](library/compare/wcwidth-spec/xterm-220-nrcs.md) | [n/a](library/compare/terminal-unicode-core/xterm-220-nrcs.md) |
| [xterm VT220 (UDK)](#terminal-xterm-220-udk) | [142/142](library/compare/ecma-48/xterm-220-udk.md) | [20/20](library/compare/ecma-35/xterm-220-udk.md) | [260/298](library/compare/wcwidth-spec/xterm-220-udk.md) | [0/14](library/compare/terminal-unicode-core/xterm-220-udk.md) |
| [xterm VT320](#terminal-xterm-320) | [142/142](library/compare/ecma-48/xterm-320.md) | [20/20](library/compare/ecma-35/xterm-320.md) | [260/298](library/compare/wcwidth-spec/xterm-320.md) | [0/14](library/compare/terminal-unicode-core/xterm-320.md) |
| [xterm VT420](#terminal-xterm-420) | [142/142](library/compare/ecma-48/xterm-420.md) | [20/20](library/compare/ecma-35/xterm-420.md) | [260/298](library/compare/wcwidth-spec/xterm-420.md) | [0/14](library/compare/terminal-unicode-core/xterm-420.md) |
| [xterm VT520](#terminal-xterm-520) | [142/142](library/compare/ecma-48/xterm-520.md) | [20/20](library/compare/ecma-35/xterm-520.md) | [260/298](library/compare/wcwidth-spec/xterm-520.md) | [0/14](library/compare/terminal-unicode-core/xterm-520.md) |
| [xterm VT525](#terminal-xterm-525) | [142/142](library/compare/ecma-48/xterm-525.md) | [20/20](library/compare/ecma-35/xterm-525.md) | [260/298](library/compare/wcwidth-spec/xterm-525.md) | [0/14](library/compare/terminal-unicode-core/xterm-525.md) |

<a id="compare-kitty-keyboard-protocol"></a>

### Keyboard, mouse and clipboard

| Terminal | [kitty keyboard](library/compare/kitty-keyboard-protocol.md) | [xterm keys](library/compare/xterm-modified-keys.md) | [xterm mouse](library/compare/xterm-mouse.md) | [bracketed paste](library/compare/bracketed-paste.md) | [OSC 52 clipboard](library/compare/osc-52-clipboard.md) |
|---|---|---|---|---|---|
| [Alacritty](#terminal-alacritty) | [203/323](library/compare/kitty-keyboard-protocol/alacritty.md) | [0/11](library/compare/xterm-modified-keys/alacritty.md) | [22/30](library/compare/xterm-mouse/alacritty.md) | [6/6](library/compare/bracketed-paste/alacritty.md) | [0/3](library/compare/osc-52-clipboard/alacritty.md) |
| [common-term (cross-check)](#terminal-common-term) | [64/323](library/compare/kitty-keyboard-protocol/common-term.md) | [0/11](library/compare/xterm-modified-keys/common-term.md) | [4/30](library/compare/xterm-mouse/common-term.md) | [6/6](library/compare/bracketed-paste/common-term.md) | [0/3](library/compare/osc-52-clipboard/common-term.md) |
| [contour](#terminal-contour) | [198/323](library/compare/kitty-keyboard-protocol/contour.md) | [2/11](library/compare/xterm-modified-keys/contour.md) | [19/30](library/compare/xterm-mouse/contour.md) | [6/6](library/compare/bracketed-paste/contour.md) | [0/3](library/compare/osc-52-clipboard/contour.md) |
| [foot](#terminal-foot) | [219/325](library/compare/kitty-keyboard-protocol/foot.md) | [5/11](library/compare/xterm-modified-keys/foot.md) | [26/30](library/compare/xterm-mouse/foot.md) | [6/6](library/compare/bracketed-paste/foot.md) | [0/3](library/compare/osc-52-clipboard/foot.md) |
| [Ghostty](#terminal-ghostty) | [204/325](library/compare/kitty-keyboard-protocol/ghostty.md) | [2/11](library/compare/xterm-modified-keys/ghostty.md) | [21/30](library/compare/xterm-mouse/ghostty.md) | [6/6](library/compare/bracketed-paste/ghostty.md) | [0/3](library/compare/osc-52-clipboard/ghostty.md) |
| [libghostty-vt (engine)](#terminal-ghostty-vt) | [192/325](library/compare/kitty-keyboard-protocol/ghostty-vt.md) | [0/11](library/compare/xterm-modified-keys/ghostty-vt.md) | [21/30](library/compare/xterm-mouse/ghostty-vt.md) | [6/6](library/compare/bracketed-paste/ghostty-vt.md) | [0/3](library/compare/osc-52-clipboard/ghostty-vt.md) |
| [kitty](#terminal-kitty) | [228/325](library/compare/kitty-keyboard-protocol/kitty.md) | [0/11](library/compare/xterm-modified-keys/kitty.md) | [23/30](library/compare/xterm-mouse/kitty.md) | [6/6](library/compare/bracketed-paste/kitty.md) | [0/3](library/compare/osc-52-clipboard/kitty.md) |
| [rio](#terminal-rio) | [226/325](library/compare/kitty-keyboard-protocol/rio.md) | [0/11](library/compare/xterm-modified-keys/rio.md) | [22/30](library/compare/xterm-mouse/rio.md) | [6/6](library/compare/bracketed-paste/rio.md) | [3/3](library/compare/osc-52-clipboard/rio.md) |
| [st](#terminal-st) | [88/323](library/compare/kitty-keyboard-protocol/st.md) | [0/11](library/compare/xterm-modified-keys/st.md) | [10/30](library/compare/xterm-mouse/st.md) | [4/6](library/compare/bracketed-paste/st.md) | [0/3](library/compare/osc-52-clipboard/st.md) |
| [VT100 (emulated)](#terminal-terminal-simulator-vt100) | [50/323](library/compare/kitty-keyboard-protocol/terminal-simulator-vt100.md) | [0/11](library/compare/xterm-modified-keys/terminal-simulator-vt100.md) | [0/30](library/compare/xterm-mouse/terminal-simulator-vt100.md) | [0/6](library/compare/bracketed-paste/terminal-simulator-vt100.md) | [0/3](library/compare/osc-52-clipboard/terminal-simulator-vt100.md) |
| [tmux in xterm](#terminal-tmux-in-xterm) | [109/323](library/compare/kitty-keyboard-protocol/tmux-in-xterm.md) | [0/11](library/compare/xterm-modified-keys/tmux-in-xterm.md) | [20/30](library/compare/xterm-mouse/tmux-in-xterm.md) | [6/6](library/compare/bracketed-paste/tmux-in-xterm.md) | [0/3](library/compare/osc-52-clipboard/tmux-in-xterm.md) |
| [rxvt-unicode](#terminal-urxvt) | [102/323](library/compare/kitty-keyboard-protocol/urxvt.md) | [0/11](library/compare/xterm-modified-keys/urxvt.md) | [22/30](library/compare/xterm-mouse/urxvt.md) | [6/6](library/compare/bracketed-paste/urxvt.md) | [0/3](library/compare/osc-52-clipboard/urxvt.md) |
| [WezTerm](#terminal-wezterm) | [107/323](library/compare/kitty-keyboard-protocol/wezterm.md) | [4/11](library/compare/xterm-modified-keys/wezterm.md) | [21/30](library/compare/xterm-mouse/wezterm.md) | [6/6](library/compare/bracketed-paste/wezterm.md) | [0/3](library/compare/osc-52-clipboard/wezterm.md) |
| [WezTerm (kitty keys)](#terminal-wezterm-kitty-keyboard) | [92/323](library/compare/kitty-keyboard-protocol/wezterm-kitty-keyboard.md) | [4/11](library/compare/xterm-modified-keys/wezterm-kitty-keyboard.md) | [21/30](library/compare/xterm-mouse/wezterm-kitty-keyboard.md) | [6/6](library/compare/bracketed-paste/wezterm-kitty-keyboard.md) | [0/3](library/compare/osc-52-clipboard/wezterm-kitty-keyboard.md) |
| [xterm](#terminal-xterm) | [116/323](library/compare/kitty-keyboard-protocol/xterm.md) | [11/11](library/compare/xterm-modified-keys/xterm.md) | [30/30](library/compare/xterm-mouse/xterm.md) | [6/6](library/compare/bracketed-paste/xterm.md) | [3/3](library/compare/osc-52-clipboard/xterm.md) |
| [xterm VT102](#terminal-xterm-102) | [116/323](library/compare/kitty-keyboard-protocol/xterm-102.md) | [11/11](library/compare/xterm-modified-keys/xterm-102.md) | [30/30](library/compare/xterm-mouse/xterm-102.md) | [6/6](library/compare/bracketed-paste/xterm-102.md) | [3/3](library/compare/osc-52-clipboard/xterm-102.md) |
| [xterm VT220](#terminal-xterm-220) | [116/323](library/compare/kitty-keyboard-protocol/xterm-220.md) | [11/11](library/compare/xterm-modified-keys/xterm-220.md) | [30/30](library/compare/xterm-mouse/xterm-220.md) | [6/6](library/compare/bracketed-paste/xterm-220.md) | [3/3](library/compare/osc-52-clipboard/xterm-220.md) |
| [xterm VT220 (8-bit)](#terminal-xterm-220-8bit) | [116/323](library/compare/kitty-keyboard-protocol/xterm-220-8bit.md) | [11/11](library/compare/xterm-modified-keys/xterm-220-8bit.md) | [30/30](library/compare/xterm-mouse/xterm-220-8bit.md) | [6/6](library/compare/bracketed-paste/xterm-220-8bit.md) | [3/3](library/compare/osc-52-clipboard/xterm-220-8bit.md) |
| [xterm VT220 (German)](#terminal-xterm-220-nrcs) | [116/323](library/compare/kitty-keyboard-protocol/xterm-220-nrcs.md) | [11/11](library/compare/xterm-modified-keys/xterm-220-nrcs.md) | [30/30](library/compare/xterm-mouse/xterm-220-nrcs.md) | [6/6](library/compare/bracketed-paste/xterm-220-nrcs.md) | [3/3](library/compare/osc-52-clipboard/xterm-220-nrcs.md) |
| [xterm VT220 (UDK)](#terminal-xterm-220-udk) | [78/323](library/compare/kitty-keyboard-protocol/xterm-220-udk.md) | [11/11](library/compare/xterm-modified-keys/xterm-220-udk.md) | [30/30](library/compare/xterm-mouse/xterm-220-udk.md) | [6/6](library/compare/bracketed-paste/xterm-220-udk.md) | [3/3](library/compare/osc-52-clipboard/xterm-220-udk.md) |
| [xterm VT320](#terminal-xterm-320) | [116/323](library/compare/kitty-keyboard-protocol/xterm-320.md) | [11/11](library/compare/xterm-modified-keys/xterm-320.md) | [30/30](library/compare/xterm-mouse/xterm-320.md) | [6/6](library/compare/bracketed-paste/xterm-320.md) | [3/3](library/compare/osc-52-clipboard/xterm-320.md) |
| [xterm VT420](#terminal-xterm-420) | [116/323](library/compare/kitty-keyboard-protocol/xterm-420.md) | [11/11](library/compare/xterm-modified-keys/xterm-420.md) | [30/30](library/compare/xterm-mouse/xterm-420.md) | [6/6](library/compare/bracketed-paste/xterm-420.md) | [3/3](library/compare/osc-52-clipboard/xterm-420.md) |
| [xterm VT520](#terminal-xterm-520) | [116/323](library/compare/kitty-keyboard-protocol/xterm-520.md) | [11/11](library/compare/xterm-modified-keys/xterm-520.md) | [30/30](library/compare/xterm-mouse/xterm-520.md) | [6/6](library/compare/bracketed-paste/xterm-520.md) | [3/3](library/compare/osc-52-clipboard/xterm-520.md) |
| [xterm VT525](#terminal-xterm-525) | [116/323](library/compare/kitty-keyboard-protocol/xterm-525.md) | [11/11](library/compare/xterm-modified-keys/xterm-525.md) | [30/30](library/compare/xterm-mouse/xterm-525.md) | [6/6](library/compare/bracketed-paste/xterm-525.md) | [0/3](library/compare/osc-52-clipboard/xterm-525.md) |

<a id="compare-xterm-color-control"></a>

### Colour, graphics and links

| Terminal | [xterm colours](library/compare/xterm-color-control.md) | [256/true colour](library/compare/xterm-extended-sgr-color.md) | [kitty graphics](library/compare/kitty-graphics-protocol.md) | [hyperlinks](library/compare/osc8-hyperlinks.md) |
|---|---|---|---|---|
| [Alacritty](#terminal-alacritty) | [10/10](library/compare/xterm-color-control/alacritty.md) | [0/10](library/compare/xterm-extended-sgr-color/alacritty.md) | [0/16](library/compare/kitty-graphics-protocol/alacritty.md) | [10/10](library/compare/osc8-hyperlinks/alacritty.md) |
| [common-term (cross-check)](#terminal-common-term) | [9/10](library/compare/xterm-color-control/common-term.md) | [10/10](library/compare/xterm-extended-sgr-color/common-term.md) | [0/16](library/compare/kitty-graphics-protocol/common-term.md) | [10/10](library/compare/osc8-hyperlinks/common-term.md) |
| [contour](#terminal-contour) | [9/10](library/compare/xterm-color-control/contour.md) | [10/10](library/compare/xterm-extended-sgr-color/contour.md) | [4/16](library/compare/kitty-graphics-protocol/contour.md) | [10/10](library/compare/osc8-hyperlinks/contour.md) |
| [foot](#terminal-foot) | [10/10](library/compare/xterm-color-control/foot.md) | [10/10](library/compare/xterm-extended-sgr-color/foot.md) | [0/16](library/compare/kitty-graphics-protocol/foot.md) | [10/10](library/compare/osc8-hyperlinks/foot.md) |
| [Ghostty](#terminal-ghostty) | [10/10](library/compare/xterm-color-control/ghostty.md) | [10/10](library/compare/xterm-extended-sgr-color/ghostty.md) | [16/16](library/compare/kitty-graphics-protocol/ghostty.md) | [10/10](library/compare/osc8-hyperlinks/ghostty.md) |
| [libghostty-vt (engine)](#terminal-ghostty-vt) | [10/10](library/compare/xterm-color-control/ghostty-vt.md) | [10/10](library/compare/xterm-extended-sgr-color/ghostty-vt.md) | [12/16](library/compare/kitty-graphics-protocol/ghostty-vt.md) | [10/10](library/compare/osc8-hyperlinks/ghostty-vt.md) |
| [kitty](#terminal-kitty) | [9/10](library/compare/xterm-color-control/kitty.md) | [10/10](library/compare/xterm-extended-sgr-color/kitty.md) | [16/16](library/compare/kitty-graphics-protocol/kitty.md) | [10/10](library/compare/osc8-hyperlinks/kitty.md) |
| [rio](#terminal-rio) | [10/10](library/compare/xterm-color-control/rio.md) | [0/10](library/compare/xterm-extended-sgr-color/rio.md) | [16/16](library/compare/kitty-graphics-protocol/rio.md) | [10/10](library/compare/osc8-hyperlinks/rio.md) |
| [st](#terminal-st) | [1/10](library/compare/xterm-color-control/st.md) | [0/10](library/compare/xterm-extended-sgr-color/st.md) | [0/16](library/compare/kitty-graphics-protocol/st.md) | [2/10](library/compare/osc8-hyperlinks/st.md) |
| [VT100 (emulated)](#terminal-terminal-simulator-vt100) | [0/10](library/compare/xterm-color-control/terminal-simulator-vt100.md) | [0/10](library/compare/xterm-extended-sgr-color/terminal-simulator-vt100.md) | [0/16](library/compare/kitty-graphics-protocol/terminal-simulator-vt100.md) | [0/10](library/compare/osc8-hyperlinks/terminal-simulator-vt100.md) |
| [tmux in xterm](#terminal-tmux-in-xterm) | [10/10](library/compare/xterm-color-control/tmux-in-xterm.md) | [0/10](library/compare/xterm-extended-sgr-color/tmux-in-xterm.md) | [0/16](library/compare/kitty-graphics-protocol/tmux-in-xterm.md) | [10/10](library/compare/osc8-hyperlinks/tmux-in-xterm.md) |
| [rxvt-unicode](#terminal-urxvt) | [6/10](library/compare/xterm-color-control/urxvt.md) | [0/10](library/compare/xterm-extended-sgr-color/urxvt.md) | [0/16](library/compare/kitty-graphics-protocol/urxvt.md) | [2/10](library/compare/osc8-hyperlinks/urxvt.md) |
| [WezTerm](#terminal-wezterm) | [9/10](library/compare/xterm-color-control/wezterm.md) | [0/10](library/compare/xterm-extended-sgr-color/wezterm.md) | [4/16](library/compare/kitty-graphics-protocol/wezterm.md) | [10/10](library/compare/osc8-hyperlinks/wezterm.md) |
| [WezTerm (kitty keys)](#terminal-wezterm-kitty-keyboard) | [9/10](library/compare/xterm-color-control/wezterm-kitty-keyboard.md) | [0/10](library/compare/xterm-extended-sgr-color/wezterm-kitty-keyboard.md) | [4/16](library/compare/kitty-graphics-protocol/wezterm-kitty-keyboard.md) | [10/10](library/compare/osc8-hyperlinks/wezterm-kitty-keyboard.md) |
| [xterm](#terminal-xterm) | [10/10](library/compare/xterm-color-control/xterm.md) | [10/10](library/compare/xterm-extended-sgr-color/xterm.md) | [0/16](library/compare/kitty-graphics-protocol/xterm.md) | [2/10](library/compare/osc8-hyperlinks/xterm.md) |
| [xterm VT102](#terminal-xterm-102) | [10/10](library/compare/xterm-color-control/xterm-102.md) | [10/10](library/compare/xterm-extended-sgr-color/xterm-102.md) | [0/16](library/compare/kitty-graphics-protocol/xterm-102.md) | [2/10](library/compare/osc8-hyperlinks/xterm-102.md) |
| [xterm VT220](#terminal-xterm-220) | [10/10](library/compare/xterm-color-control/xterm-220.md) | [10/10](library/compare/xterm-extended-sgr-color/xterm-220.md) | [0/16](library/compare/kitty-graphics-protocol/xterm-220.md) | [2/10](library/compare/osc8-hyperlinks/xterm-220.md) |
| [xterm VT220 (8-bit)](#terminal-xterm-220-8bit) | [10/10](library/compare/xterm-color-control/xterm-220-8bit.md) | [10/10](library/compare/xterm-extended-sgr-color/xterm-220-8bit.md) | [0/16](library/compare/kitty-graphics-protocol/xterm-220-8bit.md) | [2/10](library/compare/osc8-hyperlinks/xterm-220-8bit.md) |
| [xterm VT220 (German)](#terminal-xterm-220-nrcs) | [10/10](library/compare/xterm-color-control/xterm-220-nrcs.md) | [10/10](library/compare/xterm-extended-sgr-color/xterm-220-nrcs.md) | [0/16](library/compare/kitty-graphics-protocol/xterm-220-nrcs.md) | [2/10](library/compare/osc8-hyperlinks/xterm-220-nrcs.md) |
| [xterm VT220 (UDK)](#terminal-xterm-220-udk) | [10/10](library/compare/xterm-color-control/xterm-220-udk.md) | [10/10](library/compare/xterm-extended-sgr-color/xterm-220-udk.md) | [0/16](library/compare/kitty-graphics-protocol/xterm-220-udk.md) | [2/10](library/compare/osc8-hyperlinks/xterm-220-udk.md) |
| [xterm VT320](#terminal-xterm-320) | [10/10](library/compare/xterm-color-control/xterm-320.md) | [10/10](library/compare/xterm-extended-sgr-color/xterm-320.md) | [0/16](library/compare/kitty-graphics-protocol/xterm-320.md) | [2/10](library/compare/osc8-hyperlinks/xterm-320.md) |
| [xterm VT420](#terminal-xterm-420) | [10/10](library/compare/xterm-color-control/xterm-420.md) | [10/10](library/compare/xterm-extended-sgr-color/xterm-420.md) | [0/16](library/compare/kitty-graphics-protocol/xterm-420.md) | [2/10](library/compare/osc8-hyperlinks/xterm-420.md) |
| [xterm VT520](#terminal-xterm-520) | [10/10](library/compare/xterm-color-control/xterm-520.md) | [10/10](library/compare/xterm-extended-sgr-color/xterm-520.md) | [0/16](library/compare/kitty-graphics-protocol/xterm-520.md) | [2/10](library/compare/osc8-hyperlinks/xterm-520.md) |
| [xterm VT525](#terminal-xterm-525) | [10/10](library/compare/xterm-color-control/xterm-525.md) | [10/10](library/compare/xterm-extended-sgr-color/xterm-525.md) | [0/16](library/compare/kitty-graphics-protocol/xterm-525.md) | [2/10](library/compare/osc8-hyperlinks/xterm-525.md) |

<a id="compare-xterm-alt-screen"></a>

### Screen and window controls

| Terminal | [alt screen](library/compare/xterm-alt-screen.md) | [titles](library/compare/xterm-title.md) | [window ops](library/compare/xterm-winops.md) | [sync output](library/compare/synchronized-output-2026.md) | [in-band resize](library/compare/in-band-resize-2048.md) |
|---|---|---|---|---|---|
| [Alacritty](#terminal-alacritty) | [7/13](library/compare/xterm-alt-screen/alacritty.md) | [0/10](library/compare/xterm-title/alacritty.md) | [3/9](library/compare/xterm-winops/alacritty.md) | [2/6](library/compare/synchronized-output-2026/alacritty.md) | [0/10](library/compare/in-band-resize-2048/alacritty.md) |
| [common-term (cross-check)](#terminal-common-term) | [11/13](library/compare/xterm-alt-screen/common-term.md) | [0/10](library/compare/xterm-title/common-term.md) | [4/9](library/compare/xterm-winops/common-term.md) | [2/6](library/compare/synchronized-output-2026/common-term.md) | [0/10](library/compare/in-band-resize-2048/common-term.md) |
| [contour](#terminal-contour) | [11/13](library/compare/xterm-alt-screen/contour.md) | [9/10](library/compare/xterm-title/contour.md) | [9/9](library/compare/xterm-winops/contour.md) | [6/6](library/compare/synchronized-output-2026/contour.md) | [6/10](library/compare/in-band-resize-2048/contour.md) |
| [foot](#terminal-foot) | [13/13](library/compare/xterm-alt-screen/foot.md) | [0/10](library/compare/xterm-title/foot.md) | [9/9](library/compare/xterm-winops/foot.md) | [6/6](library/compare/synchronized-output-2026/foot.md) | [10/10](library/compare/in-band-resize-2048/foot.md) |
| [Ghostty](#terminal-ghostty) | [11/13](library/compare/xterm-alt-screen/ghostty.md) | [0/10](library/compare/xterm-title/ghostty.md) | [7/9](library/compare/xterm-winops/ghostty.md) | [6/6](library/compare/synchronized-output-2026/ghostty.md) | [10/10](library/compare/in-band-resize-2048/ghostty.md) |
| [libghostty-vt (engine)](#terminal-ghostty-vt) | [11/13](library/compare/xterm-alt-screen/ghostty-vt.md) | [0/10](library/compare/xterm-title/ghostty-vt.md) | [0/9](library/compare/xterm-winops/ghostty-vt.md) | [6/6](library/compare/synchronized-output-2026/ghostty-vt.md) | [6/10](library/compare/in-band-resize-2048/ghostty-vt.md) |
| [kitty](#terminal-kitty) | [7/13](library/compare/xterm-alt-screen/kitty.md) | [0/10](library/compare/xterm-title/kitty.md) | [5/9](library/compare/xterm-winops/kitty.md) | [6/6](library/compare/synchronized-output-2026/kitty.md) | [10/10](library/compare/in-band-resize-2048/kitty.md) |
| [rio](#terminal-rio) | [7/13](library/compare/xterm-alt-screen/rio.md) | [0/10](library/compare/xterm-title/rio.md) | [5/9](library/compare/xterm-winops/rio.md) | [2/6](library/compare/synchronized-output-2026/rio.md) | [0/10](library/compare/in-band-resize-2048/rio.md) |
| [st](#terminal-st) | [10/13](library/compare/xterm-alt-screen/st.md) | [0/10](library/compare/xterm-title/st.md) | [0/9](library/compare/xterm-winops/st.md) | [0/6](library/compare/synchronized-output-2026/st.md) | [0/10](library/compare/in-band-resize-2048/st.md) |
| [VT100 (emulated)](#terminal-terminal-simulator-vt100) | [0/13](library/compare/xterm-alt-screen/terminal-simulator-vt100.md) | [0/10](library/compare/xterm-title/terminal-simulator-vt100.md) | [0/9](library/compare/xterm-winops/terminal-simulator-vt100.md) | [0/6](library/compare/synchronized-output-2026/terminal-simulator-vt100.md) | [0/10](library/compare/in-band-resize-2048/terminal-simulator-vt100.md) |
| [tmux in xterm](#terminal-tmux-in-xterm) | [9/13](library/compare/xterm-alt-screen/tmux-in-xterm.md) | [0/10](library/compare/xterm-title/tmux-in-xterm.md) | [7/9](library/compare/xterm-winops/tmux-in-xterm.md) | [6/6](library/compare/synchronized-output-2026/tmux-in-xterm.md) | [0/10](library/compare/in-band-resize-2048/tmux-in-xterm.md) |
| [rxvt-unicode](#terminal-urxvt) | [11/13](library/compare/xterm-alt-screen/urxvt.md) | [0/10](library/compare/xterm-title/urxvt.md) | [7/9](library/compare/xterm-winops/urxvt.md) | [0/6](library/compare/synchronized-output-2026/urxvt.md) | [0/10](library/compare/in-band-resize-2048/urxvt.md) |
| [WezTerm](#terminal-wezterm) | [10/13](library/compare/xterm-alt-screen/wezterm.md) | [0/10](library/compare/xterm-title/wezterm.md) | [5/9](library/compare/xterm-winops/wezterm.md) | [2/6](library/compare/synchronized-output-2026/wezterm.md) | [0/10](library/compare/in-band-resize-2048/wezterm.md) |
| [WezTerm (kitty keys)](#terminal-wezterm-kitty-keyboard) | [10/13](library/compare/xterm-alt-screen/wezterm-kitty-keyboard.md) | [0/10](library/compare/xterm-title/wezterm-kitty-keyboard.md) | [5/9](library/compare/xterm-winops/wezterm-kitty-keyboard.md) | [2/6](library/compare/synchronized-output-2026/wezterm-kitty-keyboard.md) | [0/10](library/compare/in-band-resize-2048/wezterm-kitty-keyboard.md) |
| [xterm](#terminal-xterm) | [13/13](library/compare/xterm-alt-screen/xterm.md) | [10/10](library/compare/xterm-title/xterm.md) | [9/9](library/compare/xterm-winops/xterm.md) | [0/6](library/compare/synchronized-output-2026/xterm.md) | [0/10](library/compare/in-band-resize-2048/xterm.md) |
| [xterm VT102](#terminal-xterm-102) | [13/13](library/compare/xterm-alt-screen/xterm-102.md) | [10/10](library/compare/xterm-title/xterm-102.md) | [9/9](library/compare/xterm-winops/xterm-102.md) | [0/6](library/compare/synchronized-output-2026/xterm-102.md) | [0/10](library/compare/in-band-resize-2048/xterm-102.md) |
| [xterm VT220](#terminal-xterm-220) | [13/13](library/compare/xterm-alt-screen/xterm-220.md) | [10/10](library/compare/xterm-title/xterm-220.md) | [9/9](library/compare/xterm-winops/xterm-220.md) | [0/6](library/compare/synchronized-output-2026/xterm-220.md) | [0/10](library/compare/in-band-resize-2048/xterm-220.md) |
| [xterm VT220 (8-bit)](#terminal-xterm-220-8bit) | [13/13](library/compare/xterm-alt-screen/xterm-220-8bit.md) | [10/10](library/compare/xterm-title/xterm-220-8bit.md) | [9/9](library/compare/xterm-winops/xterm-220-8bit.md) | [0/6](library/compare/synchronized-output-2026/xterm-220-8bit.md) | [0/10](library/compare/in-band-resize-2048/xterm-220-8bit.md) |
| [xterm VT220 (German)](#terminal-xterm-220-nrcs) | [13/13](library/compare/xterm-alt-screen/xterm-220-nrcs.md) | [10/10](library/compare/xterm-title/xterm-220-nrcs.md) | [9/9](library/compare/xterm-winops/xterm-220-nrcs.md) | [0/6](library/compare/synchronized-output-2026/xterm-220-nrcs.md) | [0/10](library/compare/in-band-resize-2048/xterm-220-nrcs.md) |
| [xterm VT220 (UDK)](#terminal-xterm-220-udk) | [13/13](library/compare/xterm-alt-screen/xterm-220-udk.md) | [10/10](library/compare/xterm-title/xterm-220-udk.md) | [9/9](library/compare/xterm-winops/xterm-220-udk.md) | [0/6](library/compare/synchronized-output-2026/xterm-220-udk.md) | [0/10](library/compare/in-band-resize-2048/xterm-220-udk.md) |
| [xterm VT320](#terminal-xterm-320) | [13/13](library/compare/xterm-alt-screen/xterm-320.md) | [10/10](library/compare/xterm-title/xterm-320.md) | [9/9](library/compare/xterm-winops/xterm-320.md) | [0/6](library/compare/synchronized-output-2026/xterm-320.md) | [0/10](library/compare/in-band-resize-2048/xterm-320.md) |
| [xterm VT420](#terminal-xterm-420) | [13/13](library/compare/xterm-alt-screen/xterm-420.md) | [10/10](library/compare/xterm-title/xterm-420.md) | [9/9](library/compare/xterm-winops/xterm-420.md) | [0/6](library/compare/synchronized-output-2026/xterm-420.md) | [0/10](library/compare/in-band-resize-2048/xterm-420.md) |
| [xterm VT520](#terminal-xterm-520) | [13/13](library/compare/xterm-alt-screen/xterm-520.md) | [10/10](library/compare/xterm-title/xterm-520.md) | [9/9](library/compare/xterm-winops/xterm-520.md) | [0/6](library/compare/synchronized-output-2026/xterm-520.md) | [0/10](library/compare/in-band-resize-2048/xterm-520.md) |
| [xterm VT525](#terminal-xterm-525) | [13/13](library/compare/xterm-alt-screen/xterm-525.md) | [1/10](library/compare/xterm-title/xterm-525.md) | [9/9](library/compare/xterm-winops/xterm-525.md) | [0/6](library/compare/synchronized-output-2026/xterm-525.md) | [0/10](library/compare/in-band-resize-2048/xterm-525.md) |

<a id="compare-xterm"></a>

### Terminal extensions and queries

| Terminal | [xterm extensions](library/compare/xterm.md) | [xterm queries](library/compare/xterm-queries.md) | [kitty extensions](library/compare/kitty.md) |
|---|---|---|---|
| [Alacritty](#terminal-alacritty) | [3/20](library/compare/xterm/alacritty.md) | [0/13](library/compare/xterm-queries/alacritty.md) | [0/4](library/compare/kitty/alacritty.md) |
| [common-term (cross-check)](#terminal-common-term) | [6/20](library/compare/xterm/common-term.md) | [5/13](library/compare/xterm-queries/common-term.md) | [0/4](library/compare/kitty/common-term.md) |
| [contour](#terminal-contour) | [15/20](library/compare/xterm/contour.md) | [7/13](library/compare/xterm-queries/contour.md) | [0/4](library/compare/kitty/contour.md) |
| [foot](#terminal-foot) | [11/20](library/compare/xterm/foot.md) | [8/13](library/compare/xterm-queries/foot.md) | [0/4](library/compare/kitty/foot.md) |
| [Ghostty](#terminal-ghostty) | [8/20](library/compare/xterm/ghostty.md) | [5/13](library/compare/xterm-queries/ghostty.md) | [0/4](library/compare/kitty/ghostty.md) |
| [libghostty-vt (engine)](#terminal-ghostty-vt) | [11/20](library/compare/xterm/ghostty-vt.md) | [3/13](library/compare/xterm-queries/ghostty-vt.md) | [0/4](library/compare/kitty/ghostty-vt.md) |
| [kitty](#terminal-kitty) | [8/20](library/compare/xterm/kitty.md) | [8/13](library/compare/xterm-queries/kitty.md) | [4/4](library/compare/kitty/kitty.md) |
| [rio](#terminal-rio) | [6/20](library/compare/xterm/rio.md) | [5/13](library/compare/xterm-queries/rio.md) | [0/4](library/compare/kitty/rio.md) |
| [st](#terminal-st) | [0/20](library/compare/xterm/st.md) | [0/13](library/compare/xterm-queries/st.md) | [0/4](library/compare/kitty/st.md) |
| [VT100 (emulated)](#terminal-terminal-simulator-vt100) | [0/20](library/compare/xterm/terminal-simulator-vt100.md) | [0/13](library/compare/xterm-queries/terminal-simulator-vt100.md) | [0/4](library/compare/kitty/terminal-simulator-vt100.md) |
| [tmux in xterm](#terminal-tmux-in-xterm) | [8/20](library/compare/xterm/tmux-in-xterm.md) | [3/13](library/compare/xterm-queries/tmux-in-xterm.md) | [0/4](library/compare/kitty/tmux-in-xterm.md) |
| [rxvt-unicode](#terminal-urxvt) | [8/20](library/compare/xterm/urxvt.md) | [0/13](library/compare/xterm-queries/urxvt.md) | [0/4](library/compare/kitty/urxvt.md) |
| [WezTerm](#terminal-wezterm) | [11/20](library/compare/xterm/wezterm.md) | [5/13](library/compare/xterm-queries/wezterm.md) | [0/4](library/compare/kitty/wezterm.md) |
| [WezTerm (kitty keys)](#terminal-wezterm-kitty-keyboard) | [11/20](library/compare/xterm/wezterm-kitty-keyboard.md) | [5/13](library/compare/xterm-queries/wezterm-kitty-keyboard.md) | [0/4](library/compare/kitty/wezterm-kitty-keyboard.md) |
| [xterm](#terminal-xterm) | [20/20](library/compare/xterm/xterm.md) | [13/13](library/compare/xterm-queries/xterm.md) | [0/4](library/compare/kitty/xterm.md) |
| [xterm VT102](#terminal-xterm-102) | [17/20](library/compare/xterm/xterm-102.md) | [11/13](library/compare/xterm-queries/xterm-102.md) | [0/4](library/compare/kitty/xterm-102.md) |
| [xterm VT220](#terminal-xterm-220) | [17/20](library/compare/xterm/xterm-220.md) | [11/13](library/compare/xterm-queries/xterm-220.md) | [0/4](library/compare/kitty/xterm-220.md) |
| [xterm VT220 (8-bit)](#terminal-xterm-220-8bit) | [17/20](library/compare/xterm/xterm-220-8bit.md) | [11/13](library/compare/xterm-queries/xterm-220-8bit.md) | [0/4](library/compare/kitty/xterm-220-8bit.md) |
| [xterm VT220 (German)](#terminal-xterm-220-nrcs) | [17/20](library/compare/xterm/xterm-220-nrcs.md) | [11/13](library/compare/xterm-queries/xterm-220-nrcs.md) | [0/4](library/compare/kitty/xterm-220-nrcs.md) |
| [xterm VT220 (UDK)](#terminal-xterm-220-udk) | [17/20](library/compare/xterm/xterm-220-udk.md) | [11/13](library/compare/xterm-queries/xterm-220-udk.md) | [0/4](library/compare/kitty/xterm-220-udk.md) |
| [xterm VT320](#terminal-xterm-320) | [17/20](library/compare/xterm/xterm-320.md) | [11/13](library/compare/xterm-queries/xterm-320.md) | [0/4](library/compare/kitty/xterm-320.md) |
| [xterm VT420](#terminal-xterm-420) | [20/20](library/compare/xterm/xterm-420.md) | [13/13](library/compare/xterm-queries/xterm-420.md) | [0/4](library/compare/kitty/xterm-420.md) |
| [xterm VT520](#terminal-xterm-520) | [20/20](library/compare/xterm/xterm-520.md) | [13/13](library/compare/xterm-queries/xterm-520.md) | [0/4](library/compare/kitty/xterm-520.md) |
| [xterm VT525](#terminal-xterm-525) | [20/20](library/compare/xterm/xterm-525.md) | [11/13](library/compare/xterm-queries/xterm-525.md) | [0/4](library/compare/kitty/xterm-525.md) |

<a id="compare-telnet-nvt"></a>

### Telnet clients

These tests check the connection between a client and a server. They do not exercise a terminal display.

| Client | [Telnet NVT](library/compare/telnet-nvt.md) |
|---|---|
| [GNU Telnet](#terminal-inetutils-telnet) | [4/4](library/compare/telnet-nvt/inetutils-telnet.md) |
| [Plink](#terminal-plink-telnet) | [3/4](library/compare/telnet-nvt/plink-telnet.md) |

<a id="test-counts"></a>

### How to read the results

Each score counts individual tests, including drafts and demos. Unsupported, blocked and inconclusive tests stay in the total and appear separately from failures. *n/a* means no tests apply. A test can count for several targets when the terminal, test, setup and prerequisites match. A cross-check does not imply a claim of compatibility.

<a id="coverage-links"></a>

[Check test coverage](library/coverage.md#case-coverage) [Why cases have no verdict](library/coverage.md#case-gaps)

Unsupported applies to the feature or report the test requested. For example, a terminal can draw underlined text even if it cannot report the text style.

[Cold-run matrix](results/matrix/index.md) shows repeated runs of selected tests, their captures and any unmet prerequisites.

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

After a run or a change to the catalog or known results, regenerate the library, overview and scorecards together. This command selects the recordings once for all three. Commit the generated pages with the change.

```
bin/ttest report --with-library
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
