(basis :of plan9-rio-text/output/backspace-deletes-preceding-rune :in plan9port-win-text
  :finding :unsupported
  :owner "M5 B4"
  :ref "In the pinned plan9port implementation win stdoutproc calls dropcrnl, which strips the output BS rather than deleting a previously displayed rune. The cited source explains the host-specific comparison but supplies neither a written interface promise nor a current original reference."
  :audit (:date "2026-11-27" :by "V5 Astra review"))
