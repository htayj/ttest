(:pinned
 (
  (".githooks/commit-msg"
   :sha256 "83dda3ff44bf97d3c26f5420f3fe2d95568472c76fd3c01bc7e0b0844ed04fc2"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  (".githooks/pre-commit"
   :sha256 "caf140319907ff89f19495d74b16ffe436cb6922fc2ad1e04a92ebcb75c8857f"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  (".githooks/pre-merge-commit"
   :sha256 "b6a09368d8275076cd2c1be4e7dd2eef9a34611c713f930466cf4c5c7ba4b875"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  (".githooks/pre-push"
   :sha256 "2d3043ed3db435447c6c7cef2aab6e499838c3d31de8df917bcf139248f53ff3"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("bin/ttest"
   :sha256 "f2d045da6754c2b9f10633d2970751f72f1de0f5dc57fb2333f004fa3918ebd1"
   :class :explicit :routes ("serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp"))
  ("flake.lock"
   :sha256 "495c93b6a90b62f0cbbbaed9b21cb5f0e54df217b48bd51717c441ba8d06300b"
   :class :explicit :routes ("c11:ghostty-vt" "c11:tmux-in-xterm" "serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp"))
  ("goldens/vt100-chart/chart.lisp"
   :sha256 "0164f1aef995544000c48e653317405bb3dddb06ff223e9ff22f2c5ec8294c7f"
   :class :explicit :routes ("dump:m4-glyph" "vt100:flat"))
  ("nix/cadr-cell.nix"
   :sha256 "1dcb0cb9558854d2213c7ebd85887697b8c096e5a7d8784f0775ee4979c1ac8a"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("nix/common-term-engine-child.lisp"
   :sha256 "e0f144ccf3b0975df5c2c0dfccdfb942b4b07d52425ae0e1f80f963b774c576e"
   :class :explicit :routes ("engine:driver"))
  ("nix/common-term-launch.sh"
   :sha256 "0767f37f39ca652cac8f0f5aaf20bbaf0826884236f80a3a86b713686e7d67b1"
   :class :explicit :routes ("bitmap-cpu:wrapper"))
  ("nix/common-term-link-dump.lisp"
   :sha256 "6ecbdd271f8f0e0f7fb7c5ba4659a3e8b3a4cbd5e2ba84b3c587ea7361c761e5"
   :class :explicit :routes ("bitmap-cpu:wrapper"))
  ("nix/common-term.nix"
   :sha256 "3727db3c1ecaaeb160d1861f7300e78cb9d88abd2dcf9b334503bb0670c46826"
   :class :explicit :routes ("bitmap-cpu:wrapper"))
  ("nix/e2e-netns.nix"
   :sha256 "ba099ce41f6b6f1926e76fb5c389871f2d99fe3e8f47128f6f922a925dee009c"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("nix/terminal-simulator-flat.shader"
   :sha256 "efedb824247be25c9214af71e99221892d393dfd7f3def61c8c3bba775c5a811"
   :class :explicit :routes ("dump:m4-glyph" "vt100:flat"))
  ("nix/terminal-simulator.nix"
   :sha256 "865606f04b435a14da6f3a1dd808422dfa2acf14215b784e354dd54d5784a7d9"
   :class :explicit :routes ("vt100:flat"))
  ("nix/vt100-text.h"
   :sha256 "3d38ab627634b0fd5345c345ef29d6bdd4fda1cab3a8e386a7d35b77a40ff28a"
   :class :explicit :routes ("vt100:flat"))
  ("scripts/bell-9term.lisp"
   :sha256 "092d0d2fccfe78823c0b70c881a89626693a0331deb69045e6e72b060f274fd8"
   :class :explicit :routes ("bell:9term" "dump:bell-transcript" "dump:bell-typed"))
  ("scripts/bell-acme.lisp"
   :sha256 "d8219ce6eaec0456e47c4b9d782c0c172728a86ac4e5884a1f041661b04a5d58"
   :class :explicit :routes ("bell:acme" "dump:bell-transcript" "dump:bell-typed"))
  ("scripts/bell-devdraw.sh"
   :sha256 "0238856e805cc405cd77d2771e86d2e7facf81749e808ea0876af812915e4f94"
   :class :explicit :routes ("bell:9term" "dump:bell-transcript" "dump:bell-typed"))
  ("scripts/bell-interactive.lisp"
   :sha256 "54229e5b7a268470119aaf41fe29a3a3814d6e58b3d95edc17aea717d2c7c9d4"
   :class :explicit :routes ("bell:9term" "bell:acme" "dump:bell-transcript" "dump:bell-typed"))
  ("scripts/bell-output.lisp"
   :sha256 "84649de00de35a6de3c6c26d9aed7f9fb182114d8e88ae113aec91b213836a09"
   :class :explicit :routes ("bell:9term" "bell:acme" "dump:bell-transcript" "dump:bell-typed"))
  ("scripts/bell-x11-inventory.py"
   :sha256 "6ad3441e57355d7f0a51f87e0c80f3b573058b224f10f4152557afebe960805a"
   :class :explicit :routes ("bell:9term" "bell:acme" "dump:bell-transcript" "dump:bell-typed"))
  ("scripts/cadr-acceptance-launcher.py"
   :sha256 "58d05419303602e2a8cc6936994ac90bec5d08a6fc2f8d7f8c157ecd6a39d30e"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("scripts/cadr-booking.py"
   :sha256 "25cb1e7a42d0588528653d1eb406b60b3aa16241ff41bf8b3bc8b6435d4d5acb"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("scripts/cadr-cell.c"
   :sha256 "62ce9babc1b4401bc234a804834c2bd3aabd324016a160b5f035e1a657c0a8c8"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("scripts/cadr-chaos-gate.py"
   :sha256 "8b9450c2ad7672aedef022dd150589b941765962f415e2d738b24e8f9ead926e"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("scripts/cadr-display.py"
   :sha256 "512d49f3e38c548dc6da3ea248c0747e61ae6f68fe9dcbcaec206855b38e5302"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("scripts/cadr-export.py"
   :sha256 "4b8fb34e47af23459dd2a399ba5c2513771e4c3fce39716c5fba2d885933c8a5"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("scripts/cadr-host-acceptance.py"
   :sha256 "04c74f5e0db4bfa3d4be7208ef5a340786682ca77da05994eb06beed24c752b2"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("scripts/cadr-inputs.py"
   :sha256 "7e78cb4d39cc6ac07db8c9956b73f8b209f90b55b5103ef5a8892aeac676b5a5"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("scripts/cadr-keystrokes.json"
   :sha256 "4ff102456a8edc05df5378cabebc62e3bc26dd60187f25b689c4df659f15d907"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("scripts/cadr-ladder-main.lisp"
   :sha256 "a5913df087e161f154790c3bccf1c275254acfcf029533683aad8ed923ba5cca"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("scripts/cadr-ladder.lisp"
   :sha256 "80a5b121870f226f41eddad517cf31a41b2ba075ae2b0b07d97617764a04dcbb"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("scripts/cadr-policy.py"
   :sha256 "d4e98afde82c9a19b8d789e0f26f5d173e5f2fa04849934b097e43f779fb4655"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("scripts/cadr-vault.py"
   :sha256 "801896cd05d9172a3a9446405e014ab70c979539d5035ace67a58ce6f64d5929"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("scripts/cadr-writers.py"
   :sha256 "2b2790f809be2a896bd4de3d46aa70c96d8eb1e6e88518dc13c4ef408c183085"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("scripts/cadr_route.py"
   :sha256 "3b9188119dca53c8b68e359d7cfbb1907d448da62c741381dbb9334127fb4e63"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("scripts/capture-animation.sh"
   :sha256 "2abfcf39ad08cb94a7224d7592f2a955be18bf645ee2598235402185fb6bbf13"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "foot" "x11:static-union"))
  ("scripts/dev-env"
   :sha256 "007bf52a553d8c6f3b6f20eef4431721779d2a4f449e23259873a75639419917"
   :class :explicit :routes ("serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp"))
  ("scripts/e2e-bus.sh"
   :sha256 "906b6c7538ae6572c11fe9a0866b0306c148c8d207624dd85a83e56b1d1c4089"
   :class :explicit :routes ("bell:9term" "bell:acme" "bitmap-cpu" "c11:tmux-in-xterm" "dump:bell-transcript" "dump:bell-typed" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "vt100:flat" "x11:static-union"))
  ("scripts/e2e-cadr-driver.py"
   :sha256 "c08af1d58e48c804b4e030f3228cfad1645fa573c937447b07018cb3707fd036"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("scripts/e2e-cadr.py"
   :sha256 "32125dde9a2fc129a6d43d7974bd02d21e7ea60d18e358122fc7e8b84e29c808"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("scripts/e2e-child.sh"
   :sha256 "6bfbc6f7d5ec15bf1c3d7b3e061b01e8ecab320566f6b74b9310e71941f0b398"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "foot" "serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp" "vt100:flat" "x11:static-union"))
  ("scripts/e2e-device-view.py"
   :sha256 "ec6dc8a019f46df53fe3f526f426f7295beb18cc6a92eb2f13cbee5a8add365f"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("scripts/e2e-dispatch.py"
   :sha256 "71c3fe9a81ffa23a41a3dab4b253a9498184fe4a4ade2581eeaa5e357f3d35b4"
   :class :explicit :routes ("bell:9term" "bell:acme" "bitmap-cpu" "c11:ghostty-vt" "c11:tmux-in-xterm" "cadr:live_files" "dump:bell-transcript" "dump:bell-typed" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "foot" "medley:route" "serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp" "vt100:flat" "x11:static-union"))
  ("scripts/e2e-display.sh"
   :sha256 "b7fefc8f0968fff30e9794876f460d09e244d7a68f4d70e3465666971f26c4e6"
   :class :explicit :routes ("bell:9term" "bell:acme" "bitmap-cpu" "c11:tmux-in-xterm" "dump:bell-transcript" "dump:bell-typed" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "vt100:flat" "x11:static-union"))
  ("scripts/e2e-ladder-reader.py"
   :sha256 "29806094c89ec9c208cd64e701cb30a0b6f67c1d575f65a403a4b362c6804fae"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("scripts/e2e-legacy.py"
   :sha256 "4dff3c8c821273c79c7bb171e2c5ad0b158d0ec5b656f65d4f83c33ff5b02451"
   :class :c11-legacy-or-cadr-only :routes ("c11:ghostty-vt" "c11:tmux-in-xterm"))
  ("scripts/e2e-mame-route.py"
   :sha256 "914f02d04139f12c9d707f52d3e82ea387f338817c13da7090822f8dbcba2fd9"
   :class :explicit :routes ("mame:firmware-route"))
  ("scripts/e2e-medley-route.py"
   :sha256 "c153d3a40789e752997769d59027fa91615346b9d052128ac750b7243908f99b"
   :class :explicit :routes ("medley:route"))
  ("scripts/e2e-netns.c"
   :sha256 "9e9e292119d1903dc8c87808591713bcbee1beb80e32a82820edf452507b9a58"
   :class :explicit :routes ("cadr:live_files" "medley:route" "serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp"))
  ("scripts/e2e-foot-text.py"
   :sha256 "5088e4e1df2d1ded961718cdc3f5d48537f810dc67784843c2ea719baaad4a99"
   :class :explicit :routes ("dump:m3-static" "foot"))
  ("scripts/e2e-printer.sh"
   :sha256 "014ba14c9c6dda3293cb3989073ef9977dfba77ac8fa883cb2dd99c567c6fb8b"
   :class :explicit :routes ("dump:m3-blink" "dump:m3-static" "dump:m4-glyph")
   :note ":printer-helper digest of the xterm and urxvt adapters (32 dumped policies)")
  ("scripts/e2e-serve-client.py"
   :sha256 "518cd2d1b02cbf94c7220146f5e375d2ae39e8a99c0f00712888d0b8efd9f2a8"
   :class :explicit :routes ("serve-client"))
  ("scripts/e2e-serve.py"
   :sha256 "0b397f5e8568930dcbe8fc603d70d2b9373fbc2bda5eaf0fe01c7ab0ccbdd62e"
   :class :explicit :routes ("serve:supdup.lisp" "serve:telnet.lisp"))
  ("scripts/e2e-shortcut.py"
   :sha256 "f8260e88636a301a13418a762c671a53af239c667debe4802ad5aecbb4888198"
   :class :explicit :routes ("x11:static-union"))
  ("scripts/e2e-supervisor.c"
   :sha256 "f582706ad73372e03086cc881e732c6aac01bffbf9e56fa4b6eb2b73574bd2d7"
   :class :explicit :routes ("bell:9term" "bell:acme" "bitmap-cpu" "c11:ghostty-vt" "c11:tmux-in-xterm" "cadr:live_files" "dump:bell-transcript" "dump:bell-typed" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "foot" "serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp" "vt100:flat" "x11:static-union"))
  ("scripts/e2e-wayland-seat.c"
   :sha256 "0fe51ab96b80860aa392b9f3d6420738e65a0b2711cdfc25379ddd09aa3d020d"
   :class :explicit :routes ("dump:m3-static" "dump:m4-glyph" "foot"))
  ("scripts/e2e-wayland-receiver.c"
   :sha256 "99159fe6ef0cfe1f5dcdbc4ec2f562e8b6418ded95c470204b7b23f4de11f479"
   :class :explicit :routes ("dump:m3-static" "dump:m4-glyph" "foot"))
  ("scripts/e2e-xevent.c"
   :sha256 "c21530adb4bc529d6f62dc61faba947f4b88dff99033a795c4289d8085974e68"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "vt100:flat" "x11:static-union"))
  ("scripts/e2e-xgeometry.c"
   :sha256 "5c9b02214288cc61285bb01348ae7cb839ae3df786da1acca9aca016ec898673"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "vt100:flat" "x11:static-union"))
  ("scripts/e2e-xinput.c"
   :sha256 "f45419fe780adc17b806bfe59deb82bd53ea86f745f066130e24aba4f5cb8bb2"
   :class :explicit :routes ("bell:9term" "bell:acme" "bitmap-cpu" "dump:bell-transcript" "dump:bell-typed" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "vt100:flat" "x11:static-union"))
  ("scripts/e2e-xrecord.c"
   :sha256 "6e5e3c6ef43e67b4bdffe91234e82ae001007c2f2f57a0838842f320e0055ffc"
   :class :explicit :routes ("bell:9term" "bell:acme" "bitmap-cpu" "dump:bell-transcript" "dump:bell-typed" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "vt100:flat" "x11:static-union"))
  ("scripts/e2e-xres.c"
   :sha256 "7101a5b0e50bf49001512dfe8b17422cd2007474787b0d1131c2f48742b9394f"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-static"))
  ("scripts/legacy-selected.lisp"
   :sha256 "6fc0ab9f1929f2a30d60b608c5f51571c5d593a85f058bb717c1c6d51c2bcab4"
   :class :c11-legacy-or-cadr-only :routes ("c11:ghostty-vt" "c11:tmux-in-xterm"))
  ("scripts/mame-firmware-capture.py"
   :sha256 "b38c26f25626be4532e78f603ff1d8a2c77b423963f777919b54415c17fee524"
   :class :explicit :routes ("mame:firmware-route"))
  ("scripts/mame-firmware-coverage.py"
   :sha256 "57401702e33d9ef3f7dda25b467c431e14533c71a4311c9cdba27989684cd4d1"
   :class :explicit :routes ("mame:firmware-route"))
  ("scripts/mame-firmware-screen.lua"
   :sha256 "1c1101c8e0a3397d01462859fdde2bb9099658146920cdabc01568d18873e0c9"
   :class :explicit :routes ("mame:firmware-route"))
  ("scripts/private-values-guard.py"
   :sha256 "ba7b64d9d232c6906386d4a7baa1b2256a95acdaa51004a2c707a797fe940fc0"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("scripts/private_tokens.py"
   :sha256 "282ec12c154e19ffaa10e59832761a649096b3bf1149af1050157c9723037e3f"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("scripts/rosters/wave13/mc-booking.org"
   :sha256 "764bf77cfab92af88fc7fc071936a06653cef529d486fb92e67f09c5b4736fa1"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("scripts/xkb/keymap/extended-keys.xkb"
   :sha256 "b9978e525945e353f219691820a7ba27165569a6d2e60e8a28d8d6130fc1f386"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "vt100:flat" "x11:static-union"))
  ("scripts/xkb/keymap/hyper-meta.xkb"
   :sha256 "9d1781a2df77f7c92ce5a0f4e586e37eab0784abff22028b3834f4d99fe49111"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "vt100:flat" "x11:static-union"))
  ("scripts/xkb/keymap/second-group.xkb"
   :sha256 "7741e02d062fbfb3fc5cd6109d897b75726d9abd9c305997eff38f78f0807fe9"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "vt100:flat" "x11:static-union"))
  ("scripts/xkb/symbols/ttest"
   :sha256 "f024dfc681cf14c86ab3935c58201f1765335c373df9420ddada500749a9ce99"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "foot" "vt100:flat" "x11:static-union"))
  ("src/bell-observation.lisp"
   :sha256 "01e79b1925c24df1ba37ddfc0962f5e9f026dd23f350dd10eaa15ded275a59fe"
   :class :explicit :routes ("bell:9term" "bell:acme" "dump:bell-transcript" "dump:bell-typed"))
  ("src/catalog.lisp"
   :sha256 "5c287fb7647f9999ee4fe4b779c1e340c7fe591c5e565c73eba40a818b4ab94e"
   :class :explicit :routes ("serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp"))
  ("src/cli.lisp"
   :sha256 "67a42f65128fd0a77e05eccf376c640a0c7cb8bb181cfedd5537cf22b58fc0b1"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "foot" "serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp" "tmux" "vt100:flat" "x11:static-union"))
  ("src/common-term-engine.lisp"
   :sha256 "a8f87ddc126d6c3176a07cbdc04a795a01cdb56385011ad42ab43fd2c9b2679b"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-static"))
  ("src/control.lisp"
   :sha256 "dc57c2cd5f3dd021481e6f2de61b1a1cb654a36e612108cfaf96ff44a1525c74"
   :class :explicit :routes ("bell:9term" "bell:acme" "bitmap-cpu" "dump:bell-transcript" "dump:bell-typed" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "foot" "serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp" "vt100:flat" "x11:static-union"))
  ("src/e2e/adapter.lisp"
   :sha256 "079a30236faec20bb1e1575502ac37dd79774767476f19054a2e20390930a451"
   :class :explicit :routes ("bell:9term" "bell:acme" "bitmap-cpu" "dump:bell-transcript" "dump:bell-typed" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "foot" "serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp" "vt100:flat" "x11:static-union"))
  ("src/e2e/adapters/acme-win.lisp"
   :sha256 "d694a10ed3a7e617796efb3bd371bdd173d63dbab6ceed6590bb32a9199bc2a1"
   :class :explicit :routes ("bell:acme" "dump:bell-transcript" "dump:bell-typed"))
  ("src/e2e/adapters/alacritty.lisp"
   :sha256 "7d455fbdaff85ce606944fadfaba79e3b973c09a113776c528670191191d3c9f"
   :class :explicit :routes ("dump:m3-static" "dump:m4-glyph"))
  ("src/e2e/adapters/common-term.lisp"
   :sha256 "42c60d834e41806e42467da7e5f64d9b7e6dcf5f956330fa96fe1f1c2d9f921e"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-static"))
  ("src/e2e/adapters/contour.lisp"
   :sha256 "1ca9d7b2740f06be453709bd5b5aba1b1009f8d0c04097edc3a01bc96fb29bca"
   :class :explicit :routes ("dump:m3-static"))
  ("src/e2e/adapters/foot.lisp"
   :sha256 "f8cc93fd8c71c5970142ff0fc10019773aebb850f2e74a5e8c8fa131e74c92b0"
   :class :explicit :routes ("dump:m3-static" "dump:m4-glyph" "foot"))
  ("src/e2e/adapters/ghostty.lisp"
   :sha256 "07a4b1efd7e9b81e2a76007aad570cc2308b35a4f7e4fcfec16725d8f4af1247"
   :class :explicit :routes ("dump:m3-static" "dump:m4-glyph"))
  ("src/e2e/adapters/kitty.lisp"
   :sha256 "466db9aaa76dbefb5345601539132ed4388be09b3d4d9a95772d8d5ac9edf827"
   :class :explicit :routes ("dump:m3-static" "dump:m4-glyph"))
  ("src/e2e/adapters/mame.lisp"
   :sha256 "fa552fbd76a491553f3edaa9016bb0621a378008b5276e2869cb817e9b1cee5a"
   :class :explicit :routes ("mame:firmware-route"))
  ("src/e2e/adapters/medley.lisp"
   :sha256 "f500cce2612a30e375228e46d36dbea1713a8d5e9a83ff837e49fa938a3abfe7"
   :class :explicit :routes ("medley:route"))
  ("src/e2e/adapters/plan9port-9term.lisp"
   :sha256 "be3e7eb2609288596a3db3f70e7aaa64851c9d9721d4921283823528d81f773c"
   :class :explicit :routes ("bell:9term" "bell:acme" "dump:bell-transcript" "dump:bell-typed"))
  ("src/e2e/adapters/rio.lisp"
   :sha256 "c86542bba1ee8b58b564d37847036b6b4547aa16350c2d1c7d0da6c47d2a459e"
   :class :explicit :routes ("dump:m3-static"))
  ("src/e2e/adapters/st.lisp"
   :sha256 "1bd6e815306a82a610540794b49d41f086b306b0bd2510a799d38298f7b646b5"
   :class :explicit :routes ("dump:m3-static" "dump:m4-glyph"))
  ("src/e2e/adapters/tmux.lisp"
   :sha256 "c73ab044c11d7f7f84e278c99d07e4497dffdb38f2b2b1cca7521bae9ba029d1"
   :class :explicit :routes ("tmux"))
  ("src/e2e/adapters/urxvt-attributes.pl"
   :sha256 "81a820aa6142402da8095aea3bf47aec13b06741d2a568c26b77a46d7b22bd9a"
   :class :explicit :routes ("dump:m3-static" "dump:m4-glyph"))
  ("src/e2e/adapters/urxvt.lisp"
   :sha256 "110cd93e89a291398070ed04ae4830532a40cdef309a9919f1163ebc891f9983"
   :class :explicit :routes ("dump:m3-static" "dump:m4-glyph"))
  ("src/e2e/adapters/vt100.lisp"
   :sha256 "85c1ee24101e91a6a99b8b2abb7ba0f0483aa9351fb3c8b4e62db56b82e36985"
   :class :explicit :routes ("dump:m4-glyph" "vt100:flat"))
  ("src/e2e/adapters/wezterm.lisp"
   :sha256 "f063c7ad9b5d793e1e0e0a01ed7c1db2f96fdbbc0bb0aeca7900ad664f84d803"
   :class :explicit :routes ("dump:m3-static" "dump:m4-glyph"))
  ("src/e2e/adapters/xterm.lisp"
   :sha256 "d9566e7934120b67d06c4e73b6d7537b17b160aaa114a3f52133a518dcd7a91c"
   :class :explicit :routes ("bell:9term" "bell:acme" "bitmap-cpu" "dump:bell-transcript" "dump:bell-typed" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp" "tmux" "vt100:flat" "x11:static-union"))
  ("src/e2e/bell-admission.lisp"
   :sha256 "60f8e7a1ffc68b9e465df4557233a70f0c853122c7cd8ab7b974e3cd9023bae0"
   :class :explicit :routes ("bell:9term" "bell:acme" "dump:bell-transcript" "dump:bell-typed"))
  ("src/e2e/bell-alert.lisp"
   :sha256 "ed26ec0d7548b03cac216afc58a39e6522c04d31eadc16cabf00d9080036560c"
   :class :explicit :routes ("bell:9term" "bell:acme" "dump:bell-transcript" "dump:bell-typed"))
  ("src/e2e/bell-fixture.lisp"
   :sha256 "d5885def1b607aacac908d94ff962c79189294bf13b10a240e28b5a9a39966f4"
   :class :explicit :routes ("bell:9term" "bell:acme" "dump:bell-transcript" "dump:bell-typed"))
  ("src/e2e/bell-hold.lisp"
   :sha256 "29e85d16e8d134b330b453f07a7493a78fd7d3fa015cd5f9c160322608d809f0"
   :class :explicit :routes ("bell:9term" "bell:acme" "dump:bell-transcript" "dump:bell-typed"))
  ("src/e2e/bell-input.lisp"
   :sha256 "508e44b0885ab285154e3a36427ff0b96121bb7eee64c272a625122c8d3050b6"
   :class :explicit :routes ("bell:9term" "bell:acme" "dump:bell-transcript" "dump:bell-typed"))
  ("src/e2e/bell-layout.lisp"
   :sha256 "b7ac0502a3de2b7d15e16e3296d975ac1a9b545e72a5b80b252aa01be51903d5"
   :class :explicit :routes ("bell:9term" "bell:acme" "dump:bell-transcript" "dump:bell-typed"))
  ("src/e2e/bitmap-cpu.lisp"
   :sha256 "eb48edc9ccf19e5d8e45aa7f1f4ecf4b3c17ed983f454a965d9b3aebea85c397"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-static"))
  ("src/e2e/chat-admission.lisp"
   :sha256 "64f86f0ca2eb307bce822d93abb0c14a5a20f88846604be5cb8a07ce32b14bed"
   :class :explicit :routes ("medley:route"))
  ("src/e2e/display.lisp"
   :sha256 "17a444d6705eed6f1804d62063be95e3a98a534194adaac90a642cd3880c3d69"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "foot" "serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp" "tmux" "vt100:flat" "x11:static-union"))
  ("src/e2e/firmware-admission.lisp"
   :sha256 "46d0ab6baf4656fe19a47be1bcdefaebaa21492b649e176212b97fb48dd30e57"
   :class :explicit :routes ("mame:firmware-route"))
  ("src/e2e/alacritty-grid.lisp"
   :sha256 "55222221b1c2386f2efffcb966ad62276df81641494047e161df8de458edb6f3"
   :class :explicit :routes ("dump:m3-static" "dump:m4-glyph"))
  ("src/e2e/harness.lisp"
   :sha256 "ddbc18772ff0db1b45045a113c16415c330fed66d23b1e37a37a0880315b1c56"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "foot" "serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp" "tmux" "vt100:flat" "x11:static-union"))
  ("src/e2e/keyboard.lisp"
   :sha256 "9b86bed2164e001be2e751fbdabdbae4d6fd474a0c2104c56bd0b06dc3fffcd0"
   :class :explicit :routes ("serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp" "x11:static-union"))
  ("src/e2e/preflight.lisp"
   :sha256 "33d71692f44daf7bfa58aea2bf96fc7fe586238004c2388efcfb3f5f1e5dc75c"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "foot" "serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp" "tmux" "vt100:flat" "x11:static-union"))
  ("src/e2e/protocol.lisp"
   :sha256 "1f2c95d31979426730166616bc51ced8eef629a836c7163bc1f761618ea3cbee"
   :class :explicit :routes ("bell:9term" "bell:acme" "bitmap-cpu" "dump:bell-transcript" "dump:bell-typed" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "foot" "serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp" "vt100:flat" "x11:static-union"))
  ("src/e2e/serve-admission.lisp"
   :sha256 "0eebaac4f0804daa417c54e59fb7993b12d6444396eae60f90744271d1943ad0"
   :class :explicit :routes ("serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp"))
  ("src/e2e/wayland.lisp"
   :sha256 "7f863839485008043837f17bf596a4e430346a0fcff414ec05b0ab060214003e"
   :class :explicit :routes ("dump:m3-static" "dump:m4-glyph" "foot"))
  ("src/e2e/x11-input.lisp"
   :sha256 "ebcc234a27c3fe0f91f48162db2eb3bea9bf04e1e586c70adc1cf369d1070265"
   :class :explicit :routes ("bell:9term" "bell:acme" "bitmap-cpu" "dump:bell-transcript" "dump:bell-typed" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "vt100:flat" "x11:static-union"))
  ("src/encoding.lisp"
   :sha256 "5cfb0d4c9c4d7473708d733ec0cf8781a88478f1b7a03a154a255d0ab175d225"
   :class :explicit :routes ("bell:9term" "bell:acme" "dump:bell-transcript" "dump:bell-typed" "serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp"))
  ("src/framing.lisp"
   :sha256 "3abfc454897d9f14c35889adeed9b3595756644c452470fe679c5db8db276eba"
   :class :explicit :routes ("serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp"))
  ("src/graph.lisp"
   :sha256 "18ea9d7ce2b7a3414db5ea5f6b10f5671826dd31c703488d395e8357c4084e94"
   :class :explicit :routes ("serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp"))
  ("src/input.lisp"
   :sha256 "5f33ebe7305343e51d40098abdc08404bd18b183535bacbe8217fd67e7cb127d"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-static"))
  ("src/link-readback.lisp"
   :sha256 "a837fafa7ae75249d03ce80812887f8a14824ce0988b464ae21a0939468268d6"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "x11:static-union"))
  ("src/cursor-readback.lisp"
   :sha256 "5b3d64ea390edd75660f661bfcb8d10d0636d54b40afccd2d080246374bcb2fa"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-static" "foot" "vt100:flat" "x11:static-union"))
  ("src/xterm-print.lisp"
   :sha256 "9d8fad7673a6fe8693a69dd91bf42fd3142594c5f66a468ee31fdfeba586da60"
   :class :explicit :routes ("dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "x11:static-union"))
  ("src/native-sgr.lisp"
   :sha256 "d57244e4b9eed95f5377e452f71f88ea651ae901812adc6dc4720faf6661ab3f"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-static" "dump:m4-glyph" "foot" "x11:static-union"))
  ("src/style-chart.lisp"
   :sha256 "0b31638523b512374dafdff94bbd84f231b2421e7d422a1294fd6a57ff6bf764"
   :class :explicit :routes ("dump:m3-static" "foot" "x11:static-union"))
  ("src/pixels.lisp"
   :sha256 "6275bb832ee50c4dd1c6a200e8ab4c6a41348ee460536f9a78f01e51aa3bc0cb"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-static" "serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp"))
  ("src/reader.lisp"
   :sha256 "a7e70a3cc23e98b5efb1522e8570d6d08a8f2995e5f8b976e591402acab1e367"
   :class :explicit :routes ("serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp"))
  ("src/results.lisp"
   :sha256 "f35c94165d7f9bb999e0251500fede72d1f8eaed6957ca24745193465d2e5092"
   :class :explicit :routes ("serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp"))
  ("src/rgb-placement.lisp"
   :sha256 "e0b56af05463e1c7f040de020b50bb08cdac058148ebce82ae27976ac2700c9e"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-static"))
  ("src/runner.lisp"
   :sha256 "8bc0a70c020efd559f6feaea18845ff463967da0ff283a3f464e419233d9e33c"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-static" "serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp"))
  ("src/serve.lisp"
   :sha256 "de00ca85cd2cdb612d12bf7772d541a3a48d928dc5b05d4bade7621e00cf19b6"
   :class :explicit :routes ("serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp"))
  ("src/session.lisp"
   :sha256 "31d179172cab832be5ad8cf74e58073a1ab6566890cfd1d4c1292c8e3ec5d29d"
   :class :explicit :routes ("bell:9term" "bell:acme" "dump:bell-transcript" "dump:bell-typed" "serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp"))
  ("src/supdup.lisp"
   :sha256 "bbcd4e0c794a95a5c4393f3df32aa6d05ab5fbb19e13d94f49ebe50850c7631a"
   :class :explicit :routes ("serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp"))
  ("src/telnet.lisp"
   :sha256 "2effda5246688f51ae10cd9abdf289f9c7384349b9c17f47a203ed5cfd0463ff"
   :class :explicit :routes ("serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp"))
  ("src/terminal-adapters.lisp"
   :sha256 "310b689cb4cbb5954922f53fdc591fb247bf4697be3ec147394a0fde3edbeaf8"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "foot" "tmux" "vt100:flat" "x11:static-union"))
  ("src/tmux-pane.lisp"
   :sha256 "516b634f81f7c550d1ccaece2c1a9129515daf55b579a158227e3f6829fe13f4"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-static" "dump:m4-glyph" "tmux" "x11:static-union"))
  ("src/transport.lisp"
   :sha256 "5b201e03b5544854a4aef1bad00b76de4768fe640a3cdcf400d61c3f8c442ac4"
   :class :explicit :routes ("bell:9term" "bell:acme" "dump:bell-transcript" "dump:bell-typed" "serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp"))
  ("src/vt100-chart.lisp"
   :sha256 "8a8cb09c717cf8638fedcce9a2a6e832fd6f37ad819f13eb5cedb72999f4f818"
   :class :explicit :routes ("dump:m4-glyph" "vt100:flat"))
  ("subjects/ghostty-vt.lisp"
   :sha256 "abc2590d5551876b928bbf9617b59eb558af0982bd50a3856cce0f3229bf6514"
   :class :c11-legacy-or-cadr-only :routes ("c11:ghostty-vt"))
  ("subjects/tmux-in-xterm.conf"
   :sha256 "73f486666d0bf4da3a6d44447ee9f5c7a247cecda619489d28ee0d07a650b9b7"
   :class :explicit :routes ("c11:tmux-in-xterm" "tmux"))
  ("subjects/tmux-in-xterm.lisp"
   :sha256 "ca92bec78f90249d7a7e839bb0b558554cb1d483625d8d66a76ac24562549fd2"
   :class :explicit :routes ("c11:tmux-in-xterm" "tmux"))
  ("subjects/xterm-102.lisp"
   :sha256 "e7d056c66d10fb5e4f9bc149ff2932def12a7f2d9f5c987150d62316965a7e48"
   :class :explicit :routes ("c11:tmux-in-xterm" "tmux"))
  ("tests/cadr-admission.py"
   :sha256 "078e3c40f4cf84c8b3ba1dccd64f4eaf6ac8c4c37c5be4e2fced586bfce9525e"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("tests/cadr-booking.py"
   :sha256 "779bf68b2e6110203b74d9917d2aa9ec335ae1aa21c30a9f1480f2faa35d4c13"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("tests/cadr-canary-emitter.lisp"
   :sha256 "675de111205a1d7f2f7e6814bf1b61c24168a5f71c96f61e0c92fd5712f4eeaa"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("tests/cadr-canary-generation.py"
   :sha256 "9d5e275985254b8e38a224a05241b909d964724fbb8075c5a7a4189546399965"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("tests/cadr-canary-interrupt.py"
   :sha256 "0cc083acaa03767aa86c706f90769d3d7ae1252f0a1c1d45c2facfb6e5a66b6c"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("tests/cadr-canary-main.lisp"
   :sha256 "a988f5ecfc585cd6ec1c7df23863d6c7c5896c177758136d2121fe4ac3a21876"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("tests/cadr-cell-lease.py"
   :sha256 "af605b7040fa42b1475bb28268504a62139d9f7080390bc388a623946a81d6f9"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("tests/cadr-cell-surrogate.c"
   :sha256 "9b23fa52a25ee7c7e2a22c97e0ebbb00f84fd14ecaf5178e6752585807950139"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("tests/cadr-gate.py"
   :sha256 "7607af54644ad8e037c636304b950f43f0b8052ee58e0e437e4a57fd9db4c864"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("tests/cadr-ladder-client.lisp"
   :sha256 "a3eba0070ca767c47b9de1730429b62feb1950307eb216cd1568b71fdf3abeec"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("tests/cadr-ladder-core.nix"
   :sha256 "c6e9265e64d8ffdfc982a6953e976cd0c978a37392e279a282aeabaf4bbc5bea"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("tests/cadr-ladder-lease.py"
   :sha256 "13d6044f8bb0867df91cc1d694403234a7a9191e94032c49d443c01be9071953"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("tests/cadr-ladder-usim.lisp"
   :sha256 "d9b79da38776630a3c8604251718ca889f245f10bafa0fedd5965c6499805950"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("tests/cadr-mc5-lease.py"
   :sha256 "4d152d6505fdf6a98f69a06fbd86b5a6d30b8bac95dbfb0257a28ae604c791f1"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("tests/cadr-mc5-x.py"
   :sha256 "61a4c5177814cad1d9dbc47a4e7876faf356bb8b3ad6dc21a3de9410545bdc9a"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("tests/cadr-mc5.py"
   :sha256 "a81e7e5f91580a8f31ca48bf82f9c3353a6bf14a99df5d498b853e37fb0b4890"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("tests/cadr-offline.py"
   :sha256 "4ad15f6af07f59faffba7d89f128ce7bbce2407db735b72816892a08f727217a"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("tests/cadr-usim-main.lisp"
   :sha256 "e91f2b9f74cb0079f792c9a12ad4955c9c78b0f6a000692646d4be04d49c8811"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("tests/cadr-usim-surrogate.c"
   :sha256 "6caa0b763e5a320898d03f58070226a81282a1344460aae05d38ae7ed124ee61"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("tests/cadr-usim-surrogate.lisp"
   :sha256 "1c830562e8875f8c55ef80a1d6fe4dc9b6cbd080eda162a8adce3ca3b4452a78"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("tests/cadr-vault-canary.py"
   :sha256 "b73ab61b3ef1db4303b88dad3304bfb213fbff81ad2cbbcf3835304501e39bd9"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("tests/cadr-x-surrogate.py"
   :sha256 "bee9df6eeab4146f914515f95b86ee4e708f11832444af284f5c194d762152fd"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("tests/fixtures/serve/catalog/standards/index.lisp"
   :sha256 "b4cc1475896d8688ccf3f0698fce80c93a1e88e38108b8646e099bfd13edad4b"
   :class :explicit :routes ("serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp"))
  ("tests/fixtures/serve/catalog/standards/serve-fixture/behaviours/size.lisp"
   :sha256 "9bd4d7ef96f42382a571c6d73e78d60d423d0d2a204ab703729bf227fa3cd6d9"
   :class :explicit :routes ("serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp"))
  ("tests/fixtures/serve/catalog/standards/sources.lisp"
   :sha256 "6348e33da033f8667ea91c23bc7a2bfa152e5e357e46487e0013d2a91106ec9f"
   :class :explicit :routes ("serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp"))
  ("tests/fixtures/serve/catalog/subjects/serve-fixture-supdup.lisp"
   :sha256 "efa7fe6e917aa45564ace2238b49cc0b4cf7a05379c033e3f56dcdb8aaba8d99"
   :class :explicit :routes ("serve:fixture-subjects"))
  ("tests/fixtures/serve/catalog/subjects/serve-fixture-telnet.lisp"
   :sha256 "338efd32a4233e0205a4ccf5c1d835fe8435961727e8a44875b125fed51d499c"
   :class :explicit :routes ("serve:fixture-subjects"))
  ("tests/fixtures/serve/supdup.lisp"
   :sha256 "e61babc77a3a7498465a62ecf18b18385be12a5140edf1a308adacac3634243c"
   :class :explicit :routes ("serve:supdup.lisp"))
  ("tests/fixtures/serve/telnet.lisp"
   :sha256 "a666da7dc420886ef973d2daac08e64e1d5ce8886b0437c1796c96b4782e8113"
   :class :explicit :routes ("serve:telnet.lisp"))
  ("tests/private-values-guard.py"
   :sha256 "261c417a4eed2f5f3437ad4b53795bec7c913e35b855d6107385fc17b1f817d4"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("tests/script-harnesses.sh"
   :sha256 "c1f00dc1950184098362343912b4377634ee8c1b79e12607df28c622fecf602d"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("tests/serve-peer.py"
   :sha256 "c8f64eca5861d41ca010227e175718710025263ef4880fbaf8507e05d2296834"
   :class :explicit :routes ("serve:supdup.lisp" "serve:telnet.lisp"))
  ("ttest.asd"
   :sha256 "a5f2349f7bd67e088d10c6aed58d1ae1219c07de69b15ac12b8bbc7f3c55c9af"
   :class :explicit :routes ("c11:ghostty-vt" "c11:tmux-in-xterm" "cadr:live_files" "serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp")))
 :not-pinned
 (
  ("flake.nix"
   "Its digest invalidates the bitmap/CPU Nix output lookup cache; the policy pins the resolved program, not this digest.")
  ("scripts/check-common-term-pin.sh"
   "Its digest invalidates the bitmap/CPU Nix output lookup cache; the digest itself is not recorded.")
  ("scripts/evidence-baseline.json"
   "Passed to the storage inventory as its comparison baseline, not recorded in a policy or run.")
  ("scripts/evidence-inventory.py"
   "Invoked by the CLI for storage admission, not pinned by the resulting measurements.")
  ("scripts/evidence.py"
   "Invoked by the results reader to check materialization; its digest is not recorded.")
  ("scripts/run-xterm.sh"
   "Shown as a usage example in the generated report, not read to build a policy.")
  ("src/pages-budget.txt"
   "Read for numeric evidence storage and site budget limits, not fingerprinted.")
  ("subjects/common-term/reviewed-pairs.lisp"
   "Supplies reviewed pair records; admission compares the lock and completion digests, not the review file digest.")
  ("subjects/versions.lisp"
   "Loaded for catalog version labels, not included in the acquisition catalog pins.")))
