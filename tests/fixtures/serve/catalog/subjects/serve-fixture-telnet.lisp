(subject :id :serve-fixture-telnet :program "fixture-dial-pty" :version "synthetic-1" :declared-claims (:serve-fixture)
  :config (:backend :serve :e2e-adapter :fixture-dial-pty :fixture-protocol :telnet
           :fixture-pin "25efcc1b8b798d831ffafba5ee47a634f9e1407bdebe7ce090f148207e2d16b1")
  :plain-title "Synthetic TELNET client" :explain "A scripted client reports its text dimensions over a private connection. It is not a terminal implementation.")
