#!/usr/bin/env python3
"""Plan and run the overview comparisons. All output stays in scratch."""
import argparse
import csv
from collections import defaultdict
from dataclasses import dataclass, replace
import hashlib
import io
from pathlib import Path
import re
import subprocess
import sys
import tempfile
from typing import NamedTuple

ROOT = Path(__file__).resolve().parents[1]


@dataclass(frozen=True)
class Job:
    subject: str
    standard: str
    adapter: str
    route: str
    cases: tuple
    default_profile: str

    def arguments(self, out):
        base = ['bin/ttest', 'e2e', '--subject', self.subject, '--terminal', self.adapter,
                '--standard', self.standard, '--include-draft', '--out', str(out / 'run.lisp'),
                '--work-dir', str(out / 'work'), '--watchdog', '3600', '--timeout', '3600']
        if self.default_profile == 'm4-glyph' or self.route == 'glyph':
            base.extend(['--render-profile', 'm4-glyph'])
        if self.route == 'session':
            base.append('--session')
        elif self.route == 'single':
            base.extend(['--repeat-captures', '1'])
        elif self.route == 'telnet':
            base = ['ttest-e2e-netns', '--', *base]
        elif self.route == 'library':
            return ['bin/ttest', 'run', '--subject', self.subject, '--backend', self.adapter, '--standard', self.standard,
                    '--include-draft', '--out', str(out / 'run.lisp')]
        elif self.route in ('pair', 'glyph'):
            base.extend(['--repeat-captures', '2'])
        else:
            raise ValueError(f'Unknown route {self.route}')
        for case in self.cases:
            base.extend(['--case', case])
        return base


def selection_key(row):
    return tuple(row[k] for k in ('subject', 'standard', 'case', 'source', 'group'))


def shared_key(row):
    return row['subject'], row['case'], row['source'], row['group']


def batch_cases(families, dependencies, limit):
    """Keep catalogue order and whole behaviours. Break ties by cold starts.

    Each batch runs every prerequisite once, including prerequisite cases
    excluded from the list of roots by a coverage filter. Choose the fewest
    batches, then the fewest total cases after the runner expands them.
    """
    blocks = list(families.values())
    if limit is None or sum(map(len, blocks)) <= limit:
        yield tuple(case for block in blocks for case in block)
        return

    # Best suffix starting at each behaviour. An oversized family still
    # travels alone. Favour the longest prefix when both costs are equal.
    n = len(blocks)
    ends = [None] * n
    costs = [(0, 0)] * (n + 1)
    for start in range(n - 1, -1, -1):
        roots, expanded = 0, set()
        for i in range(start, n):
            roots += len(blocks[i])
            if i > start and roots > limit:
                break
            for case in blocks[i]:
                expanded.add(case)
                expanded.update(dependencies.get(case, ()))
            batches, launches = costs[i + 1]
            cost = 1 + batches, len(expanded) + launches
            if ends[start] is None or cost <= costs[start]:
                costs[start], ends[start] = cost, i + 1
    start = 0
    while start < n:
        yield tuple(case for block in blocks[start:ends[start]] for case in block)
        start = ends[start]


class Coverage(NamedTuple):
    state: str
    run: str
    kind: str = ''
    paired_row: str = ''
    skipped_grid: bool = False
    shared: bool = False

    @classmethod
    def from_audit(cls, row):
        # Refresh the owning target only. Replaying the same test on every
        # inheriting target would leave the old direct record in place.
        skipped = (row['state'] == 'executed' and row['outcome'] == 'pass'
                   and row['recorded_standard'] == row['standard']
                   and row['reason'].startswith(('grid assertions skipped: no route:',
                                                 'grid reader unavailable: ',
                                                 'absolute cursor unavailable: ')))
        shared = row['state'] == 'executed' and row['recorded_standard'] != row['standard']
        return cls(row['state'], row['run'], row['kind'], row['paired_row'], skipped, shared)


def coverage_for(coverage, row):
    key = selection_key(row)
    if key not in coverage:
        raise ValueError(f'Catalogue and evidence selections differ at {key}')
    return Coverage(*coverage[key])


def shared_grid_routes(coverage):
    """Preserve the launches behind shared rows, including those outside --standard."""
    routes = defaultdict(set)
    for (subject, _, case, source, group), record in coverage.items():
        receipt = Coverage(*record)
        # Another target's own direct execution stays local. Only inherited
        # rows can switch to the newer recording at the same evidence rank.
        if receipt.shared:
            routes[subject, case, source, group].add(receipt.kind)
    return routes


def mixed_row_families(by_behaviour, coverage):
    """Find measured siblings worth replaying under the new capture policy."""
    refresh = set()
    for behaviour, members in by_behaviour.items():
        required = [coverage_for(coverage, row) for row in members if row['family']]
        # An earlier failure may have prevented a complete measurement.
        # Repeating its siblings cannot repair that gap or a missing row.
        if not all(r.state == 'executed' for r in required):
            continue
        pairs = [r.paired_row for r in required if r.kind == 'pair']
        if (pairs and all(measured == 'yes' for measured in pairs)
                and any(r.kind in ('session', 'single') for r in required)):
            refresh.add(behaviour)
    return refresh


def plan(rows, limit=64, distinct=False, coverage=None, survey=False, unrecorded=False,
         upgrade_rows=False, refresh_siblings=False, recheck_grids=False):
    """Route each case independently. A key gap must not drop its siblings."""
    if refresh_siblings and not upgrade_rows:
        raise ValueError('Refreshing siblings requires a row upgrade')
    if upgrade_rows and (coverage is None or survey or unrecorded):
        raise ValueError('Row upgrades require verified coverage and two launches')
    if recheck_grids and (coverage is None or upgrade_rows or unrecorded):
        raise ValueError('Grid rechecks require verified coverage and a separate selection')
    cells = defaultdict(list)
    dependencies = defaultdict(dict)
    for row in rows:
        cells[row['subject'], row['standard'], row['adapter']].append(row)
    jobs, gaps, owners = [], [], {}
    # A runtime applicability probe applies only to the target that ran
    # it. When one target has already returned N/A, probe every outstanding
    # target in the same group, including when --standard filters the plan.
    local_probes = {
        (subject, case, source, group)
        for (subject, _, case, source, group), receipt in (coverage or {}).items()
        if receipt[0] == 'not-applicable'
    } if distinct else set()
    replay = shared_grid_routes(coverage) if recheck_grids and not survey else None
    planned = []
    profiles = {}
    for (subject, standard, adapter), members in cells.items():
        # The controller declares how it can launch each case. The planner
        # only combines requirements and applies the requested replay count.
        declared = {row['default_profile'] for row in members}
        if len(declared) != 1:
            raise ValueError(f'{subject} {standard} conflicting default render profiles')
        profile, = declared
        profiles[subject, standard, adapter] = profile
        by_behaviour = defaultdict(list)
        for row in members:
            by_behaviour[row['behaviour']].append(row)

        refresh = mixed_row_families(by_behaviour, coverage) if refresh_siblings else set()

        def classify(row, needed, stack=()):
            if row['inapplicable']:
                return 'inapplicable', row['inapplicable']
            route = row['acquisition']
            if route in ('library', 'telnet') and not profile:
                return route, ''
            if route not in ('session', 'single', 'pair', 'glyph') or profile not in ('m3-static', 'm4-glyph'):
                raise ValueError(f'{subject} {standard} invalid acquisition {route} with {profile}')
            # Survey and evidence-based retries need a controller
            # receipt for unavailable keys. Keep the requested replay count.
            if row['unmapped_key'] and not survey and coverage is None:
                return 'blocked', 'no admitted key for ' + row['unmapped_key']
            if row['family'] and not survey and route != 'glyph':
                route = 'pair'
            # Rechecking the screen also records the prerequisites. Keep
            # any fresh launches already used for either, unless surveying.
            if replay is not None and route in ('session', 'single'):
                prior = replay.get(shared_key(row), set()) | {coverage_for(coverage, row).kind}
                if 'pair' in prior:
                    route = 'pair'
                elif 'single' in prior:
                    route = 'single'
            for dependency in filter(None, row['assumes'].split(',')):
                if dependency in stack or dependency not in by_behaviour:
                    raise ValueError(f'{subject} {standard} invalid prerequisite {dependency}')
                for case in by_behaviour[dependency]:
                    needed.add(case['case'])
                    required, reason = classify(case, needed, (*stack, dependency))
                    if shared_key(case) in local_probes:
                        local_probes.add(shared_key(row))
                    if required in ('inapplicable', 'blocked'):
                        return 'blocked', f'{dependency} requires {reason}'
                    if (required == 'glyph' or required == 'pair' and route != 'glyph'
                            or required == 'single' and route == 'session'):
                        route = required
            return route, ''

        for row in members:
            needed = set()
            route, reason = classify(row, needed)
            case = row['case']
            if coverage is not None:
                # Keep the full roster for dependency and isolation checks,
                # even when all cases of a prerequisite have already run.
                receipt = coverage_for(coverage, row)
                state, run = receipt.state, receipt.run
                if recheck_grids and not receipt.skipped_grid:
                    gaps.append((subject, standard, case, 'outside-grid-recheck', run))
                    continue
                # The audit only admits a pair after checking both launches.
                # Failure at an early step can prevent a complete measurement
                # for scoring even when both launches exercised the test.
                needs_pair = (row['family'] and route in ('pair', 'glyph')
                              and not survey and not unrecorded
                              and (receipt.kind != 'pair' or row['behaviour'] in refresh))
                if upgrade_rows and not (state == 'executed' and needs_pair):
                    gaps.append((subject, standard, case, 'outside-row-upgrade', run))
                    continue
                if state == 'not-applicable' or (state == 'executed' and not needs_pair and not recheck_grids):
                    gaps.append((subject, standard, case, 'already-run' if state == 'executed' else state, run))
                    continue
                if unrecorded and state in ('unobserved', 'prerequisite'):
                    gaps.append((subject, standard, case, state, run))
                    continue
            if reason:
                gaps.append((subject, standard, case, route, reason))
                continue
            key = shared_key(row)
            # Prefer the defining target over a profile that inherits this
            # test. Pick from the actual candidates after applying filters.
            if key not in owners or standard == row.get('origin'):
                owners[key] = standard
            if needed:
                dependencies[subject, standard, adapter][case] = needed
            planned.append((row, route, key))

    batches = defaultdict(lambda: defaultdict(lambda: defaultdict(list)))
    for row, route, key in planned:
        subject, standard, case = row['subject'], row['standard'], row['case']
        # Sharing optimises scheduling only. The report rechecks the sealed
        # evidence and the complete resolution before counting a case.
        if distinct and owners[key] != standard and route != 'library' and key not in local_probes:
            gaps.append((subject, standard, case, 'shared-selection', owners[key]))
            continue
        # The private child or editor belongs only to the named case.
        # Never launch ordinary keyboard rows under that configuration.
        private = case if row['isolation'] == 'isolated-shortcut' else None
        batches[subject, standard, row['adapter']][route, private][row['behaviour']].append(case)
    for (subject, standard, adapter), groups in batches.items():
        for (route, _), families in groups.items():
            size = None if route in ('library', 'telnet') else limit
            for batch in batch_cases(families, dependencies[subject, standard, adapter], size):
                jobs.append(Job(subject, standard, adapter, route, batch, profiles[subject, standard, adapter]))
    return jobs, gaps


def catalogue(subjects, standards):
    text = subprocess.check_output(['sbcl', '--script', 'scripts/matrix-plan.lisp', *subjects],
                                   cwd=ROOT, text=True)
    rows = list(csv.DictReader(io.StringIO(text), delimiter='\t', quoting=csv.QUOTE_NONE))
    unknown = set(standards) - {row['standard'] for row in rows}
    if unknown:
        raise ValueError(f'No selected matrix cell for {sorted(unknown)}')
    return [r for r in rows if not standards or r['standard'] in standards]


def verified_coverage():
    """Only the normal report reader decides what can be reused."""
    args = ['sbcl', '--dynamic-space-size', '6200', '--script', 'scripts/matrix-coverage.lisp']
    index = {}
    with subprocess.Popen(args, cwd=ROOT, text=True, stdout=subprocess.PIPE) as reader:
        for row in csv.DictReader(reader.stdout, delimiter='\t', quoting=csv.QUOTE_NONE):
            key = selection_key(row)
            if key in index:
                raise ValueError(f'Duplicate audited selection {key}')
            index[key] = Coverage.from_audit(row)
        if reader.wait():
            raise subprocess.CalledProcessError(reader.returncode, args)
    return index


def includes_cases(path, cases):
    """Check the runner wrote the requested rows, allowing added prerequisites.

    The runner verifies its own seal. This checks selection completeness,
    independently of the status code or a test's outcome.
    """
    with path.open(encoding='utf-8') as stream:
        ids = [match[1] for line in stream
               if (match := re.match(r'^\(result :test "([^"]+)" ', line))]
    return len(ids) == len(set(ids)) and set(cases).issubset(ids)


def execute(job, scratch):
    """Return the sealed run path, or the location of a possible failure receipt."""
    tag = hashlib.sha256('\n'.join(job.cases).encode()).hexdigest()[:12]
    base = scratch / job.subject / job.standard
    base.mkdir(parents=True, exist_ok=True)
    out = Path(tempfile.mkdtemp(dir=base, prefix=f'{job.route}-{tag}-'))
    print(f'{job.subject} {job.standard} {job.route} {len(job.cases)} {out}', flush=True)
    (out / 'cases').write_text('\n'.join(job.cases) + '\n')
    with (out / 'log').open('wb') as stream:
        result = subprocess.run(job.arguments(out), cwd=ROOT, stdout=stream, stderr=subprocess.STDOUT)
    files = ['run.lisp']
    if job.route in ('pair', 'glyph', 'telnet'):
        files.append('run.lisp.repeat.lisp')
    valid = result.returncode == 0 and all(
        (out / name).is_file()
        and (job.route == 'library' or (out / (name + '.complete.lisp')).is_file())
        and includes_cases(out / name, job.cases) for name in files)
    if not valid:
        print(f'Incomplete acquisition in {out}, exit {result.returncode}', file=sys.stderr, flush=True)
        return None, out / 'work' / 'failure.lisp'
    return out / 'run.lisp', None


def failed_case(job, receipt):
    """Only the controller's case field can suggest a split, never a log message."""
    if job.route not in ('single', 'pair', 'glyph') or receipt is None or not receipt.is_file():
        return None
    try:
        with receipt.open('rb') as stream:
            header = stream.read(1024)
        match = re.match(rb'^\(:status :error :case "([^"\\]+)" :instance "', header)
        name = match[1].decode('ascii') if match else None
    except (OSError, UnicodeDecodeError):
        return None
    # The failed instance might be an implicit prerequisite. Never add
    # an unrequested root or assume the other instances were successful.
    return name if name in job.cases else None


def acquire(job, scratch, split=False, *, isolate=True):
    """Return leaf jobs and their actual output paths. Never keep a partial batch."""
    run, receipt = execute(job, scratch)
    if run or not split or job.route in ('library', 'telnet'):
        yield job, run
    elif len(job.cases) > 1:
        hit = failed_case(job, receipt) if isolate and len(job.cases) > 2 else None
        if hit:
            # Retry every root in a new launch. Bisect if the remaining
            # batch also fails, to bound work when many cases are broken.
            rest = tuple(case for case in job.cases if case != hit)
            yield from acquire(replace(job, cases=rest), scratch, split=True, isolate=False)
            yield from acquire(replace(job, cases=(hit,)), scratch, split=True)
        else:
            middle = len(job.cases) // 2
            for cases in (job.cases[:middle], job.cases[middle:]):
                yield from acquire(replace(job, cases=cases), scratch, split=True)
    elif job.route == 'session':
        yield from acquire(replace(job, route='single'), scratch)
    else:
        yield job, None


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--subject', action='append', default=[])
    parser.add_argument('--standard', action='append', default=[])
    parser.add_argument('--route', action='append', choices=('session', 'single', 'pair', 'glyph', 'telnet', 'library'))
    parser.add_argument('--distinct', action='store_true', help='schedule matching resolutions once per subject')
    remaining = parser.add_mutually_exclusive_group()
    remaining.add_argument('--missing', action='store_true', help='retry open cases including recorded blockers')
    remaining.add_argument('--unrecorded', action='store_true', help='run only cases with missing records or errors')
    remaining.add_argument('--recheck-grids', action='store_true',
                           help='retry direct passes with unread cells, attributes or absolute cursor positions')
    remaining.add_argument('--upgrade-rows', action='store_true',
                           help='repeat previously exercised keyboard rows that lack a cold pair')
    parser.add_argument('--refresh-siblings', action='store_true',
                        help='with --upgrade-rows, repeat measured siblings under the same capture policy')
    parser.add_argument('--survey', action='store_true',
                        help='allow single keyboard captures and grid rechecks with fewer launches')
    parser.add_argument('--split-on-error', action='store_true', help='isolate failed batches in new launches')
    parser.add_argument('--limit', type=int, default=64, help='batch size, preserving whole behaviours')
    parser.add_argument('--run', type=Path, metavar='NEW-DIR', help='acquire under a dispatcher lease')
    args = parser.parse_args()
    if args.refresh_siblings and not args.upgrade_rows:
        parser.error('--refresh-siblings requires --upgrade-rows')
    if args.upgrade_rows and args.survey:
        parser.error('--upgrade-rows requires two launches and cannot be combined with --survey')
    if args.limit < 1:
        parser.error('--limit must be positive')
    rows = catalogue(list(dict.fromkeys(args.subject)), args.standard)
    retry = args.missing or args.unrecorded or args.upgrade_rows or args.recheck_grids
    coverage = verified_coverage() if retry else None
    jobs, gaps = plan(rows, args.limit, args.distinct, coverage, args.survey, args.unrecorded,
                      args.upgrade_rows, args.refresh_siblings, args.recheck_grids)
    if args.route:
        gaps.extend((j.subject, j.standard, c, 'route-filter', j.route)
                    for j in jobs if j.route not in args.route for c in j.cases)
        jobs = [j for j in jobs if j.route in args.route]
    if args.run:
        out = args.run.resolve()
        if 'results' in out.parts or out.is_relative_to(ROOT):
            parser.error('choose a scratch directory outside the repository and results')
        if any(j.route != 'library' for j in jobs):
            subprocess.run([sys.executable, '-IB', 'scripts/e2e-dispatch.py', '--check'], cwd=ROOT, check=True)
        out.mkdir(mode=0o700, parents=True)
        with (out / 'selection.tsv').open('w') as stream:
            writer = csv.writer(stream, delimiter='\t', lineterminator='\n')
            writer.writerow(['subject', 'standard', 'case', 'state', 'reason'])
            writer.writerows(gaps)
            for job in jobs:
                writer.writerows((job.subject, job.standard, c, job.route, '') for c in job.cases)
        failures = 0
        with (out / 'attempts.tsv').open('w') as stream:
            writer = csv.writer(stream, delimiter='\t', lineterminator='\n')
            writer.writerow(['subject', 'standard', 'case', 'route', 'run'])
            for batch in jobs:
                for job, run in acquire(batch, out, args.split_on_error):
                    failures += run is None
                    writer.writerows((job.subject, job.standard, case, job.route, run) for case in job.cases)
                    stream.flush()
        print(f'{len(jobs)} planned jobs, {failures} incomplete. See {out / "selection.tsv"} for exclusions.')
        return int(bool(failures))
    for job in jobs:
        print(job.subject, job.standard, job.route, len(job.cases), sep='\t')
    print(f'{len(jobs)} jobs for {sum(len(j.cases) for j in jobs)} cases', file=sys.stderr)
    for state in sorted({row[3] for row in gaps}):
        print(f'{sum(row[3] == state for row in gaps)} {state}', file=sys.stderr)
    return 0


if __name__ == '__main__':
    sys.exit(main())
