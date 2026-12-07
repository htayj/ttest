import importlib.util
import json
import os
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
spec = importlib.util.spec_from_file_location('serve_client', ROOT / 'scripts/e2e-serve-client.py')
L = importlib.util.module_from_spec(spec)
spec.loader.exec_module(L)


def listeners():
    return L.PILOT.parse_unix_listeners(Path('/proc/net/unix').read_text())


def baseline():
    sample = L.PILOT.read_inventory()
    return {'unix': sorted(row['inode'] for row in listeners()), 'clean': L.PILOT.inventory_empty(sample)}


def pair(text):
    first, _, second = text.partition(':')
    return int(first), int(second)


def check(lease, address, harness, entry, before):
    try:
        control = L.control_path(['--control', address], Path(lease))
        rows = [row for row in listeners() if row['inode'] not in before['unix']]
        result = {'ok': True, 'inode': L.verify_control(control, harness, entry, rows), 'full': False}
        if before['clean']:
            result['full'] = L.PILOT.inventory_empty(L.read_inventory(control, harness, entry))
        return result
    except L.Refusal as refusal:
        return {'ok': False, 'refusal': str(refusal)}


def check_as_intermediate(lease, address, entry, before):
    identity = f'{os.getpid()}:{L.PILOT.start_time(os.getpid())}'
    return json.loads(subprocess.run([sys.executable, '-I', '-B', __file__, 'check', lease, address, identity, entry, before],
                                     check=True, capture_output=True, text=True).stdout)


if __name__ == '__main__':
    if sys.argv[1:] == ['baseline']:
        print(json.dumps(baseline()))
    elif len(sys.argv) == 7 and sys.argv[1] == 'check':
        print(json.dumps(check(sys.argv[2], sys.argv[3], pair(sys.argv[4]), pair(sys.argv[5]), json.loads(sys.argv[6]))))
    elif len(sys.argv) == 6 and sys.argv[1] == 'check-as-intermediate':
        print(json.dumps(check_as_intermediate(sys.argv[2], sys.argv[3], sys.argv[4], sys.argv[5])))
    else:
        sys.exit('usage: serve-client-inventory.py baseline | check LEASE ADDRESS HARNESS ENTRY BASELINE'
                 ' | check-as-intermediate LEASE ADDRESS ENTRY BASELINE')
