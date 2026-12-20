"""Receive one pipe-visible response in an isolated Foot instance."""
import os
from pathlib import Path
import stat
import sys


def main():
    root = Path(os.environ['XDG_RUNTIME_DIR'])
    meta = root.stat()
    if (os.environ.get('TTEST_E2E_WAYLAND_HARNESS') != '1'
            or os.environ.get('WLR_BACKENDS') != 'headless'
            or os.environ.get('WLR_LIBINPUT_NO_DEVICES') != '1'
            or not root.is_absolute() or meta.st_uid != os.getuid()
            or not stat.S_ISDIR(meta.st_mode) or stat.S_IMODE(meta.st_mode) != 0o700):
        raise SystemExit('Foot text capture requires a private headless runtime')
    if not (root / 'text.pending').is_file():
        raise SystemExit('No pending Foot text request')
    data = sys.stdin.buffer.read(65537)
    if len(data) > 65536:
        raise SystemExit('Oversized Foot text response')
    # Refuse a second writer. Only publish after receiving EOF and closing
    # the file. An all-blank view is a successful, zero-byte copy.
    part = root / 'text.part'
    with part.open('xb') as stream:
        stream.write(data)
    os.link(part, root / 'text.ready')
    part.unlink()


if __name__ == '__main__':
    main()
