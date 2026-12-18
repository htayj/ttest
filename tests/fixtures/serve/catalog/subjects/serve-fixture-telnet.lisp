(subject :id :serve-fixture-telnet :program "fixture-dial-pty" :version "synthetic-1" :declared-claims (:serve-fixture)
  :config (:backend :serve :e2e-adapter :fixture-dial-pty :fixture-protocol :telnet
           :fixture-pin "a666da7dc420886ef973d2daac08e64e1d5ce8886b0437c1796c96b4782e8113")
  :plain-title "Synthetic TELNET client" :explain "A scripted client reports its text dimensions over a private connection. It is not a terminal implementation.")
