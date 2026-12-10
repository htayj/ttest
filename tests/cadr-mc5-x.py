import json
import os
from pathlib import Path
import runpy
import shutil
import subprocess
import sys
import tempfile
import time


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
