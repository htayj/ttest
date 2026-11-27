import os
from pathlib import Path
import subprocess
import tempfile
import unittest


ROSTER = Path(__file__).resolve().parents[1] / 'scripts' / 'linux-vt-l4-roster.sh'


class RosterTests(unittest.TestCase):
    def check_interrupted(self, payload, expected):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            subprocess.run(['git', 'init', '-q'], cwd=root, check=True)
            for name, script in [('qemu-system-x86_64', 'exit 99'), ('agent-job', payload)]:
                tool = root / name
                tool.write_text('#!/bin/sh\n' + script + '\n')
                tool.chmod(0o755)
            env = dict(os.environ, PATH=f'{root}:{os.environ["PATH"]}')
            proc = subprocess.run([ROSTER, tmp, tmp, tmp, root / 'out'], env=env, cwd=root, capture_output=True)
            self.assertEqual(expected, proc.returncode, proc.stderr)
            self.assertEqual(1, len(list((root / 'out').glob('*.log'))))

    def test_lost_clock_stops_booking(self):
        self.check_interrupted('exit 137', 124)

    def test_missing_capture_stops_booking(self):
        self.check_interrupted('for arg; do case "$arg" in *.seconds) echo 2 > "$arg";; esac; done', 65)


if __name__ == '__main__':
    unittest.main()
