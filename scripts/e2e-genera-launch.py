import hashlib
import json
import re
from pathlib import Path
import sys


SCRIPTS = Path(__file__).resolve().parent


def pinned(path, digest):
    with path.open('rb') as stream:
        if hashlib.file_digest(stream, 'sha256').hexdigest() != digest:
            raise ValueError('MG launch pin mismatch')
    return str(path)


def verified_manifest():
    manifest = json.loads((SCRIPTS / 'e2e-genera-launch.json').read_text())
    for name, digest in manifest['sources'].items():
        pinned(SCRIPTS / name, digest)
    return manifest


def tap_argv(keeps, shim):
    manifest = verified_manifest()
    helper = pinned(Path(manifest['helper']), manifest['helper_sha256'])
    keep_args = [arg for path in (SCRIPTS, *keeps) for arg in ('--keep-ro', str(path))]
    return [helper, '--net-mode', 'genera-tap', '--tap', 'tun0', *keep_args, '--', sys.executable, '-IB',
            SCRIPTS / 'e2e-genera-private.py', '--mode', 'genera-tap', '--synthetic-shim', shim]


def display_argv(work, command):
    return ['xvfb-run', '-a', '-f', work / 'Xauthority', '-e', work / 'Xvfb.log',
            '-s', '-screen 0 1440x1100x24 -nolisten tcp -extension MIT-SHM', '--', *command]


def synthetic_argv(shim, command):
    manifest = verified_manifest()
    if (shim != shim.resolve() or not re.fullmatch(r'/[A-Za-z0-9_./-]+/e2e-arp-verify\.so', str(shim))):
        raise ValueError('invalid synthetic preload path')
    loader = pinned(Path(manifest['loader']), manifest['loader_sha256'])
    return [loader, '--preload', pinned(shim, manifest['shim_sha256']), *command]
