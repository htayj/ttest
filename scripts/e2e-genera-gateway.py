import os
from pathlib import Path
import runpy
import socket
import subprocess
import sys


HERE = Path(__file__).resolve().parent
HOST = '10.0.0.1'
GUEST = '10.0.0.2'
PORTS = {'telnet': 23, 'supdup': 95}
SBCL = '/nix/store/49mv1yn2qgmb730h951hv39ai6y44ihg-sbcl-2.6.9/bin/sbcl'
reader = runpy.run_path(str(HERE / 'e2e-ladder-reader.py'))


def lease():
    subprocess.run([sys.executable, '-IB', HERE / 'e2e-dispatch.py', '--check-netns'], check=True)
    if not (socket.gethostname() == 'genera-museum' and set(dict(socket.if_nameindex()).values()) == {'lo', 'tun0'}
            and Path.cwd().is_relative_to('/dev/shm') and os.environ.get('TTEST_VAULT') == '/dev/shm'):
        raise ValueError('not in MG vault')


def serve_peer(conn, protocol):
    launch = runpy.run_path(str(HERE / 'e2e-genera-launch.py'))
    for name, digest in launch['verified_manifest']()['peer_sources'].items():
        launch['pinned'](HERE.parent/'src'/name, digest)
    rows = [reader['REGISTER']]*2 + reader['challenge']()
    with open('frames', 'x') as stream:
        stream.write('\n'.join(rows)+'\n')
    conn.setblocking(True)
    subprocess.run([SBCL, '--noinform', '--disable-debugger', '--script', HERE / 'e2e-genera-peer.lisp', protocol],
                   stdin=conn, stdout=conn, stderr=subprocess.DEVNULL, check=True, timeout=20)


def gateway(protocol, ready=None):
    lease()
    with socket.socket() as listener:
        listener.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
        listener.bind((HOST, PORTS[protocol]))
        listener.listen(1)
        listener.settimeout(15)
        if ready:
            ready()
        conn, (source, _) = listener.accept()
    with conn:
        if source != GUEST:
            return False
        with open('accepted', 'x') as record:
            record.write(protocol+'\n')
        serve_peer(conn, protocol)
        return True


if __name__ == '__main__':
    if len(sys.argv) != 2 or sys.argv[1] not in PORTS:
        sys.exit(64)
    sys.exit(0 if gateway(sys.argv[1]) else 1)
