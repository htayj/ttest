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

### Use the same test on different terminals

Write the behaviour once in `standards/`. Describe the stimulus and the result a program or a user should see. For example, the [character set tests](../standards/ecma-35/behaviours/designation.lisp) write the letters `qx` after selecting DEC Special Graphics. They allow two ways to check the result. A grid reader can report `─│`, or a glyph reader can compare the two cells with independently drawn references for both `─│` and `qx`. A checksum of the stored codes alone cannot settle that question.

For keyboard cases, the adapter sends the requested action. The test child reads the resulting bytes in raw mode and records the observation separately from the terminal display. The controller also records how it established delivery. This lets the runner distinguish a confirmed key with an empty response from a key it could not send. The in-process library uses its own API receipts.

To add a terminal, first check whether it can use an existing adapter. Several xterm configurations share the same controller. Keep configuration details in the subject and implement any new launch, action, selection and capture methods under `src/e2e/adapters/`. Use `e2e-adapter-isolation` for actions that need a fresh window on just that terminal, such as the tmux prefix.

For keyboard input, define terminal-specific shortcuts with `e2e-shortcut-restore`. Return the cleanup action for a reversible shortcut or a reason the controller cannot safely deliver it. Both planning and live input use that method. An adapter with its own keyboard, such as the VT100 simulator, can specialize `e2e-press-problem` and call it from its input handler. List the terminal’s terminfo entries and their providers in [the keyboard adapter](../src/e2e/keyboard.lisp).

Declare the normal acquisition and supported render profiles in [the adapter policies](../src/terminal-adapters.lisp). The planner, controller and coverage audit use the same declarations. A live probe must still verify each requested observation. A text copy can establish character values, while an assertion about protection or color needs a reader that can identify those attributes. Keep measurements from instrumented builds separate from the stock configuration.

The [adapter contract tests](../tests/views.lisp) check every configuration in the overview. Run `scripts/dev-env -- sbcl --script scripts/matrix-plan.lisp SUBJECT` to inspect its case IDs, isolation reasons, acquisition routes and default profiles without launching a terminal.

### Run or audit the overview matrices

The planner starts with the terminal configurations and targets in the overview. It includes draft cases. On x86-64 Linux, `scripts/dev-env` supplies the flat VT100 simulator and both pinned Telnet clients. The Telnet tests run on loopback in a private network namespace.

The input tests record the client's PTY settings. For Plink 0.85, Linux
quotes a typed `FF` as `FF FF` under `PARMRK`. Plink's `from_tty` in
`unix/plink.c` consumes that pair as one byte. After BINARY negotiation the
test types one `FF` between fresh markers, checks the settings again and
requires two bytes on the wire and one after Telnet decoding. The harness
leaves the PTY unchanged. Return still needs a verified newline mapping.

Use the first command below to see every scheduled batch, and the second to get a tab-separated inventory with one row per case per comparison. The inventory requires a materialized evidence tree.

The [overview](../README.md) shows **tests passed / applicable tests**. Select a score to see that terminal’s results, including what failed and why. Blocked and inconclusive tests stay in the denominator. **n/a** means no tests apply.

Select a standard in the column headings to open its guide. For example, the [VT52 guide](../library/compare/dec-vt52.md) describes the terminal and shows how programs use its cursor and editing commands. In a repository preview, expand the standard’s name under **Tested behaviours** to see its pictures. The scorecard site shows them straight away. Open the groups for earlier standards to see any inherited behaviours. Each example identifies its source. A labelled illustration shows the expected result and carries no score.

Use **Results** to jump to the tables at the end of the guide. Select **Compare individual tests** to see how the terminals handled the same test. Each mark links to that result.

In **Blocked**, follow **Required check** to the prerequisite on the same terminal. Follow another link if that check was itself blocked. The page identifies cases where the current prerequisite result comes from a different run or has changed since the dependent test was skipped. A newer prerequisite result cannot show how a skipped test would have behaved.

An **Inconclusive** result can also link to a prerequisite. In that case the original test ran, but a later attempt stopped before it could repeat the test. The date refers to the later attempt. The result and its evidence still come from the run that reached the test.

**Unsupported** refers to the feature or report requested by that test. A mode query can return “not recognised” and a settings query can return an empty negative report. Both are replies. In a test for a particular reply, the terminal can answer a separate delivery check without returning the requested reply first. When a missing report only prevents the test from inspecting another effect, the result stays **Inconclusive** unless the specification gives that absence an explicit meaning.

Some draft picture tests have a directly measurable result. The report checks the commands and delivery replies, matches the named captures to their terminal settings and requires identical pixels from two independent launches.

Both cursor tests need a visible block between the brackets to start. Changing its shape must leave a thin underline in the same cell. Hiding a steady cursor must leave that cell blank. The runner saves a reference picture just before the hide request and keeps it with the measurement evidence. In either test, an unchanged block fails. A missing starting cursor or any change outside its cell leaves the comparison inconclusive. The example pictures and the separate regression baseline review stay intact.

The [coverage report](../library/coverage.md#case-coverage) tracks execution separately. Each nonzero prerequisite, unconfirmed input, missing record or error count links to its case IDs and any recorded reasons. Coverage excludes level-limited runs. A historical whole run with a level limit can still appear on a direct scorecard when it is the only source for a behaviour.

```sh
scripts/dev-env -- python3 -IB scripts/matrix-acquire.py
scripts/dev-env -- sbcl --dynamic-space-size 6200 --script scripts/matrix-coverage.lisp > coverage.tsv
```

Add `--summary` to get one row per terminal and target. The detailed inventory includes the source run and any recorded reason. Add `--open-only` to list just the cases that still need attention, or combine it with `--summary` to list incomplete comparisons. The totals and exit status always cover both matrices. Both forms support two checks.

- `--require-complete` exits with status 1 when any applicable case lacks an execution. An unsupported feature counts as tested when the terminal's recorded response establishes its absence. A delivered key without a terminfo comparison counts as exercised and remains unobservable.
- `--require-recorded` checks for missing records and harness errors. It accepts explicit reports of an unmet prerequisite or an unavailable stimulus. Those cases remain open in the execution count.

To collect missing cases on one terminal, choose a new directory outside the checkout. Remove the subject and standard filters to cover the full roster.

```sh
scripts/dev-env -- python3 -IB scripts/e2e-dispatch.py --runners 1 -- \
  python3 -IB scripts/matrix-acquire.py --subject xterm-102 --standard ecma-48 \
  --missing --distinct --survey --split-on-error --run "$HOME/.local/state/ttest-runs/matrix-ecma"
```

`--missing` reads the current evidence before scheduling. Failures with execution evidence count as runs. A skipped prerequisite or an unavailable input remains an open case. Use `--unrecorded` to retry only errors and cases without a current record. Both options ask the controller to record unavailable keys, even without `--survey`. The planner keeps the requested number of captures.

A terminal can pass a cursor report check even when the runner could not read the screen. A printer or checksum can miss line-drawing characters or cell attributes. In origin mode, a reader may verify the text while the absolute cursor position remains unknown. The detailed inventory identifies these gaps in `reason`. After adding a reader, use `--recheck-grids` to select those direct passes for a fresh run. Filter by subject to limit the work to the adapters that changed. Leave off `--distinct` to refresh every target with its own direct record. By default, a recheck keeps both launches of a paired case and runs previously isolated cases in fresh terminals. This applies to prerequisites too. When other targets share evidence for a test, the planner also preserves the launches behind those shared results, even when you filter by standard. Add `--survey` for a faster first look using the adapter’s minimum isolation requirements. If the reader still cannot check the screen, the case remains eligible for another attempt.

```sh
scripts/dev-env -- python3 -IB scripts/matrix-acquire.py --subject st --recheck-grids
```

`--distinct` schedules the same test once per configuration when the case source, setup, overrides and prerequisites match, preferring the target that defines the test. The report checks the completed evidence again before sharing any execution. Whole-standard library runs remain separate for each target.

When a runtime probe finds a case inapplicable, each target needs its own record for that case and any tests that depend on it. After importing the first batch, run the audit again. On the next `--distinct --unrecorded` pass the planner schedules the outstanding cases separately on each remaining target in that group.

The tmux controller uses a private server inside xterm-102. It sends input through the same X11 route used by the other desktop terminals and isolates prefix keys. Only runs with verified admission and cleanup in that configuration count toward tmux coverage. Older recordings made with an unmanaged tmux session lack the necessary evidence.

`ttest e2e --session` admits one fresh terminal and records the ordered tests that ran in it. Each test gets its normal reset and input cleanup. The planner selects separate launches for tests that depend on initial state, mode changes requiring isolation, geometry or glyph calibration. OSC 52 tests also get their own terminal because a reset can leave the application holding the clipboard or primary selection. Sessions never provide a reference vote.

In Common-Term revision `8bfc651`, writing a selection can interrupt the parser and discard the rest of the input buffer. The three OSC 52 cases send the write separately, wait 100 ms and send a NUL to finish the interrupted escape sequence. The runner requires the terminal’s exact identity reply before it asks for the selection and again after the query. A missing identity reply leaves the test inconclusive. If both checks succeed and the terminal sends no selection data, the round trip is unsupported. That result tells us nothing about whether the write alone worked.

`--survey` allows keyboard rows in a single capture and records keys the controller cannot send as unavailable. Run `--missing` without `--survey` to collect two independent captures for required keyboard rows that have only a survey recording.

Use `--upgrade-rows --distinct` to repeat only the keyboard rows already exercised in one launch. This skips missing cases, explicit blockers, and rows that already have two launches. It preserves the full list of prerequisites. The runner and the audit compare the ordered keyboard checks in each replay, including the bytes received before an early failure.

When the adapter or terminal configuration has changed since the earlier pairs, add `--refresh-siblings` to `--upgrade-rows`. A keyboard family can only combine measurements made with the same configuration. This option also repeats the previously paired rows of a family if at least one row needs a second launch, all required rows were executed and every earlier pair has a verified row measurement. It skips the extra launches for families that are already paired or still have gaps.

On each keyboard scorecard, **Other recorded cases** lists cases outside the runs selected for the rule. Use the target and run ID to find the recording in the detailed inventory. “Measured twice” means both launches supplied the same complete measurement for that case. A mismatch with the expected bytes can still fail the case. The extra records leave the family score and delivery counts unchanged.

The planner keeps behaviours intact and in catalogue order. Among the ways to divide them into the fewest batches under `--limit`, it picks boundaries that minimise repeated prerequisite cases. Each batch still runs its own prerequisites. A single behaviour larger than the limit gets a batch of its own.

In the detailed inventory, `kind=pair` identifies a recording from two launches. A case that fails at an early step in both launches has been exercised and needs no further capture for the survey. Its later steps can still lack measurements. The stricter `paired_row` field is `yes` only when both launches provide matching measurements and the required delivery evidence for the entire row. A keyboard family needs this evidence for every required row.

Two launches can fail the same check with different bytes. In Ghostty 1.4.0 on Linux, Ctrl+Shift+J writes the screen to a temporary file and pastes its path. Compare the [first recording](../results/ghostty/references/2026-12-20T193653Z-b391.tar.zst) and the [second recording](../results/ghostty/references/2026-12-20T193704Z-0ee0.tar.zst) of `legacy-text-modifier-matrix#j`. The first five checks agree. The sixth receives a different path each time. Both failures count as single launches, so `--upgrade-rows` continues to list this case.

The VT100 simulator scans the character keys before Control and Shift. For chords with either modifier, the controller waits 50 ms after pressing the modifiers and another 50 ms after releasing the character key. This lets the scanner see both transitions while the modifiers are down. One X11 delivery record covers the whole chord.

For keys whose expected bytes depend on terminfo, the runner uses the child terminal's `TERM` and a pinned provider. Both rxvt-unicode entries come from the packaged terminal. The VT100 simulator sets `TERM=vt100` before starting its child, so the runner checks the `vt100` entry from the pinned ncurses package. The receipt identifies the entry, its digest, the reader and the capabilities it found. When the expected bytes are unknown, the recording still shows what the terminal sent.

Alacritty checks for its own entry before it chooses `TERM`. In an isolated display without that entry it can fall back to `xterm-256color`. For keyboard launches the adapter points `TERMINFO` and `TERMINFO_DIRS` at Alacritty’s packaged directory. Alacritty chooses the name, and the runner checks the entry for the name the child actually received.

A keyboard case can have a missing reference for one tap and an exact expectation for a later tap. For example, an entry can omit keypad Begin even though keypad 5 with Num Lock on must produce the digit. After a confirmed tap with no reference, the runner can continue through independently measured taps. A later mismatch fails the case. Matching all the remaining bytes leaves the case inconclusive. The missing comparison still prevents a complete keyboard row.

The standard terminfo list of function keys ends at `kf63`. For the remaining Shift+Alt and Ctrl+Alt combinations the runner can use the modifier rule in the keyboard protocol. It first checks that the plain key and every named combination for that key in the same entry follow the rule. A missing named capability or a different encoding stops that inference. For example, an entry using `CSI 1;5R` for Ctrl+F3 cannot establish the Ctrl+Alt+F3 reference because the protocol dropped the R form to avoid conflicting with cursor position reports.

For normal arrow, Home, End and keypad Begin presses, the runner reads the key input capabilities. For example, the output command `cud1` can be a line feed even when the Down key sends `CSI B`. Schema 2 receipts include the mode switches `smkx` and `rmkx`. A matched cursor mode switch and the corresponding SS3 key sequence establish its normal CSI form. The pinned tilde forms of Home and End stay the same in both modes. A missing key or an unrecognised mode pair leaves the check inconclusive.

Older recordings keep their original comparisons. For an entry with a known name, provider and exact file digest, the results view can use the mode switches from that same file to recheck the first press. It checks the mode setup, delivery and received bytes in both launches. A mismatch fails the case. If the first press matches but the original test stopped before later presses, the case stays inconclusive. The one-press Up demo can be complete in a single session. A recheck cannot supply missing measurements for a keyboard family.

The comparison names the key and its terminfo capability when the controller and the recorded input check agree. For example, Shift+Alt+F3 maps to `kf63`, the last numbered function key. Shift+Alt+F4 has no name in that range. The test keeps the recorded bytes without assuming another terminal’s encoding. The common-term recordings have no pinned entry, and the libghostty-vt test calls the library directly without a child process.

Foot uses a virtual keyboard and pointer inside the private headless compositor. An independent receiver checks the key sequence, modifier and lock states, layout switch and pointer events. The check establishes the input route. It cannot establish passive delivery of each key to Foot. On X11 the controller also verifies delivery at the receiving client.

Foot generates repeated keys inside the client. For the two Escape hold cases on the pinned Linux build, a private Sway session supplies a 250 ms delay. The controller holds Escape for 725 ms and checks the client’s Wayland trace for one unmodified press and one release. At zero repeats per second, Foot leaves the timer disarmed. At one per second, the controller checks the same timer in `/proc/PID/fdinfo` before the hold, on both sides of the first expiration and after release. The remaining time must advance by one interval after accounting for elapsed time, with no pending tick. Release must disarm the timer before the second expiration.

Foot 1.28.0 reads that counter in `wayland.c` (`fdm_repeat`) and calls `input_repeat` once per expiration. The controller derives the expected count from the timer independently of the terminal bytes. Only the event fields and timer readings enter the result. A missing release, ambiguous timer or late sample leaves the action unconfirmed. Other Foot keyboard cases keep repeat disabled.

The pinned keyboard maps lack a normal reverse playback key. Sending Rewind would exercise a different protocol code.

A silent startup probe for one setting does not establish how a terminal answers requests for other settings. A direct mode, status or presentation report test can still send its own request on a session with cursor and reply support. Level limits and control-string restrictions still apply. The pinned builds of Alacritty, st and rxvt-unicode identify as level 1 but can consume a complete device control string. Uncapped E2E runs on those builds can send a direct status request. Tests with a choice of routes keep using the calibrated routes.

Some VT320 tests ask whether the terminal sends a specific mode, setting, cursor or tab stop report. A terminal that identifies at level 1 or 2 can still pass these tests. The runner marks the requested report **Unsupported** only if the test sent the exact request, the terminal answered the delivery check without the report, and every reply during reset matches the expected checks, including the cursor position. A level cap, a conflicting probe result or any stray bytes prevent that conclusion. A private mode reply is compatible with a missing ANSI mode report. A missing tab stop report leaves tests of restoring the stops inconclusive unless another observation establishes the result.

The Kitty SGR 221 and 222 tests check which text styles remain after a reset. Even when the startup request for scrolling margins goes unanswered, the runner can send the exact SGR request on terminals with known DCS handling and in a fresh VT100 simulator. It requires a single readable style report and an answered delivery check. Silence or a rejected request leaves the style inconclusive.

For the saved list of stops at columns 5, 12 and 30, the runner can check a contradiction directly. If Tab from column 1 reaches column 80 after the restore, it sets a stop at column 5 by hand and repeats the walk. Reaching column 5 on the second attempt confirms the failure. Both walks need verified start and end positions. Reaching column 5 on the first attempt leaves the rest of the list unknown.

A reply can arrive even when the normal decoder cannot read it. For example, a cursor report with a negative row fails the origin-mode reporting test. The runner checks the raw bytes up to the device attributes answer (DA1). It never uses a malformed report to locate the cursor in another test.

The VT420 checksum tests can send a direct request even when startup found no checksum reader. They use the standard request without changing the terminal’s checksum settings. An unanswered request below level 4 needs the same delivery and reset checks as the VT320 reports. The direct request never enables screen readback. A policy refusal stops the request.

The pinned WezTerm build identifies at level 5. Its parser has no handler for the presentation state request (DECRQPSR). A recorded request for that report with both checks answered establishes that the report is unavailable. WezTerm does have a screen checksum handler, which its default configuration disables. Both tested profiles leave that setting off.

The cursor information report (DECCIR) includes flags for origin mode and a pending wrap. When a prerequisite for checking a flag fails, an isolated launch can still establish whether the terminal supplies the report. This requires an unanswered startup probe, the actual test request, and successful delivery and reset checks on a terminal below level 3 or the pinned WezTerm build. Only the missing report can be scored as unsupported. A reply leaves the flag check blocked.

The VT520 model check repeats the secondary identification request used by its prerequisite. On st and the VT100 simulator a fresh launch can confirm that the command went unanswered or received the primary identity instead. The runner requires the exact cursor reply after the request and a matching primary identity during reset. An unanswered request is unsupported. A primary identity contradicts the expected secondary reply. Other replies leave this check blocked while the prerequisite is unmet.

The VT320 conformance level report has a similar limit. If DECSCL failed its soft reset test, a fresh instance can still reject the request for the current level. The runner sends the specified level selection and status request. An empty DECRQSS status 0 reply before the delivery check proves that the terminal rejected the request. The runner verifies the identity and the status route again after reset.

When a terminal identifies at level 1 or 2 and the startup status probe also went unanswered, the runner can check for a missing VT320 report. It requires the device identity after the level selection, another identity reply immediately after the request, and a clean reset with matching identity, geometry and report capabilities. These checks establish only that the report is unavailable. The selected level remains unknown. A reply specifying a level leaves the dependent test blocked.

Two builds answer the startup request for margins but suppress the level report in this test. In xterm 412 configured as a VT102, `CASE_DECSCL` in `charproc.c` ignores the switch and `do_dcs` in `misc.c` skips this selector below level 2. Contour 0.8.0.9335 lists DECRQSS as a VT420 function in `vt/Functions.hpp`. A switch to level 3 removes that function. The runner verifies the build, checks the exact identity replies during the test and accounts for the responses during reset and recalibration. Only the missing report can earn an unsupported result.

The VT420 and VT520 level selection tests need a working report. Contour can answer at levels 4 and 5 even when the level 3 question receives no answer. The runner verifies reports of 5, 4 and 5 in the same window before the test. On xterm 412 configured as a VT220 it verifies a level 2 report, silence at level 1 and a level 2 report again. Every check needs the expected device attributes reply. A request for a higher level that still reports level 2 then fails. A DEC mode reply after switching to level 1 also contradicts a required silence. The runner never credits silence when the prerequisite reports are missing.

Two tests give a missing reply a specific meaning. A terminal that identifies at level 3 or higher and answers setting requests must send an empty report for the unknown setting `z`. Omitting that report fails the test. The synchronized output specification defines the absence of mode reporting as lack of support. This requires both an unanswered probe and a missing mode 2026 reply. In each case the terminal must answer the delivery check. A deferred answer during a screen update cannot meet this condition.

The same checks apply to the original bytes in completed recordings. The results view keeps the sealed record intact and requires both halves of a pair to agree.

When the test and the delivery check were both sent, the details say which report was missing before the delivery answer. A test that skipped the report request says so separately. A screenshot can have its own delivery check even when the test never requested a report. If the delivery check itself goes unanswered, the test cannot tell whether the terminal processed the request.

Original VT100 firmware can print the payload of a status request. The planner gives each such direct test a fresh instance of the pinned simulator. Only the catalog’s reviewed printable DECRQSS selectors are allowed there. The runner never advertises general device control string support on that basis.

On the VT100 simulator, the runner leaves the serial line quiet for ten seconds after a full reset (RIS) before asking for device attributes. The VT100 User Guide, section 3.2, specifies this delay for hosts that do not wait for XON. A query sent during self-test can lose its first bytes and leave text on the reset screen. The separate RIS timing diagnostic sends its own requests on the schedule in the test.

At 9600 baud, a screenful of explanatory text can still be arriving when the runner asks for the terminal’s identity after a reset. The simulator gets up to a second to answer before the runner repeats the request. The three-second limit for resynchronisation stays the same.

For plain ASCII grid checks, Kitty and WezTerm can supply their own screen contents through private sockets. Foot can send the visible screen through `pipe-visible` in a private runtime. The packaged common-term observer can copy its cells after a cursor query. Alacritty and Rio can copy a rectangular selection on the private X11 display. The controller verifies that the selection starts empty, acquires a new owner and is released after the read.

A demo can print the terminal’s cursor answer before copying the screen. The reader accepts a printable ASCII label and the runner’s formatted cursor position. For tests that switch to VT52 mode, the runner waits until the test has returned to ANSI and requested its original conformance level. A fresh cursor reply must arrive before the screen copy.

WezTerm can report column 80 after a jump to column 999 while placing the next letter beyond the screen. The runner compares the active pane’s insertion point, copied row and screenshot. It writes Z after the jump, then places Y directly in column 80. A failure needs agreement that the first letter went off screen and the second appeared in the last visible cell. Line width tests also require a visible change to double width and back.

Kitty’s plain text copy can report column 81 on an 80-column screen when a character fills the last cell and wrapping is pending. The runner can still check the text if that physical row has all 80 cells. It leaves the cursor position unknown until it can verify the cursor again.

With origin mode enabled, the cursor report can be relative to a scrolling region. For example, when the region starts at row 5, a report of row 3 can refer to row 7 of the screen. The runner checks the report and the physical position separately. Kitty includes the position in its screen copy. For WezTerm, the runner checks that the same pane on the child’s terminal reports the same physical position before and after the copy.

For a limited set of origin mode tests, the runner can also locate a steady cursor in the window. It first records the printable ASCII characters, a fresh marker and the cursor over both a space and the letter A. The cursor must be distinct from every ordinary character. Two stable pictures must then agree across the screen check, with exactly one cursor and a known character in every other cell. The measurement pictures stay with the recording and are excluded from the example images.

When the relative report fails, the runner can still measure cursor movement directly in a calibrated tmux pane or on the Alacritty, Contour, Rio, st and urxvt displays. It translates the expected position using the margins in the test. In the example above it checks for a cursor on screen row 7. It also reads every requested character, including the letter under the cursor. It samples the cursor over a dot before running examples that mark a target with a dot. A missing or ambiguous cursor leaves the result inconclusive. This route never supplies a reply to a report test or replaces a failed check of an operation the test depends on.

The side margin test first asks for the margins directly when that report is available. Its other route still requires a cursor report. With margins at columns 10 and 20, a jump to the right edge should report column 11 and land on screen column 20. If the separate relative reporting check failed, the runner requires the reply and the measured screen position to agree on the result. A reply in absolute coordinates alone cannot establish a failure.

An attributed screen print can hide the style of an unwritten blank. The runner still checks other readable cells in that print. A contradiction fails the test. If all readable cells match, the unknown style keeps the check inconclusive. The results view applies this check to the recorded DECCARA demo only when it can verify the operation, printer markers, delivery check and calibration.

On xterm 412, erasing to the end of a line stores spaces that the printer trims. In the two dedicated erase tests, the runner takes an initial print and puts a fresh marker at column 49 on each tested row. It checks that the second print includes every space up to the marker, that the previous printed cells stayed unchanged and that the cursor returned to the tested position. The rectangle example already has text to the right of its space. Both readings require a separate check of plain and styled spaces on the same terminal. Padding beyond a printed line remains unreadable.

Kitty also trims erased cells in its formatted screen copy. For these two erase tests, the adapter first checks that the copy distinguishes plain spaces from spaces with reverse, bold, underline and blink. After the erase it requests two copies, adding a fresh marker at column 49 between them. Both copies and both cursor reports must agree on the cursor position. The second copy must retain every previously returned cell and style, include each marker in plain text and explicitly report the spaces being tested. A background colour alone says nothing about the stored reverse flag.

A printer test needs separate evidence for the printed bytes and the screen. When xterm, st or rxvt-unicode has a printer sink and no calibrated checksum, the runner can read plain ASCII rows from two stable pictures. A fresh chart identifies every printable character, including the characters the cursor can cover. The pictures must agree in all 1,920 cells. This reader issues no Media Copy commands and cannot read attributes or graphics.

A calibrated text copy can also check the display before printer-controller mode and after it ends. If printer data overwrites the screen, the display check fails even on a terminal without a printer sink. An unchanged screen leaves printer delivery inconclusive until the runner can read the printed bytes.

In Alacritty, Rio, Foot and Kitty, a screen copy can replace several blank cells with a single tab. The rxvt-unicode screen printer can do this too. For plain ASCII tab tests, the runner uses calibrated pictures to locate physical columns. Every copied character must match the image. A tab must cover at least one blank and cannot cross a printed character or a row boundary. This works even when a program sets its own tab stops.

Kitty’s socket also reports the cursor, which must agree with the picture. Foot omits empty rows at the bottom, so the reader checks every cell in those rows against the blank reference. Rio can draw part of a letter in the following cell. The tab and margin tests calibrate every printable character after `R`, `w`, `W`, `X` and a space. They compare the complete cell, including the overlapping column.

On the flat VT100 simulator, the firmware blinks the cursor. Each reading requires two identical pictures with the cursor off and a picture in which exactly one cell changes. The inverted dots in that cell must match the cursor over a space or the letter A in the VT100 character chart. The screen must agree before and after the grid check.

Kitty and WezTerm can also return a formatted copy of the visible screen. Before using it for style assertions, the runner checks the text and attributes of a known pattern, changes only the bold flag on one cell, then verifies a cleared screen. Both readers check bold, underline, blink and reverse video. WezTerm also reports invisible text. Kitty can omit trailing erased cells, so the runner leaves their attributes unknown. Neither reader can establish protection or colour.

The packaged common-term observer can also copy the characters and stored attribute flags for every visible cell. It reads both in one callback after the engine has processed the input. The runner verifies the request ID and uses the same calibration as for WezTerm. It rejects unknown flags, custom colours and hyperlinks. The recording retains the raw cell flags, including those on blank cells.

On rxvt-unicode 9.31, a read-only Perl extension uses `ROW_t` and `ROW_r` in one callback. The runner checks all 1,920 characters and their 32-bit rendition words, including erased blanks. It accepts only the pinned default font and colours and the bold, underline, blink and reverse flags. A fresh challenge, a one-cell change and a cleared page must all agree before a test uses this reader.

Alacritty 0.17 exports its reference grid on exit. For selected style and OSC 8 checks, the controller first requires a complete record of the original stimulus. After cleanup it replays the same bytes up to the read in the same window and writes a fresh control on row 23. The terminal’s own byte recording must agree with the replay and both position queries. The runner then checks the control and reads the individual cells from the exported grid. The recording keeps both the byte log and the grid.

Ghostty’s Copy command includes OSC 8 links in its HTML clipboard format. On the private X11 display the controller selects the 24 by 80 rectangle, verifies delivery of Copy to the focused window and checks the clipboard owner throughout the read. The reader accepts only the expected text and link syntax and checks a fresh linked marker next to an unlinked exclamation mark on row 24. It never opens the links. The recording includes the original copy and delivery receipt.

For paired OSC 8 cell checks, Contour runs with a dedicated F8 binding for its built-in `CopyHyperlink` action. This replaces the shortcut table only on these launches. The controller moves the pointer to the centre of the cell on the private display and verifies key delivery. A link must take ownership of the clipboard and supply its address. An unlinked cell must leave the marker owner in place and forward F8 to the child. Each read checks both outcomes on fresh control cells first and requires the terminal’s identity reply after every key. The tested letters contain no visible addresses. No link is opened.

Rio’s paired OSC 8 checks use its keyboard hints with Copy as the only action. The hint rule matches stored hyperlinks and has no text pattern. A linked marker and an unlinked neighbour establish how the first and subsequent cells of a link are highlighted. The runner checks every changed cell, requests each address in screen order and requires the final label to copy the fresh marker address. The original screen must return exactly after each copy. The recording keeps the control frames, key receipts and addresses. Ordinary keyboard runs use the usual bindings.

Foot’s paired OSC 8 checks bind F8 to URL copy mode. The text matcher accepts only a literal absent from the tests, so the addresses printed in demo captions cannot become links. In this mode Foot draws a single underline below each stored link. The runner checks the full underline in each tested cell between two fresh control links. It selects the labels in Foot’s reverse screen order and checks that the address on the private Wayland clipboard matches the bytes pasted into the raw test application. Foot gives identical addresses the same label. Missing controls, partial underlines, unrelated changes or a failure to restore the original picture leave the result undecided.

The combining mark overwrite test needs a reader that can distinguish a plain B from a B with an acute accent. On Contour, Foot, Ghostty and Rio, the runner copies the original screen and then draws accented and plain letters beside a fresh marker on row 22. It checks the four cell positions, clears the control, returns the cursor and verifies that the rest of the screen stayed unchanged.

For selected ASCII rendition tests, st supplies characters through Media Copy and Foot uses its visible text pipe. Neither copy includes the styles. In these builds the renderer uses the stored bold, underline, reverse and blink flags directly. The runner draws each observed letter in all 16 combinations below the test area. It checks that bold adds ink, underline adds a full line at the correct scan, reverse exchanges the foreground and background, and the blinking cells alone change on the blink clock. Foot dims blinking text toward black. The runner temporarily sets the default background to grey so that reversed letters can dim too.

Each requested letter must match just one of those combinations in both phases, pixel for pixel. The text, cursor position and original picture must return after the chart is cleared. This method is limited to the pinned fonts, renderers and fixed geometry on fresh instances.

Rio stores blink but its renderer draws the same pixels in both states. A pass requires that nothing before the single grid check can set blink, including rectangular attribute changes. The DECCARA and DECRARA demos draw their blinking legends after this check, so the reader can still measure the reversed letters above them. On two identical frames the reader checks the letters copied by screen selection against all eight combinations of bold, underline and reverse. The same restoration checks apply.

For the two [erase tests](../standards/dec-vt100/behaviours/sgr.lisp), the only possible style is reverse video. On st, Foot and Rio these commands leave the default foreground and background colours in effect. The reader parks the cursor away from the erased cells and compares their entire area with plain and reversed spaces drawn in the same window. It checks the surviving letter B separately. Both frames must agree, and the original cursor and screen must return. In other tests a space can hide attributes such as bold and blink, so a matching blank cannot establish a pass.

For selected ASCII rendition tests the flat VT100 reader combines the video-line characters with the exact 10 by 20 pixel patterns. On this base model the only stored highlighting bit reverses all ten active scans. A blinking block cursor on a blank verifies that setting. The reader checks the full character set against a fresh control page and the reviewed DEC samples. It captures both blink phases at two positions so that each cell can be read with the cursor elsewhere, then restores the cursor and checks the character copy again. A changed glyph, an unknown pattern or ink between the scans prevents a verdict.

Selective erase tests check both the text and the protection flags on the remaining cells. A calibrated copy can prove a failure if a label disappears or an answer remains. If all the text matches, the test stays inconclusive until a reader can also verify the stored protection flags.

The soft reset test for rendition writes just one letter after requesting bold, underline, blink, reverse and a reset. This case can run on its own after a selective erase failure because it never sets protection or erases a character. A pass requires an R at row 3, column 1 with all styles clear. On Rio a visible mismatch can fail this check, but a plain R leaves blink unknown. The other two cases still require working selective erase.

The VT100 simulator can print part of a request it does not recognize. To check whether a soft reset moves the cursor, the runner reads the position just before and after the request. In the example it takes both readings before writing the asterisk. If the cursor moves and the test’s own position report confirms that movement, the test fails. An unchanged cursor leaves the test blocked when there is no evidence of a working reset.

On the pinned xterm 412 build, a plain character with a stored protection flag has an extra reset immediately before it in the screen print. The runner removes the line framing and checks the same letters with the flag off, on and off again, then verifies a cleared screen. The check is restricted to plain ASCII. It cannot prove protection on blanks or on characters with another style. A separate screen check establishes which characters an erase actually removed. The printer route leaves the checksum policy in force.

When a test offers a checksum check of individual cells and the checksum is unavailable, a calibrated attribute reader can check the same cells. A plain cell in such a check must have the expected character and no style flags. This also applies to the tmux pane reader. For a plain ASCII cell, libghostty-vt can check the character and all six flags directly, including protection. This substitution cannot answer a test of the checksum report itself.

Some character set tests allow a grid check. On these terminals, the runner first writes `┘┐┌└┼─├┤┴┬│£` as literal UTF-8, checks the cursor advance and reads back the characters alongside ordinary ASCII. This verifies the reader independently of the designation and shift sequences under test. The grid records the characters in the cells. Tests of their appearance still need a calibrated picture.

Contour and Ghostty can also supply a rectangular selection for these character set tests. Contour copies with Ctrl+C while a block is selected. Ghostty uses a Ctrl+Alt drag and can omit blank rows at the bottom. The controller checks a marker in the last row before accepting that format. Each read verifies focus, key delivery and release on the private display.

For VT52 erase and scroll tests, a reader that needs an ANSI cursor report can run only after the test has left VT52 mode and restored the probed conformance level. The runner checks that sequence and requires a live cursor report before copying the screen.

For st and rxvt-unicode the reader uses the terminal’s screen print. It verifies the line-drawing characters, the pound sign and `↑↓→` alongside the ASCII controls, including `ABC`. Each print must have its own start and end markers and exactly 24 physical lines. Only character set tests that send printable ASCII and a limited set of controls can use this reader. The ordinary screen print route keeps its ASCII restriction because a print can lose combining characters.

Some rendering tests put a control and a target on the same screen. The comparison uses two independent cold launches with the same inputs, geometry and pixels. For double-width or double-height letters, an exact twofold expansion of the normal letters passes. Repeating the normal line at its original size fails.

WezTerm can double a glyph while leaving its left margin unchanged. In the pinned 10 × 19 profile, the reader measures that margin in the normal cell. It expects every pixel from the first column of ink onwards to appear twice across, and twice down for a double-height row. It checks all remaining pixels against the background. The same rule checks BIG or WIDE before a change back to single width. The control and the result must agree in both launches.

Xterm can draw the larger letters directly from the font outlines. In the 10 × 19 xterm 412 profiles, the comparison also accepts an exact match to DejaVu Sans Mono drawn at both sizes. The unit tests use FreeType to draw ABCDEFGH at 12 × 12, 24 × 12 and 24 × 24 points at 96 dpi. They check the fingerprints of these rows for both greyscale and monochrome rendering. The control and target must match the same profile, including the blank space to the right. Other scaling stays inconclusive.

For the two xterm examples that restore normal width, each launch also records row 5 immediately before the change. The letters BIG or WIDE must match the double-width font with the cursor just beyond them. After the change the reader checks BIG, the gaps and the Z written at column 30. A normal Z occupies one cell there. A double-width Z occupies screen columns 59 and 60. Both letters and position must agree on the width. Without the initial wide line the result stays inconclusive.

The separate ED cursor tests on xterm 412 and Contour 0.8.0.9335 can check line width even if the double-width cursor report failed. A fresh window must show one filled cell on an empty row 5, then two filled cells at the same position immediately after DECDWL. After ED and the jump to column 999, a single cursor cell must occupy column 80. The test still checks the original cursor report. If any picture or the fenced reply is missing or ambiguous, the failed prerequisite still blocks the test. A successful erase leaves the original failure of DECDWL on record.

Kitty and tmux can give an incorrect cursor report at the right edge. A fresh instance can still demonstrate delayed wrapping for the dependent cursor motion, rendition, insertion, reset and margin tests. The runner measures X, Y and a cursor over X in the middle of the screen. After X in column 80 and then Y, the screen must show X at the edge, Y at the start of the following row and the cursor in column 2. Some terminals hide the cursor while a wrap is pending. To check when the wrap happens, the runner repeats this at the bottom of the screen. Writing X must leave a marker on row 2. Writing Y must scroll both the marker and X up one row, with Y and the cursor on the bottom row. Every other cell must be blank. The runner verifies a cleared screen before starting the test. All original cursor reports and grid checks still apply.

WezTerm can report column 80 while a letter written after a jump to column 999 is invisible. Before a dependent reset or editing case, the runner tests the actual cursor addresses in a fresh window. It draws a reference X, repeats the case’s jumps and draws an X at each destination. A jump to row 99 must land on row 24. When the test moves left immediately after jumping past the right edge, the marker must land in the expected column after that move. The runner checks all the other cells and the cleared screen before it starts the case or its reset timer. A case that needs a direct write past the right edge stays blocked. The column overflow failure remains in the comparison.

The column count test in WezTerm checks a cursor report. Before switching widths, the runner verifies reports at column 79 and after jumping past the right edge on rows 1 and 7. It returns home and runs the original case. The reported column must agree with the operating system’s terminal width before the test restores 80 columns. Disagreement leaves the case blocked.

DEC STD 070 requires the column command to clear the display, reset the scrolling region and move the cursor home even when the width stays the same. After a width failure, the runner can check these effects in a fresh window. A separate request must move the cursor from row 9, column 13 to the top left or switch the reported mode on and back off. The terminal and the tty must still show 80 columns. The runner also checks the starting condition for each test. It reads the letter before the erase check and verifies that upward motion stops at the top margin before the margin check. On builds where upward motion can cross that margin, jumps in origin mode must show that the scrolling region grew from six rows to the full screen before the test can pass. If a control fails, the case stays blocked. The width test keeps its own verdict.

On Alacritty, Foot, Rio and st, moving up can cross a scrolling margin. The reset timing diagnostic can check the margins separately. Before the timer starts, the runner distinguishes a six-row region from the full screen and checks both states of origin mode. The reset, scheduled requests, quiet period, cursor checks and example picture run unchanged. Afterwards the mode report must show absolute addressing before the runner turns on origin mode and verifies that a jump can span the full screen. On st, which lacks that report, the runner checks the saved mode by restoring it and jumping to row 24 with a six-row region set. Each report needs its own terminal identification reply. An incomplete control leaves the case blocked.

Moving down can cross the bottom margin on these terminals too. To check whether setting margins without parameters restores the full screen, the runner first repeats the movements with that command omitted. Jumps in origin mode must show six usable rows in the control and 24 in the test. For an invalid margin request, the runner checks the cursor immediately before the request and compares it with the test’s first position report. A change already disproves the requirement to ignore the request. Agreement leaves the later cursor-down check blocked.

Contour can place the cursor correctly in VT52 mode and still fail the screen example after restoring its conformance level. The cases for out-of-range coordinates and the return to ANSI mode first check three in-range jumps in the same window. The runner checks every reply, restores the probed level and verifies the home position and terminal identity. The original screen example keeps its own result.

Contour can also move past a scrolling margin when origin mode is on. For selected reset, cursor restore and presentation report cases, the runner asks for the origin mode and margins directly. It first checks both reports on the full screen, inside a six-row region and again after returning home. Reset and restore cases require the exact state before and after the operation as well as the original cursor and screen checks. The presentation tests run without intervening queries that could consume a pending shift or wrap. A missing or ambiguous control keeps the case blocked.

For the downloaded hollow box, seeing the same exclamation mark with a gap above its dot before, during and after the change disproves the requested shape. An unfamiliar shape stays inconclusive.

In Rio’s 7 × 14 font a letter can extend into the next space. After the reversal and custom character snapshots, the runner redraws the page in normal colours using plain ASCII. A pixel-for-pixel match can demonstrate that the colours stayed unchanged or that the box still looks like an exclamation mark. The reader checks the background, ink and target cells in both launches. A difference alone leaves the outcome open.

These measurements appear in the comparisons and scorecards. The original captures and their status against a separately approved regression picture stay intact.

On UTF-8 xterm, character set demos can use an attributed screen print after the reader verifies the literal characters. Tests offering a reviewed glyph comparison keep that route.

On the two eight-bit xterm configurations, Media Copy marks stored line-drawing characters with shift bytes. The planner selects the `m4-glyph` profile for these tests, including demos that offer only a grid check. The reader compares every printed cell with two identical pictures, each with 10 × 19 pixels per cell. It checks plain characters against a fresh ASCII chart, lines against the exact strokes of the pinned xterm renderer, and the pound sign against the reviewed font bitmap. In xterm 412 a line can extend one pixel into the cell above or to its left. The reader starts at the bottom right so it can verify each endpoint against an already identified neighbour. Calibration never switches character sets or enables UTF-8. An unknown shape or disagreement leaves the grid unobservable. These checks apply only when the test offers a character grid.

The separate size checks on eight-bit xterm use only uppercase ASCII letters. The runner draws every letter used by the test, including any text shown before erasure, at two positions. Both must match the reviewed normal-size font exactly, and different letters must look different. Only then can the runner compare enlarged letters to the reviewed wide and tall references. These checks leave the encoding and keyboard dialect unchanged and establish no support for Unicode.

For tmux, the same check uses two matching `capture-pane -e -N` copies from the calibrated private pane. For each cell with the alternate character set flag, the reader checks the pinned tmux mapping against a stable capture of the xterm window. The cell must match a unique reference drawn with literal UTF-8 before the test. The recording retains the reference and measurement images. The reader leaves unflagged ASCII unchanged. For hyperlink checks the pane must reproduce the fresh marker and its link before the runner will use the cell metadata.

A tmux pane copy can contain a single tab where the screen has several blank cells. For tab tests, the adapter first verifies a four-column tab. When the copy contains a tab, the adapter reads the main pane’s physical grid with `capture-pane -p -R` between two matching text copies. It checks the width, padding and coordinates of every tab against the visible rows. The recording keeps those rows and excludes scrollback. The reader declines ambiguous layouts, styled text and alternate screens.

The flat VT100 simulator has an optional reader for the character rows passed to its video renderer. The controller enables it only in the pinned build, using a private runtime directory. A read follows a cursor report and requires two identical refreshes with the same request ID. The reader ignores the cursor and attribute bit and refuses scrolling, double-size lines, graphics and nonstandard geometry. Tests that offer a glyph comparison use it even when they expect ASCII, since the firmware might leave graphics on the screen. When a read returns only the current request ID, the runner allows time for scrolling to finish, requests one fresh read and keeps both replies. A cursor report relative to the margins cannot establish an absolute screen position. The simulator's firmware and serial port still handle the test bytes.

For line-drawing demos with individual cell checks, the flat simulator also has a bitmap reader. A fresh screen of printable ASCII supplies one 10 by 20 pixel sample per character. The video-line reader verifies the characters and a fresh marker. The ASCII samples covered by the [reviewed DEC chart](../goldens/vt100-chart/chart.lisp) must match it exactly. The chart supplies the line-drawing shapes independently of the commands under test. The reader checks both cursor blink phases and requires two identical images with the cursor off. An unknown or ambiguous cell prevents a reading. The recording keeps the frames separately from the demo picture. Scored glyph comparisons use their existing reference and raster checks.

Before each eligible test the runner checks a fresh marker, the rightmost column and a cleared screen. The recording includes the raw copies. The readers start with 24 rows and 80 columns. After a request for 132 columns, the Common-Term and flat VT100 text readers require all 132 characters in every display row. The width comes from the screen copy. The PTY can stay at 80 columns during the switch. A return to 80 columns requires a full 80-column copy again. Tests that need cell attributes, a different geometry or a different character repertoire still require a suitable observer.

During a resize the controller checks the terminal window against the PTY size. In urxvt the text occupies a separate child window. The controller tracks that same window from startup, allowing a gap smaller than one cell below its last complete row. The cursor reply used to grade the test comes from the terminal.

The mode 2048 notification test asks for a mode report before it resizes the window. If that request gets only a delivery confirmation, a controller with resize support can still check the actual notification. A missing or incorrect size message after a verified resize fails the test. A correct message still leaves the mode report unconfirmed. A lost delivery confirmation stops the test before the resize.

For glyph tests the planner requests the calibrated capture profile where available. Some terminals can receive the complete drawing sequence but lack an approved raster comparison. Those tests can be exercised and still have an unobservable result. The run count measures execution. It does not establish that the picture was correct.

The VT100 simulator and its host both use Ctrl+S and Ctrl+Q to pause and resume serial traffic. For an isolated keyboard test the runner temporarily disables the host’s stop and start characters. It checks the settings before and after each tap. The tap must reach the focused window and the actual input must include DC3 (19) or DC1 (17). A missing control byte leaves the comparison inconclusive.

After a Ctrl+S measurement, cleanup sends Ctrl+Q to the same window and checks for a separate DC1. This byte never enters the comparison. The runner restores and verifies the original settings even when the test fails. The normal delivery and reset checks still apply.

The two Escape hold cases use a fresh private display. XRecord must show the press and release at the focused simulator window, with the requested repeat setting and every host repeat accounted for. This count describes events delivered to the window. The simulator discards SDL repeat notifications and the original VT100 keyboard excludes Escape from automatic repeat. A single Escape byte contradicts the required press and release reports for every repeat count.

Some keyboard shortcuts affect the terminal window itself. Alacritty opens search on Ctrl+Shift+F and changes font size on Ctrl+=. WezTerm opens Quick Select on Ctrl+Shift+Space. The controller leaves these bindings in effect during each test. During cleanup it dismisses local overlays or resets the font and verifies the original geometry.

The matrix planner gives selected tab, window, split and editor shortcuts two fresh launches each on the private X11 display. The terminal can start a small [helper](../scripts/e2e-shortcut.py) as its default program or editor. An editor launch must name that instance’s own configuration file. The helper never edits it. The controller checks the original key events, the new process and its separate foreground terminal, then waits for the helper to exit. The original program must still be running on its original terminal, with the original size and focus restored. It supplies the bytes for the comparison. A shortcut that consumes the key can therefore fail a test that expects input.

In Ghostty, the isolated launch checks hide the GTK tab bar to keep the original grid at 24 rows. Ctrl+Shift+T still opens a tab and must start a new foreground program. After it exits, the controller samples the terminal size for half a second and restarts that interval if the size changes. The original window, focus and cursor checks must still pass.

Kitty’s Ctrl+Shift+Escape opens its own command shell. In that case the controller uses the instance’s private socket to identify the new pane, check its foreground process and verify which pane and tab opened it. It closes only that new pane by ID. The original program must regain the whole grid and keep keyboard focus. The recorded proof includes the pane, tab, terminal and process IDs. It omits the shell environment.

On the private display, WezTerm’s Ctrl+Shift+M test also checks the original window immediately after the tap and again before cleanup. If the window disappears, moves or loses focus, the controller rejects the measurement. Shortcuts that close the test program remain blocked.

Before continuing a session after a key press, the controller taps an unmodified `a` and checks that the application receives exactly byte 97. A search field or input method can intercept keys even when the terminal still answers cursor reports. The check is recorded separately from the test transcript. If it fails, the session stops and the batch must be rerun in smaller groups or isolated launches.

Some terminals buffer parser replies during synchronized output. For a timed animation followed immediately by an explicit release, the controller can record the held frames while waiting for a reply. It requires that reply after release before sending another query. The recording marks the timing as unconfirmed. Static snapshots still require a parser reply before capture.

`selection.tsv` lists the planned cases and exclusions. `attempts.tsv` records the final output path for each requested case. With `--split-on-error`, the runner retries every case in a failed batch. When the controller identifies a selected case in a cold launch, the runner retries it separately and keeps the other cases together. If that group also fails or the controller cannot identify the case, the runner halves the group. A failing session of one case gets an isolated retry. A blank output path means the acquisition failed. Inspect the job logs and follow the evidence review and packing procedure before including any new runs in reports.

### Diagnose Foot’s Escape repeat handling on Linux

The optional `foot-escape-test` package builds a separate Foot binary and a private Wayland input helper. It leaves the stock terminal and the development shell unchanged. Use a new scratch directory for each run.

```sh
scratch=$(mktemp -d)
nix build .#foot-escape-test --out-link "$scratch/fixture"
scripts/dev-env -- python3 -IB scripts/e2e-dispatch.py --runners 1 -- \
  python3 -IB tests/foot-escape-repeat.py --fixture "$scratch/fixture" \
  --out "$scratch/diagnostic"
```

The test holds Escape in a private headless Sway session. Before Foot encodes a key, a counter records how many repeats it processes for the requested hold. A separate program in the terminal reads the bytes from its raw PTY without access to the counter. After Foot exits, the runner’s normal Escape hold check compares the recorded bytes with the count for Kitty keyboard flags 1 and 3. A control with flags 0 checks plain Escape bytes. It also checks that an unarmed counter stays silent and that a malformed request closes the channel.

The counter is off by default. It accepts only a single unmodified Escape hold per request and returns only the count over a private socket. The diagnostic prints the trial counts, writes a log under `$scratch/diagnostic` and never creates a conformance recording. The matrix uses the stock terminal and the passive timing checks described above.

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
