import json
import os
from pathlib import Path
import re
import runpy
import subprocess
import sys
import time


mg = runpy.run_path(str(Path(__file__).with_name('e2e-genera-gateway.py')))
reader = mg['reader']
XDO = reader['XDO']
XMODMAP = '/nix/store/pd7dkyhhl5bv4wsk0zjbrqp5sf2yrsmk-xmodmap-1.0.12/bin/xmodmap'
XRES = '/nix/store/4r7h12azlfpn8795kqi4lwz24a0y51kl-ttest-e2e-xres-1/bin/ttest-e2e-xres'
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


def capture(window, pid):
    if not Path.cwd().is_relative_to('/dev/shm') or os.environ.get('TTEST_VAULT') != '/dev/shm':
        raise ValueError('reader outside vault')
    if not re.fullmatch(r':\d+(?:\.0)?', os.environ.get('DISPLAY', '')) or not 0 < window < 2**32:
        raise ValueError('not a local client window')
    def owner():
        return int(subprocess.check_output([XRES, str(window)], timeout=2, stderr=subprocess.DEVNULL))
    if owner() != pid:
        return None
    image = subprocess.check_output([reader['CAPTURE'], '-silent', '-window', str(window), '-depth', '8', 'pgm:-'],
                                    stderr=subprocess.DEVNULL, timeout=4)
    header = re.match(rb'P5\s+(\d+) (\d+)\s+255\n', image)
    if not header or owner() != pid:
        return None
    w, h = map(int, header.groups())
    pixels = image[header.end():]
    if not (0 < w <= 1440 and 0 < h <= 1100 and len(pixels) == w*h):
        raise ValueError('invalid capture')
    return [pixels[i:i+w] for i in range(0, len(pixels), w)]


def read(window, pid):
    mg['lease']()
    rows = Path('frames').read_text().splitlines()
    if rows[:2] != [reader['REGISTER']]*2:
        raise ValueError('invalid registration')
    return reader['measure'](capture(window, pid), rows[2:])


def deliver(window, pid, protocol, name):
    mg['lease']()
    mapping = subprocess.check_output([XMODMAP, '-pm'], timeout=3).decode().splitlines()
    mod2, = [line.split() for line in mapping if line.startswith('mod2')]
    if len(mod2) != 3 or mod2[1] != 'Left':
        raise ValueError('wrong modifier map')
    if capture(window, pid) is None:
        raise ValueError('wrong input window')
    subprocess.run([XDO, 'windowfocus', '--sync', str(window)], timeout=3, check=True)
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
    if len(sys.argv) == 4 and sys.argv[1] == 'read' and all(a.isascii() and a.isdecimal() for a in sys.argv[2:]):
        print(json.dumps(read(int(sys.argv[2]), int(sys.argv[3]))))
    elif len(sys.argv) == 5 and sys.argv[3] in mg['PORTS'] and sys.argv[4] in PROGRAMS:
        print(json.dumps(deliver(int(sys.argv[1]), int(sys.argv[2]), *sys.argv[3:])))
    else:
        sys.exit(64)
