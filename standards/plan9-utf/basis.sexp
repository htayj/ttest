(basis :of plan9-utf/decode/invalid-sequence-becomes-rune-error
  :basis :documented
  :evidence ((:doc :9front-rune-manual :where "rune(2), chartorune error result; utf(6), shortest Unicode encoding" :states "For malformed UTF, chartorune returns U+FFFD and consumes one byte. Conversion resumes at the following byte, so additional bad continuation bytes produce their own replacements."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of plan9-utf/decode/split-sequence-completes
  :finding :unsupported
  :owner "M5 B3"
  :ref "rune(2) describes testing whether a full rune is available. It does not require a terminal to publish a complete prefix before the next read while retaining the partial suffix. The pinned 9term and win buffering paths explain the host test, not a general late UTF requirement."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of plan9-utf/decode/surrogate-handling
  :finding :unsupported
  :owner "M5 B3"
  :ref "The plan9port chartorune three-byte path does not reject surrogate values. That explains the host comparison, not a requirement of the Plan 9 UTF encoding to accept non-scalars."
  :audit (:date "2026-11-27" :by "V5 Astra review"))

(basis :of plan9-utf/decode/valid-sequences-round-trip
  :basis :documented
  :evidence ((:doc :9front-rune-manual :where "utf(6) conversion cases 001–100 and shortest encoding; rune(2), chartorune and runetochar" :states "The late Unicode representation uses one through four bytes in the shortest encoding. Decoding and re-encoding the tested valid values, including the supplementary-plane endpoints, preserves the bytes."))
  :notes "This is the late encoding, not a claim that the early Plan 9 encoding used four bytes."
  :audit (:date "2026-11-27" :by "V5 Astra review"))
