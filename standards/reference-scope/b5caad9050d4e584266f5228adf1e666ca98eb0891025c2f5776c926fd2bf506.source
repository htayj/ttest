(subject :id :mame-vt240 :program "mame-ttest" :version "master-a5bb8e9"
  :declared-claims (:dec-vt240)
  :config (:flake-package "mame-ttest"
           :driver "vt240"
           :slot "host"
           :requires-roms t
           :bios "vt240"
           :rom-set (("23-008e6-00.e100" . "ebc8a2fe")
                     ("23-058e6.e20" . "d2a56b90") ("23-056e6.e22" . "c46e13c3")
                     ("23-059e6.e19" . "f8393346") ("23-057e6.e21" . "7ce9dce9")
                     ("x2212" . "31c90c64"))
           :device-rom-sets (("lk201" ("23-001s9-00.bin" . "be293c51") ("23-004m2.8051h.e1" . "35dd04c6"))
                             ("upd7220" ("upd7220.bin" . "3c92b218")))
           :geometry (24 80)
           :timeout 5)
  :launch nil
  :reference t
  :plain-title "DEC VT240 (emulated by MAME, needs your own ROMs)"
  :explain "MAME's emulation of the DEC VT240, a VT220-class terminal with graphics, running its original firmware and talking to ttest over an emulated serial cable. It is an emulator, not the physical terminal, and MAME marks its graphics as imperfect. ttest can only run it when you supply the VT240 ROM files yourself, so it has no results unless you have run it."
  :notes "Reference subject for dec-vt220 (Level 2), dev-time only, not runnable without user-supplied ROMs: scripts/run-mame.sh vt240 refuses (exit 3) unless TTEST_MAME_ROMPATH names a directory outside the repository whose vt240 set passes mame-ttest -verifyroms. No ROMs are in the repository or the Nix store. MAME driver vt240 (src/mame/dec/vt240.cpp at master a5bb8e9, MACHINE_IMPERFECT_GRAPHICS) with the default BIOS vt240 (firmware V2.2); the alternative BIOS vt240v21 uses 23-006e6-00/23-004e6-00/23-007e6-00/23-005e6-00. The LK201 keyboard and the uPD7220 graphics controller are devices with their own ROM sets (lk201, upd7220), verified with the machine. The -host RS-232 slot already defaults to null_modem; run-mame.sh bridges it to a pty with socat at MAME's null_modem default of 9600 8N1. Not run in M2 (m2-design.org section 6).")
