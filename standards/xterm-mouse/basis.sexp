(basis :of xterm-mouse/events/highlight-handshake-completes
  :finding :disputed
  :owner "M5 catalogue lane C / xterm mouse input"
  :ref "xterm ctlseqs, Highlight tracking, describes the short form for equal start and end coordinates. The tested drag has different coordinates. button.c selects the short report using selection endpoints versus raw endpoints; the prose alone predicts a different packet here."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of xterm-mouse/events/sgr-pixel-uses-text-pixels
  :basis :documented
  :evidence ((:doc :ctlseqs :where "Mouse Tracking, SGR (1006) and SGR-Pixels (1016)" :states "Pixel tracking retains SGR coordinate reporting but counts text-area pixels instead of cells. The upper-left coordinate is one, so offsets 20 and 12 are reported as 21 and 13."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))
