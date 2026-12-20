"""The screen copy is private, single-use and byte-exact."""
import os
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

program = Path(__file__).resolve().parents[1] / 'scripts/e2e-foot-text.py'
with TemporaryDirectory() as tmp:
    root = Path(tmp)
    env = dict(os.environ, XDG_RUNTIME_DIR=str(root), WLR_BACKENDS='headless',
               WLR_LIBINPUT_NO_DEVICES='1', TTEST_E2E_WAYLAND_HARNESS='1')
    pending, ready, part = (root / name for name in ('text.pending', 'text.ready', 'text.part'))
    text = b'A B\n' + b'\n' * 21 + b'Z\n'

    def pipe(data, **overrides):
        result = subprocess.run([sys.executable, '-IB', program], input=data, capture_output=True,
                                env={**env, **overrides}, timeout=5)
        return result.returncode == 0

    assert not pipe(text)
    pending.touch()
    for invalid in ('TTEST_E2E_WAYLAND_HARNESS', 'WLR_BACKENDS', 'WLR_LIBINPUT_NO_DEVICES'):
        assert not pipe(text, **{invalid: ''})
    root.chmod(0o755)
    assert not pipe(text)
    root.chmod(0o700)
    assert pipe(b'') and ready.read_bytes() == b''
    ready.unlink()
    assert not pipe(b'x' * 65537)
    assert not part.exists() and not ready.exists()
    assert pipe(text) and ready.read_bytes() == text and not part.exists()
    assert not pipe(b'late') and ready.read_bytes() == text
