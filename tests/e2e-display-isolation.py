import json
import os
import pathlib
import shutil
import subprocess
import sys
import time


def wait_for(predicate, seconds=15):
    deadline = time.monotonic() + seconds
    while not predicate():
        if time.monotonic() >= deadline:
            raise RuntimeError('Timed out waiting for owned display fixture')
        time.sleep(0.01)


def command(*args, **kwargs):
    return subprocess.run(args, stdout=subprocess.PIPE, stderr=subprocess.PIPE, **kwargs)


def payload(work, role):
    processes = []
    try:
        log = (work / (role + '-events')).open('w')
        receiver = subprocess.Popen(['stdbuf', '-oL', 'xev', '-name', 'TtestIsolation' + role], stdout=log, stderr=log)
        processes.append(receiver)
        window = []

        def mapped():
            result = command('xdotool', 'search', '--onlyvisible', '--name', '^TtestIsolation' + role + '$')
            if result.returncode == 0:
                window.append(result.stdout.decode().strip())
                return True
            return False

        wait_for(mapped)
        command('xdotool', 'windowfocus', '--sync', window[0], check=True)
        if role == 'first':
            services = command('dbus-send', '--session', '--print-reply', '--dest=org.freedesktop.DBus',
                               '/org/freedesktop/DBus', 'org.freedesktop.DBus.ListActivatableNames', check=True)
            assert b'portal' not in services.stdout
            assert command('dbus-send', '--session', '--print-reply', '--dest=org.freedesktop.DBus',
                           '/org/freedesktop/DBus', 'org.freedesktop.DBus.StartServiceByName',
                           'string:org.freedesktop.portal.Documents', 'uint32:0').returncode != 0
            command('xprop', '-root', '-f', 'TTEST_ISOLATION', '8s', '-set', 'TTEST_ISOLATION', 'owned-first', check=True)
            clipboard = subprocess.Popen(['xclip', '-quiet', '-selection', 'primary'], stdin=subprocess.PIPE, stdout=log, stderr=log)
            processes.append(clipboard)
            clipboard.stdin.write(b'owned-primary')
            clipboard.stdin.close()
            wait_for(lambda: command('timeout', '1', 'xclip', '-o', '-selection', 'primary').stdout == b'owned-primary')
        else:
            assert b'owned-first' not in command('xprop', '-root', 'TTEST_ISOLATION').stdout
            assert command('xdotool', 'search', '--name', '^TtestIsolationfirst$').returncode != 0
            assert command('timeout', '1', 'xclip', '-o', '-selection', 'primary').returncode != 0
            first = json.loads((work / 'first.json').read_text())
            assert os.environ['DISPLAY'] != first['display']
            foreign = dict(os.environ, DISPLAY=first['display'])
            assert command('timeout', '1', 'xset', 'q', env=foreign).returncode != 0
            assert command('timeout', '1', 'xset', 'q', env=dict(os.environ, XAUTHORITY='/dev/null')).returncode != 0
            command('xdotool', 'key', 'a', check=True)
            wait_for(lambda: 'KeyPress' in (work / 'second-events').read_text())
        (work / (role + '.json')).write_text(json.dumps({'display': os.environ['DISPLAY'],
                                                        'bus': os.environ['DBUS_SESSION_BUS_ADDRESS']}))
        if role == 'first':
            wait_for(lambda: (work / 'release').exists(), 45)
            assert 'KeyPress' not in (work / 'first-events').read_text()
    finally:
        for process in reversed(processes):
            process.terminate()
            process.wait(timeout=5)


def main(root, work):
    work.mkdir(parents=True)
    minimum = os.environ.get('TTEST_E2E_DISPLAY_MIN', '150')
    maximum = os.environ.get('TTEST_E2E_DISPLAY_MAX', '159')
    processes = []

    def launch(role, low=minimum, high=maximum, payload_args=None):
        log = (work / (role + '.log')).open('w')
        args = payload_args or ['python3', '-I', __file__, 'payload', str(work), role]
        process = subprocess.Popen(['bash', str(root / 'scripts/e2e-display.sh'), str(work / role), low, high,
                                    os.environ['TTEST_E2E_FONTCONFIG'], '--', *args], stdout=log, stderr=log)
        processes.append(process)
        return process

    try:
        for index, (low, high) in enumerate((('139', maximum), (minimum, '65536'),
                                             (str(int(maximum) + 1), maximum), ('x', maximum))):
            assert launch('invalid-' + str(index), low, high,
                          ['touch', str(work / 'foreign-payload')]).wait(timeout=5) == 64
            assert not (work / 'foreign-payload').exists()
        wrapper = work / 'xvfb-run'
        wrapper.write_text(f'#!{shutil.which("bash")}\nexit 23\n')
        wrapper.chmod(0o700)
        valid = ('ttest-e2e-supervisor', '--display-range', minimum, maximum, '--', str(wrapper),
                 '-a', '-n', minimum, 'bash', 'display.sh', '--inside', minimum, str(work))
        for auto, expected in (('', 23), ('1', 64)):
            env = dict(os.environ, TMPDIR=str(work / 'runtime'), AUTO_DISPLAY=auto)
            assert command(*valid, env=env).returncode == expected
        for scope, selected, inside in (([], minimum, minimum), (['139', maximum], minimum, minimum),
                                        ([minimum, '65536'], minimum, minimum), ([minimum, minimum], str(int(minimum) + 1), str(int(minimum) + 1)),
                                        ([minimum, maximum], minimum, str(int(minimum) - 1))):
            options = ['--display-range', *scope] if scope else []
            assert command('ttest-e2e-supervisor', *options, '--', str(wrapper), '-a', '-n', selected,
                           'bash', 'display.sh', '--inside', inside, str(work)).returncode == 64
        first = launch('first')
        wait_for(lambda: (work / 'first.json').exists() or first.poll() is not None)
        assert first.poll() is None
        number = json.loads((work / 'first.json').read_text())['display'][1:]
        blocked = launch('occupied', number, number, ['touch', str(work / 'foreign-payload')])
        assert blocked.wait(timeout=15) == 69
        assert not (work / 'foreign-payload').exists()
        impostor = command('bash', str(root / 'scripts/e2e-display.sh'), '--inside', number,
                           str(work / 'occupied'), os.environ['TTEST_E2E_FONTCONFIG'], str(root),
                           'touch', str(work / 'foreign-payload'), env=dict(os.environ, DISPLAY=':' + number))
        assert impostor.returncode != 0
        assert not (work / 'foreign-payload').exists()
        second = launch('second')
        assert second.wait(timeout=20) == 0
        for role in ('first', 'second'):
            display = json.loads((work / (role + '.json')).read_text())['display']
            assert int(minimum) <= int(display[1:]) <= int(maximum)
        assert first.poll() is None
        (work / 'release').touch()
        assert first.wait(timeout=10) == 0
        assert launch('error', payload_args=['bash', '-c', 'exit 23']).wait(timeout=15) == 23
        assert launch('killed', payload_args=['bash', '-c', 'kill -KILL $$']).wait(timeout=15) == 137
        assert not any(str(work) in line for line in pathlib.Path('/proc/self/mountinfo').read_text().splitlines())
        for role in ('first', 'second', 'error', 'killed'):
            assert not list((work / role / 'runtime').glob('dbus-*'))
            config = (work / role / 'config/dbus.conf').read_text()
            address = config.split('unix:abstract=', 1)[1].split('</listen>', 1)[0]
            assert address not in pathlib.Path('/proc/net/unix').read_text()
        (work / 'result.json').write_text(json.dumps({'status': 'passed', 'occupied': 'rejected',
            'overlap': 'isolated', 'windows': 'isolated', 'primary': 'isolated', 'keys': 'isolated',
            'foreign_auth': 'rejected', 'anonymous_auth': 'rejected', 'mounts': 'absent', 'bus_sockets': 'absent'}))
        print((work / 'result.json').read_text())
    finally:
        (work / 'release').touch()
        for process in processes:
            if process.poll() is None:
                process.terminate()
                process.wait(timeout=10)


if sys.argv[1] == 'payload':
    payload(pathlib.Path(sys.argv[2]), sys.argv[3])
else:
    main(pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2]))
