(basis :of xterm-queries/queries/xtgettcap-answers-known-capability
  :basis :documented
  :evidence ((:doc :ctlseqs :where "Device-Control functions, XTGETTCAP request and response" :states "For a known capability xterm returns a success string containing the hex name and value. Co and TN are explicitly supported; this is not a query for arbitrary terminfo entries."))
  :audit (:date "2026-11-27" :by "V5 Astra review"))
