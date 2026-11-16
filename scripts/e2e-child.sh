#!/usr/bin/env bash
set -uo pipefail
[[ $# -ge 4 ]] || { echo 'usage: e2e-child.sh EXIT-FILE STDERR-FILE -- PROGRAM [ARG...]' >&2; exit 64; }
exit_file=$1 stderr_file=$2
shift 2
[[ $1 == -- && $exit_file == /* && $stderr_file == /* ]] || exit 64
shift
umask 077
ttest-e2e-supervisor --attached -- "$@" 2> "$stderr_file"
status=$?
printf '%d\n' "$status" > "$exit_file.tmp.$$"
mv -T -- "$exit_file.tmp.$$" "$exit_file"
exit "$status"
