import contextlib
import os
from pathlib import Path
import re
import subprocess
import sys
import time


def wait_for(check):
    deadline = time.monotonic() + 5
    while time.monotonic() < deadline:
        if value := check():
            return value
        time.sleep(0.005)
    raise TimeoutError('receiver event deadline')


@contextlib.contextmanager
def process(argv, **kwargs):
    with subprocess.Popen(argv, text=True, **kwargs) as child:
        try:
            yield child
        finally:
            child.terminate()


def run(argv):
    return subprocess.check_output(argv, text=True, timeout=5)


def compare(directory, keys):
    with contextlib.ExitStack() as stack:
        def receiver(name):
            path = directory / (name + '.events')
            stream = stack.enter_context(path.open('x'))
            stack.enter_context(process(['ttest-e2e-xevent', name], stdout=stream))
            return path, wait_for(lambda: re.search(r'\(:ready (\d+)\)', path.read_text()))[1]

        log, window = receiver('Probe')
        _, sink = receiver('Sink')
        run(['xdotool', 'windowfocus', '--sync', sink])
        trace = directory / 'keycodes'
        stream = stack.enter_context(trace.open('x'))
        stack.enter_context(process(['stdbuf', '-oL', 'xev', '-id', window, '-event', 'keyboard', '-event', 'focus', '-event', 'property'], stdout=stream))
        helper = stack.enter_context(process(['ttest-e2e-xinput'], stdin=subprocess.PIPE, stdout=subprocess.PIPE))
        def observer_ready():
            run(['xprop', '-id', window, '-f', 'TTEST_READY', '8s', '-set', 'TTEST_READY', 'ready'])
            return 'PropertyNotify event' in trace.read_text()

        wait_for(observer_ready)
        for count, lane in enumerate(('xdotool', 'helper'), 1):
            run(['xdotool', 'windowfocus', '--sync', window])
            wait_for(lambda: trace.read_text().count('FocusIn event') == count)
            for key in keys:
                for direction in ('down', 'up'):
                    if lane == 'xdotool':
                        run(['xdotool', 'key' + direction, key])
                    else:
                        helper.stdin.write(f'key {direction} {key}\n')
                        helper.stdin.flush()
                        assert helper.stdout.readline() == 'ok\n', (direction, key)
            run(['xdotool', 'windowfocus', '--sync', sink])
            wait_for(lambda: trace.read_text().count('FocusOut event') >= count)
            wait_for(lambda: log.read_text().count('(:focus :event :out') >= count)
            assert ':keys-held 0' in run(['ttest-e2e-xevent', '--state'])
        events = re.findall(r'(\(:focus :event :in.*?\(:focus :event :out[^\n]*)', log.read_text(), re.S)
        assert len(events) == 2
        ref, candidate = [e.splitlines() for e in events]
        assert keys and len(ref) == 2 * len(keys) + 2
        def comparable(rows):
            previous = None
            for row in rows:
                if row.startswith('(:key '):
                    match = re.fullmatch(r'(.+) :time (\d+)\)', row)
                    assert match, row
                    timestamp = int(match[2])
                    assert 0 <= timestamp < 2**32
                    assert previous is None or (timestamp - previous) % 2**32 < 2**31
                    previous = timestamp
                    row = match[1] + ')'
                yield row

        for i, (a, b) in enumerate(zip(comparable(ref), comparable(candidate), strict=True)):
            assert a == b, (i, a, b)
        sections = re.findall('FocusIn event(.*?)FocusOut event', trace.read_text(), re.S)
        assert len(sections) == 2
        raw = [re.findall(r'(Key(?:Press|Release)) event[^\n]*\n[^\n]*\n\s*state (0x[0-9a-f]+), keycode (\d+)', t) for t in sections]
        for rows in raw:
            assert len(rows) == 3 * len(keys)
            for key, before, press, release in zip(keys, rows[::3], rows[1::3], rows[2::3], strict=True):
                assert (before[0], press[0], release[0]) == ('KeyRelease', 'KeyPress', 'KeyRelease'), key
                assert before[2] == press[2] == release[2], key
        assert raw[0] == raw[1], 'receiver keycodes or modifier states differ'
        print(f'{len(keys)} catalog keysyms, {len(raw[0])} raw key events and {len(ref)} receiver records identical')


if __name__ == '__main__':
    display = int(os.environ['DISPLAY'].removeprefix(':'))
    assert int(os.environ['TTEST_E2E_DISPLAY_MIN']) <= display <= int(os.environ['TTEST_E2E_DISPLAY_MAX'])
    keys = subprocess.check_output(['sbcl', '--noinform', '--non-interactive', '--eval', '(require :asdf)',
                                    '--eval', '(asdf:load-asd (truename "ttest.asd"))', '--eval', '(asdf:load-system :ttest/e2e)',
                                    '--eval', '(dolist (k ttest::*original-input-keys*) (let ((d (ttest::e2e-x11-key-designation k))) (when d (format t "KEY ~A~%" (first d)))))'], text=True)
    compare(Path(sys.argv[1]), [line[4:] for line in keys.splitlines() if line.startswith('KEY ')])
