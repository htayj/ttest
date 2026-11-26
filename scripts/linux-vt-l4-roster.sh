#!/usr/bin/env bash
set -euo pipefail
shopt -s globstar nullglob

if [[ $# != 4 || $1 != /* || $2 != /* || $3 != /* || $4 != /* ]]; then
    echo 'usage: linux-vt-l4-roster.sh BUILD_ROOT INITRAMFS SHELL_EXPORT FRESH_OUT' >&2
    exit 64
fi
build_root=$1
initramfs=$2
shell_export=$3
out=$4
git diff --quiet || { echo "Stage the complete L4 candidate before acquisition" >&2; exit 65; }
command -v qemu-system-x86_64 >/dev/null || { echo "Add the pinned QEMU bin directory to PATH" >&2; exit 69; }
mkdir -- "$out"
git write-tree > "$out/source-tree"

private=(
    reports/da1-identifies-vt102
    palette/osc-p-sets-palette-entry
    palette/osc-r-resets-palette
    cursor/softcursor-parameters
    keyboard/f1-f5-bracket-forms
    sgr/sgr-10-11-12-mapping
    setterm/csi-bracket-controls\#underline-colour
    setterm/csi-bracket-controls\#half-intensity-colour
    setterm/csi-bracket-controls
    colour/rgb-quantised-to-palette
)
paste=(paste/mode-2004-is-stored paste/paste-wrapped-when-enabled paste/paste-unwrapped-when-disabled)
alt=(alt-screen/1049-clears-alternate-screen-on-entry alt-screen/1049-restores-visible-screen-on-exit alt-screen/1049-saves-and-restores-cursor)
colon=(colour/colon-rgb-foreground colour/colon-rgb-background)

remaining=1800
failures=0
printf 'subject\tcase\trole\tstatus\tlease_seconds\twork\n' > "$out/roster.tsv"
for line in 5.15 6.16 6.18 7.1; do
    cases=("${private[@]}")
    case $line in
        6.16) cases+=("${paste[@]}");;
        6.18) cases+=("${paste[@]}" "${alt[@]}");;
        7.1) cases+=("${paste[@]}" "${alt[@]}" "${colon[@]}");;
    esac
    for entry in "${cases[@]}"; do
        if [[ $entry != *\#* ]]; then entry+=\#demo; fi
        for role in 1 2; do
            work="$out/$line-${entry//\//-}-$role"
            (( remaining > 0 )) || { echo 'L4 roster watchdog expired' >&2; exit 124; }
            status=0
            XDG_CACHE_HOME="$out/cache" agent-job -- nix develop --offline "path:$shell_export" -c \
                python3 -I scripts/e2e-dispatch.py --runners 1 -- \
                bash -c 'clock=$1; shift; limit=$1; shift; SECONDS=0; status=0
                         timeout "$limit" "$@" || status=$?
                         printf "%s\n" "$((SECONDS + 1))" > "$clock"
                         exit "$status"' -- "$work.seconds" "$remaining" \
                sbcl --script scripts/linux-vt-subject-case.lisp \
                "$build_root/final-${line//./_}" "$initramfs" "$work" "linux-console-$line" "linux-console/$entry" "$role" \
                > "$work.log" 2>&1 || status=$?
            if ! [[ -s $work.seconds ]] || ! read -r elapsed < "$work.seconds" || ! [[ $elapsed =~ ^[1-9][0-9]{0,4}$ ]]; then
                echo "Cannot account for lease at $work; stopping roster" >&2; exit 124
            fi
            remaining=$((remaining - elapsed))
            printf 'linux-console-%s\tlinux-console/%s\t%s\t%s\t%s\t%s\n' "$line" "$entry" "$role" "$status" "$elapsed" "$work" >> "$out/roster.tsv"
            git diff --quiet && [[ $(git write-tree) == "$(cat "$out/source-tree")" ]] || {
                echo 'Candidate tree changed during acquisition' >&2; exit 65;
            }
            (( remaining >= 0 )) && (( status != 124 )) || { echo 'L4 roster watchdog expired' >&2; exit 124; }
            [[ -s $work/receipt.lisp && -s $work/candidate.lisp ]] || {
                echo "Incomplete role at $work; stopping roster" >&2; exit 65;
            }
            frames=("$work"/**/*.ppm)
            if (( ${#frames[@]} )); then gzip -1 -- "${frames[@]}"; fi
            if (( status )); then failures=$((failures + 1)); fi
        done
    done
done
printf '%s non-pass exits; see %s\n' "$failures" "$out/roster.tsv"
(( failures == 0 ))
