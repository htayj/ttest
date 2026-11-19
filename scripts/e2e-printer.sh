#!/usr/bin/env bash
set -euo pipefail
[[ $# == 1 && $1 == /* ]] || exit 64
sink=$1
[[ -d ${sink%/*} && ! -L ${sink%/*} && ! -L $sink ]] || exit 65
umask 077
exec cat >> "$sink"
