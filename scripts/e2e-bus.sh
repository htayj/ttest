#!/usr/bin/env bash
set -euo pipefail
[[ $# -ge 3 && $1 == /* && $2 == -- ]] || exit 64
work=$1
shift 2
umask 077
mkdir -p "$work/config" "$work/runtime"
address="ttest-e2e-$(mcookie)"
cat > "$work/config/dbus.conf" <<EOF
<busconfig>
  <type>session</type>
  <listen>unix:abstract=$address</listen>
  <auth>EXTERNAL</auth>
  <policy context="default">
    <allow send_destination="*"/>
    <allow receive_sender="*"/>
    <allow own="*"/>
  </policy>
</busconfig>
EOF
unset DBUS_SESSION_BUS_ADDRESS DBUS_SESSION_BUS_PID DBUS_SESSION_BUS_WINDOWID
exec dbus-run-session --config-file="$work/config/dbus.conf" -- "$@"
