(verification :behaviour dec-vt100/reset/decaln-fills-screen-with-e
  :source-audit (:date "2026-12-08" :agent "CF-M me-freeze" :result :confirmed
                 :notes "VTCHAT's escape dispatch has no case for #, and 8 calls VTCHAT.RESTORE; the override's description paraphrases that path.")
  :status :draft
  :notes "ME2 diagnostics observed the override's behaviour in two generations (mef-f272a0cdb-diag-v2, mef-f272a0cdb-diag-repeat). Diagnostics are never evidence: no reference run is imported, so the override stays draft.")

(verification :behaviour ecma-48/sgr/sgr-five-selects-blink
  :source-audit (:date "2026-12-08" :agent "CF-M me-freeze" :result :confirmed
                 :notes "VTCHAT.ATTRIBUTES maps 5 to the underline flag; the CHAT display draws only an underline.")
  :status :draft
  :notes "ME2 diagnostics observed an underline in two generations (mef-f272a0cdb-diag-v2, mef-f272a0cdb-diag-repeat); their captures spanned less than one blink period, so steadiness is not claimed. Diagnostics are never evidence: no reference run is imported, so the override stays draft.")
