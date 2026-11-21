import json
import pathlib
import runpy
import tempfile
import unittest

matrix = runpy.run_path(str(pathlib.Path(__file__).resolve().parents[1] / 'scripts/e2e-matrix.py'))


def load(**fields):
    entry = {'id': 'job', 'terminal': 'xterm', 'subject': 'xterm-420', 'standard': 'dec-vt420',
             'cases': ['dec-vt420/a/b#c'], **fields}
    with tempfile.TemporaryDirectory() as directory:
        path = pathlib.Path(directory) / 'matrix.json'
        path.write_text(json.dumps([entry]))
        return matrix['load_manifest'](path)


class ManifestTests(unittest.TestCase):
    def test_watchdog_is_absent_unless_requested(self):
        (_, argv, _), = load(include_draft=True, max_level=4)
        self.assertNotIn('--watchdog', argv)
        self.assertNotIn('--timeout', argv)

    def test_watchdog_becomes_the_outer_job_limit_only(self):
        (_, argv, _), = load(max_level=4, watchdog=4500)
        self.assertEqual(argv[argv.index('--watchdog') + 1], '4500')
        self.assertNotIn('--timeout', argv)
        self.assertEqual(argv[-2:], ['--case', 'dec-vt420/a/b#c'])

    def test_watchdog_must_be_positive_whole_seconds(self):
        for bad in (0, -1, 1.5, True, '4500', None):
            with self.assertRaises(ValueError):
                load(watchdog=bad)


if __name__ == '__main__':
    unittest.main()
