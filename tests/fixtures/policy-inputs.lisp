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
   :sha256 "7744007da0c16da725a1bd087f8aa9dd9c413de1e4dd02bbd4b3d240c4bfd4b9"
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
   :sha256 "cf54cbce2392b0d5fb1bf2d66154184dbeaa646653599b2e3743d025b355eb06"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "x11:static-union"))
  ("scripts/dev-env"
   :sha256 "5890b081c21ebbe32b7565ff0bc9678497b129c71c8eebfe24ea2b5706a9a951"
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
   :sha256 "be277f8adec37ab586c22fed77835d83baf0ec86faf040e09e85a074c3a314a1"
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
  ("scripts/e2e-supervisor.c"
   :sha256 "f582706ad73372e03086cc881e732c6aac01bffbf9e56fa4b6eb2b73574bd2d7"
   :class :explicit :routes ("bell:9term" "bell:acme" "bitmap-cpu" "c11:ghostty-vt" "c11:tmux-in-xterm" "cadr:live_files" "dump:bell-transcript" "dump:bell-typed" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "foot" "serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp" "vt100:flat" "x11:static-union"))
  ("scripts/e2e-wayland-receiver.c"
   :sha256 "758ee7c98d2c08c54cb497a909b454e76781f46b46055755366bb127a76700eb"
   :class :explicit :routes ("dump:m3-static" "dump:m4-glyph" "foot"))
  ("scripts/e2e-xevent.c"
   :sha256 "c21530adb4bc529d6f62dc61faba947f4b88dff99033a795c4289d8085974e68"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "vt100:flat" "x11:static-union"))
  ("scripts/e2e-xgeometry.c"
   :sha256 "5c9b02214288cc61285bb01348ae7cb839ae3df786da1acca9aca016ec898673"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "vt100:flat" "x11:static-union"))
  ("scripts/e2e-xinput.c"
   :sha256 "f9a213fd9c4dae5ab4fa9bfd01005f4fd8a91e23515517533b7c096d78b2e50b"
   :class :explicit :routes ("bell:9term" "bell:acme" "bitmap-cpu" "dump:bell-transcript" "dump:bell-typed" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "vt100:flat" "x11:static-union"))
  ("scripts/e2e-xrecord.c"
   :sha256 "b990bed31169d88b71e3e6f0e2306809dc382a0db01dbda2e3e2b551b4f34026"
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
  ("scripts/xkb/keymap/hyper-meta.xkb"
   :sha256 "9d1781a2df77f7c92ce5a0f4e586e37eab0784abff22028b3834f4d99fe49111"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "vt100:flat" "x11:static-union"))
  ("scripts/xkb/keymap/second-group.xkb"
   :sha256 "ddd7693112477139c579567c13ef51b8ed21bd11c71d6e4ffa79da42e8a8f3c7"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "vt100:flat" "x11:static-union"))
  ("scripts/xkb/symbols/ttest"
   :sha256 "ef1dfd3c4c7dc9e9a725b3b682269243a363c8c478a453d3e7f4d42a565e53fd"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "vt100:flat" "x11:static-union"))
  ("src/bell-observation.lisp"
   :sha256 "01e79b1925c24df1ba37ddfc0962f5e9f026dd23f350dd10eaa15ded275a59fe"
   :class :explicit :routes ("bell:9term" "bell:acme" "dump:bell-transcript" "dump:bell-typed"))
  ("src/catalog.lisp"
   :sha256 "4fe6209ca2c916f01f6148a7fda1b2f6526394cc66b6e09aac68acc201c955d0"
   :class :explicit :routes ("serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp"))
  ("src/cli.lisp"
   :sha256 "2bd156a392fddaf6015bc535b8aaf32d03b36ff006d04bc0a20d704d3452ef54"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "foot" "serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp" "vt100:flat" "x11:static-union"))
  ("src/common-term-engine.lisp"
   :sha256 "a8f87ddc126d6c3176a07cbdc04a795a01cdb56385011ad42ab43fd2c9b2679b"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-static"))
  ("src/control.lisp"
   :sha256 "5609c12e1949120e4c9ac216b7a7725ad67c72c5e312fe5ef3c50c38d663b3d5"
   :class :explicit :routes ("bell:9term" "bell:acme" "bitmap-cpu" "dump:bell-transcript" "dump:bell-typed" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "foot" "serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp" "vt100:flat" "x11:static-union"))
  ("src/e2e/adapter.lisp"
   :sha256 "e98c062c7d6bdafbc3f73670e7b27819bb8898f4e01e195353dbc02790c61136"
   :class :explicit :routes ("bell:9term" "bell:acme" "bitmap-cpu" "dump:bell-transcript" "dump:bell-typed" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "foot" "serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp" "vt100:flat" "x11:static-union"))
  ("src/e2e/adapters/acme-win.lisp"
   :sha256 "d694a10ed3a7e617796efb3bd371bdd173d63dbab6ceed6590bb32a9199bc2a1"
   :class :explicit :routes ("bell:acme" "dump:bell-transcript" "dump:bell-typed"))
  ("src/e2e/adapters/alacritty.lisp"
   :sha256 "c2f2a9c8de56d00b092885a539f7a6001c9125cb5f33d22416139fa15ad3224d"
   :class :explicit :routes ("dump:m3-static" "dump:m4-glyph"))
  ("src/e2e/adapters/common-term.lisp"
   :sha256 "561f5304523a271e6fffe587acc5212c38b5bdf38b7fb7e98bba2a79dadb3a06"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-static"))
  ("src/e2e/adapters/contour.lisp"
   :sha256 "71e9e2774257ae59637f101d02b28b40d85e031a065730387a96405e229a63c0"
   :class :explicit :routes ("dump:m3-static"))
  ("src/e2e/adapters/foot.lisp"
   :sha256 "7be7d5ae0e7afb0318b5703fbbc37b5693941b9d53e6a2e5b43d1b464c9c843e"
   :class :explicit :routes ("dump:m3-static" "dump:m4-glyph" "foot"))
  ("src/e2e/adapters/ghostty.lisp"
   :sha256 "83104be29110a310ec2bd2a9a92336479aa4b1be5ae1a8c8d5fd911d5d36735c"
   :class :explicit :routes ("dump:m3-static" "dump:m4-glyph"))
  ("src/e2e/adapters/kitty.lisp"
   :sha256 "4f414c25706d50d04309cac1167d1cf8c5d8e6d9b750b1329ef8fcd5d0afddaa"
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
   :sha256 "6555fae1500ad7bf9307516d39851c0fb754e4c66449edca35ecdbdcb9019a7b"
   :class :explicit :routes ("dump:m3-static"))
  ("src/e2e/adapters/st.lisp"
   :sha256 "1bd6e815306a82a610540794b49d41f086b306b0bd2510a799d38298f7b646b5"
   :class :explicit :routes ("dump:m3-static" "dump:m4-glyph"))
  ("src/e2e/adapters/urxvt.lisp"
   :sha256 "0d5cbcc129eae1265df8e39fc58c86c217da480015f57f8fa5d2e740d36d8645"
   :class :explicit :routes ("dump:m3-static" "dump:m4-glyph"))
  ("src/e2e/adapters/vt100.lisp"
   :sha256 "3ff53dacedaf70094cd24de0268f4f84ec80e7c1e183f32c1940a112e7b8a460"
   :class :explicit :routes ("dump:m4-glyph" "vt100:flat"))
  ("src/e2e/adapters/wezterm.lisp"
   :sha256 "c0f3a469564e9f561395fcc8fef8abea8235da0d8391b0989705937251c8e604"
   :class :explicit :routes ("dump:m3-static" "dump:m4-glyph"))
  ("src/e2e/adapters/xterm.lisp"
   :sha256 "17810e05959c05aa3d7ffefaf034fda7efe90f2b125178f3ad3d4c0d973a8bcb"
   :class :explicit :routes ("bell:9term" "bell:acme" "bitmap-cpu" "dump:bell-transcript" "dump:bell-typed" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp" "vt100:flat" "x11:static-union"))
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
   :sha256 "bb4606452c3f9ec1828565138616564316a2d100eafb034322a24298ab4262fb"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-static"))
  ("src/e2e/chat-admission.lisp"
   :sha256 "64f86f0ca2eb307bce822d93abb0c14a5a20f88846604be5cb8a07ce32b14bed"
   :class :explicit :routes ("medley:route"))
  ("src/e2e/display.lisp"
   :sha256 "eed047383608c9de7ecd92c0efcca9ec4c85764a005c06b98a8e53f7367e20e9"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "foot" "serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp" "vt100:flat" "x11:static-union"))
  ("src/e2e/firmware-admission.lisp"
   :sha256 "46d0ab6baf4656fe19a47be1bcdefaebaa21492b649e176212b97fb48dd30e57"
   :class :explicit :routes ("mame:firmware-route"))
  ("src/e2e/harness.lisp"
   :sha256 "be762c276f1de69031683d852f17e26aa6ac040042f23a89b24c89913d0f853e"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "foot" "serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp" "vt100:flat" "x11:static-union"))
  ("src/e2e/keyboard.lisp"
   :sha256 "e876ed9635dc6793e9952edcc5f34fb16fbd4931463e81b1b55deb7ad24ca348"
   :class :explicit :routes ("serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp"))
  ("src/e2e/preflight.lisp"
   :sha256 "36d92df93702ab1e8c61a01042768334e47346cc51d7fa92cd688c755eeb3519"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "foot" "serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp" "vt100:flat" "x11:static-union"))
  ("src/e2e/protocol.lisp"
   :sha256 "cd78cce0ab787bcfe48e89514d26d09e3a6e74761abeebed9c9f84e07cc67537"
   :class :explicit :routes ("bell:9term" "bell:acme" "bitmap-cpu" "dump:bell-transcript" "dump:bell-typed" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "foot" "serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp" "vt100:flat" "x11:static-union"))
  ("src/e2e/serve-admission.lisp"
   :sha256 "0eebaac4f0804daa417c54e59fb7993b12d6444396eae60f90744271d1943ad0"
   :class :explicit :routes ("serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp"))
  ("src/e2e/wayland.lisp"
   :sha256 "3e518239dc03ed57501c5e099a9fe4d9010edf895c945ec82da38b23d378a679"
   :class :explicit :routes ("dump:m3-static" "dump:m4-glyph" "foot"))
  ("src/e2e/x11-input.lisp"
   :sha256 "8e32d33e55d3b49fc7e4101e55c70ab8ec2fd15253ec643a0d15d177cef768f5"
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
   :sha256 "e3da58895f76359bd02d4e79aefcafd24d0ce02684716c1adf2dbe9b4c5f4af4"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-static"))
  ("src/link-readback.lisp"
   :sha256 "6233fe125ceaad4098cefc8ca25168384d8eefb3912d5254531545613bf9269f"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-blink" "dump:m3-static" "dump:m4-glyph" "x11:static-union"))
  ("src/pixels.lisp"
   :sha256 "ffc0a0436095ed039bf9e33826b73efd8efd8f805a68eb7affed36f0d62c09f4"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-static" "serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp"))
  ("src/reader.lisp"
   :sha256 "a7e70a3cc23e98b5efb1522e8570d6d08a8f2995e5f8b976e591402acab1e367"
   :class :explicit :routes ("serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp"))
  ("src/results.lisp"
   :sha256 "f9319d89dede134fb3a010d2ffe08730ebbe26b6cbd8ada436b6c95d0e4e0344"
   :class :explicit :routes ("serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp"))
  ("src/rgb-placement.lisp"
   :sha256 "149bb156002ebf51b7f50261ad23559e7affa2e28f183bc15fb78e57fed1c276"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-static"))
  ("src/runner.lisp"
   :sha256 "ea595030eda595c4dcd465b6f12803a689b4da438d8f26a1b67a3d53e9acecc3"
   :class :explicit :routes ("bitmap-cpu" "dump:m3-static" "serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp"))
  ("src/serve.lisp"
   :sha256 "de00ca85cd2cdb612d12bf7772d541a3a48d928dc5b05d4bade7621e00cf19b6"
   :class :explicit :routes ("serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp"))
  ("src/session.lisp"
   :sha256 "83f0dbba3a0590abf09c3abf81820b8ed347b71ef0a75593eeccb64e30015821"
   :class :explicit :routes ("bell:9term" "bell:acme" "dump:bell-transcript" "dump:bell-typed" "serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp"))
  ("src/supdup.lisp"
   :sha256 "bbcd4e0c794a95a5c4393f3df32aa6d05ab5fbb19e13d94f49ebe50850c7631a"
   :class :explicit :routes ("serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp"))
  ("src/telnet.lisp"
   :sha256 "2effda5246688f51ae10cd9abdf289f9c7384349b9c17f47a203ed5cfd0463ff"
   :class :explicit :routes ("serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp"))
  ("src/transport.lisp"
   :sha256 "f56f2b15dfa00d3ed6082677997e17a9afc64ee9ff138ae5937bfdce1ead4cf7"
   :class :explicit :routes ("bell:9term" "bell:acme" "dump:bell-transcript" "dump:bell-typed" "serve:serve-input-names" "serve:supdup.lisp" "serve:telnet.lisp"))
  ("src/vt100-chart.lisp"
   :sha256 "e680ef11f261642abe8d744df3427d592e23be48ae8271a14ec6336f66e5b886"
   :class :explicit :routes ("dump:m4-glyph" "vt100:flat"))
  ("subjects/ghostty-vt.lisp"
   :sha256 "abc2590d5551876b928bbf9617b59eb558af0982bd50a3856cce0f3229bf6514"
   :class :c11-legacy-or-cadr-only :routes ("c11:ghostty-vt"))
  ("subjects/tmux-in-xterm.conf"
   :sha256 "73f486666d0bf4da3a6d44447ee9f5c7a247cecda619489d28ee0d07a650b9b7"
   :class :c11-legacy-or-cadr-only :routes ("c11:tmux-in-xterm"))
  ("subjects/tmux-in-xterm.lisp"
   :sha256 "ca92bec78f90249d7a7e839bb0b558554cb1d483625d8d66a76ac24562549fd2"
   :class :c11-legacy-or-cadr-only :routes ("c11:tmux-in-xterm"))
  ("subjects/xterm-102.lisp"
   :sha256 "e7d056c66d10fb5e4f9bc149ff2932def12a7f2d9f5c987150d62316965a7e48"
   :class :c11-legacy-or-cadr-only :routes ("c11:tmux-in-xterm"))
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
   :sha256 "2042eec4e91b499ad82d4e348c946a2f54c26880851a1d0a290e2a3006698a2d"
   :class :explicit :routes ("serve:fixture-subjects"))
  ("tests/fixtures/serve/catalog/subjects/serve-fixture-telnet.lisp"
   :sha256 "f0ba13f3644fd39dec4a4e07cca44d4babc46ea9caf0f8946dfc982fd456919d"
   :class :explicit :routes ("serve:fixture-subjects"))
  ("tests/fixtures/serve/supdup.lisp"
   :sha256 "507ba3cfbe8ba1b5bd46748eb0cd211dc46b7c2dd6650219baa7e40b59a06577"
   :class :explicit :routes ("serve:supdup.lisp"))
  ("tests/fixtures/serve/telnet.lisp"
   :sha256 "2e192d9f67096b2f6475c74b077571926c08b316ba783a3f12c65440aebdecb3"
   :class :explicit :routes ("serve:telnet.lisp"))
  ("tests/private-values-guard.py"
   :sha256 "261c417a4eed2f5f3437ad4b53795bec7c913e35b855d6107385fc17b1f817d4"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("tests/script-harnesses.sh"
   :sha256 "7c30cf051ef7e5e187c703996cad982889278f5013fcd3e046ced126fc6adb83"
   :class :cadr-live-files-only :routes ("cadr:live_files"))
  ("tests/serve-peer.py"
   :sha256 "c8f64eca5861d41ca010227e175718710025263ef4880fbaf8507e05d2296834"
   :class :explicit :routes ("serve:supdup.lisp" "serve:telnet.lisp"))
  ("ttest.asd"
   :sha256 "dd29fd6b87eba7f9b6c0b71439c10153f2b1e8ac4762a66d85d1b889afca244c"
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
