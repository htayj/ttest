(basis :of dm2500/cursor/address-takes-column-then-row
  :basis :convention
  :evidence ((:capability "cup" :source :ncurses-terminfo :entry "dm2500"))
  :notes "The capability sends ^L, then the column and then the row, each exclusive-ored with 0140. No Datamedia manual is available, so the terminfo entry is the only written description; Medley's DMCHAT is the subject under test, not a basis."
  :audit (:date "2026-12-08" :by "CF-M me-freeze"))

(basis :of dm2500/cursor/home-moves-to-top-left
  :basis :convention
  :evidence ((:capability "home" :source :ncurses-terminfo :entry "dm2500"))
  :notes "Home is ^B. No Datamedia manual is available, so the terminfo entry is the only written description; Medley's DMCHAT is the subject under test, not a basis."
  :audit (:date "2026-12-08" :by "CF-M me-freeze"))

(basis :of dm2500/cursor/up-moves-one-row
  :basis :convention
  :evidence ((:capability "cuu1" :source :ncurses-terminfo :entry "dm2500"))
  :notes "Cursor up is ^Z. No Datamedia manual is available, so the terminfo entry is the only written description; Medley's DMCHAT is the subject under test, not a basis."
  :audit (:date "2026-12-08" :by "CF-M me-freeze"))

(basis :of dm2500/cursor/forward-space-keeps-text
  :basis :convention
  :evidence ((:capability "cuf1" :source :ncurses-terminfo :entry "dm2500"))
  :notes "Non-destructive cursor right is ^\. No Datamedia manual is available, so the terminfo entry is the only written description; Medley's DMCHAT is the subject under test, not a basis."
  :audit (:date "2026-12-08" :by "CF-M me-freeze"))

(basis :of dm2500/edit/delete-character
  :basis :convention
  :evidence ((:capability "dch1" :source :ncurses-terminfo :entry "dm2500"))
  :notes "Delete one character is ^P, BS, ^X, ^]. No Datamedia manual is available, so the terminfo entry is the only written description; Medley's DMCHAT is the subject under test, not a basis."
  :audit (:date "2026-12-08" :by "CF-M me-freeze"))

(basis :of dm2500/edit/insert-line
  :basis :convention
  :evidence ((:capability "il1" :source :ncurses-terminfo :entry "dm2500"))
  :notes "Insert one line is ^P, LF, ^X, ^], ^X, ^]. No Datamedia manual is available, so the terminfo entry is the only written description; Medley's DMCHAT is the subject under test, not a basis."
  :audit (:date "2026-12-08" :by "CF-M me-freeze"))

(basis :of dm2500/erase/master-reset-clears-and-homes
  :basis :convention
  :evidence ((:capability "clear" :source :ncurses-terminfo :entry "dm2500"))
  :notes "Clear screen and home is ^^ ^^ DEL. No Datamedia manual is available, so the terminfo entry is the only written description; Medley's DMCHAT is the subject under test, not a basis."
  :audit (:date "2026-12-08" :by "CF-M me-freeze"))

(basis :of dm2500/erase/erase-to-end-of-line
  :basis :convention
  :evidence ((:capability "el" :source :ncurses-terminfo :entry "dm2500"))
  :notes "Erase to end of line is ^W. No Datamedia manual is available, so the terminfo entry is the only written description; Medley's DMCHAT is the subject under test, not a basis."
  :audit (:date "2026-12-08" :by "CF-M me-freeze"))

(basis :of dm2500/output/return-starts-next-line
  :finding :unsupported
  :owner "CF-M me-freeze"
  :ref "Only Medley's DMCHAT source describes the automatic line feed after a return and the swallowed line feed that follows it. DMCHAT is the emulator under test, so it cannot be the basis of a DM2500 behaviour; the terminfo entry is silent and no Datamedia manual is available."
  :audit (:date "2026-12-08" :by "CF-M me-freeze"))
