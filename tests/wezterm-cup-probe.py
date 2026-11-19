import fcntl, json, os, pathlib, select, struct, sys, termios, time, tty
root = pathlib.Path(sys.argv[1])
fd = sys.stdin.fileno()
old = termios.tcgetattr(fd)
tty.setraw(fd)
def send(data): os.write(sys.stdout.fileno(), data)
def query(data):
    send(data)
    answer = b''
    end = time.monotonic() + .5
    while time.monotonic() < end:
        if select.select([fd], [], [], .03)[0]: answer += os.read(fd, 4096)
    return answer.hex()
try:
    metrics = {'winsize': struct.unpack('HHHH', fcntl.ioctl(fd, termios.TIOCGWINSZ, b'\0' * 8)),
               '18t': query(b'\x1b[18t'), '14t': query(b'\x1b[14t'), '16t': query(b'\x1b[16t')}
    for name, row, col in [('bounded', 24, 80), ('overflow', 999, 999), ('overflow-no-wrap', 999, 999)]:
        send(b'\x1b[?25l\x1b[0m\x1b[2J\x1b[H')
        send(b'\x1b[?7l' if name.endswith('no-wrap') else b'\x1b[?7h')
        send(f'\x1b[1;{col}H'.encode())
        before = query(b'\x1b[6n')
        send(b'R')
        after = query(b'\x1b[6n')
        send(f'\x1b[{row};1HB\x1b[{row};{col}HC\x1b[{row};{col}H'.encode())
        metrics[name] = {'before': before, 'after': after, 'final': query(b'\x1b[6n')}
        (root / 'metrics.json').write_text(json.dumps(metrics, indent=2))
        (root / (name + '.ready')).touch()
        end = time.monotonic() + 20
        while not (root / (name + '.ack')).exists():
            if time.monotonic() > end: raise TimeoutError(name)
            time.sleep(.01)
finally:
    termios.tcsetattr(fd, termios.TCSANOW, old)
