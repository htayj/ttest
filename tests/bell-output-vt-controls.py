import hashlib
import json
import os
from pathlib import Path
import re
import select
import shutil
import subprocess
import sys
import time
import tty


ROOT = Path(__file__).resolve().parents[1]


def pin(name):
    path = Path(shutil.which(name)).resolve(strict=True)
    if not path.is_relative_to('/nix/store'):
        raise ValueError(f'{name} is not store pinned')
    return str(path)


def owned_display():
    match = re.fullmatch(r':(31[0-9])', os.environ.get('DISPLAY', ''))
    if not match:
        raise ValueError('an owned Xvfb slot is required')
    server = int(Path(f'/tmp/.X{match[1]}-lock').read_text())
    if Path(f'/proc/{server}/exe').resolve() != Path(pin('Xvfb')):
        raise ValueError('unexpected display server')
    owner = int(os.environ['TTEST_DISPATCH_PID'])
    while server > 1 and server != owner:
        server = int(Path(f'/proc/{server}/stat').read_text().rsplit(')', 1)[1].split()[1])
    if server != owner:
        raise ValueError('display server outside the dispatch lease')


def drawable(pid):
    rows = subprocess.run([sys.executable, '-I', ROOT / 'scripts/bell-x11-inventory.py', os.environ['TTEST_BELL_XRES']],
                          input=b'inventory 1\n', stdout=subprocess.PIPE, check=True, timeout=2)
    sample = json.loads(rows.stdout)
    windows = [w for w in sample['windows'] if w['viewable']]
    if not sample['complete'] or len(windows) != 1 or windows[0]['pid'] != pid:
        raise ValueError('expected the single owned xterm drawable')
    return windows[0]['id']


def frame(path, stimulus, expected_cpr, owner, window, magick):
    os.write(1, b'\x1b[0m\x1b[2J\x1b[H\x1b[?25l' + stimulus + b'\x1b[6n')
    end = time.monotonic() + 2
    reply = b''
    while not reply.endswith(b'R'):
        if not select.select([0], [], [], max(0, end - time.monotonic()))[0]:
            raise ValueError('no cursor report')
        reply += os.read(0, 32)
        if len(reply) > 16:
            raise ValueError('unexpected cursor report')
    if reply != expected_cpr or drawable(owner) != window:
        raise ValueError(f'wrong cursor or drawable at {path.stem}: {reply!r}')
    subprocess.run([magick, 'import', '-window', hex(window), str(path)], check=True, timeout=2)
    if drawable(owner) != window:
        raise ValueError('drawable changed during capture')
    return subprocess.check_output([magick, str(path), '-alpha', 'off', '-depth', '8', 'rgb:-'], timeout=2)


def probe(directory):
    owner = os.getppid()
    executable = Path(pin('xterm')).with_name('.xterm-wrapped').resolve(strict=True)
    if Path(f'/proc/{owner}/exe').resolve() != executable:
        raise ValueError('fixture parent is not the pinned xterm')
    window = drawable(owner)
    tty.setraw(0)
    magick = pin('magick')
    cases = [('neutral', b'AB', 3), ('left-control', b'B', 2), ('erase-control', b' B', 3),
             ('colour-control', b'A\x1b[38;2;204;0;0mB', 3), ('left', b'A\x1b[1DB', 2),
             ('erase', b'A\x1b[2JB', 3), ('colour', b'A\x1b[31mB', 3),
             ('left-wrong', b'A\x1b[1CB', 4), ('erase-wrong', b'A\x1b[0JB', 3),
             ('erase-line-only', b'A\x1b[2KB', 3), ('colour-wrong', b'A\x1b[38;2;0;204;0mB', 3)]
    setup = dict.fromkeys(('erase', 'erase-wrong', 'erase-line-only'), b'\x1b[2;1HKEEP\x1b[H')
    pixels = {name: frame(directory / (name + '.png'), setup.get(name, b'') + stimulus, f'\x1b[1;{col}R'.encode(), owner, window, magick)
              for name, stimulus, col in cases}
    for name in ['left', 'erase', 'colour']:
        if pixels[name] != pixels[name + '-control'] or pixels[name] in (pixels['neutral'], pixels[name + '-wrong']):
            raise ValueError(f'could not distinguish the expected {name} effect')
    if pixels['erase-line-only'] in (pixels['erase'], pixels['neutral']):
        raise ValueError('could not distinguish line erase from display erase')
    if not any(pixels['neutral'][i:i+3] == b'\x00\x00\x00' and pixels['colour'][i:i+3] == b'\xcc\x00\x00'
               and pixels['colour-wrong'][i:i+3] == b'\x00\xcc\x00' for i in range(0, len(pixels['neutral']), 3)):
        raise ValueError('no common ink pixel changed from black to the pinned red and green')
    if len(set(pixels[name] for name in ['neutral', 'left', 'erase', 'colour'])) != 4:
        raise ValueError('effects not independent')
    (directory / 'result.json').write_text(json.dumps(dict(xterm=pin('xterm'), executable=str(executable), magick=magick, window=window,
        frames=[dict(name=n, setup=setup.get(n, b'').hex(), stimulus=s.hex(), cpr_column=c, rgb_sha256=hashlib.sha256(pixels[n]).hexdigest())
                for n, s, c in cases]), indent=2) + '\n')


if __name__ == '__main__':
    subprocess.run([sys.executable, '-I', ROOT / 'scripts/e2e-dispatch.py', '--check'], check=True)
    owned_display()
    directory = Path(sys.argv[2]).resolve()
    if sys.argv[1] == 'child':
        try:
            probe(directory)
        except Exception as error:
            (directory / 'failure.txt').write_text(repr(error))
            raise
    elif sys.argv[1] == 'run':
        directory.mkdir(mode=0o700)
        subprocess.run([pin('xterm'), '-geometry', '40x8', '-fa', 'DejaVu Sans Mono', '-fs', '12',
                        '-fg', 'black', '-bg', 'white', '+bc',
                        '-xrm', 'XTerm*color1: #cc0000', '-e', sys.executable, '-I', __file__, 'child', str(directory)],
                       check=True, timeout=30)
        if not (directory / 'result.json').is_file():
            sys.exit('missing positive control receipt')
    else:
        sys.exit('expected run OUTPUT')
