import hashlib
import json
import os
import pathlib
import stat
import sys


RESOURCE_MODES = ('success', 'case-error', 'watchdog-timeout', 'controller-SIGKILL',
                  'terminal-death', 'Xvfb-death', 'sway-death', 'native-receiver-death',
                  'X-event-receiver-death')
RESOURCE_CELLS = {'processes', 'X/Wayland-sockets', 'control-sockets', 'mounts',
                  'private-bus', 'lease-files', 'windows', 'input-devices/held-state', 'selections'}
SERVER_ZERO = 'zero: owned server and all observed descendants gone'
LEASE_ZERO = 'zero live leases: verified empty/unlocked coordination metadata'


def resource_keys(group):
    if group == 'classic':
        return [('xterm', mode) for mode in (*RESOURCE_MODES, 'X-input-receiver-death')] + [('kitty', 'controller-SIGKILL')]
    if group == 'wayland':
        return [('foot', mode) for mode in RESOURCE_MODES]
    raise ValueError('Unknown resource matrix group')


def resource_terminal_target(table, candidates, recorded):
    terminal = table.get(recorded)
    assert terminal and recorded in candidates, ('Recorded terminal is not an owned terminal process', recorded, candidates)
    for pid in candidates:
        assert pid == recorded or (table[pid]['parent'] == recorded and table[pid]['args'] == terminal['args']), (
            'Second terminal process', recorded, pid, table[pid])
    return [recorded]


def resource_complete(receipt, group):
    expected = resource_keys(group)
    if (receipt.get('fixture') != 'resource-faults' or receipt.get('group') != group
            or receipt.get('finalized') is not True
            or receipt.get('expected') != [list(key) for key in expected]):
        return False
    for name in ('guards', 'cleanup-regressions', 'lease-metadata-guards'):
        if type(receipt.get(name, {}).get('exit')) is not int or receipt[name]['exit'] != 0:
            return False
    rows = receipt.get('rows', [])
    if len(rows) != len(expected) or {(r.get('adapter'), r.get('fault')) for r in rows} != set(expected):
        return False
    for row in rows:
        if row.get('status') != 'done' or row.get('error') or set(row.get('cells', {})) != RESOURCE_CELLS:
            return False
        for name, value in row['cells'].items():
            allowed = {'zero'}
            if name == 'lease-files':
                allowed.add(LEASE_ZERO)
            if name in ('windows', 'input-devices/held-state', 'selections'):
                allowed = {SERVER_ZERO}
            if value not in allowed:
                return False
        observations = row.get('observations', {})
        if any(observations.get(name) != [] for name in
               ('surviving_processes', 'socket_paths', 'external_X_paths', 'mounts', 'private_buses')):
            return False
        irrelevant = ((row['adapter'] == 'foot' and row['fault'] in ('Xvfb-death', 'X-event-receiver-death'))
                      or (row['adapter'] != 'foot' and row['fault'] in ('sway-death', 'native-receiver-death')))
        success = row['fault'] == 'success' or irrelevant
        if type(row.get('exit')) is not int or (row['exit'] == 0) != success or row.get('complete') is not success:
            return False
    return True


def lisp_string(value):
    return '"' + value.replace('\\', '\\\\').replace('"', '\\"') + '"'


def atomic_text(path, text):
    temporary = path.with_name(path.name + '.tmp')
    temporary.write_text(text)
    os.replace(temporary, path)


def resource_lisp(receipt):
    summaries = []
    for row in receipt['rows']:
        cells = ' '.join('(:resource ' + lisp_string(name) + ' :status ' + lisp_string(value) + ')'
                         for name, value in row['cells'].items())
        summaries.append('(:adapter :' + row['adapter'] + ' :fault ' + lisp_string(row['fault'])
                         + ' :status :' + row['status'] + ' :cells (' + cells + '))')
    return ('(:fixture :resource-faults :status :' + receipt['status']
            + ' :details "result.json" :rows (' + ' '.join(summaries) + '))\n')


def media_inventory(root):
    entries = []
    for path in sorted(root.rglob('*.png')):
        assert stat.S_ISREG(path.lstat().st_mode), 'Non-regular fixture media'
        assert not any((root / parent).is_symlink() for parent in path.relative_to(root).parents), 'Symlinked media directory'
        entries.append('(:path ' + lisp_string(str(path.relative_to(root))) + ' :sha256 '
                       + lisp_string(hashlib.sha256(path.read_bytes()).hexdigest()) + ')')
    return '(' + ' '.join(entries) + ')\n'


def verify_media(root):
    assert (root / 'media-manifest.lisp').read_text() == media_inventory(root), 'Media inventory or hash mismatch'


def geometry_required_media(root):
    required = set()
    for route in ('deccolm', 'decscpp', 'decsnls', 'unsolicited', 'destroyed', 'restore'):
        success = route in ('deccolm', 'decscpp', 'decsnls')
        captures = ['geometry-native-transition--transition-expanded.png']
        if success:
            captures.append('geometry-native-transition--transition-restored.png')
        for replay in ((1, 2) if success else (1,)):
            base = root / route / f'work/instances/{replay}/1/captures'
            required.update(base / name for name in ['blank.png', 'ruler.png', *captures])
        if success:
            public = root / route / 'public.lisp.evidence'
            generations = list(public.iterdir())
            assert len(generations) == 1 and generations[0].is_dir(), 'Missing or ambiguous published geometry generation'
            for replay in (1, 2):
                required.update(generations[0] / f'{replay}/1/captures' / name for name in captures)
    assert required <= set(root.rglob('*.png')), 'Missing required geometry capture'
    return required


def verify_resource(root, group):
    receipt = json.loads((root / 'result.json').read_text())
    assert receipt.get('status') == 'done' and resource_complete(receipt, group), 'Incomplete resource matrix'
    assert (root / 'result.lisp').read_text() == resource_lisp(receipt), 'Resource receipt disagreement'
    verify_media(root)
    print(f'Resource receipt verified: {len(receipt["rows"])} rows, {len(receipt["rows"]) * 9} cells')


def main():
    operation, directory, *arguments = sys.argv[1:]
    root = pathlib.Path(directory)
    if operation == 'resource':
        verify_resource(root, arguments[0])
    elif operation in ('geometry-write', 'geometry-verify'):
        if operation == 'geometry-write':
            atomic_text(root / 'media-manifest.lisp', media_inventory(root))
        required = geometry_required_media(root)
        verify_media(root)
        print(f'Geometry media verified: {len(required)} required captures')
    else:
        raise ValueError('Unknown receipt operation')


if __name__ == '__main__':
    try:
        main()
    except (AssertionError, KeyError, OSError, TypeError, ValueError) as error:
        print(str(error), file=sys.stderr)
        raise SystemExit(69)
