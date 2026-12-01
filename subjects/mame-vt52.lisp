(subject :id :mame-vt52 :program "mame-ttest" :version "master-a5bb8e9"
  :declared-claims (:dec-vt52)
  :config (:flake-package "mame-ttest"
           :claim-bindings ((:dec-vt52 :vt52-personality "native"))
           :driver "vt52"
           :slot "eia"
           :requires-roms t
           :rom-set (("23-124a9.e29" . "3f5f3b92") ("23-125a9.e26" . "b2a670c9")
                     ("23-126a9.e37" . "4883a600") ("23-127a9.e21" . "56c1c0d6")
                     ("23-002b4.e1" . "b486500c"))
           :geometry (24 80)
           :timeout 5)
  :launch nil
  :no-probe t
  :reference t
  :plain-title "DEC VT52 (emulated by MAME, needs your own ROMs)"
  :explain "MAME's emulation of the 1975 DEC VT52 running its original microcode, talking to ttest over an emulated serial cable. It is an emulator, not the physical terminal. ttest can only run it when you supply the VT52 ROM files yourself, so it has no results unless you have run it."
  :notes "Reference subject, dev-time only, not runnable without user-supplied ROMs: scripts/run-mame.sh vt52 refuses (exit 3) unless TTEST_MAME_ROMPATH names a directory outside the repository whose vt52 set passes mame-ttest -verifyroms. No ROMs are in the repository or the Nix store. MAME driver vt52 (src/mame/dec/vt52.cpp at master a5bb8e9, working) on its -eia RS-232 slot with a null_modem cable bridged to a pty by socat; the VT52 transmit switch defaults to off-line in MAME, so run-mame.sh presets it to full duplex through the machine cfg file. A VT52 answers neither DA1 nor CPR, so the run uses --no-probe semantics; behaviours observed by CPR after leaving VT52 mode are unobservable here. Not run in M2 (m2-design.org section 6).")
