from io import BytesIO
import os
from pathlib import Path
import pty
import runpy
import select
import subprocess
import tempfile
import termios
import tty
import unittest
from unittest.mock import Mock

ROOT = Path(__file__).resolve().parents[1]
read_display = runpy.run_path(str(ROOT / 'scripts/e2e-serve.py'))['read_display']
PREFIX = b'0123456789abcdef0123456789abcdef'


class DisplayWire(unittest.TestCase):
    def test_through_eof(self):
        exchange = runpy.run_path(str(ROOT / 'tests/serve-peer.py'))['display_exchange']
        for pieces, error in (([PREFIX, b''], None), ([PREFIX, b'!'], ValueError),
                              ([PREFIX[:-1], b''], EOFError), ([PREFIX, TimeoutError()], TimeoutError)):
            with self.subTest(pieces=pieces):
                peer = Mock()
                peer.recv.side_effect = pieces
                keys, display = BytesIO(b'f' * 32), BytesIO()
                if error:
                    with self.assertRaises(error):
                        exchange(peer, keys, display)
                else:
                    exchange(peer, keys, display)
                    self.assertEqual(display.getvalue(), PREFIX)
                    peer.sendall.assert_called_once_with(b'f' * 32)


class Evidence(unittest.TestCase):
    def setUp(self):
        self.master, slave = pty.openpty()
        self.addCleanup(os.close, self.master)
        self.slave = self.enterContext(os.fdopen(slave, 'wb', buffering=0))
        tty.setraw(slave)
        self.output = bytearray()

    def read(self):
        self.assertTrue(select.select([self.master], [], [], 1)[0])
        return read_display(self.master, self.output)

    def prefix(self):
        for chunk in (PREFIX[:11], PREFIX[11:]):
            self.slave.write(chunk)
            self.assertFalse(self.read())
        self.assertEqual(self.output, PREFIX)

    def test_exact_eof(self):
        self.prefix()
        self.slave.close()
        self.assertTrue(self.read())

    def test_late_suffix(self):
        self.prefix()
        self.slave.write(b'!')
        self.slave.close()
        with self.assertRaises(ValueError):
            self.read()

    def test_short_eof(self):
        self.slave.write(PREFIX[:-1])
        self.assertFalse(self.read())
        self.slave.close()
        with self.assertRaises(ValueError):
            self.read()

    def test_unfinished(self):
        self.prefix()
        self.assertFalse(select.select([self.master], [], [], 0)[0])

    def test_final_geometry(self):
        termios.tcsetwinsize(self.master, (24, 80))
        with tempfile.TemporaryDirectory(dir=os.environ['NAMESPACE']) as work:
            subprocess.run(['sbcl', '--script', ROOT / 'tests/serve-geometry.lisp', work],
                           stdin=self.slave, check=True, timeout=60)


if __name__ == '__main__':
    unittest.main()
