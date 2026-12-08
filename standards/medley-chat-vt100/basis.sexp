(basis :of dec-vt100/reset/decaln-fills-screen-with-e :in medley-chat-vt100
  :basis :documented
  :evidence ((:doc :medley-vtchat :where "VTCHAT escape dispatch (VTCHAT.SEQUENCE): no case for #; ESC 8 calls VTCHAT.RESTORE" :states "After ESC the # is not a recognised command, and the following 8 restores the saved cursor as ESC 8 does."))
  :notes "Observed in ME2 diagnostic generations mef-f272a0cdb-diag-v2 and mef-f272a0cdb-diag-repeat; diagnostics are not run evidence."
  :audit (:date "2026-12-08" :by "CF-M me-freeze"))

(basis :of ecma-48/sgr/sgr-five-selects-blink :in medley-chat-vt100
  :basis :documented
  :evidence ((:doc :medley-vtchat :where "VTCHAT.ATTRIBUTES" :states "Parameter 5 sets the underline flag, and the CHAT display draws that flag as an underline."))
  :notes "Observed in ME2 diagnostic generations mef-f272a0cdb-diag-v2 and mef-f272a0cdb-diag-repeat; diagnostics are not run evidence."
  :audit (:date "2026-12-08" :by "CF-M me-freeze"))
