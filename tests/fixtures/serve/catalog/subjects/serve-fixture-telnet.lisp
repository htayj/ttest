(subject :id :serve-fixture-telnet :program "fixture-dial-pty" :version "synthetic-1" :declared-claims (:serve-fixture)
  :config (:backend :serve :e2e-adapter :fixture-dial-pty :fixture-protocol :telnet
           :fixture-pin "2e192d9f67096b2f6475c74b077571926c08b316ba783a3f12c65440aebdecb3")
  :plain-title "Synthetic TELNET client" :explain "A scripted client reports its text dimensions over a private connection. It is not a terminal implementation.")
