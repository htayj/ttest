import json
import os
from pathlib import Path
import runpy
import socket
import tempfile
import time
import unittest


review = runpy.run_path(str(Path(__file__).with_name('e2e-bell-review.py')))
smoke = review['smoke']


class BellSmoke(unittest.TestCase):
    def test_root_child_list_is_complete(self):
        children = smoke['root_children']
        tree = b'     2 children:\n     0x12 (has no name)\n     0x13 (has no name)\n'
        self.assertEqual(children(tree), [b'0x12', b'0x13'])
        self.assertEqual(children(b'     0 children.\n'), [])
        for invalid in (tree.replace(b' 2 ', b' 3 '), tree.replace(b'0x13', b'0x12')):
            with self.assertRaisesRegex(RuntimeError, 'incomplete X root child list'):
                children(invalid)

    def test_winid_is_new_and_exact(self):
        directory = b'1 42 0 1 0 /work/ Del Snarf\n'
        baseline = smoke['index_names'](directory)
        target = b'/work/-challenge'
        def match(extra, winid='2'):
            return smoke['attached_body'](directory + extra, baseline, winid, target)
        self.assertTrue(match(b'2 50 0 0 0 /work/-challenge Del Snarf\n'))
        self.assertIsNone(match(b'2 50 0 0 0 /else/-challenge Del Snarf\n'))
        self.assertIsNone(match(b''))
        with self.assertRaisesRegex(RuntimeError, 'existing winid'):
            match(b'', '1')
        with self.assertRaisesRegex(RuntimeError, 'unexpected body'):
            match(b'3 50 0 0 0 /work/-challenge Del Snarf\n')
        with self.assertRaisesRegex(RuntimeError, 'duplicate winid'):
            match(directory)

    def test_refuse_existing_socket_without_connect_or_unlink(self):
        with tempfile.TemporaryDirectory() as work:
            cwd = Path.cwd()
            os.chdir(work)
            try:
                path = Path('endpoint')
                preflight = smoke['preflight_endpoint']
                owns = smoke['owns_listener']
                pid = os.getpid()
                start = smoke['process'](pid)[1]
                preflight(path)
                with socket.socket(socket.AF_UNIX) as first, socket.socket(socket.AF_UNIX) as replacement:
                    first.bind(str(path))
                    first.listen()
                    first.setblocking(False)
                    info = path.lstat()
                    with self.assertRaisesRegex(RuntimeError, 'pre-existing endpoint'):
                        preflight(path)
                    self.assertTrue(os.path.samestat(info, path.lstat()))
                    with self.assertRaises(BlockingIOError):
                        first.accept()
                    self.assertTrue(owns(path, pid, start))
                    self.assertFalse(owns(path, pid, start - 1))
                    self.assertFalse(owns(path, os.getppid(), smoke['process'](os.getppid())[1]))
                    path.unlink()
                    replacement.bind(str(path))
                    replacement.listen()
                    self.assertFalse(owns(path, pid, start))
                with self.assertRaisesRegex(RuntimeError, 'pre-existing endpoint'):
                    preflight(path)
            finally:
                os.chdir(cwd)

    def test_compare_actual_octets_and_require_two_cold_generations(self):
        receipts = []
        for i, subject in enumerate(['9term', 'win', '9term', 'win']):
            nonce = 'B0-CHALLENGE-' + f'{i:032x}'
            raw = smoke['FRAME'] + nonce.encode() + b'\n'
            ns = f'private-{i}'
            receipts.append((dict(subject=subject, nonce=nonce, raw_hex=raw.hex(), namespace=ns),
                             dict(namespace=ns, launch_to_teardown_seconds=1)))
        compare = review['compare']
        self.assertEqual(set(compare(receipts)), {'9term', 'win'})
        with self.assertRaisesRegex(RuntimeError, 'wrong cold pair'):
            compare(receipts[:-1])
        with self.assertRaisesRegex(RuntimeError, 'duplicate cold generation'):
            compare([*receipts[:3], receipts[1]])
        receipts[2][0]['raw_hex'] = b'x'.hex() + receipts[2][0]['raw_hex']
        with self.assertRaisesRegex(RuntimeError, 'wrong cold pair'):
            compare(receipts)

    def test_teardown_refuses_survivors(self):
        with tempfile.TemporaryDirectory() as work:
            path = Path(work) / 'receipt.json'
            pid = os.getpid()
            receipt = dict(display=':999999', namespace=str(path.with_suffix('.ns')), endpoint=str(path),
                           pids={pid: smoke['process'](pid)[1]}, start_ns=time.monotonic_ns() - 1000000,
                           subject_seconds=.0001)
            path.write_text(json.dumps(receipt))
            with self.assertRaisesRegex(RuntimeError, 'resource still present'):
                review['finish'](path)
            receipt['endpoint'] += '.socket'
            path.write_text(json.dumps(receipt))
            with self.assertRaisesRegex(RuntimeError, 'process survived'):
                review['finish'](path)
            self.assertFalse(path.with_suffix('.teardown.json').exists())


if __name__ == '__main__':
    unittest.main()
