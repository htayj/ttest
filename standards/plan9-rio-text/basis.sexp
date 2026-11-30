(basis :of plan9-rio-text/output/backspace-deletes-preceding-rune
  :finding :unsupported
  :owner "M5 B3"
  :ref "rio(1) describes the BS editing key, not a program writing BS after a multibyte character. WCwrite in plan9port 9term processes output by rune; that port is not a native rio observation or manual for this rule."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of plan9-rio-text/output/control-retained-as-rune
  :finding :unsupported
  :owner "M5 B3"
  :ref "The rio(1) text interface does not promise retention of this C0 rune in output. The host WCwrite default arm is not a native rio specification, and retention is not evidence of an audible or visual effect."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of plan9-rio-text/output/nul-dropped
  :finding :unsupported
  :owner "M5 B3"
  :ref "rio(1) describes asynchronous output but does not say that NUL is discarded. The plan9port WCwrite and win stdout filters discard it, which explains the host result but does not establish a native rio rule."
  :audit (:date "2026-11-27" :by "V5 Astra review"))
