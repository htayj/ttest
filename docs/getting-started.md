# Getting started with ttest development

This guide is written by hand; `README.md` and everything under `library/` are generated. It covers the development loops that work today, where their output goes, and what they cannot do yet. Run every command from the root of the checkout.

## 1. Prepare the development shell once

ttest runs inside its Nix development shell. `scripts/dev-env -- COMMAND` runs one command in that shell's environment without copying the repository into the Nix store, but it evaluates the shell with `nix print-dev-env --offline`: every package the shell needs must already be in the Nix store. On a fresh machine, fetch them once with network access (Nix with flakes enabled):

```
nix develop --command true
```

After that the loops below work offline:

```
scripts/dev-env -- bin/ttest help
```

`help` prints every command and its options. The environment is cached under `${XDG_CACHE_HOME:-~/.cache}/ttest-dev-env` and rebuilt when `flake.nix`, `flake.lock` or a file the shell reads changes; `scripts/dev-env --refresh` rebuilds it and `scripts/dev-env --print-key` prints the current cache key. If the rebuild fails offline after a `flake.lock` change, run the `nix develop` step again.

## 2. The prebuilt core, and running from source

`bin/ttest` starts `result/bin/ttest-core` when that file exists; `nix build .#ttest-core` builds it and leaves the `result` link. The core starts fast, but it refuses to run once any file under `src/` differs from what it was built from:

```
ttest-core: source hash mismatch; rebuild the core
```

Either rebuild it with `nix build .#ttest-core`, or run from source for the session by setting `TTEST_CORE` to the empty string:

```
TTEST_CORE= scripts/dev-env -- bin/ttest help
```

From source, `bin/ttest` loads the system with SBCL; the first start compiles it and later starts reuse the compiled files cached under `XDG_CACHE_HOME`. `TTEST_CORE=/path/to/ttest-core` selects a specific core instead.

## 3. Write the evidence back

`results/` is stored as compressed bundles plus a picture store. Before any command that reads results (`score`, `report`, `library`, `verify`, `site`), write the plain files back once after each checkout or pull:

```
scripts/dev-env -- python3 -IB scripts/evidence.py materialize
scripts/dev-env -- python3 -IB scripts/evidence.py check --materialized
```

`python3 -IB scripts/evidence.py layout` prints `bundled` or `plain`. `evidence.py` needs Python 3.14 or later; the development shell has it.

## 4. Engine loop: `ttest dev`

`ttest dev` runs common-term's terminal engine in a separate process, with no window, display or acquisition lease:

```
scripts/dev-env -- bin/ttest dev common-term-engine --behaviour ecma-48/cursor/cup
scripts/dev-env -- bin/ttest dev common-term-engine --standard dec-vt100 --source /path/to/your/common-term/checkout
```

Without `--source` it runs the engine pinned in `flake.lock`. `--behaviour ID` and `--standard ID` may be repeated; with neither, every standard is selected. A selected standard whose encoding ttest has no driver for is skipped with a `not run` line and does not change the exit status. Drafts are always included. Each run writes into a new scratch directory (by default `$TMPDIR/ttest-dev/…`) and prints it on its last line as `scratch: DIR`, with one run file and scorecard per standard. `--out` must name a new directory outside every git work tree; `--cache` (default `${XDG_CACHE_HOME:-~/.cache}/ttest-dev/SUBJECT`) holds compiled engine files between runs.

`ttest dev` accepts only engine-only subjects, which today means `common-term-engine`.

## 5. Terminal loop: `ttest check`

`ttest check` drives a real terminal on a private X server: one warm terminal for most cases, and a fresh one for each case that reads start-up state, resets the terminal, needs pointer or window isolation, or selects only part of a behaviour.

Before the first check:

- Run it inside the development shell (`scripts/dev-env -- …`). The shell sets `TTEST_E2E_FONT_DIR`, the pinned fonts every terminal uses; `check` refuses to start without it.
- Initialize the acquisition dispatcher's lock once after each boot (it lives under `/tmp`): `scripts/dev-env -- python3 -I scripts/e2e-dispatch.py --init`. All of your acquisitions on the machine take turns through this one lock. If another acquisition holds the lock or the machine is busy, `check` retries every 30 seconds for up to 1200 seconds by default. Use `--no-wait` to try once, `--wait SECONDS` to set a different limit, or `--wait 0` to wait indefinitely. The limit covers admission, not the check itself.

Then run one standard against one terminal, rerun a single case, and compare against the first run:

```
scripts/dev-env -- bin/ttest check --terminal xterm --subject xterm-102 --standard dec-vt102
scripts/dev-env -- bin/ttest check --terminal xterm --subject xterm-102 --standard dec-vt102 --case TEST-ID
scripts/dev-env -- bin/ttest check --terminal xterm --subject xterm-102 --standard dec-vt102 --baseline FIRST-DIR/check.json
```

`--terminal` names the adapter (how ttest launches and drives the program) and `--subject` the configuration (default: the subject named like the adapter). The summary ends with `scratch: DIR`; `DIR/check.json` lists every case under `results`, and its `test` field is the ID `--case` takes (repeat `--case` for several).

The summary lists failing cases (`fail`, `deviant`, `error`) first, then under `to do:` the cases of required behaviours that the terminal does not support. To-do cases are definite gaps on the scorecard, but `check` does not count them as failures and they do not change its exit status. Unsupported cases of optional behaviours are only counted. Each listed case is followed by a `rerun:` line, a command you can copy that runs just that case with the same `--terminal`, `--standard`, `--subject`, `--program`, `--include-draft`, `--max-level` and `--visual` arguments; it leaves out `--baseline`, `--out`, `--timeout` and the wait options. Each list shows at most ten cases. `check.json` names every to-do case under `to_do`, marks each case's behaviour as required or optional under `results[].required`, and has the `rerun` command for every failing and to-do case.

`--baseline` takes a `check.json` from an earlier check, or a run file, for the same subject and standard, and the summary then names regressed and newly passing cases. `--out` must name a new directory outside every git work tree; by default each check gets a fresh one under `$TMPDIR/ttest-check/`. `--visual`, `--max-level 1-5`, `--include-draft` and `--timeout SECONDS` are also accepted.

`check` accepts only the X11 adapters that use the plain session: `xterm`, `kitty`, `ghostty`, `alacritty`, `wezterm`, `contour`, `rio`, `vt100` and `common-term`. It refuses `st` and `urxvt` (they need their own session types), `foot` (Wayland), the Medley chat adapters, the MAME serial adapters and the dial-in clients of `ttest serve`.

### Check your own build

Use `--program PATH` to change the executable, not the adapter or subject. The path may be a symlink, but it must resolve to a regular executable named like the adapter. For example:

```sh
scripts/dev-env -- bin/ttest check --terminal xterm --subject xterm-102 --standard dec-vt102 --program ./build/xterm
scripts/dev-env -- bin/ttest check --terminal kitty --standard dec-vt102 --program ./result/bin/kitty
```

- `xterm` and `alacritty` accept a standalone file or a Nix package. `kitty`, `wezterm` and `ghostty` need the files installed beside the program, so pass a package's `result/bin/NAME`. For a package, `check` puts a launcher in the Nix store that runs the original executable in place. For a standalone file it copies just that file into the store, so the build must work away from its build directory.
- `rio` accepts a standalone ELF executable or a Nix package whose `bin` contains only the `rio` ELF executable.
- `contour` needs a Nix package with exactly two executables in `bin`: `contour` must name the absolute path of `.contour-wrapped`, the ELF executable it starts. The Rio and Contour adapters check the running process against the package, so `check` uses these packages directly.
- `vt100` and `common-term` pin the package itself and refuse `--program`.

Use trusted builds only. Store copies are readable by other users and can be garbage-collected. `check` verifies the selected program before dispatch and again before launch; it stops rather than falling back to the stock terminal. The first summary line shows the requested path. `check.json` records it under `program` along with the resolved path, layout, store, file and target paths and SHA-256 digests. The run stays in scratch and cannot be published or imported as exemplars.

## 6. Full runs and where they are written

The run scripts write each run to scratch, never under `results/`:

- `scripts/run-xterm.sh`, `scripts/run-tmux.sh` and `scripts/reference-runs.sh` drive real terminals and refuse to start outside a dispatcher lease; start them through the dispatcher, for example `scripts/dev-env -- python3 -I scripts/e2e-dispatch.py --runners 1 -- scripts/run-xterm.sh xterm-220 dec-vt220`. `run-xterm.sh` starts its own X server when `DISPLAY` is unset; `run-tmux.sh` expects `DISPLAY` to be one of the dispatcher's displays (`:310` to `:319`).
- `scripts/run-ghostty-vt.sh` uses the ghostty-vt library and needs no lease.
- The run file goes to `$TTEST_RUN_DIR/SUBJECT/run-STAMP.lisp`, or by default to `${XDG_STATE_HOME:-~/.local/state}/ttest-runs/SUBJECT/`. The scripts refuse, with exit status 2, a `TTEST_RUN_DIR` that is relative or lies inside a `results` directory.

`bin/ttest run` without `--out` prints its destination to standard error and writes to `$TTEST_RUN_DIR/SUBJECT/RUN-ID.lisp` or, by default, `${XDG_STATE_HOME:-~/.local/state}/ttest/runs/SUBJECT/RUN-ID.lisp`. The default destination must be outside the checkout's `results/`. To keep a run in the repository on purpose, use `--out results/SUBJECT/RUN-ID.lisp` and pack it before running another reader. Follow the procedures under "Regenerating these pages" in `README.md`: exemplar import from scratch, storing a loose run, and pairs and references are three separate procedures.

## 7. Exit status

| command | 0 | 1 | 2 |
|---|---|---|---|
| `run` | the run and its scorecards were written, whatever `--known` found | — | usage or other error |
| `score RUN --known FILE` | the run matches the known file | any mismatch, improvements included | usage, known-file or other error |
| `e2e` | as `score` | as `score` | as `score` |
| `check` (completed) | no case regressed against the baseline (failures alone do not count) | a case regressed against the baseline | usage or other error |
| `dev` | no standard it attempted stopped with an error; selected standards it skipped (`not run`) do not count | a standard stopped with an error (see `STANDARD.error.txt` in scratch) | usage or other error |
| `validate` | no catalog errors | catalog errors | usage or other error |

The `check` row covers checks that ran to completion. `check` exits 75 without running a check if acquisition is still busy when the wait limit expires or when `--no-wait` tries once. `check` also exits 1 when the acquisition dispatcher cannot start, for example when its lock was never initialized, so confirm a regression in the summary's `regressed:` line or the `regressed` list in `check.json` before acting on exit status 1.

To gate on a known file, run `bin/ttest score RUN --known FILE` after `run`, as the run scripts do. After an improvement, update the known file with `bin/ttest known RUN --out FILE`.

## 8. Configuration versus adapter

A subject configuration is a file under `subjects/`: which program to run, its version, its settings and environment, and which adapter drives it, for example `(subject :id :alacritty :program "alacritty" … :config (:backend :tty :e2e-adapter :alacritty …))`. A new configuration of a terminal ttest already drives is a new subject file whose `:program` equals the adapter's program name.

An adapter, under `src/e2e/adapters/`, is the code that launches a terminal, sizes it, sends it input and reads it back. The registry of adapters is closed: a new adapter changes admitted acquisition routes and needs its own route review and admission. The development shell supplies the default terminal packages from the `flake.lock` pins.

## 9. Limits

- `--program` is for `check` (also `e2e --fast`) only. It does not add an adapter or override a package for a full `e2e` run.
- `dev` runs only `common-term-engine`. common-term and its engine are packaged for x86_64 Linux only.
- `check` runs only the nine adapters listed in section 5, one acquisition at a time on a machine.
- Output of `dev` and `check` is development output: it is written only to scratch outside git work trees, it is never published, it cannot be imported as exemplars or stored in `results/`, and it is never filed under an admitted terminal's identity.
- `run --case` is reserved for the internal selected-case jobs of `e2e`.
- No command lists in advance which cases a check will run warm or cold. Afterwards `results[].launch` in `check.json` is `cold` or `warm` for every case. A cold launch isolates a whole behaviour, so `isolated` lists only the cases that triggered isolation, with their reasons, not every cold case.
