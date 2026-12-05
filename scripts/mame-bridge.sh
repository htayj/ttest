mame_bridge_cleanup() {
  local pid attempt
  local -a live
  for attempt in {1..21}; do
    live=()
    for pid in $(jobs -pr; jobs -ps); do
      [[ $pid == "$bridge_pid" || $pid == "${machine_pid:-}" ]] && live+=("$pid")
    done
    ((${#live[@]})) || break
    if ((attempt == 1)); then
      kill -TERM "${live[@]}" 2>/dev/null || true
    elif ((attempt == 21)); then
      kill -KILL "${live[@]}" 2>/dev/null || true
      break
    fi
    sleep 0.05
  done
  wait "$bridge_pid" 2>/dev/null || true
  if [[ -n ${machine_pid:-} ]]; then wait "$machine_pid" 2>/dev/null || true; fi
}

mame_bridge_start() {
  local name=$1 attempt
  python3 -I "$(dirname "${BASH_SOURCE[0]}")/e2e-dispatch.py" --check-netns || return
  [[ $name =~ ^[a-z0-9-]+$ && ${TTEST_VAULT:?} == /dev/shm ]] || return 2
  port=${TTEST_MAME_PORT:-$((20000 + RANDOM % 40000))}
  if ! [[ $port =~ ^[0-9]{1,5}$ ]] || ((10#$port < 1 || 10#$port > 65535)); then
    echo 'mame bridge: expected a numeric TCP port in 1..65535' >&2
    return 2
  fi
  work=$(mktemp -d "$TTEST_VAULT/ttest-mame-$name.XXXXXX") || return
  machine_pid=
  "${TTEST_SOCAT:?}" "PTY,link=$work/pty,raw,echo=0" "TCP-LISTEN:$port,bind=127.0.0.1,reuseaddr" 2>"$work/socat.stderr" &
  bridge_pid=$!
  trap mame_bridge_cleanup EXIT
  for attempt in {1..50}; do
    kill -0 "$bridge_pid" 2>/dev/null || break
    [[ -c $work/pty ]] && return 0
    sleep 0.1
  done
  echo 'mame bridge: socat made no pty' >&2
  cat "$work/socat.stderr" >&2
  return 2
}
