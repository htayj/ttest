import copy
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import shutil
import sys
import tempfile
import unittest
from unittest import mock


spec = importlib.util.spec_from_file_location('legacy', Path(__file__).resolve().parents[1] / 'scripts/e2e-legacy.py')
legacy = importlib.util.module_from_spec(spec)
spec.loader.exec_module(legacy)


def fixture(route):
    marker, generation = '3' * 16, '4' * 32
    data = dict(route=route, version=1, role=legacy.ROLES[route], programs={'library': '/pinned/library'})
    phases = []
    for phase in legacy.PHASES:
        reply = list(b'\x1b[4;19R' if phase == 'marker' else b'\x1b[1;1R')
        child = dict(phase=phase, generation=generation, pid=100, geometry=[24, 80], reply=reply)
        rows = [''] * 24
        if phase == 'marker':
            rows[3] = '  ' + marker
        child.update(rows=list(rows), cursor=[4, 19] if phase == 'marker' else [1, 1])
        if route == 'ghostty-vt':
            child.update(observer='library-grid')
            host = dict(mapped='/pinned/library', process=100)
            owners = [100]
        else:
            child.update(observer='pane-capture')
            host = dict(pane='%0', server=101, client=102, window_owner=103, rows=rows)
            owners = [100, 101, 102, 103]
        phases.append(dict(child=child, host=host))
    args = (data, generation, marker, 'ecma-48', 'selected', 'a' * 64)
    return dict(policy=copy.deepcopy(data), generation=generation, marker=marker, selection=['ecma-48', 'selected'],
                phases=phases, cleanup=dict(exited=owners, socket_absent=True), shard_sha256='a' * 64), args


class Admission(unittest.TestCase):
    def test_routes(self):
        for route in legacy.ROLES:
            record, args = fixture(route)
            legacy.validate(record, *args)
            for path, value in [(['policy', 'version'], 0), (['policy', 'role'], 'origin'),
                                (['generation'], '1' * 32), (['marker'], '2' * 16), (['selection', 1], 'other'),
                                (['shard_sha256'], 'b' * 64), (['phases'], []),
                                (['phases', 1, 'child', 'pid'], 101), (['phases', 1, 'child', 'reply'], [27]),
                                (['phases', 0, 'child', 'geometry'], [80, 24]), (['cleanup', 'exited'], []),
                                (['cleanup', 'socket_absent'], False)]:
                with self.subTest(route=route, path=path):
                    bad = copy.deepcopy(record)
                    target = bad
                    for key in path[:-1]:
                        target = target[key]
                    target[path[-1]] = value
                    with self.assertRaises(ValueError):
                        legacy.validate(bad, *args)

    def test_route_identity(self):
        for route, key, value in [('tmux-in-xterm', 'pane', '%1'), ('tmux-in-xterm', 'rows', [''] * 24),
                                  ('tmux-in-xterm', 'server', 300), ('ghostty-vt', 'mapped', '/different')]:
            with self.subTest(route=route, key=key):
                record, args = fixture(route)
                record['phases'][1]['host'][key] = value
                with self.assertRaises(ValueError):
                    legacy.validate(record, *args)

    def test_process_identities(self):
        for route, host, value in [('tmux-in-xterm', 'client', 101), ('tmux-in-xterm', 'server', True),
                                   ('ghostty-vt', 'process', 1)]:
            with self.subTest(route=route, host=host, value=value):
                record, args = fixture(route)
                for pair in record['phases']:
                    pair['host'][host] = value
                if route == 'ghostty-vt':
                    for pair in record['phases']:
                        pair['child']['pid'] = value
                    record['cleanup']['exited'] = [value]
                else:
                    first = record['phases'][0]
                    record['cleanup']['exited'] = sorted([first['child']['pid'], first['host']['server'],
                                                          first['host']['client'], first['host']['window_owner']])
                with self.assertRaises(ValueError):
                    legacy.validate(record, *args)

    def test_child_messages(self):
        marker, generation = '3' * 16, '4' * 32
        record, _ = fixture('ghostty-vt')
        good = record['phases'][1]['child']
        legacy.check_message(good, 'ghostty-vt', generation, marker, 'marker', 100)
        for key, value in [('observer', 'tty'), ('cursor', [4, 18]), ('phase', 'restore'),
                           ('rows', [''] * 4 + ['  ' + marker] + [''] * 19)]:
            with self.subTest(key=key):
                bad = dict(good, **{key: value})
                with self.assertRaises(ValueError):
                    legacy.check_message(bad, 'ghostty-vt', generation, marker, 'marker', 100)

    def test_multiplexer_child_messages(self):
        marker, generation = '3' * 16, '4' * 32
        record, _ = fixture('tmux-in-xterm')
        good = record['phases'][1]['child']
        legacy.check_message(good, 'tmux-in-xterm', generation, marker, 'marker', 100)
        for key, value in [('observer', 'tty'), ('observer', 'library-grid'), ('cursor', [4, 18]), ('cursor', []),
                           ('rows', []), ('rows', [''] * 4 + ['  ' + marker] + [''] * 19),
                           ('rows', [''] * 24)]:
            with self.subTest(key=key, value=value):
                bad = dict(good, **{key: value})
                with self.assertRaises(ValueError):
                    legacy.check_message(bad, 'tmux-in-xterm', generation, marker, 'marker', 100)


class Pane(unittest.TestCase):
    def answer(self, panes, screen):
        def query(argv):
            return {'list-panes': panes, 'capture-pane': screen}[argv[3]]
        return query

    def test_pane_state(self):
        marker = '3' * 16
        panes = 'probe %0 100 80 24 555\n'
        screen = '\n' * 3 + '  ' + marker + '\n' * 21
        with mock.patch.object(legacy, 'query', self.answer(panes, screen)):
            self.assertEqual(legacy.check_pane(['tmux', '-S', 'sock'], 100, 'marker', marker)[0], 555)
        for name, panes_out, screen_out in [
                ('second pane', panes + 'probe %1 101 80 24 555\n', screen),
                ('other session', 'other %0 100 80 24 555\n', screen),
                ('other pane process', 'probe %0 101 80 24 555\n', screen),
                ('resized pane', 'probe %0 100 81 24 555\n', screen),
                ('marker on another row', panes, '\n' * 4 + '  ' + marker + '\n' * 20),
                ('stray text', panes, screen.replace('\n\n', '\nx\n', 1)),
                ('short screen', panes, '\n' * 3 + '  ' + marker + '\n' * 20)]:
            with self.subTest(name):
                with mock.patch.object(legacy, 'query', self.answer(panes_out, screen_out)):
                    with self.assertRaises(ValueError):
                        legacy.check_pane(['tmux', '-S', 'sock'], 100, 'marker', marker)


class Policy(unittest.TestCase):
    FILES = {'ghostty-vt': ['subjects/ghostty-vt.lisp'],
             'tmux-in-xterm': ['subjects/tmux-in-xterm.lisp', 'subjects/tmux-in-xterm.conf', 'subjects/xterm-102.lisp',
                               'scripts/e2e-display.sh', 'scripts/e2e-bus.sh']}

    def setUp(self):
        self.temporary = tempfile.TemporaryDirectory()
        self.root = Path(self.temporary.name) / 'tree'
        self.store = str(Path(sys.executable).resolve())
        self.other = str(Path(hashlib.__file__).resolve())
        self.assertTrue(self.store.startswith('/nix/store/') and self.other.startswith('/nix/store/'))
        common = ['scripts/e2e-legacy.py', 'scripts/legacy-selected.lisp', 'scripts/e2e-dispatch.py',
                  'scripts/e2e-supervisor.c', 'ttest.asd', 'flake.lock', 'src/a.lisp', 'src/e2e/b.lisp']
        for name in common + [name for names in self.FILES.values() for name in names]:
            path = self.root / name
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(name)
        patches = [mock.patch.object(legacy, 'ROOT', self.root),
                   mock.patch.object(legacy.shutil, 'which', lambda name: self.store),
                   mock.patch.dict(os.environ, {'TTEST_LIBGHOSTTY_VT': self.store, 'TTEST_E2E_FONTCONFIG': self.store})]
        for patch in patches:
            patch.start()
            self.addCleanup(patch.stop)
        self.addCleanup(self.temporary.cleanup)

    def receipt(self, route):
        record, _ = fixture(route)
        data = legacy.policy(route)
        record['policy'] = data
        if route == 'ghostty-vt':
            for pair in record['phases']:
                pair['host']['mapped'] = data['programs']['library']
        directory = Path(self.temporary.name) / route
        directory.mkdir()
        (directory / 'run.lisp').write_text('(run)\n')
        record['shard_sha256'] = legacy.digest(directory / 'run.lisp')
        (directory / 'admission.json').write_text(json.dumps(record))
        return [str(directory), route, 'ecma-48', 'selected', record['generation'], record['marker'],
                legacy.fingerprint(data)]

    def test_non_store_program_refused(self):
        outside = Path(self.temporary.name) / 'library.so'
        outside.write_text('')
        with self.assertRaises(ValueError):
            legacy.pinned(outside)

    def test_policy_change_refuses_recorded_receipt(self):
        def edit(name):
            return lambda: (self.root / name).write_text('changed')
        mutations = [('edited source', edit('src/e2e/b.lisp')), ('new source', edit('src/e2e/c.lisp')),
                     ('edited runner', edit('scripts/legacy-selected.lisp')),
                     ('edited shard', lambda: Path(args[0], 'run.lisp').write_text('(other)\n'))]
        for route in legacy.ROLES:
            mutations_for_route = mutations + [(name, edit(name)) for name in self.FILES[route]]
            for name, mutate in mutations_for_route:
                with self.subTest(route=route, mutation=name):
                    for directory in (Path(self.temporary.name) / route,):
                        if directory.exists():
                            shutil.rmtree(directory)
                    for path in self.FILES[route] + ['src/e2e/b.lisp', 'scripts/legacy-selected.lisp']:
                        (self.root / path).write_text(path)
                    (self.root / 'src/e2e/c.lisp').unlink(missing_ok=True)
                    args = self.receipt(route)
                    legacy.verify_file(*args)
                    mutate()
                    with self.assertRaises(ValueError):
                        legacy.verify_file(*args)

    def test_program_change_refuses_recorded_receipt(self):
        for route, key in [('ghostty-vt', 'TTEST_LIBGHOSTTY_VT'), ('tmux-in-xterm', 'TTEST_E2E_FONTCONFIG')]:
            with self.subTest(route=route):
                args = self.receipt(route)
                legacy.verify_file(*args)
                with mock.patch.dict(os.environ, {key: self.other}):
                    with self.assertRaises(ValueError):
                        legacy.verify_file(*args)
        args[-1] = '0' * 64
        with self.assertRaises(ValueError):
            legacy.verify_file(*args)


class Roster(unittest.TestCase):
    def setUp(self):
        self.temporary = tempfile.TemporaryDirectory()
        self.addCleanup(self.temporary.cleanup)
        self.base = Path(self.temporary.name)

    def args(self, **changes):
        values = dict(route='ghostty-vt', work=self.base / 'work', standard='dec-vt520', case=['root'],
                      out=self.base / 'pair/run.lisp', inside=False, roster=True)
        values.update(changes)
        return legacy.argparse.Namespace(**values)

    def plan(self, cases):
        def answer(argv, **kwargs):
            if argv[3] == 'plan':
                Path(argv[4] + '.json').write_text(json.dumps(dict(run='r', route=argv[5], standard=argv[6], cases=cases)))
            self.calls.append(argv[3])
        return answer

    def acquire(self, cases, **changes):
        self.calls, launched = [], []
        with mock.patch.object(legacy, 'pinned', lambda path: '/nix/store/sbcl'), \
             mock.patch.object(legacy.shutil, 'which', lambda name: name), \
             mock.patch.object(legacy.subprocess, 'run', self.plan(cases)), \
             mock.patch.object(legacy, 'run', lambda args: launched.append(args)):
            legacy.roster(self.args(**changes))
        return launched

    def test_prerequisites_first_in_each_replay(self):
        cases = [dict(id='cpr#a', assumes=[]), dict(id='cpr#b', assumes=[]), dict(id='root', assumes=['cpr#b', 'cpr#a'])]
        launched = self.acquire(cases)
        self.assertEqual(self.calls, ['plan', 'publish'])
        self.assertEqual([(args.case, args.position[1:3]) for args in launched],
                         [(case['id'], [str(replay), str(ordinal)]) for replay in (1, 2)
                          for ordinal, case in enumerate(cases, 1)])
        for replay, args in ((1, launched[2]), (2, launched[5])):
            instances = self.base / 'work/instances' / str(replay)
            self.assertEqual(args.position[3:], [str(instances / '2/selected'), str(instances / '1/selected')])
            self.assertEqual(args.work, instances / '3')

    def test_refusals(self):
        cases = [dict(id='root', assumes=['cpr#a']), dict(id='cpr#a', assumes=[])]
        for name, change, plan in [('relative output', dict(out=Path('pair/run.lisp')), []),
                                   ('missing output', dict(out=None), []),
                                   ('dependent before its prerequisite', {}, cases),
                                   ('plan without the root', {}, [dict(id='other', assumes=[])]),
                                   ('plan for another standard', dict(standard='dec-vt420'), None)]:
            with self.subTest(name):
                shutil.rmtree(self.base / 'work', ignore_errors=True)
                with self.assertRaises(ValueError):
                    if plan is None:
                        self.calls = []
                        with mock.patch.object(legacy, 'pinned', lambda path: '/nix/store/sbcl'), \
                             mock.patch.object(legacy.shutil, 'which', lambda name: name), \
                             mock.patch.object(legacy.subprocess, 'run',
                                               lambda argv, **kwargs: Path(argv[4] + '.json').write_text(json.dumps(
                                                   dict(run='r', route='ghostty-vt', standard='dec-vt520',
                                                        cases=[dict(id='root', assumes=[])])))), \
                             mock.patch.object(legacy, 'run', lambda args: None):
                            legacy.roster(self.args(**change))
                    else:
                        self.acquire(plan, **change)

    def test_multiplexer_cases_each_get_their_own_display_run(self):
        cases = [dict(id='cpr#a', assumes=[]), dict(id='root', assumes=['cpr#a'])]
        launched = self.acquire(cases, route='tmux-in-xterm', standard='dec-vt102')
        self.assertEqual(self.calls, ['plan', 'publish'])
        self.assertEqual([(args.route, args.case, args.position[1:3], args.inside) for args in launched],
                         [('tmux-in-xterm', case['id'], [str(replay), str(ordinal)], False)
                          for replay in (1, 2) for ordinal, case in enumerate(cases, 1)])
        instances = self.base / 'work/instances/1'
        self.assertEqual(launched[1].position[3:], [str(instances / '1/selected')])

    def test_multiplexer_plan_for_another_route_is_refused(self):
        with mock.patch.object(legacy, 'pinned', lambda path: '/nix/store/sbcl'), \
             mock.patch.object(legacy.shutil, 'which', lambda name: name), \
             mock.patch.object(legacy.subprocess, 'run',
                               lambda argv, **kwargs: Path(argv[4] + '.json').write_text(json.dumps(
                                   dict(run='r', route='ghostty-vt', standard='dec-vt102',
                                        cases=[dict(id='root', assumes=[])])))), \
             mock.patch.object(legacy, 'run', lambda args: None):
            with self.assertRaises(ValueError):
                legacy.roster(self.args(route='tmux-in-xterm', standard='dec-vt102'))

    def test_display_launch_passes_the_roster_position_inside(self):
        launched = []

        def record(argv, **kwargs):
            launched.append(argv)
            raise RuntimeError('stop before the display')
        position = ['/plan.lisp', '2', '3', '/dir/1', '/dir/2']
        args = legacy.argparse.Namespace(route='tmux-in-xterm', work=self.base / 'one', standard='dec-vt102',
                                         case='root', inside=False, position=position)
        with mock.patch.dict(os.environ, {'TTEST_E2E_FONTCONFIG': '/fonts'}), \
             mock.patch.object(legacy.subprocess, 'run', record):
            with self.assertRaises(RuntimeError):
                legacy.run(args)
        command = launched[0]
        inside = command.index('--inside')
        self.assertEqual(command[inside:], ['--inside', 'tmux-in-xterm', str(self.base / 'one'), 'dec-vt102', 'root',
                                            *position])

    def test_inside_invocation_splits_the_case_from_its_roster_position(self):
        seen = []
        argv = ['e2e-legacy.py', '--inside', 'tmux-in-xterm', str(self.base / 'w'), 'dec-vt102', 'root',
                '/plan.lisp', '1', '2', '/dir/1']
        with mock.patch.object(legacy.sys, 'argv', argv), \
             mock.patch.object(legacy.subprocess, 'run', lambda *a, **k: None), \
             mock.patch.object(legacy.os, 'chdir', lambda path: None), \
             mock.patch.object(legacy, 'run', lambda args: seen.append((args.case, args.position))):
            legacy.main()
        self.assertEqual(seen, [('root', ['/plan.lisp', '1', '2', '/dir/1'])])

    def test_standalone_selects_one_case(self):
        for argv in (['ghostty-vt', str(self.base / 'w'), 'dec-vt520', 'a', 'b'],
                     ['--out', str(self.base / 'p/run.lisp'), 'ghostty-vt', str(self.base / 'w'), 'dec-vt520', 'a']):
            with self.subTest(argv=argv):
                with mock.patch.object(legacy.sys, 'argv', ['e2e-legacy.py', *argv]), \
                     mock.patch.object(legacy.subprocess, 'run', lambda *a, **k: None), \
                     mock.patch.object(legacy.os, 'chdir', lambda path: None), \
                     mock.patch.object(legacy, 'run', lambda args: self.fail('launched')):
                    with self.assertRaises(ValueError):
                        legacy.main()

if __name__ == '__main__':
    unittest.main()
