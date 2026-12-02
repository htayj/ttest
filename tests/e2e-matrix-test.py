import fcntl
import json
import os
import pathlib
import runpy
import subprocess
import sys
import tempfile
import unittest
from unittest import mock

scripts = pathlib.Path(__file__).resolve().parents[1] / 'scripts'
matrix = runpy.run_path(str(scripts / 'e2e-matrix.py'))
dispatch = runpy.run_path(str(scripts / 'e2e-dispatch.py'))
# The dispatcher's lock lives on tmpfs (/tmp) and finds holders by /proc/locks
# device; on btrfs that device differs from stat(), so keep fixture locks on tmpfs.
LOCK_FILESYSTEM = '/dev/shm' if os.path.isdir('/dev/shm') else None


def load(**fields):
    entry = {'id': 'job', 'terminal': 'xterm', 'subject': 'xterm-420', 'standard': 'dec-vt420',
             'cases': ['dec-vt420/a/b#c'], **fields}
    with tempfile.TemporaryDirectory() as directory:
        path = pathlib.Path(directory) / 'matrix.json'
        path.write_text(json.dumps([entry]))
        return matrix['load_manifest'](path)


class DispatchTests(unittest.TestCase):
    def setUp(self):
        temporary = self.enterContext(tempfile.TemporaryDirectory(dir=LOCK_FILESYSTEM))
        root = pathlib.Path(temporary) / 'lease'
        self.bridge = pathlib.Path(temporary) / 'old.lock'
        self.bridge.touch()
        self.enterContext(mock.patch.dict(dispatch['initialize'].__globals__,
                                          ROOT=root, LOCK=root / 'lock', ORIGIN=root / 'origin'))
        dispatch['initialize'](self.bridge)

    def test_replaced_bridge_fails_closed(self):
        dispatch['initialize'](self.bridge)
        self.bridge.unlink()
        self.bridge.touch()
        with self.assertRaises(ValueError):
            dispatch['identity']()
        with self.assertRaises(ValueError):
            dispatch['initialize'](self.bridge)

    def test_lock_name_ignores_session_environment(self):
        names = set()
        for value in ('/run/user/one', '/tmp/two'):
            environment = {'PATH': '/usr/bin:/bin', 'XDG_RUNTIME_DIR': value, 'TMPDIR': value, 'TMP': value,
                           'HOME': value, 'XDG_CACHE_HOME': value, 'NAMESPACE': value}
            names.add(subprocess.run([sys.executable, '-I', '-c',
                                      'import runpy, sys; print(runpy.run_path(sys.argv[1])["LOCK"])',
                                      str(scripts / 'e2e-dispatch.py')],
                                     env=environment, capture_output=True, text=True, check=True).stdout)
        self.assertEqual(names, {f'/tmp/ttest-e2e-displays-{os.getuid()}/acquisition.lock\n'})

    def test_legacy_holder_excludes_dispatch(self):
        holder = subprocess.Popen([sys.executable, '-I', '-c', 'import fcntl, sys\nwith open(sys.argv[1]) as old:\n'
                                   '    fcntl.flock(old, fcntl.LOCK_EX)\n    print(flush=True)\n    sys.stdin.read()',
                                   str(self.bridge)], stdin=subprocess.PIPE, stdout=subprocess.PIPE)
        try:
            holder.stdout.readline()
            with mock.patch.dict(dispatch['run'].__globals__, supervised=mock.Mock()) as names:
                self.assertEqual(dispatch['run'](['--', 'false'], True), 75)
                names['supervised'].assert_not_called()
        finally:
            holder.communicate(timeout=5)

    def test_nested_holder_refused(self):
        with self.bridge.open() as old, mock.patch.dict(dispatch['run'].__globals__, supervised=mock.Mock()) as names:
            fcntl.flock(old, fcntl.LOCK_EX | fcntl.LOCK_NB)
            with self.assertRaisesRegex(ValueError, 'nesting'):
                dispatch['run'](['--', 'false'], False)
            names['supervised'].assert_not_called()

    def test_gate_wait_releases_the_old_inode(self):
        def wait(seconds):
            self.assertEqual(seconds, 30)
            with self.bridge.open() as old:
                fcntl.flock(old, fcntl.LOCK_EX | fcntl.LOCK_NB)
            raise InterruptedError

        real = pathlib.Path.read_text
        for load, psi, io in [('4', '0', '0'), ('0', '10', '0'), ('0', '0', '8')]:
            gauges = {'/proc/loadavg': load, '/proc/pressure/cpu': f'some avg10={psi}',
                      '/proc/pressure/io': f'some avg10={io} avg60=0'}
            def gauge(path, *args, gauges=gauges):
                return gauges.get(str(path)) or real(path, *args)
            with mock.patch.object(pathlib.Path, 'read_text', autospec=True, side_effect=gauge), \
                 mock.patch('time.sleep', side_effect=wait), self.assertRaises(InterruptedError):
                dispatch['run'](['--', 'false'], False)


class ManifestTests(unittest.TestCase):
    def test_runner_count_is_explicit_and_serial(self):
        for options in ([], ['--runners', '2']):
            result = subprocess.run([sys.executable, '-I', matrix['__file__'], 'manifest', '--out', 'out',
                                     '--cache', 'cache', '--memory-high', '1', '--memory-max', '2', *options],
                                    capture_output=True)
            self.assertEqual(result.returncode, 2)
            self.assertIn(b'e2e-matrix.py: error:', result.stderr)

    def test_parallel_roster_refused(self):
        for runners in (0, 2, True, '1'):
            with self.assertRaises(ValueError):
                load(runners=runners)

    def test_watchdog_is_absent_unless_requested(self):
        (_, argv), = load(include_draft=True, max_level=4)
        self.assertNotIn('--watchdog', argv)
        self.assertNotIn('--timeout', argv)

    def test_watchdog_becomes_the_outer_job_limit_only(self):
        (_, argv), = load(max_level=4, watchdog=4500)
        self.assertEqual(argv[argv.index('--watchdog') + 1], '4500')
        self.assertNotIn('--timeout', argv)
        self.assertEqual(argv[-2:], ['--case', 'dec-vt420/a/b#c'])

    def test_watchdog_must_be_positive_whole_seconds(self):
        for bad in (0, -1, 1.5, True, '4500', None):
            with self.assertRaises(ValueError):
                load(watchdog=bad)


class MatrixEnvironmentTests(unittest.TestCase):
    def test_shell_environment_is_loaded_without_operator_display(self):
        for profile, prefix in ((None, [str(scripts / 'dev-env'), '--']),
                                (pathlib.Path('/pinned'), ['nix', 'develop', '--offline', '/pinned', '-c'])):
            with mock.patch.dict(os.environ, {'PATH': '/caller', 'DISPLAY': ':0'}, clear=True), \
                 mock.patch('subprocess.check_output', return_value=b'PATH=/pinned\0TEST=a=b\n\0DISPLAY=:1\0') as run:
                self.assertEqual(matrix['matrix_environment'](profile), {'PATH': '/pinned', 'TEST': 'a=b\n'})
                run.assert_called_once_with([*prefix, 'env', '-0'], cwd=scripts.parent, env={'PATH': '/caller'})

    def test_shell_failure_does_not_return_an_ambient_environment(self):
        with mock.patch('subprocess.check_output', side_effect=subprocess.CalledProcessError(1, 'nix')):
            with self.assertRaises(subprocess.CalledProcessError):
                matrix['matrix_environment'](None)


if __name__ == '__main__':
    unittest.main()
