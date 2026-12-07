(subject :id :inetutils-telnet :program "inetutils-telnet" :version "2.7"
  :config (:backend :serve :e2e-adapter :inetutils-telnet :serve-protocol :telnet
           :listen "tcp:127.0.0.1:10023"
           :client (:program "inetutils-telnet" :file "/nix/store/5jayl13zm9pwq11vg1qhp141yipwa0sx-inetutils-2.7/bin/telnet" :store "/nix/store/5jayl13zm9pwq11vg1qhp141yipwa0sx-inetutils-2.7" :package "inetutils-2.7" :sha256 "d419baabf75a0143697f0adc8fb09ffd93580ffdbfe0831e409036999702dbc3" :arguments ("127.0.0.1" "10023") :environment (("LC_ALL" . "C") ("TERM" . "dumb")) :pty (24 80))
           :handshake (:schema 1 :stimulus "869dc05dd2fe427ba0c36c9a1a45a3a870f2376565a5d64347616b4fb2db636d" :evidence (:negotiated-naws :terminal-type-send-is)
  :exchanges ((:t1 :server #() :client #()) (:t2 :server #(255 253 31) :client #(255 251 31 255 250 31 0 80 0 24 255 240)) (:t3a :server #(255 253 24) :client #(255 251 24)) (:t3b :server #(255 250 24 1 255 240) :client #(255 250 24 0 68 85 77 66 255 240)))
  :events ((:t1) (:t2 (:OPTION :REMOTE 31 :ENABLED) (:SUBNEGOTIATION 31 #(0 80 0 24))) (:t3a (:OPTION :REMOTE 24 :ENABLED)) (:t3b (:SUBNEGOTIATION 24 #(0 68 85 77 66))))
  :geometry (24 80) :terminal-type "DUMB"
  :measured (("h4a-88e3ef13-inetutils-telnet-r1" "043ba192df03ff1dd06ab94cecea608f441ea4fd5fb74055535e47ea6df88ee7" "68b46efcfb3417fb4b361b5e0f338d2030a95fb19e2cebbb26ff382a60e72c19") ("h4a-88e3ef13-inetutils-telnet-r2" "7ba1c545fdd7892d59ea73839cf93b08a7d36efa4b9722a94a47fdebb780a0d9" "152812a2cb365a75b8da78f62bd2320c2376bafeb5da1b8931f4e65a5de3ce31")))
           :witness (:display :stdout :display-limit :fd0-or-tty-indistinguishable :returned-input :cr-lf :local-echo t :timing-mark :will))
  :launch nil :no-probe t
  :plain-title "GNU inetutils 2.7 telnet"
  :explain "The telnet client from GNU inetutils, connecting to the suite's TELNET server over loopback. Only its handshake is recorded: the options it agrees to, the window size and terminal type it reports. It has no screen of its own, so nothing here is a terminal display result."
  :notes "Transport-validation client. Never a reference and never an exemplar. Expectation measured by a diagnostic pilot; not an admission. The display witness cannot tell writes to standard output from writes to standard input or the controlling terminal. Declares no claim: the protocol standard's display behaviours, inherited from the dumb terminal, do not apply to a client with no screen; :serve-protocol names the protocol.")
