import json
import os
from pathlib import Path
import re
import select
import subprocess
import sys
import termios
import time
import tty


CSI = b'\x1b['
ST = b'\x1b\\'


def observe(fd, log):
    def write(data):
        log.append({'tx': data.hex()})
        if os.write(fd, data) != len(data):
            raise OSError('short terminal write')

    def query(data, pattern):
        write(data)
        reply = b''
        deadline = time.monotonic() + 5
        while len(reply) < 256:
            if not select.select([fd], [], [], max(0, deadline - time.monotonic()))[0]:
                break
            chunk = os.read(fd, 256)
            if not chunk:
                break
            reply += chunk
            m = re.fullmatch(pattern, reply)
            if m:
                log.append({'rx': reply.hex()})
                return m.groups()
        raise ValueError(f'incomplete or unexpected reply: {reply.hex()}')

    def positions():
        xy = [int(x) for x in query(CSI + b'6n', rb'\x1b\[(\d+);(\d+)R')]
        xyp = [int(x) for x in query(CSI + b'?6n', rb'\x1b\[\?(\d+);(\d+);(\d+)R')]
        if xy != xyp[:2]:
            raise ValueError(f'CPR and DECXCPR disagree: {xy}, {xyp}')
        return xyp

    def cup(row, col):
        write(CSI + f'{row};{col}H'.encode())

    def ppa(page):
        write(CSI + f'{page} P'.encode())

    def require(actual, expected):
        if actual != expected:
            raise ValueError(f'control: expected {expected}, observed {actual}')

    serial = 0

    def checksum(page):
        nonlocal serial
        serial += 1
        value, = query(CSI + f'{serial};{page};15;5;15;5*y'.encode(),
                       rb'\x1bP' + str(serial).encode() + rb'!~([0-9A-Fa-f]{4})\x1b\\')
        return int(value, 16)

    def marker(page, char):
        ppa(page)
        cup(15, 5)
        require(positions(), [15, 5, page])
        write(char)
        return checksum(page)

    def visit(page):
        ppa(page)
        require(positions()[2], page)
        return [checksum(1), checksum(2)]

    result = {}
    version, = query(CSI + b'>0q', rb'\x1bP>\|([^\x1b]+)\x1b\\')
    result['version'] = version.decode('ascii')
    write(CSI + b'?6l' + CSI + b'20l' + CSI + b'?64h')
    cup(3, 13)
    require(positions(), [3, 13, 1])
    write(b'\n')
    require(positions(), [4, 13, 1])
    write(CSI + b'4g')
    for name, stop, start in (('vt-first-11', 11, 3), ('vt-7', 7, 3), ('vt-11', None, 8)):
        if stop is not None:
            cup(stop, 13)
            write(b'\x1bJ')
        cup(start, 13)
        require(positions(), [start, 13, 1])
        write(b'\x0b')
        result[name] = positions()

    for home in (4, 6):
        ppa(1)
        cup(8, 13)
        write(CSI + f'{home} i'.encode())
        require(positions(), [8, 13, 1])
        write(b'\x0c')
        result[f'ff-{home}'] = positions()

    a, b = marker(1, b'A'), marker(2, b'B')
    if a == b:
        raise ValueError('control: distinct markers have the same active-page checksum')
    ppa(1)
    cup(5, 13)
    require(positions(), [5, 13, 1])
    require(checksum(1), a)
    write(CSI + b'U')
    result['np'] = positions()
    require(checksum(2), b)
    cup(6, 14)
    require(positions(), [6, 14, 2])
    write(CSI + b'V')
    result['pp'] = positions()
    require(checksum(1), a)
    cup(9, 17)
    require(positions(), [9, 17, 1])
    ppa(2)
    result['ppa-2'] = positions()
    require(checksum(2), b)
    ppa(1)
    result['ppa-1'] = positions()
    require(checksum(1), a)
    result['markers'] = [a, b]
    result['by-active-then-requested'] = [visit(1), visit(2)]
    require(marker(2, b'A'), a)
    require(marker(1, b'B'), b)
    result['after-marker-swap'] = [visit(1), visit(2)]
    result['matches'] = {key: result[key] == expected for key, expected in {
        'vt-first-11': [11, 13, 1], 'vt-7': [7, 13, 1], 'vt-11': [11, 13, 1], 'ff-4': [4, 13, 2], 'ff-6': [6, 13, 2],
        'np': [1, 1, 2], 'pp': [1, 1, 1], 'ppa-2': [9, 17, 2], 'ppa-1': [9, 17, 1],
        'by-active-then-requested': [[a, b], [a, b]], 'after-marker-swap': [[b, a], [b, a]],
    }.items()}
    return result


WRITABLE = ('HOME', 'TMPDIR', 'XDG_CONFIG_HOME', 'XDG_DATA_HOME', 'XDG_STATE_HOME', 'XDG_RUNTIME_DIR')


def unconfined(environ, work):
    pairs = dict(item.split(b'=', 1) for item in environ.split(b'\0') if b'=' in item)
    return [name for name in WRITABLE
            if not (value := pairs.get(name.encode())) or not Path(os.fsdecode(value)).resolve().is_relative_to(work)]


def main(output, executable, dispatcher):
    subprocess.run([sys.executable, '-I', str(dispatcher), '--check'], check=True)
    pid = os.getppid()
    while pid > 1 and not Path(f'/proc/{pid}/exe').samefile(executable):
        pid = int(Path(f'/proc/{pid}/stat').read_text().rsplit(')', 1)[1].split()[1])
    if pid <= 1:
        raise ValueError('expected the pinned terminal in the PTY child ancestry')
    if leaked := unconfined(Path(f'/proc/{pid}/environ').read_bytes(), output.parent.resolve()):
        raise ValueError(f'terminal may write outside the work directory through {leaked}')
    fd = os.open('/dev/tty', os.O_RDWR | os.O_NOCTTY)
    old = termios.tcgetattr(fd)
    log = []
    with open(output, 'x') as receipt:
        try:
            tty.setraw(fd)
            data = observe(fd, log)
            json.dump({'exe': str(executable), 'pid': pid, 'observations': data, 'wire': log}, receipt)
        except Exception as error:
            json.dump({'error': str(error), 'wire': log}, receipt)
            raise
        finally:
            termios.tcsetattr(fd, termios.TCSANOW, old)
            os.close(fd)


if __name__ == '__main__':
    main(*(Path(arg) for arg in sys.argv[1:]))
