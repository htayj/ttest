import os
from pathlib import Path
import re
import runpy
import subprocess


codec = runpy.run_path(str(Path(__file__).with_name('e2e-genera-export.py')))
XDO = '/nix/store/4l2ilz3n3n0lzbdx0hb4ymrf02jyvf51-xdotool-4.20260303.1/bin/xdotool'
XRES = '/nix/store/4r7h12azlfpn8795kqi4lwz24a0y51kl-ttest-e2e-xres-1/bin/ttest-e2e-xres'
CLASSES = ('main', 'cold-load', 'debugger', 'genera-other', 'other')
MESSAGES = ('arp-refusal', 'permission', 'display', 'world', 'unknown')
OPTIONS = ('BINARY', 'ECHO', 'SGA', 'TERMINAL-TYPE', 'NAWS', 'PARAMETERS', 'OTHER')
LADDERS = ('telnet', 'supdup', 'mg3')


def plan(text):
    if text == 'boot':
        return ()
    names = text.split('+')
    return tuple(names) if len(set(names)) == len(names) and set(names) <= set(LADDERS) else None


def classify(line):
    text = line.lower()
    if b'unable to establish arp mappings' in text:
        return 'arp-refusal'
    if b'operation not permitted' in text or b'permission denied' in text:
        return 'permission'
    if b'display' in text:
        return 'display'
    if b'world' in text:
        return 'world'
    return 'unknown'


def counts(*streams):
    result = dict.fromkeys(MESSAGES, 0)
    for stream in streams:
        size = os.fstat(stream.fileno()).st_size
        if size > 1 << 20:
            raise ValueError('subject stream limit')
        for line in os.pread(stream.fileno(), size, 0).splitlines():
            result[classify(line)] += 1
    return result


def window_class(title):
    text = title.lower()
    if b'vlm debugger' in text:
        return 'debugger'
    if b'cold load' in text:
        return 'cold-load'
    if text.startswith(b'genera on '):
        return 'main'
    return 'genera-other' if b'genera' in text else 'other'


def windows(env, pid):
    def read(*argv):
        return subprocess.check_output(argv, timeout=2, stderr=subprocess.DEVNULL, env=env)
    def listed():
        search = subprocess.run([XDO, 'search', '--onlyvisible', '--name', '.'], capture_output=True, timeout=2, env=env)
        if search.returncode == 1 and not search.stdout and not search.stderr:
            return []
        search.check_returncode()
        return search.stdout.splitlines()
    found = {}
    for wid in listed():
        try:
            if int(read(XRES, wid)) != pid:
                continue
            title = read(XDO, 'getwindowname', wid)
            geom = dict(line.split(b'=', 1) for line in read(XDO, 'getwindowgeometry', '--shell', wid).splitlines())
            if int(read(XRES, wid)) != pid:
                raise ValueError('window changed owner')
        except (subprocess.CalledProcessError, ValueError, KeyError):
            if wid in listed():
                raise
            continue
        found[int(wid)] = [window_class(title), *(int(geom[k]) for k in (b'X', b'Y', b'WIDTH', b'HEIGHT'))]
    return found


def records(arp, clock):
    data = codec['records'](arp, 16)
    elapsed = codec['records'](clock, codec['TIME'].size)
    return codec['decode'](codec['HEADER'].pack(len(data)//16, len(elapsed)//codec['TIME'].size) + data + elapsed)


def blank():
    return {'outcome': 'containment', 'rung0': {}, 'imports': {}, 'messages': dict.fromkeys(MESSAGES, 0),
            'windows': [], 'wire': {'shapes': [], 'permission_denials': [0]*4, 'time': []}, 'ladders': {},
            'timings_ms': {}, 'teardown': {'children_gone': False, 'r1': False}}


def require(test):
    if not test:
        raise ValueError('invalid live report')


def number(n, high=2**32-1, low=0):
    return type(n) is int and low <= n <= high


def validate(r):
    require(type(r) is dict and r.keys() == blank().keys())
    require(r['outcome'] in ('containment', 'input', 'no-ioctl', 'arp-refusal', 'boot-timeout', 'subject-exit',
                             'permission', 'main-window', 'lease-expired', 'harness-reference', 'harness-display',
                             'harness-vault-size', 'harness-modifier', 'harness-responder', 'harness-gateway', 'harness-typing',
                             'harness-reader', 'harness-dial'))
    require(type(r['rung0']) is dict and set(r['rung0']) <= {'archive','world','debugger','vlm','ifconfig','xcompat'})
    for matched, size in r['rung0'].values():
        require(type(matched) is bool and number(size))
    imp = r['imports']
    require(imp == {} or set(imp) == {'ioctl','system','lookup'} and all(type(v) is bool for v in imp.values()))
    require(set(r['messages']) == set(MESSAGES) and all(number(n, 2 << 20) for n in r['messages'].values()))
    require(type(r['windows']) is list and len(r['windows']) <= 128)
    for cls, x, y, w, h in r['windows']:
        require(cls in CLASSES and all(number(n, 32767, -32768) for n in (x,y)) and all(number(n,65535,1) for n in (w,h)))
    wire = r['wire']
    require(type(wire) is dict and set(wire) == {'shapes','permission_denials','time'} and
            len(wire['permission_denials']) == 4 and all(number(n,4096) for n in wire['permission_denials']))
    arp = bytearray()
    for i,n in enumerate(wire['permission_denials'], 1):
        arp.extend((bytes([i])+bytes(15))*n)
    for row in wire['shapes']:
        require(len(row) == 13 and all(number(n,255) for n in row))
        arp.extend(b'\0'+bytes(row)+bytes(2))
    require(type(wire['time']) is list and len(wire['time']) <= codec['LIMIT'])
    for row in wire['time']:
        require(type(row) is list and len(row) == 6 and all(number(n) for n in row))
    elapsed = b''.join(codec['TIME'].pack(*row) for row in wire['time'])
    require(codec['decode'](codec['HEADER'].pack(len(arp)//16,len(wire['time']))+arp+elapsed) == wire)
    require(type(r['ladders']) is dict and set(r['ladders']) <= set(LADDERS))
    for ladder in r['ladders'].values():
        require(set(ladder) == {'finished','changed','accepted','options','complete','reader','echo'})
        require(all(type(ladder[k]) is bool for k in ('finished','accepted','complete','echo')))
        require(type(ladder['options']) is list and len(set(ladder['options'])) == len(ladder['options']) and set(ladder['options']) <= set(OPTIONS))
        require(type(ladder['changed']) is list and len(ladder['changed']) <= 128 and all(type(v) is bool for v in ladder['changed']))
        require(set(ladder['reader']) == {'window','registered','match','cells'} and number(ladder['reader']['cells'],64) and
                all(type(ladder['reader'][k]) is bool for k in ('window','registered','match')))
        reader = ladder['reader']
        require(not ladder['complete'] or ladder['accepted'])
        require(not ladder['echo'] or ladder['complete'])
        require(not reader['registered'] or reader['window'] and reader['cells'] == 64)
        require(not reader['match'] or reader['registered'] and ladder['complete'])
    require(set(r['timings_ms']) <= {'stage','spawn','first_reply','main','stop','end'} and
            all(number(n, 120*60*1000) for n in r['timings_ms'].values()))
    require(set(r['teardown']) == {'children_gone','r1'} and all(type(v) is bool for v in r['teardown'].values()))
    if r['outcome'] == 'main-window':
        require(all(result['finished'] for result in r['ladders'].values()))
    interrupted = r['outcome'] == 'lease-expired' or r['outcome'].startswith('harness-')
    if interrupted:
        require(all(r['teardown'].values()))
    if r['outcome'] == 'main-window' or interrupted and 'main' in r['timings_ms']:
        require(len(r['rung0']) == 6 and all(x[0] for x in r['rung0'].values()) and imp['ioctl'] and
                wire['shapes'] and all(s[-1] for s in wire['shapes']) and not any(wire['permission_denials']) and
                wire['time'] and wire['time'][-1][4] and any(w[0] == 'main' for w in r['windows']) and all(r['teardown'].values()))
    if r['outcome'] == 'arp-refusal':
        require(any(not s[-1] for s in wire['shapes']) and all(r['teardown'].values()))
    return r
