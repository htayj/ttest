import json
import os
from pathlib import Path
import runpy
import shutil
import subprocess
import sys
import tempfile
import time
import types
from unittest.mock import patch


HERE = Path(__file__).resolve()
SCRIPTS = HERE.parents[1] / 'scripts'
GRID = ['# ' * 8, ' #' * 8, '####    ' * 2, '    ####' * 2]
STALE = ['#  #' * 4, ' ## ' * 4, '#' * 8 + ' ' * 8, ' ' * 8 + '#' * 8]
GEOMETRIES = [(4, 3, 6, 3), (6, 3, 10, 4), (8, 4, 14, 5)]


def until(predicate, timeout, label):
    deadline = time.monotonic() + timeout
    while not predicate():
        if time.monotonic() > deadline:
            raise AssertionError(label)
        time.sleep(.05)


def show(work, rows, ink):
    target = work / 'screen'
    target.write_text(json.dumps({'rows': rows, 'ink': list(ink)}))
    stamp = str(target.stat().st_mtime_ns)
    until(lambda: (work / 'drawn').exists() and (work / 'drawn').read_text() == stamp, 5, 'surrogate did not redraw')
    time.sleep(.1)


def keysym(symbol):
    named = {'Return': 0xff0d, 'space': 0x20}
    if symbol in named:
        return named[symbol]
    if len(symbol) == 1:
        return ord(symbol)
    writers = runpy.run_path(str(SCRIPTS / 'cadr-writers.py'))
    return ord(next(c for c, name in writers['SYMBOLS'].items() if name == symbol))


def server_children(shown, xvfb):
    seen, started = [], []

    def children():
        return [c for task in Path(f'/proc/{started[0]}/task').iterdir() for c in (task / 'children').read_text().split()]
    with tempfile.TemporaryDirectory(dir='/dev/shm') as d, shown['display'](xvfb, Path(d).resolve(), started.append) as env:
        assert not children()
        for _ in range(20):
            subprocess.run([shown['READER']['XDO'], 'search', '--name', 'ttest-none'], env=env, capture_output=True, timeout=5)
            deadline = time.monotonic() + .2
            while time.monotonic() < deadline:
                seen += children()
                time.sleep(.002)
    return seen


STARTUP = '''
import os, socket, sys
listener = socket.socket(socket.AF_UNIX)
listener.bind(sys.argv[1])
assert sys.stdin.buffer.read(1) == b'F'
read, write = os.pipe()
child = os.fork()
if not child:
    os.close(write)
    os.read(read, 1)
    os._exit(0)
os.close(read)
print('forked', flush=True)
sys.stdin.buffer.read(1)
os.close(write)
os.waitpid(child, 0)
print('1440 1100', flush=True)
sys.stdin.buffer.read(1)
'''


def startup_order(shown, xvfb, plant):
    module = shown['display'].__wrapped__.__globals__
    launcher = runpy.run_path(str(SCRIPTS / 'e2e-cadr.py'))
    path = Path('/tmp/.X11-unix', f"X{shown['NUMBER']}")
    server, forked = None, False

    def launch(*args, **kwargs):
        nonlocal server
        server = subprocess.Popen([sys.executable, '-IB', '-c', STARTUP, path], stdin=subprocess.PIPE, stdout=subprocess.PIPE)
        return server

    def exchange(message):
        server.stdin.write(message)
        server.stdin.flush()
        return server.stdout.readline()

    def snapshot(pid):
        nonlocal forked
        busy = shown['forking'](pid)
        if not forked:
            forked = True
            assert not busy and exchange(b'F') == b'forked\n'
        return busy

    def geometry(args, **kwargs):
        assert args == [shown['READER']['XDO'], 'getdisplaygeometry']
        return exchange(b'G')

    fake = types.SimpleNamespace(Popen=launch, check_output=geometry, DEVNULL=subprocess.DEVNULL, TimeoutExpired=subprocess.TimeoutExpired)
    barrier = (lambda *_: None) if plant else shown['display_ready']
    with tempfile.TemporaryDirectory(dir='/dev/shm') as d, patch.dict(module, subprocess=fake, forking=snapshot, display_ready=barrier):
        started = []
        try:
            with shown['display'](xvfb, Path(d), started.append):
                try:
                    launcher['holdings']({started[0]}, None)
                except launcher['Refusal'] as error:
                    assert plant and (error.reason, error.predicate) == ('containment', 'verifier')
                else:
                    assert not plant, 'startup child missed'
                finally:
                    if plant:
                        assert exchange(b'G') == b'1440 1100\n'
        finally:
            path.unlink(missing_ok=True)


def startup_control(shown, xvfb):
    for plant in (True, False):
        startup_order(shown, xvfb, plant)
    module = shown['display'].__wrapped__.__globals__
    quick = types.SimpleNamespace(monotonic=time.monotonic, sleep=lambda _: time.sleep(.0001))
    holdings = runpy.run_path(str(SCRIPTS / 'e2e-cadr.py'))['holdings']
    with patch.dict(module, time=quick):
        with tempfile.TemporaryDirectory(dir='/dev/shm') as d, patch.object(subprocess, 'check_output', return_value=b''):
            started = []
            try:
                with shown['display'](xvfb, Path(d), started.append):
                    raise AssertionError('socket alone admitted')
            except ValueError:
                assert not started
        for _ in range(5):
            started = []
            with tempfile.TemporaryDirectory(dir='/dev/shm') as d, shown['display'](xvfb, Path(d), started.append):
                deadline = time.monotonic() + .06
                while time.monotonic() < deadline:
                    holdings({started[0]}, None)
    return 'held startup child: verifier on the no-round-trip plant only; socket alone refused; five fast polls clean'


def reset_control(shown, xvfb):
    assert server_children(shown, xvfb) == [], 'production X server forked after a client disconnect'
    real = shown['display'].__wrapped__.__globals__['subprocess']
    resetting = types.SimpleNamespace(DEVNULL=real.DEVNULL, TimeoutExpired=real.TimeoutExpired, check_output=real.check_output,
                                      Popen=lambda args, **kw: real.Popen([a for a in args if a != '-noreset'], **kw))
    with patch.dict(shown['display'].__wrapped__.__globals__, subprocess=resetting):
        assert server_children(shown, xvfb), 'resetting X server plant showed no child'
    return '20 client disconnects: no X server child; the resetting plant forked one'


def pin_control(shown, xvfb):
    module = shown['display'].__wrapped__.__globals__
    real = module['subprocess']

    def launch(*args, **kwargs):
        raise AssertionError('Xvfb launched')
    unexpected = types.SimpleNamespace(DEVNULL=real.DEVNULL, TimeoutExpired=real.TimeoutExpired, Popen=launch)
    outcomes = []
    for glx in (str(Path(sys.executable).resolve()), shown['GLX']):
        with tempfile.TemporaryDirectory(dir='/dev/shm') as d, patch.dict(module, subprocess=unexpected):
            try:
                with shown['display'](xvfb, Path(d).resolve(), glx=glx):
                    pass
            except (ValueError, AssertionError) as error:
                outcomes.append(type(error))
    assert outcomes == [ValueError, AssertionError], outcomes
    return 'another store GL library is refused before Xvfb starts; the pinned one reaches the launch'


def inside(cell, xvfb, xinput):
    runpy.run_path(str(HERE.with_name('cadr-cell-lease.py')))['inside'](cell)
    shown = runpy.run_path(str(SCRIPTS / 'cadr-display.py'))
    writers = runpy.run_path(str(SCRIPTS / 'cadr-writers.py'))
    offline = runpy.run_path(str(HERE.with_name('cadr-offline.py')))['CONFIG']
    chaos = json.dumps({k: offline[k] for k in ('subnet', 'bridge_address', 'usim_address', 'ttest_address',
                                                'reserved_addresses', 'names')}).encode()
    report = {}
    with tempfile.TemporaryDirectory(dir='/dev/shm') as d:
        work = Path(d).resolve()
        os.chdir(work)
        shutil.copyfile(HERE.with_name('cadr-x-surrogate.py'), work / 'x.py')
        with shown['display'](xvfb, work) as env:
            surrogate = subprocess.Popen([cell, sys.executable, '-IB', str(work / 'x.py'), 'serve'], cwd=work, env=env,
                                         stdin=subprocess.DEVNULL)
            try:
                pid = surrogate.pid
                window = shown['window_of'](env, pid, 10)
                assert window is not None, 'surrogate window not found'
                status = dict(line.split(':', 1) for line in Path(f'/proc/{pid}/status').read_text().splitlines())
                assert status['Seccomp'].strip() == '2' and status['NoNewPrivs'].strip() == '1'
                assert all(int(status[k], 16) == 0 for k in ('CapInh', 'CapPrm', 'CapEff', 'CapBnd', 'CapAmb'))
                shown['focus'](xinput, env, window, pid)
                listener = work / 'listener-at'
                boot = writers['render'](writers['template'](), writers['chaos'](chaos))['boot']
                expected = [f'{keysym(k):x}' for step in boot for k in step] + ['78', 'ff08']
                (work / 'clock').touch()
                for confirms, blink, banner in ((False, None, None), (True, None, None), (True, '.25', None), (True, None, '4')):
                    if confirms:
                        (work / 'no-confirm').unlink(missing_ok=True)
                    else:
                        (work / 'no-confirm').touch()
                    if blink:
                        (work / 'blink').write_text(blink)
                    else:
                        (work / 'blink').unlink(missing_ok=True)
                    if banner:
                        (work / 'banner').write_text(banner)
                    listener.write_text(str(time.monotonic() + 2))
                    (work / 'keys').write_text('')
                    budget = 25 if banner else 20 if blink else 12
                    anchor = shown['ready'](xinput, env, window, pid, 1, time.monotonic()+budget, boot, synthetic=True)
                    assert bool(anchor) == confirms
                    keys = (work / 'keys').read_text().split()
                    assert keys == (expected[:-3] if not confirms else expected + ['78', 'ff08'] if banner else expected), keys
                (work / 'keys').write_text('')
                state = shown['listener'](window, pid, time.monotonic() + 8, anchor)
                assert state is not None and state['cursor'][1] == 44, state
                form = [c if c.isalnum() else writers['SYMBOLS'][c] for c in '(supdup "TTEST-HOST")']
                shown['deliver'](xinput, env, window, pid, form)
                until(lambda: len((work / 'keys').read_text().split()) == len(form), 5, 'form keys missing')
                assert shown['leave'](xinput, env, window, pid, ['F2', 'q'], state, time.monotonic() + 15), state
                assert state['cursor'] == (2, 58) and state['returns'] == 1 and state['confirmed'], state
                assert (work / 'keys').read_text().split()[-2:] == ['ffbf', '71']
                shown['deliver'](xinput, env, window, pid, form)
                until(lambda: len((work / 'keys').read_text().split()) == 2 * len(form) + 2, 5, 'form keys missing')
                assert not shown['leave'](xinput, env, window, pid, ['q'], state, time.monotonic() + 4), state
                assert state['cursor'] == (2, 58) and state['returns'] == 1 and not state['confirmed'], state
                listener.unlink()
                (work / 'banner').unlink()
                (work / 'clock').unlink()
                report['readiness'] = ('no confirmation stops after Return; steady and blinking cursors complete the dialogue and '
                                       'glyph witness; a banner 4 s after the confirmation erases the early x and witnesses again')
                report['keyboard'] = ('after a supdup form the surrogate NVT holds the keyboard; F2 then q returns and the listener '
                                      'fingerprint is confirmed one line lower; a plant without the Network key is not confirmed')
                (work / 'keys').write_text('')
                show(work, [runpy.run_path(str(SCRIPTS / 'e2e-ladder-reader.py'))['REGISTER']] * 2 + GRID, GEOMETRIES[0])
                pixels = shown['snapshot'](window, pid)
                assert len(set(pixels)) > 1, 'surrogate did not draw'
                assert shown['changed'](xinput, env, window, pid, 'space'), 'key did not change pixels'
                until(lambda: (work / 'keys').read_text().split() == ['20'], 3, 'key did not arrive')
                report['L4'] = 'starts, draws, takes keys under the cell'
                register = shown['READER']['REGISTER']
                for ink in GEOMETRIES:
                    for mode, rows in [('fresh', GRID), ('stale', STALE), ('shifted', [' ' + r for r in GRID]),
                                       ('uniform', ['#' * 16] * 4), ('registration-only', [])]:
                        show(work, [register] * 2 + rows, ink)
                        result = shown['read'](window, pid, GRID)
                        assert result == dict(window=True, registered=True, match=mode == 'fresh', cells=64), (ink, mode, result)
                    assert shown['read'](window, os.getpid(), GRID)['window'] is False
                    show(work, [], ink)
                    assert shown['read'](window, pid, GRID) == dict(window=True, registered=False, match=False, cells=0)
                report['L5'] = 'three geometries; stale, shifted, uniform, registration-only, blank and wrong-window fail'
                scripts = writers['render'](writers['template'](), writers['chaos'](chaos))
                (work / 'keys').write_text('')
                expected, changes = [], []
                for protocol in ('supdup', 'telnet'):
                    for form in scripts[protocol]:
                        for symbols in form:
                            changes.append(shown['step'](xinput, env, window, pid, symbols))
                            expected += [f'{keysym(s):x}' for s in symbols]
                until(lambda: len((work / 'keys').read_text().split()) >= len(expected), 10, 'scripted keys missing')
                assert (work / 'keys').read_text().split() == expected, 'scripted keys differ'
                assert all(changes)
                report['L6'] = f'{len(expected)} scripted keys arrived in order over {len(changes)} steps'
            finally:
                surrogate.kill()
                surrogate.wait()
    report['X startup'] = startup_control(shown, xvfb)
    report['X reset'] = reset_control(shown, xvfb)
    report['GL pin'] = pin_control(shown, xvfb)
    print(json.dumps(report), flush=True)


def candidate(cell):
    subprocess.run([sys.executable, '-IB', SCRIPTS / 'e2e-dispatch.py', '--check'], check=True)
    helper, xvfb, xinput = (shutil.which(n) for n in ('ttest-e2e-netns', 'Xvfb', 'ttest-e2e-xinput'))
    keeps = [arg for path in (SCRIPTS, HERE.parent, cell.parent) for arg in ('--keep-ro', str(path))]
    subprocess.run([helper, '--net-mode', 'genera-tap', '--tap', 'tun0', '--vault-size', '512m', *keeps, '--', sys.executable, '-IB', str(HERE),
                    'inside', str(cell), str(Path(xvfb).resolve()), str(Path(xinput).resolve())], check=True, timeout=600)


if __name__ == '__main__':
    if sys.argv[1:2] == ['candidate'] and len(sys.argv) == 3:
        candidate(Path(sys.argv[2]).resolve())
    elif sys.argv[1:2] == ['inside'] and len(sys.argv) == 5:
        inside(Path(sys.argv[2]), sys.argv[3], sys.argv[4])
    else:
        sys.exit(64)
