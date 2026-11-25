#!/usr/bin/env bash
set -euo pipefail
python3 -I "$(dirname -- "${BASH_SOURCE[0]}")/e2e-dispatch.py" --check
[[ $# == 0 || ( $# == 3 && -f $1 && -f $2 ) ]] || {
    echo 'usage: e2e-guest.sh [KERNEL INITRAMFS COMMAND-LINE]' >&2; exit 64;
}
[[ ${TTEST_QMP_SOCKET:?} == "${NAMESPACE:?}/qmp.sock" && ! -e $TTEST_QMP_SOCKET ]] || exit 70
boot=(-S)
if (( $# )); then boot=(-kernel "$1" -initrd "$2" -append "$3"); fi
exec qemu-system-x86_64 -no-user-config -nodefaults -machine pc -vga std -display none -nic none \
    -monitor none -serial none -qmp "unix:$TTEST_QMP_SOCKET,server=on,wait=off" "${boot[@]}"
