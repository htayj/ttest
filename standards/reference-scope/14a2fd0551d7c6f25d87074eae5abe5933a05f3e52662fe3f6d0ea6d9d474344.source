(subject :id :terminal-simulator-vt100 :program "vt100" :version "0-unstable-2024-03-03"
  :declared-claims (:dec-vt100)
  :config (:flake-package "terminal-simulator"
           :render-profile-packages ((:m4-glyph . "terminal-simulator-flat"))
           :source-rev "0fe6abf2656ea052ef68a9e17e46891f31a526f7"
           :firmware (("23-061E2-00" . "3dae97ff") ("23-032E2-00" . "3d86db99")
                      ("23-033E2-00" . "384dac0a") ("23-034E2-00" . "4643184d"))
           :character-rom ("23-018E2-00" . "6958458b")
           :avo nil
           :geometry (24 80)
           :env ("SDL_VIDEODRIVER=x11" "SDL_AUDIODRIVER=dummy" "VT100_XONXOFF=1")
           :timeout 5)
  :plain-title "Genuine VT100 firmware (emulated)"
  :explain "terminal-simulator running DEC's original VT100 firmware on an emulated VT100 board, a base VT100 without the Advanced Video Option. It is an emulator, not the physical terminal, and its picture comes through a CRT effect, so it is slightly curved and glows. ttest uses it only as the original to compare with, never scores it as a product."
  :launch ("vt100" "--" :then :ttest-run)
  :reference t
  :notes "Reference subject, dev-time only: the source of the dec-vt100 and ecma-48 exemplars, never scored as a product and never run in CI. Lars Brinkhoff's terminal-simulator at upstream commit 0fe6abf (built by nix/terminal-simulator.nix) runs the genuine DEC VT100 base firmware, ROM set 23-061E2-00, 23-032E2-00, 23-033E2-00, 23-034E2-00 with character ROM 23-018E2-00 (CRC32s in :config match MAME's vt100 set), on an 8080 emulator with the 8251 USART, ER1400 NVR and video timing simulated. It has no Advanced Video Option, so it answers DA1 with CSI ? 1 ; 0 c, shows SGR underline and reverse both as reverse video (the single base attribute with the default block cursor), shows bold and blink not at all, and has no 132-column mode; it cannot show any VT102 function. It is an emulator, not hardware: the CRT is an OpenGL shader, timing is approximate, and the serial line is a pty at the NVR default 9600 baud, so screen-filling demos need ttest run --timeout 5. VT100_XONXOFF makes the simulator honour the firmware's XOFF/XON itself, as a real host would, even though ttest puts its tty in raw mode with IXON off.")
