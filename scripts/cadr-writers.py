import json
import os
from pathlib import Path
import re


VAULT = Path('/dev/shm')
G_U, L_U = 21104, 21105
CHAOS_KEYS = {'subnet', 'bridge_address', 'usim_address', 'ttest_address', 'reserved_addresses', 'names'}
KEYS = ('fs_root_directory', 'state_filename', 'screenshot_filename', 'kbd', 'monitor', 'grab_keyboard', 'geometry',
        'scale', 'scale_filter', 'allow_resize', 'beep_amplitude', 'special_key', 'prommcr_filename', 'promsym_filename',
        'mcrsym_filename', 'hosts', 'backend', 'myname', 'bridgeip', 'bridgeport', 'bridgeport_local',
        'bridgechaos', 'disk0')
UCODE = ('promh.mcr', 'promh.sym', 'ucadr.sym', 'ucadr.mcr.323')
NAMES = {'cadr': 'TTEST-CADR', 'ttest': 'TTEST-HOST', 'bridge': 'TTEST-BRIDGE'}
PLACEHOLDER = re.compile(r'\{([A-Z_]+)\}')
LEAVE = [['key', 'F2'], ['key', 'q']]
SYMBOLS = {' ': 'space', '!': 'exclam', '"': 'quotedbl', '#': 'numbersign', '$': 'dollar', '%': 'percent',
           '&': 'ampersand', "'": 'apostrophe', '(': 'parenleft', ')': 'parenright', '*': 'asterisk', '+': 'plus',
           ',': 'comma', '-': 'minus', '.': 'period', '/': 'slash', ':': 'colon', ';': 'semicolon', '<': 'less',
           '=': 'equal', '>': 'greater', '?': 'question', '@': 'at', '[': 'bracketleft', '\\': 'backslash',
           ']': 'bracketright', '^': 'asciicircum', '_': 'underscore', '`': 'grave', '{': 'braceleft', '|': 'bar',
           '}': 'braceright', '~': 'asciitilde'}
TEMPLATE = Path(__file__).with_name('cadr-keystrokes.json')


def require(ok):
    if not ok:
        raise ValueError('CADR writer refused')


def octal(text):
    require(type(text) is str and re.fullmatch(r'(?:#|0)[Oo][0-7]{1,6}', text))
    return int(text[2:], 8)


def unique(pairs):
    result = dict(pairs)
    require(len(result) == len(pairs))
    return result


def chaos(data):
    require(0 < len(data) <= 4096)
    raw = json.loads(data, object_pairs_hook=unique)
    require(type(raw) is dict and raw.keys() == CHAOS_KEYS)
    subnet = octal(raw['subnet'])
    values = {k: octal(raw[k + '_address']) for k in ('bridge', 'usim', 'ttest')}
    reserved = [octal(v) for v in raw['reserved_addresses']] if type(raw['reserved_addresses']) is list else None
    names = raw['names']
    require(reserved is not None and 1 <= subnet <= 255 and len(set(values.values())) == 3)
    require(all(v >> 8 == subnet and v & 255 for v in [*values.values(), *reserved]))
    require(not {values['usim'], values['ttest']} & set(reserved))
    require(type(names) is list and names and all(type(n) is str and re.fullmatch(r'[A-Za-z0-9_-][A-Za-z0-9_.-]{0,62}', n)
                                                  for n in names))
    return dict(values, names=names)


def template(data=None):
    raw = json.loads(TEMPLATE.read_bytes() if data is None else data, object_pairs_hook=unique)
    require(type(raw) is dict and raw.keys() == {'boot', 'leave', 'supdup', 'telnet'} and
            raw['boot'] == [['type', '6 Dec 1985 14:20:00'], ['key', 'Return'], ['key', 'y']] and
            raw['leave'] == LEAVE)
    for forms in (raw['supdup'], raw['telnet']):
        require(type(forms) is list and len(forms) == 3)
        for form in forms:
            require(type(form) is list and 1 <= len(form) <= 8)
            for step in form:
                require(type(step) is list and len(step) == 2 and step[0] == 'type' and type(step[1]) is str)
                require(re.fullmatch(r'\([ -~]{1,158}\)', step[1]) and not re.search('[0-9]', PLACEHOLDER.sub('', step[1]))
                        and set(PLACEHOLDER.findall(step[1])) <= {'TTEST_NAME', 'TTEST_ADDRESS_OCTAL'})
    return raw


def render(forms, values):
    fills = {'TTEST_NAME': values['names'][0], 'TTEST_ADDRESS_OCTAL': format(values['ttest'], 'o')}
    def step(kind, text):
        if kind == 'key':
            return [text]
        text = PLACEHOLDER.sub(lambda m: fills[m.group(1)], text)
        return [c if c.isascii() and c.isalnum() else SYMBOLS[c] for c in text]
    return dict(boot=[step(*s) for s in forms['boot']], leave=[step(*s) for s in forms['leave']],
                **{p: [[step(*s) for s in form] for form in forms[p]] for p in ('supdup', 'telnet')})


def configuration(work, values):
    fs = work / 'fs'
    return f"""[usim]
fs_root_directory = {fs}
state_filename = {work / 'usim.state'}
screenshot_filename = {work / 'final-framebuffer.pbm'}
kbd = cadet
monitor = other
grab_keyboard = false
geometry = 0 0
scale = 1
scale_filter = nearest
allow_resize = false
beep_amplitude = 0
special_key = F12

[ucode]
prommcr_filename = {fs / 'sys/ubin/promh.mcr'}
promsym_filename = {fs / 'sys/ubin/promh.sym'}
mcrsym_filename = {fs / 'sys/ubin/ucadr.sym'}

[chaos]
hosts = {work / 'hosts'}
backend = udp
myname = {NAMES['cadr']}
bridgeip = 127.0.0.1
bridgeport = {G_U}
bridgeport_local = {L_U}
bridgechaos = {values['bridge']:o}

[disk]
disk0 = T-300,{work / 'disk-sys-303-0.img'}
"""


def hosts(values):
    rows = [(NAMES['cadr'], values['usim'], 'USER', 'LISPM', 'LISPM'),
            (NAMES['ttest'], values['ttest'], 'SERVER', 'UNIX', 'VAX'),
            (NAMES['bridge'], values['bridge'], 'SERVER', 'UNIX', 'VAX')]
    return 'NET CHAOS, 7\n' + ''.join(f'HOST {name}, CHAOS {address:o}, {kind}, {system}, {machine}, [{name}]\n'
                   for name, address, kind, system, machine in rows)


def emitted(text):
    return tuple(line.split(' = ', 1)[0] for line in text.splitlines() if ' = ' in line)


def place(work, inputs):
    ubin, usite = work / 'fs/sys/ubin', work / 'fs/usite'
    ubin.mkdir(mode=0o700, parents=True)
    usite.mkdir(mode=0o700)
    for name in UCODE:
        os.rename(inputs / name, ubin / name)
    os.rename(inputs / 'extra.hosts', usite / 'extra.hosts')
    os.rename(inputs / 'disk-sys-303-0.img', work / 'disk-sys-303-0.img')
    return inputs / 'usim'


def create(path, text):
    fd = os.open(path, os.O_WRONLY | os.O_CREAT | os.O_EXCL | os.O_NOFOLLOW, 0o600)
    with os.fdopen(fd, 'w', encoding='ascii') as out:
        out.write(text)


def write(work, data, forms=None):
    require(work == work.resolve(strict=True) and work.is_relative_to(VAULT) and work != VAULT)
    values = chaos(data)
    text = configuration(work, values)
    require(emitted(text) == KEYS)
    create(work / 'usim.ini', text)
    create(work / 'hosts', hosts(values))
    scripts = render(template() if forms is None else forms, values)
    create(work / 'keystrokes.json', json.dumps(scripts))
    return values, scripts
