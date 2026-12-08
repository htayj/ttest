(subject :id :serve-fixture-telnet :program "fixture-dial-pty" :version "synthetic-1" :declared-claims (:serve-fixture)
  :config (:backend :serve :e2e-adapter :fixture-dial-pty :fixture-protocol :telnet
           :fixture-pin "e72242e792dd9c671ddcb2207a49a2bb69c4978d91c42f5da3db557432d17f41")
  :plain-title "Synthetic TELNET client" :explain "A scripted client reports its text dimensions over a private connection. It is not a terminal implementation.")
