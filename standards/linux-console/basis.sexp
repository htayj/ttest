(basis :of linux-console/alt-screen/1049-clears-alternate-screen-on-entry
  :basis :documented
  :evidence ((:doc :linux-vt-1049 :where "Mainline change 23743ba64709, description and enter_alt_screen clear-screen note" :states "Entering the Linux alternate screen with private mode 1049 clears the whole visible screen on a fresh entry. The change does not describe this as an erase of the Unicode shadow."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of linux-console/alt-screen/1049-restores-visible-screen-on-exit
  :finding :unsupported
  :owner "M5 L3"
  :ref "Change 23743ba64709 documents the switch, and leave_alt_screen copies saved visible cells back. Neither the description nor console_codes(4) specifies the distinction from the still-alternate Unicode shadow; the entry is not a current original verification witness."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of linux-console/alt-screen/1049-saves-and-restores-cursor
  :finding :unsupported
  :owner "M5 L3"
  :ref "Change 23743ba64709 documents entering and leaving a second screen. Cursor saving and restoration appear in enter_alt_screen and leave_alt_screen, not as a documented cursor-position contract. An xterm rule is not evidence for a Linux VT."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of linux-console/colour/colon-rgb-background
  :finding :unsupported
  :owner "M5 L3"
  :ref "Change fa4268cfe899 describes colon subparameters; console_codes(4) documents background reduction to eight colors. The exact no-colorspace operand parse and resulting green cell attribute are implementation details, not an explicit published mapping for that vector."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of linux-console/colour/colon-rgb-foreground
  :finding :unsupported
  :owner "M5 L3"
  :ref "The fa4268cfe899 change describes colon subparameters. console_codes(4) documents foreground reduction to sixteen colors but not which cell attribute this precise no-colorspace operand selects."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of linux-console/colour/rgb-quantised-to-palette
  :finding :unsupported
  :owner "M5 L3"
  :ref "console_codes(4), SGR 38, specifies reduction to the basic palette but does not name the exact match for this RGB input. The v5.15.226 rgb_foreground algorithm explains the choice; that implementation alone is not a documentary or original-run witness for the exact comparison."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of linux-console/keyboard/f1-f5-bracket-forms
  :basis :documented
  :evidence ((:doc :linux-vt-private :where "v5.15.226 drivers/tty/vt/defkeymap.map, unmodified keycodes 59–63 and F1–F5 strings" :states "The default table maps F1 through F5 to ESC followed by two left brackets and A through E respectively. Rebound function keys need not use those strings."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of linux-console/palette/osc-p-sets-palette-entry
  :basis :documented
  :evidence ((:doc :console-codes-4 :where "Operating system commands, OSC P" :states "The palette setter takes a slot and an RGB value and changes that slot, not the character's slot number."))
  :notes "The tested color is the rendered cell. The Linux v5.15.226 con_get_cmap reader returns the global defaults, not this console's changed palette."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of linux-console/palette/osc-r-resets-palette
  :basis :documented
  :evidence ((:doc :console-codes-4 :where "Operating system commands, OSC R" :states "The palette-reset command restores the default colors, including a slot previously changed by OSC P."))
  :notes "The unchanged global table is a reference for the restored color, not a readback of the changed per-console palette."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of linux-console/paste/mode-2004-is-stored
  :basis :documented
  :evidence ((:doc :linux-vt-2004 :where "Mainline change 80fa7a033785, bracketed paste description and status ioctl" :states "The kernel stores the state selected by private mode 2004 and exposes it via TIOCL_GETBRACKETEDPASTE. This is not a DECRQM report."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of linux-console/paste/paste-unwrapped-when-disabled
  :basis :documented
  :evidence ((:doc :linux-vt-2004 :where "Mainline change 80fa7a033785, paste_selection description" :states "Selection paste inserts the two bracket markers only in the enabled state. When disabled, the selected bytes reach the tty without the markers."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of linux-console/paste/paste-wrapped-when-enabled
  :basis :documented
  :evidence ((:doc :linux-vt-2004 :where "Mainline change 80fa7a033785, paste_selection description" :states "When private mode 2004 is enabled, the Linux selection path surrounds the selected text with the 200~ and 201~ CSI markers."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of linux-console/reports/da1-identifies-vt102
  :basis :documented
  :evidence ((:doc :console-codes-4 :where "ESC sequences, DECID; ECMA-48 CSI sequences, DA" :states "The Linux console identifies itself with the VT102 primary DA reply. That response describes the identity string, not the rest of VT102 emulation."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of linux-console/setterm/csi-bracket-controls
  :basis :documented
  :evidence ((:doc :console-codes-4 :where "Linux console private CSI sequences, selectors 1, 2 and 8" :states "The private commands select palette numbers for underline and dim text, or make the current colors the defaults. These are Linux settings, not DEC modes."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of linux-console/sgr/sgr-10-11-12-mapping
  :basis :documented
  :evidence ((:doc :console-codes-4 :where "Control characters; SGR parameters 10, 11 and 12 under ECMA-48 Set Graphics Rendition" :states "In the tested non-UTF setting SGR 10 restores the normal map and disables display of control characters. SGR 11 displays controls using the direct map; SGR 12 also toggles the high bit before mapping."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))
