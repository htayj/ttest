"""A partial keyboard or display route must not consume unrelated tests."""
from pathlib import Path
import runpy
import subprocess
import tempfile
import unittest
from unittest.mock import patch

matrix = runpy.run_path(str(Path(__file__).resolve().parents[1] / 'scripts/matrix-acquire.py'))
plan = matrix['plan']


def case(name, behaviour='family', **overrides):
    row = dict(subject='xterm-102', adapter='xterm', standard='target', behaviour=behaviour,
               case=name, group='scope', source='source', inapplicable='', unmapped_key='',
               isolation='', visual='', family='', assumes='')
    row.update(overrides)
    row.setdefault('acquisition', 'single' if row['isolation'] else 'session')
    row.setdefault('default_profile', 'm3-static')
    return row


class MatrixTests(unittest.TestCase):
    def test_shortcut_pairs_keep_their_own_configuration(self):
        rows = [case('normal', acquisition='pair'),
                case('launch', isolation='isolated-shortcut', acquisition='pair'),
                case('editor', isolation='isolated-shortcut', acquisition='pair'),
                case('ordinary', acquisition='pair')]
        for survey in (False, True):
            jobs, gaps = plan(rows, survey=survey)
            self.assertEqual(gaps, [])
            self.assertEqual([(j.route, j.cases) for j in jobs],
                             [('pair', ('normal', 'ordinary')), ('pair', ('launch',)), ('pair', ('editor',))])

    def test_only_unrecorded_does_not_retry_blockers(self):
        states = ('unobserved', 'prerequisite', 'missing', 'error')
        rows = [case(state) for state in states]
        coverage = {matrix['selection_key'](r): (r['case'], 'run') for r in rows}
        jobs, gaps = plan(rows, coverage=coverage, unrecorded=True)
        self.assertEqual(jobs[0].cases, ('missing', 'error'))
        self.assertEqual([gap[3] for gap in gaps], ['unobserved', 'prerequisite'])

    def test_shared_selections_prefer_the_defining_standard(self):
        profile = case('x', standard='profile', origin='base')
        base = dict(profile, standard='base')
        jobs, gaps = plan([profile, base], distinct=True)
        self.assertEqual([j.standard for j in jobs], ['base'])
        self.assertEqual(gaps[0][3:], ('shared-selection', 'base'))
        jobs, _ = plan([profile], distinct=True)
        self.assertEqual([j.standard for j in jobs], ['profile'])
        jobs, _ = plan([profile, dict(base, inapplicable='level')], distinct=True)
        self.assertEqual([j.standard for j in jobs], ['profile'])
        jobs, _ = plan([dict(r, adapter='ghostty-vt', acquisition='library', default_profile='') for r in [profile, base]], distinct=True)
        self.assertEqual([j.standard for j in jobs], ['profile', 'base'])

    def test_success_requires_all_selected_ids_once(self):
        check = matrix['includes_cases']
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / 'run.lisp'
            row = '(result :test "a#demo" :outcome :fail)\n'
            path.write_text('(run :id "test")\n' + row)
            self.assertFalse(check(path, ('a#demo', 'b#test')))
            self.assertTrue(check(path, ('a#demo',)))
            path.write_text(row + row)
            self.assertFalse(check(path, ('a#demo',)))
            path.write_text('(result :test "extra" :outcome :pass)\n' + row)
            self.assertTrue(check(path, ('a#demo',)))

    def test_batch_boundary_avoids_restarting_a_prerequisite(self):
        rows = [case('first', 'a'), case('second', 'b'), case('prerequisite', 'c'),
                case('dependent', 'd', assumes='c'), case('last', 'e')]
        jobs, _ = plan(rows, limit=3)
        self.assertEqual([j.cases for j in jobs],
                         [('first', 'second'), ('prerequisite', 'dependent', 'last')])
        # When both boundaries cost the same, keep the original longer prefix.
        rows[3]['assumes'] = ''
        self.assertEqual([j.cases for j in plan(rows, limit=3)[0]],
                         [('first', 'second', 'prerequisite'), ('dependent', 'last')])

    def test_group_transitive_dependencies_even_when_already_covered(self):
        rows = [case('setup', 'a'), case('via', 'b', assumes='a'),
                case('one', 'c'), case('two', 'd'), case('three', 'e', assumes='b'),
                case('four', 'f', assumes='a'), case('five', 'g')]
        coverage = {matrix['selection_key'](r): ('executed' if i < 2 else 'missing', 'run')
                    for i, r in enumerate(rows)}
        jobs, gaps = plan(rows, limit=3, coverage=coverage)
        self.assertEqual([j.cases for j in jobs], [('one', 'two'), ('three', 'four', 'five')])
        self.assertEqual([r[2] for r in gaps], ['setup', 'via'])

    def test_recheck_absolute_cursor_preserves_direct_pairs(self):
        rows = [case('direct', 'a'), case('shared', 'b'), case('failure', 'c'), case('policy', 'd')]
        base = dict(state='executed', outcome='pass', run='r', standard='target',
                    recorded_standard='target', kind='pair', paired_row='',
                    reason='absolute cursor unavailable: check skipped in origin mode')
        changes = [{}, {'recorded_standard': 'base'}, {'outcome': 'fail'},
                   {'reason': "grid assertions skipped: the terminal's policy refuses DECRQCRA"}]
        coverage = {matrix['selection_key'](row): matrix['Coverage'].from_audit(dict(base, **delta))
                    for row, delta in zip(rows, changes)}
        jobs, gaps = plan(rows, coverage=coverage, recheck_grids=True)
        self.assertEqual([(j.route, j.cases) for j in jobs], [('pair', ('direct',))])
        self.assertEqual(len(gaps), 3)

    def test_recheck_partial_grid_readers(self):
        base = dict(state='executed', outcome='pass', run='r', standard='target',
                    recorded_standard='target', kind='pair', paired_row='',
                    reason='grid reader unavailable: screen print cannot read U+2500')
        for changes, expected in [({}, True), ({'recorded_standard': 'base'}, False),
                                  ({'outcome': 'fail'}, False), ({'state': 'prerequisite'}, False)]:
            receipt = matrix['Coverage'].from_audit(dict(base, **changes))
            self.assertEqual(receipt.skipped_grid, expected)

    def test_recheck_grids_only_owns_direct_passes_with_a_missing_reader(self):
        reason = 'grid assertions skipped: no route: needs one of :grid, :checksum'
        rows = [case('asked', 'a'), case('other', 'b'), case('shared', 'c'),
                case('failed', 'd'), case('blocked', 'e'), case('policy', 'f'),
                case('isolated', 'g', assumes='setup'), case('prerequisite', 'setup', isolation='ris')]
        changes = [{}, {'reason': ''}, {'recorded_standard': 'base'}, {'outcome': 'fail'},
                   {'state': 'prerequisite'}, {'reason': 'grid assertions skipped: policy refusal'},
                   {}, {'reason': ''}]
        base = dict(state='executed', outcome='pass', run='r', standard='target',
                    recorded_standard='target', reason=reason, kind='session', paired_row='')
        coverage = {matrix['selection_key'](row): matrix['Coverage'].from_audit(dict(base, **delta))
                    for row, delta in zip(rows, changes)}
        jobs, gaps = plan(rows, coverage=coverage, recheck_grids=True)
        self.assertEqual([(j.route, j.cases) for j in jobs], [('session', ('asked',)), ('single', ('isolated',))])
        self.assertEqual(len(gaps), len(rows) - 2)
        self.assertEqual([j.cases for j in plan(rows, coverage=coverage)[0]], [('blocked',)])
        for opts in ({}, {'coverage': coverage, 'unrecorded': True}, {'coverage': coverage, 'upgrade_rows': True}):
            with self.assertRaises(ValueError):
                plan(rows, recheck_grids=True, **opts)

    def test_recheck_preserves_each_direct_grid_record_and_render_profile(self):
        rows = [case('x', standard=target, origin='base', acquisition='glyph') for target in ('profile', 'base')]
        covered = {matrix['selection_key'](r): matrix['Coverage']('executed', 'r', 'pair', skipped_grid=True)
                   for r in rows}
        options = dict(coverage=covered, recheck_grids=True)
        jobs, gaps = plan(rows, **options)
        self.assertEqual([(j.standard, j.route) for j in jobs], [('profile', 'glyph'), ('base', 'glyph')])
        self.assertFalse(gaps)
        self.assertEqual([j.standard for j in plan(rows, distinct=True, **options)[0]], ['base'])

    def test_grid_rechecks_keep_cold_launches_for_cases_and_prerequisites(self):
        rows = [case('paired', 'a'), case('paired-isolated', 'b', isolation='ris'),
                case('cold', 'c'), case('depends', 'd', assumes='via'),
                case('via', 'via', assumes='setup'), case('before', 'setup'),
                case('required', 'e', acquisition='pair'), case('glyph', 'f', acquisition='glyph')]
        kinds = ['pair', 'pair', 'single', 'session', 'session', 'pair', 'session', 'pair']
        coverage = {matrix['selection_key'](r): matrix['Coverage'](
            'executed', 'r', kind, skipped_grid=r['case'] not in ('before', 'via'))
            for r, kind in zip(rows, kinds)}

        def routes(survey):
            jobs, gaps = plan(rows, coverage=coverage, recheck_grids=True, survey=survey)
            self.assertEqual([g[2] for g in gaps], ['via', 'before'])
            return {c: job.route for job in jobs for c in job.cases}

        self.assertEqual(routes(False), {'paired': 'pair', 'paired-isolated': 'pair', 'cold': 'single',
                                         'depends': 'pair', 'required': 'pair', 'glyph': 'glyph'})
        self.assertEqual(routes(True), {'paired': 'session', 'paired-isolated': 'single', 'cold': 'session',
                                        'depends': 'session', 'required': 'pair', 'glyph': 'glyph'})

    def test_grid_recheck_respects_repeats_on_other_targets(self):
        rows = [case('shared'), case('separate'), case('parent', 'top', assumes='base'),
                case('dependency', 'base'), case('isolated')]
        coverage = {matrix['selection_key'](r): matrix['Coverage'](
            'executed', 'direct', 'session', skipped_grid=r['case'] != 'dependency') for r in rows}

        def add(name, kind='pair', target='outside-filter', shared=True, **changes):
            other = case(name, standard=target, **changes)
            coverage[matrix['selection_key'](other)] = matrix['Coverage'].from_audit(
                dict(state='executed', outcome='pass', run='prior', kind=kind, paired_row='', reason='',
                     standard=target, recorded_standard='origin' if shared else target))

        add('shared')
        add('shared', 'single', target='another-target')
        add('separate', shared=False)
        add('separate', subject='other')
        add('separate', source='other')
        add('separate', group='other')
        add('dependency')
        add('isolated', 'single')
        for data in (coverage, dict(reversed(coverage.items()))):
            jobs, _ = plan(rows, coverage=data, recheck_grids=True)
            self.assertEqual({c: j.route for j in jobs for c in j.cases},
                             {'shared': 'pair', 'separate': 'session', 'parent': 'pair', 'isolated': 'single'})
            jobs, _ = plan(rows, coverage=data, recheck_grids=True, survey=True)
            self.assertEqual({j.route for j in jobs}, {'session'})

    def test_upgrade_only_executed_keyboard_rows_without_pairs(self):
        rows = [case('survey', family='rows'), case('isolated', family='rows', isolation='ris'),
                case('early-failure', family='rows'), case('blocked', family='rows'),
                case('missing', family='rows'), case('demo'),
                case('library', family='rows', adapter='ghostty-vt', acquisition='library', default_profile='')]
        states = [('executed', 'session'), ('executed', 'single'), ('executed', 'pair'),
                  ('unobserved', 'single'), ('missing', ''), ('executed', 'session'), ('executed', 'standard')]
        coverage = {matrix['selection_key'](row): (state, 'run', kind)
                    for row, (state, kind) in zip(rows, states)}
        jobs, gaps = plan(rows, coverage=coverage, upgrade_rows=True)
        self.assertEqual([(j.route, j.cases) for j in jobs], [('pair', ('survey', 'isolated'))])
        self.assertEqual(len(gaps), len(rows) - 2)
        for opts in ({}, {'coverage': coverage, 'survey': True}, {'coverage': coverage, 'unrecorded': True}):
            with self.assertRaises(ValueError):
                plan(rows, upgrade_rows=True, **opts)

    def test_refresh_only_the_measured_siblings_of_upgraded_rows(self):
        rows = [case('old', family='rows'), case('new', family='rows'), case('demo'),
                case('other', 'another', family='rows')]
        paired = ('executed', 'old', 'pair', 'yes')
        warm = ('executed', 'single', 'single', '')
        coverage = {matrix['selection_key'](row): rec for row, rec in zip(rows, [paired, warm, warm, paired])}
        opts = dict(coverage=coverage, upgrade_rows=True)
        self.assertEqual(plan(rows, **opts)[0][0].cases, ('new',))
        with self.assertRaises(ValueError):
            plan(rows, coverage=coverage, refresh_siblings=True)
        opts['refresh_siblings'] = True
        jobs, gaps = plan(rows, limit=1, **opts)
        self.assertEqual([(job.route, job.cases) for job in jobs], [('pair', ('old', 'new'))])
        self.assertEqual([gap[2] for gap in gaps], ['demo', 'other'])
        coverage[matrix['selection_key'](rows[1])] = paired
        self.assertEqual(plan(rows, **opts)[0], [])
        coverage[matrix['selection_key'](rows[1])] = ('executed', 'session', 'session', '')
        for state, kind in [('unobserved', 'session'), ('prerequisite', 'single'),
                            ('executed', 'pair'), ('missing', '')]:
            extra = case('third', family='rows')
            coverage[matrix['selection_key'](extra)] = (state, 'old', kind, '')
            self.assertEqual(plan([*rows, extra], **opts)[0][0].cases, ('new',))

    def test_refresh_keeps_shared_families_together(self):
        rows = [case(name, origin='base', standard=target, family='rows')
                for target in ['inherited', 'base'] for name in ['old', 'new']]
        coverage = {matrix['selection_key'](row): (('executed', 'old', 'pair', 'yes')
                    if row['case'] == 'old' else ('executed', 'new', 'session', '')) for row in rows}
        jobs, _ = plan(rows, distinct=True, coverage=coverage, upgrade_rows=True, refresh_siblings=True)
        self.assertEqual([(job.standard, job.cases) for job in jobs], [('base', ('old', 'new'))])

    def test_skip_only_current_executions_and_recheck_isolation(self):
        rows = [case('dependency', 'a', isolation='startup'), case('dependent', 'b', assumes='a'),
                case('untouched', 'c'), case('failure', 'd')]
        coverage = {matrix['selection_key'](r): (state, 'run1') for r, state in zip(
            rows, ['executed', 'prerequisite', 'unobserved', 'executed'])}
        jobs, excluded = plan(rows, coverage=coverage)
        self.assertEqual([(job.route, job.cases) for job in jobs],
                         [('single', ('dependent',)), ('session', ('untouched',))])
        self.assertEqual([row[2:] for row in excluded],
                         [('dependency', 'already-run', 'run1'), ('failure', 'already-run', 'run1')])
        for key in ('source', 'group', 'subject', 'standard'):
            with self.assertRaisesRegex(ValueError, 'selections differ'):
                plan([dict(rows[0], **{key: 'changed'})], coverage=coverage)

    def test_survey_never_claims_a_pair(self):
        jobs, _ = plan([case('normal', family='rows'), case('isolated', family='rows', isolation='ris'),
                        case('locked', adapter='common-term', acquisition='pair', family='rows')], survey=True)
        self.assertEqual([j.route for j in jobs], ['session', 'single', 'pair'])

    def test_survey_does_not_suppress_a_requested_keyboard_pair(self):
        rows = [case('surveyed', family='rows'), case('proved', family='rows'),
                case('normal'), case('library', adapter='ghostty-vt', acquisition='library', default_profile='', family='rows'),
                case('failed-before-last-step', family='rows'), case('isolated', family='rows')]
        coverage = {matrix['selection_key'](row): ('executed', 'run', kind)
                    for row, kind in zip(rows, ['session', 'pair', 'single', 'standard', 'pair', 'single'])}
        jobs, gaps = plan(rows, coverage=coverage)
        self.assertEqual([(j.route, j.cases) for j in jobs], [('pair', ('surveyed', 'isolated'))])
        self.assertEqual(len(gaps), 4)
        for opts in ({'survey': True}, {'unrecorded': True}):
            self.assertFalse(plan(rows, coverage=coverage, **opts)[0])

    def test_recover_failed_batch_with_fresh_outputs(self):
        job = plan([case('first'), case('bad'), case('last')])[0][0]

        def simulate(batch, scratch):
            return (scratch / batch.cases[0] if 'bad' not in batch.cases else None), None

        acquire = matrix['acquire']
        with patch.dict(acquire.__globals__, execute=simulate):
            outputs = list(acquire(job, Path('fresh'), split=True))
        self.assertEqual([(j.route, j.cases, path) for j, path in outputs],
                         [('session', ('first',), Path('fresh/first')),
                          ('single', ('bad',), None), ('session', ('last',), Path('fresh/last'))])

    def test_controller_failure_isolates_only_the_named_root(self):
        acquire = matrix['acquire']
        roots = tuple(f'k#{i}' for i in range(64))
        job = matrix['Job']('vt', 'target', 'vt100', 'pair', roots, 'm4-glyph')
        calls = []

        def simulate(argv, **_):
            out = Path(argv[argv.index('--out') + 1])
            cases = tuple(arg for i, arg in enumerate(argv) if argv[i-1] == '--case')
            calls.append((cases, out))
            self.assertEqual(argv[argv.index('--repeat-captures') + 1], '2')
            self.assertEqual(argv[argv.index('--render-profile') + 1], 'm4-glyph')
            results = ''.join(f'(result :test "{c}" :outcome :fail)\n' for c in cases)
            out.write_text(results)
            Path(str(out) + '.complete.lisp').touch()
            # A completed primary with a failed second launch cannot be kept.
            if 'k#37' in cases:
                work = Path(argv[argv.index('--work-dir') + 1])
                work.mkdir()
                (work / 'failure.lisp').write_text(
                    '(:status :error :case "k#37" :instance "run/2/38" :reason "aborted")\n')
                return subprocess.CompletedProcess(argv, 2)
            Path(str(out) + '.repeat.lisp').write_text(results)
            Path(str(out) + '.repeat.lisp.complete.lisp').touch()
            return subprocess.CompletedProcess(argv, 0)

        with tempfile.TemporaryDirectory() as directory, patch('subprocess.run', simulate), patch('builtins.print'):
            outputs = list(acquire(job, Path(directory), split=True))
            self.assertEqual([cases for cases, _ in calls], [roots, roots[:37] + roots[38:], ('k#37',)])
            self.assertEqual(len({out for _, out in calls}), 3)
            self.assertEqual([run for _, run in outputs], [calls[1][1], None])

    def test_split_hint_does_not_accept_unrequested_or_ambiguous_names(self):
        job = matrix['Job']('x', 'target', 'xterm', 'single', ('a', 'b', 'c'), 'm3-static')
        identify = matrix['failed_case']
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / 'failure.lisp'
            self.assertIsNone(identify(job, path))
            for data in (b'(:status :error :case "dependency" :instance "r/1/3" :reason "b")',
                         b'(:status :error :case "b"', b'(:status :ok :case "b" :instance "id")',
                         b'log (:status :error :case "b" :instance "id")',
                         b'(:status :error :case "\xff" :instance "id")'):
                path.write_bytes(data)
                self.assertIsNone(identify(job, path))

    def test_repeated_errors_return_to_bisection(self):
        acquire = matrix['acquire']
        job = matrix['Job']('x', 'target', 'xterm', 'glyph', tuple('abcdefg'), 'm3-static')
        calls = []

        def simulate(batch, scratch):
            calls.append(batch.cases)
            receipt = scratch / 'failure.lisp'
            receipt.write_text(f'(:status :error :case "{batch.cases[0]}" :instance "r/1/1" :reason "lost")')
            return None, receipt

        with tempfile.TemporaryDirectory() as directory, patch.dict(acquire.__globals__, execute=simulate):
            outputs = list(acquire(job, Path(directory), split=True))
            self.assertEqual(calls[:3], [job.cases, tuple('bcdefg'), tuple('bcd')])
            self.assertCountEqual([batch.cases for batch, run in outputs if not run], [(c,) for c in job.cases])

    def test_unmapped_key_does_not_drop_family_or_other_cases(self):
        rows = [case('first', family='rows'), case('absent', family='rows', unmapped_key='f35'),
                case('last', family='rows'), case('other', 'text'), case('reset', 'sensitive', isolation='ris')]
        jobs, gaps = plan(rows, limit=1)
        self.assertEqual([(job.route, job.cases) for job in jobs],
                         [('pair', ('first', 'last')), ('session', ('other',)), ('single', ('reset',))])
        self.assertEqual([r[2:4] for r in gaps], [('absent', 'blocked')])
        survey, _ = plan(rows, survey=True)
        self.assertIn('absent', [item for job in survey for item in job.cases])

    def test_unrecorded_collects_stimulus_gaps_without_losing_pairs(self):
        rows = [case('first', 'a', family='rows'), case('absent', 'a', family='rows', unmapped_key='f35'),
                case('dependent', 'b', assumes='a'), case('other', 'c')]
        coverage = {matrix['selection_key'](r): ('missing', '', '') for r in rows}
        for unrecorded in (False, True):
            jobs, gaps = plan(rows, coverage=coverage, unrecorded=unrecorded)
            self.assertEqual([(j.route, j.cases) for j in jobs],
                             [('pair', ('first', 'absent', 'dependent')), ('session', ('other',))])
            self.assertFalse(gaps)
        coverage[matrix['selection_key'](rows[1])] = ('unobserved', 'attempt', 'pair')
        jobs, gaps = plan(rows, coverage=coverage, unrecorded=True)
        self.assertEqual(jobs[0].cases, ('first', 'dependent'))
        self.assertEqual(gaps[0][3], 'unobserved')
        self.assertEqual(plan(rows, coverage=coverage)[0][0].cases, ('first', 'absent', 'dependent'))

    def test_prerequisite_constraints_are_transitive(self):
        rows = [case('first', 'a', isolation='startup'), case('second', 'b', assumes='a'),
                case('third', 'c', assumes='b'), case('excluded', 'd', inapplicable='input encoding'),
                case('dependent', 'e', assumes='d')]
        jobs, gaps = plan(rows)
        self.assertEqual([(job.route, job.cases) for job in jobs],
                         [('single', ('first', 'second', 'third'))])
        self.assertEqual([r[2:4] for r in gaps], [('excluded', 'inapplicable'), ('dependent', 'blocked')])
        with self.assertRaises(ValueError):
            plan([case('one', 'a', assumes='b'), case('two', 'b', assumes='a')])

    def test_sharing_is_explicit_and_never_spans_subjects_or_contexts(self):
        rows = [case('x'), case('x', standard='second'), case('x', standard='third', group='under VT52'),
                case('x', subject='xterm-220'), case('x', standard='fourth', source='changed')]
        self.assertEqual(len(plan(rows)[0]), len(rows))
        jobs, gaps = plan(rows, distinct=True)
        self.assertEqual(len(jobs), 4)
        self.assertEqual(gaps, [('xterm-102', 'second', 'x', 'shared-selection', 'target')])

    def test_tmux_uses_real_input_and_isolates_the_prefix(self):
        rows = [case('key'), case('ctrl-b', isolation='tmux-prefix'),
                case('picture', visual='glyph', isolation='glyph'), case('key', standard='other')]
        jobs, gaps = plan([dict(row, adapter='tmux', subject='tmux-in-xterm') for row in rows],
                          distinct=True, survey=True)
        self.assertEqual([(j.route, j.cases) for j in jobs],
                         [('session', ('key',)), ('single', ('ctrl-b', 'picture'))])
        self.assertEqual(gaps[0][3], 'shared-selection')
        for job in jobs:
            argv = job.arguments(Path('/tmp/never-launched'))
            self.assertEqual(argv[argv.index('--terminal') + 1], 'tmux')
            self.assertNotIn('m4-glyph', argv)

    def test_dynamic_exclusion_is_distinct_from_an_execution(self):
        row = case('runtime')
        jobs, gaps = plan([row], coverage={matrix['selection_key'](row): ('not-applicable', 'run')})
        self.assertFalse(jobs)
        self.assertEqual(gaps[0][3:], ('not-applicable', 'run'))

    def test_runtime_probes_must_cover_each_remaining_target(self):
        known = case('runtime', standard='base')
        rows = [dict(known, standard=s) for s in ('first', 'second')]
        coverage = {matrix['selection_key'](r): ('missing', '') for r in rows}
        coverage[matrix['selection_key'](known)] = ('not-applicable', 'probe')
        for selected in (rows, [*rows, known]):
            jobs, gaps = plan(selected, coverage=coverage, unrecorded=True, distinct=True)
            self.assertEqual([j.standard for j in jobs], ['first', 'second'])
            self.assertFalse(any(g[3] == 'shared-selection' for g in gaps))
        other = [dict(r, group='different') for r in rows]
        coverage.update({matrix['selection_key'](r): ('missing', '') for r in other})
        jobs, gaps = plan(other, coverage=coverage, unrecorded=True, distinct=True)
        self.assertEqual([j.standard for j in jobs], ['first'])
        self.assertEqual(gaps[0][3], 'shared-selection')

    def test_target_specific_probes_propagate_to_dependents(self):
        base = [case('check', 'a'), case('second', 'b', assumes='a'),
                case('third', 'c', assumes='b'), case('independent', 'd')]
        rows = [dict(row, standard=target) for target in ('first', 'second') for row in reversed(base)]
        coverage = {matrix['selection_key'](r): ('missing', '') for r in rows}
        coverage[matrix['selection_key'](base[0])] = ('not-applicable', 'probe')
        jobs, gaps = plan(rows, coverage=coverage, unrecorded=True, distinct=True)
        self.assertEqual([j.cases for j in jobs], [('independent', 'third', 'second', 'check'),
                                                   ('third', 'second', 'check')])
        self.assertEqual([r[2:4] for r in gaps], [('independent', 'shared-selection')])

    def test_foot_animation_is_planned(self):
        jobs, gaps = plan([case('still', adapter='foot'), case('movie', adapter='foot', visual='animation')])
        self.assertEqual(jobs[0].cases, ('still', 'movie'))
        self.assertEqual(gaps, [])

    def test_common_term_always_uses_cold_pairs(self):
        jobs, _ = plan([case('text', adapter='common-term', acquisition='pair'),
                        case('boot', adapter='common-term', acquisition='pair', isolation='ris')])
        self.assertEqual(len(jobs), 1)
        self.assertEqual(jobs[0].route, 'pair')
        self.assertNotIn('--session', jobs[0].arguments(Path('/tmp/never-launched')))

    def test_unknown_adapter_uses_declared_contract(self):
        rows = [case('a', adapter='future', acquisition='pair'),
                case('b', adapter='future', acquisition='single'),
                case('c', adapter='future', acquisition='glyph', family='rows')]
        jobs, gaps = plan(rows, survey=True)
        self.assertEqual([j.route for j in jobs], ['pair', 'single', 'glyph'])
        self.assertEqual(gaps, [])
        self.assertIn('m4-glyph', jobs[2].arguments(Path('/tmp/never-launched')))
        client = case('d', adapter='future-client', acquisition='telnet', default_profile='')
        jobs, _ = plan([client])
        self.assertEqual(jobs[0].arguments(Path('/tmp/never-launched'))[:2], ['ttest-e2e-netns', '--'])

    def test_inconsistent_launch_plans_are_rejected(self):
        for rows in ([case('bad', acquisition='unknown')], [case('bad', default_profile='')],
                     [case('bad', acquisition='library')], [case('bad', default_profile='other')],
                     [case('a'), case('b', default_profile='m4-glyph')]):
            with self.assertRaises(ValueError):
                plan(rows)

    def test_profile_and_isolation(self):
        jobs, _ = plan([case('normal'), case('shape', 'drawing', visual='glyph', acquisition='glyph'),
                        case('dependent', 'other', assumes='drawing'),
                        case('firmware', adapter='vt100', default_profile='m4-glyph'),
                        case('cold', adapter='vt100', isolation='ris', default_profile='m4-glyph'),
                        case('cpu', adapter='common-term', acquisition='pair', visual='glyph')])
        self.assertEqual([(job.route, job.cases) for job in jobs],
                         [('session', ('normal',)), ('glyph', ('shape', 'dependent')),
                          ('session', ('firmware',)), ('single', ('cold',)), ('pair', ('cpu',))])
        for job in jobs:
            argv = job.arguments(Path('/tmp/never-launched'))
            self.assertEqual('m4-glyph' in argv, job.route == 'glyph' or job.adapter == 'vt100')
            self.assertEqual('--session' in argv, job.route == 'session')


if __name__ == '__main__':
    unittest.main()
