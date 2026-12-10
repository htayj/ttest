import json
from pathlib import Path
import runpy
import socket
import time


mg = runpy.run_path(str(Path(__file__).with_name('e2e-genera-gateway.py')))
DO_TYPE = bytes.fromhex('fffd18')
WILL_TYPE = bytes.fromhex('fffb18')
SEND_TYPE = bytes.fromhex('fffa1801fff0')
IS_TYPE = bytes.fromhex('fffa1800') + b'X3.64' + bytes.fromhex('fff0')
PAYLOAD = b'MG-ECHO-37'


def exchange(conn):
    deadline = time.monotonic()+10
    result = {'connected': True, 'terminal_type': False, 'complete': False, 'echo': False}
    def take(n):
        data = bytearray()
        while len(data) < n:
            conn.settimeout(max(.001, deadline-time.monotonic()))
            part = conn.recv(n-len(data))
            if not part:
                raise EOFError
            data.extend(part)
        return bytes(data)
    try:
        if take(3) != DO_TYPE:
            return result
        conn.sendall(WILL_TYPE)
        if take(6) != SEND_TYPE:
            return result
        conn.sendall(IS_TYPE)
        result.update(terminal_type=True, complete=True)
        # A silence timer cannot distinguish an echo service from a delayed login prompt.
        if take(7) != b'ECHO>  ':
            return result
        conn.sendall(PAYLOAD)
        result['echo'] = take(len(PAYLOAD)) == PAYLOAD
    except (TimeoutError, EOFError, ConnectionError):
        pass
    return result


def dial():
    mg['lease']()
    with socket.socket() as conn:
        conn.settimeout(8)
        conn.bind((mg['HOST'], 0))
        conn.connect((mg['GUEST'], 23))
        return exchange(conn)


if __name__ == '__main__':
    print(json.dumps(dial()))
