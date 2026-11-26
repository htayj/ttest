#!/usr/bin/env bash
set -euo pipefail
python3 -I "$(dirname -- "${BASH_SOURCE[0]}")/e2e-dispatch.py" --check
[[ $# == 0 || ( $# == 3 && -f $1 && -f $2 ) ]] || {
    echo 'usage: e2e-guest.sh [KERNEL INITRAMFS COMMAND-LINE]' >&2; exit 64;
}
[[ ${TTEST_QMP_SOCKET:?} == "${NAMESPACE:?}/qmp.sock" && ! -e $TTEST_QMP_SOCKET ]] || exit 70
boot=(-S)
machine=pc
serial=(-serial none)
if (( $# )); then
    machine=pc-i440fx-11.1
    relay=$NAMESPACE/relay.sock
    [[ ${TTEST_GUEST_LOG:?} == /* && ! -e $TTEST_GUEST_LOG && ! -e $relay ]] || exit 70
    boot=(-accel kvm -accel tcg -m 256 -no-reboot -kernel "$1" -initrd "$2" -append "$3")
    serial=(-chardev "file,id=boot,path=$TTEST_GUEST_LOG" -serial chardev:boot
            -chardev "socket,id=relay,path=$relay,server=on,wait=off" -serial chardev:relay)
fi
exec qemu-system-x86_64 -no-user-config -nodefaults -machine "$machine" -vga std -display none -nic none \
    -monitor none "${serial[@]}" -qmp "unix:$TTEST_QMP_SOCKET,server=on,wait=off" "${boot[@]}"
