import json
import os
from pathlib import Path
import re
import secrets
import subprocess
import sys


REGISTER = '# #  #   #'
COLS = 16
ROWS = 4
CAPTURE = '/nix/store/0qdxkid681vmg63xsyc6y1pnpffbrxg5-imagemagick-7.1.2-35/bin/import'
XDO = '/nix/store/4l2ilz3n3n0lzbdx0hb4ymrf02jyvf51-xdotool-4.20260303.1/bin/xdotool'


def challenge():
    return [''.join('#' if byte & 1 else ' ' for byte in secrets.token_bytes(COLS)) for _ in range(ROWS)]


def capture(window, pid):
    if not Path.cwd().is_relative_to('/dev/shm') or os.environ.get('TTEST_VAULT') != '/dev/shm':
        raise ValueError('reader outside vault')
    if not re.fullmatch(r':\d+(?:\.0)?', os.environ.get('DISPLAY', '')) or not 0 < window < 2**32:
        raise ValueError('not a local client window')
    def owner():
        return int(subprocess.check_output([XDO, 'getwindowpid', str(window)], timeout=2, stderr=subprocess.DEVNULL))
    if owner() != pid:
        return None
    image = subprocess.check_output([CAPTURE, '-silent', '-window', str(window), '-depth', '8', 'pgm:-'],
                                    stderr=subprocess.DEVNULL, timeout=4)
    header = re.match(rb'P5\s+(\d+) (\d+)\s+255\n', image)
    if not header or owner() != pid:
        return None
    w, h = map(int, header.groups())
    pixels = image[header.end():]
    if not (0 < w <= 1440 and 0 < h <= 1100 and len(pixels) == w*h):
        raise ValueError('invalid capture')
    return [pixels[i:i+w] for i in range(0, len(pixels), w)]


def groups(bits):
    return [(a.start(), a.end()) for a in re.finditer(b'\x01+', bits)]


def measure(image, grid):
    if len(grid) != ROWS or any(len(row) != COLS or set(row) - {' ', '#'} for row in grid):
        raise ValueError('invalid challenge')
    result = {'window': image is not None, 'registered': False, 'match': False, 'cells': 0}
    if not image:
        return result
    for inverse in (False, True):
        mask = bytes(int((i >= 128) == inverse) for i in range(256))
        pixels = [row.translate(mask) for row in image]
        checked = set()
        for y, row in enumerate(pixels):
            spans = groups(row)
            for four in zip(spans, spans[1:], spans[2:], spans[3:]):
                x, edge = four[0]
                dx = (four[1][0]-x)//2
                if not dx or edge-x > dx or any(pair != (x+n*dx, edge+n*dx) for n, pair in zip((0, 2, 5, 9), four)):
                    continue
                left = (x+edge-dx)//2
                if left < 0 or left+COLS*dx > len(row):
                    continue
                def pattern(i):
                    scan = pixels[i]
                    return ''.join('#' if 1 in scan[left+n*dx:left+(n+1)*dx] else ' ' for n in range(COLS))
                if pattern(y) != REGISTER.ljust(COLS):
                    continue
                if (left, dx) in checked:
                    continue
                checked.add((left, dx))
                bands = groups(bytes(1 in scan[left:left+COLS*dx] for scan in pixels))
                for (top, end), (second, stop) in zip(bands, bands[1:]):
                    dy = second-top
                    if end-top != stop-second or top+(ROWS+1)*dy+end-top > len(image):
                        continue
                    def occupied(line):
                        start = top+line*dy
                        strip = pixels[start:start+end-top]
                        return ''.join('#' if any(1 in scan[left+n*dx:left+(n+1)*dx] for scan in strip) else ' ' for n in range(COLS))
                    if [occupied(i) for i in range(2)] != [REGISTER.ljust(COLS)]*2:
                        continue
                    read = [occupied(i+2) for i in range(ROWS)]
                    result.update(registered=True, cells=COLS*ROWS, match=read == grid)
                    if result['match']:
                        return result
    return result


def read_window(window, pid):
    rows = Path('frames').read_text().splitlines()
    if rows[:2] != [REGISTER]*2:
        raise ValueError('invalid registration')
    return measure(capture(window, pid), rows[2:])


if __name__ == '__main__':
    if len(sys.argv) != 3:
        sys.exit(64)
    print(json.dumps(read_window(*(int(arg) for arg in sys.argv[1:]))))
