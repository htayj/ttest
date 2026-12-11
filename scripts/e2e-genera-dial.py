import json
from pathlib import Path
import runpy
import socket
import tempfile


mg = runpy.run_path(str(Path(__file__).with_name('e2e-genera-gateway.py')))


def dial():
    mg['lease']()
    result = dict(connected=False, options=[], terminal_type=False, complete=False, echo=False)
    with socket.socket() as conn, tempfile.TemporaryDirectory(dir=Path.cwd()) as work:
        conn.settimeout(8)
        conn.bind((mg['HOST'], 0))
        try:
            conn.connect((mg['GUEST'], 23))
        except OSError:
            return result
        result['connected'] = True
        status = mg['run_peer'](conn, 'client', work)
        fields = (Path(work) / 'negotiated').read_text().splitlines()
        echo = fields[-1:] == ['ECHOED']
        if echo:
            fields.pop()
        completion = fields.pop()
        if completion not in ('COMPLETE', 'INCOMPLETE') or not set(fields) <= {'BINARY', 'ECHO', 'SGA', 'TERMINAL-TYPE', 'NAWS', 'OTHER'}:
            raise ValueError('invalid negotiation record')
        result.update(options=fields, terminal_type=completion == 'COMPLETE' and 'TERMINAL-TYPE' in fields,
                      complete=completion == 'COMPLETE', echo=echo and status.returncode == 0)
    return result


if __name__ == '__main__':
    print(json.dumps(dial()))
