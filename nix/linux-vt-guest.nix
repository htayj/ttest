{ runCommandCC, glibc, cpio }:

runCommandCC "ttest-linux-vt-guest" {
  nativeBuildInputs = [ cpio ];
  buildInputs = [ glibc.static ];
} ''
  mkdir -p root/dev root/proc root/sys "$out"
  $CC -std=c11 -O2 -Wall -Wextra -Werror -static ${../scripts/linux-vt-relay.c} -o root/init
  strip root/init
  touch -h -d @1 root root/* root/init
  (cd root && printf '%s\n' . dev init proc sys | cpio --reproducible -o -H newc -R 0:0 --quiet) \
    | gzip -9n > "$out/initramfs.cpio.gz"
  cp root/init "$out/relay"
''
