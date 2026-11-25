import json
import os
from pathlib import Path
import re
import runpy
import sys
import time


smoke = runpy.run_path(str(Path(__file__).with_name('e2e-bell-smoke.py')))
require = smoke['require']


def finish(path):
    receipt = json.loads(path.read_bytes())
    display = receipt['display'][1:]
    for resource in [receipt['namespace'], receipt['endpoint'], f'/tmp/.X{display}-lock', f'/tmp/.X11-unix/X{display}']:
        require(not os.path.lexists(resource), f'resource still present after dispatch: {resource}')
    for pid, identity in receipt['pids'].items():
        try:
            _, start = smoke['process'](pid)
        except FileNotFoundError:
            continue
        require(start != identity, f'process survived dispatch: {pid}')
    duration = (time.monotonic_ns() - receipt['start_ns']) / 1e9
    require(duration >= receipt['subject_seconds'] > 0, 'invalid launch-to-teardown interval')
    with path.with_suffix('.teardown.json').open('x') as output:
        json.dump({'launch_to_teardown_seconds': duration, 'namespace': receipt['namespace']}, output)
    return duration


def compare(receipts):
    groups = {'9term': [], 'win': []}
    generations = set()
    nonces = set()
    for receipt, teardown in receipts:
        nonce = receipt['nonce']
        namespace = receipt['namespace']
        require(namespace == teardown['namespace'] and teardown['launch_to_teardown_seconds'] > 0,
                'missing matching teardown')
        require(namespace not in generations and nonce not in nonces, 'duplicate cold generation or challenge')
        require(re.fullmatch('B0-CHALLENGE-[0-9a-f]{32}', nonce), 'invalid challenge')
        generations.add(namespace)
        nonces.add(nonce)
        raw = bytes.fromhex(receipt['raw_hex'])
        suffix = nonce.encode() + b'\n'
        require(raw.endswith(suffix), 'missing challenge in raw snapshot')
        groups[receipt['subject']].append(raw[:-len(suffix)])
    for subject, frames in groups.items():
        require(len(frames) == 2 and frames[0] == frames[1] == smoke['FRAME'], f'wrong cold pair: {subject}')
    return {subject: frames[0].hex() for subject, frames in groups.items()}


if __name__ == '__main__':
    paths = list(map(Path, sys.argv[2:]))
    if sys.argv[1] == 'finish' and len(paths) == 1:
        print(finish(paths[0]))
    elif sys.argv[1] == 'compare':
        print(json.dumps(compare((json.loads(path.read_bytes()), json.loads(path.with_suffix('.teardown.json').read_bytes()))
                                 for path in paths)))
    else:
        sys.exit('usage: finish RECEIPT | compare COLD_RECEIPTS...')
