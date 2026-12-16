root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
standard=dec-vt102
record_exit='"$@" 2>"$0.stderr"; echo $? >"$0.exit"'

scratch_run_directory() {
  local base=${TTEST_RUN_DIR:-${XDG_STATE_HOME:-$HOME/.local/state}/ttest-runs} directory results
  if [[ $base = /* && $base/ != */results/* ]] && base=$(realpath -m -- "$base") &&
      results=$(realpath -m -- "$root/results") &&
      [[ $base != "$results" && $base != "$results/"* && $base/ != */results/* ]] &&
      directory=$(realpath -m -- "$base${1:+/$1}") &&
      [[ $directory != "$results" && $directory != "$results/"* && $directory/ != */results/* ]]; then
    printf '%s\n' "$directory"
  else
    echo "${0##*/}: TTEST_RUN_DIR must be absolute and outside any results directory. A loose run under bundled results cannot be scored or imported; see the README procedure to store a run on purpose." >&2
    return 2
  fi
}

run_file_for() {
  local directory
  directory=$(scratch_run_directory "$1") || return $?
  (umask 077; mkdir -p -- "$directory") || return $?
  printf '%s/run-%s.lisp\n' "${directory%/}" "$(date -u +%Y-%m-%dT%H%M%SZ)"
}

known_file_for() {
  echo "$root/results/$1/known-$standard.lisp"
}

require_acquisition_lease() {
  python3 -I "$root/scripts/e2e-dispatch.py" --check
}

require_owned_display() {
  [[ ${DISPLAY-} =~ ^:31[0-9]$ ]] || { echo "${0##*/}: DISPLAY must be an owned display :310-:319" >&2; exit 70; }
}

use_x11_capture() {
  export TTEST_CAPTURE_CMD="${TTEST_CAPTURE_CMD:-scripts/capture-x11.sh}"
}

await_exit_file() {
  for _ in $(seq 1 50); do
    [ -f "$1.exit" ] && return 0
    sleep 0.1
  done
}

finish_run() {
  local out=$1 known=$2 status
  await_exit_file "$out"
  status=$(cat "$out.exit" 2>/dev/null || echo 2)
  rm -f "$out.exit"
  [ -s "$out.stderr" ] || rm -f "$out.stderr"
  if [ "$status" != 0 ] || [ ! -f "$out.card.txt" ]; then
    echo "ttest run exited $status and left no scorecard for $out" >&2
    [ -f "$out.error.txt" ] && cat "$out.error.txt" >&2
    [ -s "$out.stderr" ] && cat "$out.stderr" >&2
    [ "$status" = 0 ] && status=2
    return "$status"
  fi
  echo "run file: $out"
  if [ -d "$out.evidence" ]; then
    echo "evidence: $out.evidence ($(rg --files "$out.evidence" | wc -l) files)"
  fi
  if [ -f "$known" ]; then
    "$root/bin/ttest" score "$out" --known "$known"
    return
  fi
  cat "$out.card.txt"
}
