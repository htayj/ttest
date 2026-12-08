(subject :id :serve-fixture-telnet :program "fixture-dial-pty" :version "synthetic-1" :declared-claims (:serve-fixture)
  :config (:backend :serve :e2e-adapter :fixture-dial-pty :fixture-protocol :telnet
           :fixture-pin "c480f8576eb1ff0b40014d07831e16aae939e3555bf9b2c365d6be70ebd28e87")
  :plain-title "Synthetic TELNET client" :explain "A scripted client reports its text dimensions over a private connection. It is not a terminal implementation.")
