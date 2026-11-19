import json
import os
import pathlib
import signal
import stat
import subprocess
import sys
import time

repo = pathlib.Path(sys.argv[1]).resolve()
root = pathlib.Path(sys.argv[2]).absolute()
root.mkdir(mode=0o700)
command = ['bash', str(repo / 'tests/e2e-classic.sh'), '--fixture', 'resource-faults', '--out', str(root / 'matrix')]
with (root / 'control.log').open('w') as log:
    process = subprocess.Popen(command, stdout=log, stderr=subprocess.STDOUT, start_new_session=True)
    try:
        deadline = time.monotonic() + 180
        while process.poll() is None and time.monotonic() < deadline:
            try:
                receipt = json.loads((root / 'matrix/result.json').read_text())
            except (OSError, ValueError):
                receipt = {}
            if any(row['status'] == 'done' for row in receipt.get('rows', [])):
                os.killpg(process.pid, signal.SIGTERM)
                process.wait(timeout=15)
                break
            time.sleep(.001)
        else:
            raise AssertionError('No completed real row observed before interruption')
    finally:
        if process.poll() is None:
            os.killpg(process.pid, signal.SIGTERM)
            process.wait(timeout=15)
assert process.returncode != 0
receipt = json.loads((root / 'matrix/result.json').read_text())
assert receipt['status'] == 'partial' and receipt['finalized'] is False, receipt
assert 1 <= len(receipt['rows']) < 11
assert ':status :partial' in (root / 'matrix/result.lisp').read_text().split(':details')[0]
verification = subprocess.run(['python3', '-I', str(repo / 'tests/e2e-fixture-receipts.py'),
                               'resource', str(root / 'matrix'), 'classic'], capture_output=True, text=True)
assert verification.returncode == 69, verification


def residue():
    sockets = [str(path) for path in root.rglob('*') if stat.S_ISSOCK(path.lstat().st_mode)]
    mounts = [line for line in pathlib.Path('/proc/self/mountinfo').read_text().splitlines()
              if line.split()[4].startswith(str(root) + '/')]
    processes = []
    for path in pathlib.Path('/proc').iterdir():
        if path.name.isdigit():
            try:
                if any(pair.partition(b'=')[2].startswith(str(root).encode() + b'/')
                       for pair in (path / 'environ').read_bytes().split(b'\0')):
                    processes.append(path.name)
            except OSError:
                pass
    return {'socket_paths': sockets, 'mounts': mounts, 'marked_processes': processes}


deadline = time.monotonic() + 15
while True:
    remaining = residue()
    if not any(remaining.values()) or time.monotonic() >= deadline:
        break
    time.sleep(.02)
assert not any(remaining.values()), remaining
result = {'status': 'done', 'fixture_exit': process.returncode, 'rows': len(receipt['rows']),
          'interrupted_status': receipt['status'], 'verifier_exit': verification.returncode, **remaining}
(root / 'result.json').write_text(json.dumps(result, indent=2))
print(json.dumps(result))
