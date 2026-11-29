import copy
import pathlib
import runpy
import sys
import tempfile
import unittest

helpers = runpy.run_path(str(pathlib.Path(__file__).with_name('e2e-fixture-receipts.py')))


def complete_receipt(group):
    rows = []
    for adapter, fault in helpers['resource_keys'](group):
        success = (fault == 'success' or (adapter == 'foot' and fault in ('Xvfb-death', 'X-event-receiver-death'))
                   or (adapter != 'foot' and fault in ('sway-death', 'native-receiver-death')))
        cells = dict.fromkeys(helpers['RESOURCE_CELLS'], 'zero')
        for name in ('windows', 'input-devices/held-state', 'selections'):
            cells[name] = helpers['SERVER_ZERO']
        rows.append({'adapter': adapter, 'fault': fault, 'status': 'done', 'cells': cells,
                     'exit': 0 if success else 2, 'complete': success,
                     'observations': dict.fromkeys(('surviving_processes', 'socket_paths', 'external_X_paths',
                                                    'mounts', 'private_buses'), [])})
    return {'fixture': 'resource-faults', 'group': group, 'finalized': True,
            'expected': [list(key) for key in helpers['resource_keys'](group)], 'rows': rows,
            'guards': {'exit': 0}, 'cleanup-regressions': {'exit': 0}, 'lease-metadata-guards': {'exit': 0}}


class ReceiptTests(unittest.TestCase):
    def test_resource_prefixes_and_finalization(self):
        for group, count in [('classic', 11), ('wayland', 9)]:
            receipt = complete_receipt(group)
            self.assertEqual(len(receipt['rows']), count)
            self.assertTrue(helpers['resource_complete'](receipt, group))
            for length in range(count):
                changed = copy.deepcopy(receipt)
                changed['rows'] = changed['rows'][:length]
                self.assertFalse(helpers['resource_complete'](changed, group))
            receipt['finalized'] = False
            self.assertFalse(helpers['resource_complete'](receipt, group))

    def test_resource_mutations(self):
        original = complete_receipt('classic')
        mutations = [lambda r: r['rows'].append(copy.deepcopy(r['rows'][0])),
                     lambda r: r['rows'].__setitem__(1, copy.deepcopy(r['rows'][0])),
                     lambda r: r['rows'][0].__setitem__('adapter', 'foot'),
                     lambda r: r['rows'][0].__setitem__('fault', 'unknown'),
                     lambda r: r['rows'][0].__setitem__('status', 'partial'),
                     lambda r: r['rows'][0].__setitem__('error', 'failed'),
                     lambda r: r['rows'][0].__setitem__('exit', 2),
                     lambda r: r['rows'][0].__setitem__('complete', False),
                     lambda r: r['rows'][0]['observations'].__setitem__('mounts', ['residue']),
                     lambda r: r['rows'][0]['observations'].pop('socket_paths'),
                     lambda r: r['rows'][0]['cells'].__setitem__('processes', 'zero but unproved'),
                     lambda r: r['rows'][0]['cells'].__setitem__('extra', 'zero'),
                     lambda r: r['expected'].pop(),
                     lambda r: r.__setitem__('group', 'wayland')]
        for name in helpers['RESOURCE_CELLS']:
            mutations.append(lambda r, name=name: r['rows'][0]['cells'].pop(name))
        for name in ('guards', 'cleanup-regressions', 'lease-metadata-guards'):
            mutations.append(lambda r, name=name: r[name].__setitem__('exit', 69))
            mutations.append(lambda r, name=name: r.pop(name))
        for mutation in mutations:
            changed = copy.deepcopy(original)
            mutation(changed)
            self.assertFalse(helpers['resource_complete'](changed, 'classic'))

    def test_terminal_target(self):
        select = helpers['resource_terminal_target']
        argv = ['/store/bin/xterm', '-class', 'Owned']
        table = {10: {'parent': 5, 'args': argv, 'start': '1', 'state': 'S'},
                 11: {'parent': 10, 'args': list(argv), 'start': '2', 'state': 'S'},
                 12: {'parent': 10, 'args': ['/store/bin/xterm', '-class', 'Nested'], 'start': '3', 'state': 'S'},
                 13: {'parent': 11, 'args': list(argv), 'start': '4', 'state': 'S'},
                 14: {'parent': 5, 'args': list(argv), 'start': '5', 'state': 'S'}}
        self.assertEqual(select(table, [10], 10), [10])
        self.assertEqual(select(table, [11, 10], 10), [10])
        for candidates, recorded in [([10, 12], 10), ([10, 13], 10), ([10, 14], 10), ([10, 11, 14], 10),
                                     ([11], 10), ([], 10), ([10, 11], 11), ([10], 99), ([10], None)]:
            with self.assertRaises(AssertionError):
                select(table, candidates, recorded)

    def test_geometry_manifest(self):
        with tempfile.TemporaryDirectory(dir=sys.argv[1]) as temporary:
            root = pathlib.Path(temporary)
            for route in ('deccolm', 'decscpp', 'decsnls', 'unsolicited', 'destroyed', 'restore'):
                success = route in ('deccolm', 'decscpp', 'decsnls')
                names = ['geometry-native-transition--transition-expanded.png']
                if success:
                    names.append('geometry-native-transition--transition-restored.png')
                for replay in ((1, 2) if success else (1,)):
                    for name in ['blank.png', 'ruler.png', *names]:
                        path = root / route / f'work/instances/{replay}/1/captures' / name
                        path.parent.mkdir(parents=True, exist_ok=True)
                        path.write_bytes(b'private fixture image')
                    if success:
                        for name in names:
                            path = root / route / f'public.lisp.evidence/run/{replay}/1/captures' / name
                            path.parent.mkdir(parents=True, exist_ok=True)
                            path.write_bytes(b'published fixture image')
            required = helpers['geometry_required_media'](root)
            self.assertEqual(len(required), 45)
            manifest = root / 'media-manifest.lisp'
            manifest.write_text('()\n')
            with self.assertRaises(AssertionError):
                helpers['verify_media'](root)
            helpers['atomic_text'](manifest, helpers['media_inventory'](root))
            helpers['verify_media'](root)
            path = sorted(required)[0]
            original = path.read_bytes()
            path.write_bytes(b'changed')
            with self.assertRaises(AssertionError):
                helpers['verify_media'](root)
            path.unlink()
            with self.assertRaises(AssertionError):
                helpers['geometry_required_media'](root)
            with self.assertRaises(AssertionError):
                helpers['verify_media'](root)
            path.write_bytes(original)
            extra = root / 'unlisted.png'
            extra.write_bytes(b'unlisted')
            with self.assertRaises(AssertionError):
                helpers['verify_media'](root)
            extra.unlink()
            extra.symlink_to(path)
            with self.assertRaises(AssertionError):
                helpers['media_inventory'](root)
            extra.unlink()
            helpers['verify_media'](root)


if __name__ == '__main__':
    unittest.main(argv=[sys.argv[0]])
