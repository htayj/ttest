import hashlib
import json
import os
from pathlib import Path
import secrets
import stat
import struct
import sys
import time
import zlib


def read_regular(path, limit):
    with os.fdopen(os.open(path, os.O_RDONLY | os.O_NOFOLLOW | os.O_NONBLOCK), 'rb') as stream:
        info = os.fstat(stream.fileno())
        if not stat.S_ISREG(info.st_mode) or info.st_nlink != 1 or info.st_size > limit:
            raise ValueError('unsafe firmware frame source')
        return stream.read(limit + 1)


def capture(display, window, output, settle, budget=2):
    pid, width, height = (window[key] for key in ('pid', 'width', 'height'))
    x, y, cw, ch = window['text']
    w, h = 80 * cw, 24 * ch
    if not (0 <= x < x + w <= width <= 8192 and 0 <= y < y + h <= height <= 8192
            and width * height <= 16777216 and settle in ('stable', 'immediate')):
        raise ValueError('invalid firmware crop')
    def check_window():
        if json.loads(read_regular(display / 'firmware.window', 4096)) != window:
            raise ValueError('firmware window changed')

    request = display / 'capture.request'
    deadline = time.monotonic() + budget
    previous, matches, attempts = None, 0, 0
    while time.monotonic() < deadline:
        check_window()
        nonce = secrets.token_hex(16)
        response = display / f'capture-{pid}-{nonce}.ppm'
        if response.exists():
            raise ValueError('pre-existing firmware response')
        partial = display / f'{nonce}.request'
        with partial.open('x') as stream:
            stream.write(nonce)
        os.rename(partial, request)
        try:
            while not response.exists():
                if time.monotonic() >= deadline:
                    raise TimeoutError('no fresh firmware frame')
                time.sleep(0.01)
            header = f'P6\n{width} {height}\n255\n'.encode()
            size = len(header) + 3 * width * height
            frame = read_regular(response, size)
            if len(frame) != size or not frame.startswith(header):
                raise ValueError('firmware frame geometry changed')
            check_window()
            raw = memoryview(frame)[len(header):]
            rows = [raw[(row * width + x) * 3:(row * width + x + w) * 3] for row in range(y, y + h)]
            rgb = b''.join(rows)
            attempts += 1
            matches = matches + 1 if rgb == previous else 1
            previous = rgb
            if settle == 'immediate' or matches >= 3:
                break
        finally:
            request.unlink(missing_ok=True)
            response.unlink(missing_ok=True)
    else:
        raise TimeoutError('firmware capture did not settle')

    def chunk(kind, data):
        return struct.pack('>I', len(data)) + kind + data + struct.pack('>I', zlib.crc32(kind + data))

    scanlines = b''.join(b'\0' + row for row in rows)
    png = (b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 2, 0, 0, 0))
           + chunk(b'IDAT', zlib.compress(scanlines)) + chunk(b'IEND', b''))
    rgba = bytearray(b'\xff') * (w * h * 4)
    for channel in range(3):
        rgba[channel::4] = rgb[channel::3]
    with output.open('xb') as stream:
        stream.write(png)
    return {'attempts': attempts, 'rgba': hashlib.sha256(rgba).hexdigest()}


if __name__ == '__main__':
    print(json.dumps(capture(Path(sys.argv[1]), json.loads(sys.argv[2]), Path(sys.argv[3]), sys.argv[4])))
