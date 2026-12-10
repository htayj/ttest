import json
from pathlib import Path
import runpy
import subprocess
import sys
import time


mg = runpy.run_path(str(Path(__file__).with_name('e2e-genera-gateway.py')))
XDO = mg['reader']['XDO']
XMODMAP = '/nix/store/pd7dkyhhl5bv4wsk0zjbrqp5sf2yrsmk-xmodmap-1.0.12/bin/xmodmap'
EMBEDDING, SECOND = 'DIS-EMB-HOST', 'TTEST-MG'
SELECT, RETURN, ABORT = ['key', 'F1'], ['key', 'Return'], ['key', 'KP_Subtract']
SERVICE = {'telnet': 'TELNET', 'supdup': 'SUPDUP'}
PROGRAMS = ('inspect', 'create', 'service', 'second', 'address')


def typed(text):
    return ['type', '--delay', '18', text]


def views(host):
    return typed(f'(let ((h (net:find-object-named :host "{host}" nil))) (when h (mapcar (lambda (ns) '
                 '(multiple-value-list (send h :namespace-view ns))) (send h :namespaces))))')


def listener(*steps):
    return [SELECT, ['key', 'l'], ABORT, *steps]


def connect(host, protocol):
    return [SELECT, ['key', 't'], typed(f'{host} :Login Protocol {SERVICE[protocol]}'), RETURN]


def program(name, protocol):
    if name == 'inspect':
        return listener(views(EMBEDDING))
    if name == 'create':
        return listener(typed(f'Create Namespace Object Host {SECOND} :Copy From {EMBEDDING} :Locally Yes'), RETURN,
                        typed('Save Object'), RETURN, typed('Yes'), RETURN, typed('Quit'), RETURN)
    if name == 'service':
        return listener(typed(f'Add Services to Hosts LOGIN TCP {SERVICE[protocol]} {SECOND} :Locally Yes'), RETURN,
                        views(SECOND))
    return connect({'second': SECOND, 'address': mg['HOST']}[name], protocol)


def deliver(window, pid, protocol, name):
    mg['lease']()
    capture = mg['reader']['capture']
    mapping = subprocess.check_output([XMODMAP, '-pm'], timeout=3).decode().splitlines()
    mod2, = [line.split() for line in mapping if line.startswith('mod2')]
    if len(mod2) != 3 or mod2[1] != 'Left':
        raise ValueError('wrong modifier map')
    changes = []
    for args in program(name, protocol):
        before = capture(window, pid)
        if before is None or int(subprocess.check_output([XDO, 'getwindowfocus'])) != window:
            raise ValueError('wrong input window')
        subprocess.run([XDO, *args], timeout=30, check=True)
        time.sleep(.15)
        after = capture(window, pid)
        if after is None:
            raise ValueError('lost input window')
        changes.append(before != after)
    return changes


if __name__ == '__main__':
    if len(sys.argv) != 5 or sys.argv[3] not in mg['PORTS'] or sys.argv[4] not in PROGRAMS:
        sys.exit(64)
    print(json.dumps(deliver(int(sys.argv[1]), int(sys.argv[2]), *sys.argv[3:])))
