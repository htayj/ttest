import contextlib
import fcntl
import importlib.util
import io
from pathlib import Path
import tempfile
import types

ROOT = Path(__file__).resolve().parents[1]
QUIET = 'some avg10=0.06 avg60=0.96 avg300=2.34 total=158311190405\nfull avg10=0.02 avg60=0.90 avg300=2.19 total=1\n'


def pressure(avg10, avg60):
    return f'some avg10={avg10} avg60={avg60} avg300=1.00 total=1\nfull avg10=0.00 avg60=0.00 avg300=0.00 total=1\n'


def dispatcher(work, io_text, load='0.50 0.50 0.50 1/100 1\n', cpu_avg10='0.00'):
    spec = importlib.util.spec_from_file_location('e2e_dispatch', ROOT / 'scripts/e2e-dispatch.py')
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    namespace = vars(module)
    root = work / 'displays'
    root.mkdir(mode=0o700)
    namespace.update(ROOT=root, LOCK=root / 'acquisition.lock', ORIGIN=root / 'acquisition.origin')
    (work / 'loadavg').write_text(load)
    (work / 'cpu').write_text(f'some avg10={cpu_avg10} avg60=0.00 avg300=0.00 total=1\n')
    namespace.update(LOADAVG=work / 'loadavg', CPU_PRESSURE=work / 'cpu', IO_PRESSURE=work / 'io')
    if io_text is not None:
        (work / 'io').write_text(io_text)
    leased = []
    namespace['supervised'] = lambda command, lease: leased.append(command) or 0
    namespace['initialize'](None)
    return namespace, leased


def attempt(io_text, **kwargs):
    with tempfile.TemporaryDirectory() as directory:
        namespace, leased = dispatcher(Path(directory), io_text, **kwargs)
        error = io.StringIO()
        with contextlib.redirect_stderr(error):
            try:
                status = namespace['run'](['--', 'true'], True)
            except ValueError as refusal:
                return 'refused', str(refusal), leased
        return status, error.getvalue(), leased


def waited(first, then):
    with tempfile.TemporaryDirectory() as directory:
        work = Path(directory)
        namespace, leased = dispatcher(work, first)
        waits = []

        def sleep(seconds):
            assert seconds == 30 and not leased, (seconds, leased)
            with namespace['LOCK'].open('rb') as other:
                fcntl.flock(other, fcntl.LOCK_EX | fcntl.LOCK_NB)
            waits.append(seconds)
            if len(waits) > 3:
                raise InterruptedError
            if then is not None:
                (work / 'io').write_text(then)

        namespace['time'] = types.SimpleNamespace(sleep=sleep)
        error = io.StringIO()
        with contextlib.redirect_stderr(error):
            try:
                status = namespace['run'](['--', 'true'], False)
            except InterruptedError:
                status = 'interrupted'
        return status, error.getvalue(), leased, waits


status, log, leased, waits = waited(pressure('30.00', '20.00'), pressure('0.50', '7.50'))
assert status == 0 and leased == [['true']] and waits == [30], (status, log, waits)
held, granted = log.splitlines()
assert held.startswith('dispatch: io gate') and 'io.some.avg10=30.00' in held, log
assert granted == 'dispatch: load1=0.50 cpu.some.avg10=0.00 io.some.avg10=0.50 io.some.avg60=7.50', log
status, log, leased, waits = waited(pressure('0.50', '9.00'), None)
assert status == 'interrupted' and not leased and len(waits) == 4, (status, log, waits)
assert all('io gate' in line for line in log.splitlines()), log

status, log, leased = attempt(pressure('8.00', '0.10'))
assert status == 75 and not leased and 'io gate' in log and 'io.some.avg10=8.00' in log, (status, log)
status, log, leased = attempt(pressure('0.10', '12.50'))
assert status == 75 and not leased and 'io gate' in log and 'io.some.avg60=12.50' in log, (status, log)
status, log, leased = attempt(pressure('45.00', '40.00'))
assert status == 75 and not leased, (status, log)

status, log, leased = attempt(QUIET)
assert status == 0 and leased == [['true']], (status, log)
assert 'io.some.avg10=0.06 io.some.avg60=0.96' in log and 'load1=0.50' in log, log
status, log, leased = attempt(pressure('7.99', '7.99'))
assert status == 0 and leased, (status, log)

status, log, leased = attempt(None)
assert status == 0 and leased and 'io.some=absent' in log, (status, log)
status, log, leased = attempt(None, load='5.00 1 1 1/1 1\n')
assert status == 75 and not leased and 'load gate' in log and 'io.some=absent' in log, (status, log)
status, log, leased = attempt(QUIET, load='5.00 1 1 1/1 1\n')
assert status == 75 and not leased and 'load gate' in log, (status, log)
status, log, leased = attempt(QUIET, cpu_avg10='10.00')
assert status == 75 and not leased and 'load gate' in log, (status, log)

for malformed in ('', 'full avg10=0.00 avg60=0.00\n', 'some avg10=0.00\n', 'some avg10=x avg60=0.00\n',
                  'some avg10=nan avg60=0.00\n', 'some avg10=0.00 avg60=inf\n', 'some avg10=-1 avg60=0.00\n',
                  'some avg10=0.00 avg60=300\n', 'some avg10 avg60=0\n', 'some avg10=0 avg60=0\nsome avg10=0 avg60=0\n'):
    status, log, leased = attempt(malformed)
    assert status == 'refused' and not leased and 'malformed' in log, (malformed, status, log)
