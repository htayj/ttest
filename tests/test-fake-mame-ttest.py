import json
import signal
import socket
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

FAKE_MAME = Path(__file__).with_name("fake-mame-ttest.py").resolve()
DRIVER = "fixture-firmware"
TIMEOUT = 10


class FakeMameTest(unittest.TestCase):
    def setUp(self):
        self.vault = tempfile.TemporaryDirectory()
        self.addCleanup(self.vault.cleanup)
        self.root = Path(self.vault.name)
        self.inputs, self.cfg, self.nvram, self.display = (
            self.root / name for name in ("inputs", "cfg", "nvram", "display")
        )
        for directory in (self.inputs, self.cfg, self.nvram):
            directory.mkdir()
        (self.inputs / "screen.fixture").write_bytes(b"F4 synthetic screen input\n")
        (self.inputs / "wire.fixture").write_bytes(b"F4 synthetic wire input\n")
        self.command = [sys.executable, "-I", "-B", str(FAKE_MAME)]

    def invoke(self, *args):
        return subprocess.run(self.command + list(args), cwd=self.root, env={}, capture_output=True, timeout=TIMEOUT)

    def launch_args(self, port, bios):
        return [DRIVER, "-bios", bios, "-rompath", str(self.inputs),
                "-fixture-serial", "null_modem", "-bitb", f"socket.127.0.0.1:{port}",
                "-cfg_directory", str(self.cfg), "-nvram_directory", str(self.nvram),
                "--fixture-display", str(self.display)]

    def connect(self, bios="screen"):
        with socket.socket() as listener:
            listener.bind(("127.0.0.1", 0))
            listener.settimeout(TIMEOUT)
            listener.listen(1)
            process = subprocess.Popen(self.command + self.launch_args(listener.getsockname()[1], bios),
                                       cwd=self.root, env={})
            self.addCleanup(self.reap, process)
            line, _ = listener.accept()
        self.addCleanup(line.close)
        line.settimeout(TIMEOUT)
        return process, line

    def reap(self, process):
        if process.poll() is None:
            process.kill()
        process.wait(timeout=TIMEOUT)

    def expect_bytes(self, line, expected):
        received = bytearray()
        while len(received) < len(expected):
            chunk = line.recv(len(expected) - len(received))
            self.assertTrue(chunk, f"EOF after {received!r}")
            received += chunk
        self.assertEqual(received, expected)

    def fence(self, line):
        line.sendall(b"\x1e#")
        self.expect_bytes(line, b"\x1e#")

    def test_manifest_does_not_require_inputs_but_audit_requires_both_entries(self):
        audit = ["-verifyroms", DRIVER, "-rompath", str(self.inputs),
                 "-bios", "screen", "--fixture-set", "fixture-firmware-full"]
        result = self.invoke(*audit)
        self.assertEqual(result.returncode, 0)
        self.assertEqual(result.stdout, b"F4 verified driver=fixture-firmware bios=screen set=fixture-firmware-full\n")
        wire = self.invoke(*audit[:5], "wire", *audit[6:])
        self.assertEqual(wire.returncode, 0)
        self.assertEqual(wire.stdout, b"F4 verified driver=fixture-firmware bios=wire set=fixture-firmware-full\n")
        self.assertEqual(self.invoke(*audit[:-2]).returncode, 2)
        self.assertEqual(self.invoke(*audit[:-1], "other").returncode, 2)
        (self.inputs / "wire.fixture").unlink()
        manifest = self.invoke("-listroms", DRIVER)
        self.assertEqual(manifest.returncode, 0)
        self.assertEqual(manifest.stdout.splitlines(), [
            b"fixture-firmware bios=screen file=screen.fixture",
            b"fixture-firmware bios=wire file=wire.fixture",
        ])
        for supplied in (None, b"F4 synthetic wire input\nextra"):
            if supplied is not None:
                (self.inputs / "wire.fixture").write_bytes(supplied)
            with self.subTest(supplied=supplied):
                result = self.invoke(*audit)
                self.assertEqual(result.returncode, 1)
                self.assertEqual(result.stdout, b"")
                self.assertEqual(result.stderr, b"fixture audit failed: wire.fixture\n")

    def test_launch_refuses_invalid_inputs_before_creating_state(self):
        (self.inputs / "wire.fixture").unlink()
        result = self.invoke(*self.launch_args(1, "screen"))
        self.assertEqual(result.returncode, 1)
        self.assertEqual(result.stderr, b"fixture audit failed: wire.fixture\n")
        self.assertEqual(list(self.cfg.iterdir()) + list(self.nvram.iterdir()), [])
        self.assertFalse(self.display.exists())

    def test_launch_rejects_bad_arguments_before_creating_state(self):
        args = self.launch_args(1, "screen")
        for flag, invalid in (("-bios", "unknown"), ("-fixture-serial", "none"),
                              ("-bitb", "socket.127.0.0.1:0"), ("-bitb", "socket.localhost:1")):
            index = args.index(flag)
            with self.subTest(flag=flag, invalid=invalid):
                self.assertEqual(self.invoke(*(args[:index + 1] + [invalid] + args[index + 2:])).returncode, 2)
                self.assertEqual(self.invoke(*(args[:index] + args[index + 2:])).returncode, 2)
        self.assertEqual(list(self.cfg.iterdir()) + list(self.nvram.iterdir()), [])
        self.assertFalse(self.display.exists())

    def test_wire_round_trips_all_octets_in_both_directions(self):
        process, line = self.connect("wire")
        data = bytes(range(256))
        line.sendall(data)
        self.expect_bytes(line, data)
        line.shutdown(socket.SHUT_WR)
        self.assertEqual(line.recv(1), b"")
        self.assertEqual(process.wait(timeout=TIMEOUT), 0)
        self.assertFalse(self.display.exists())

    def test_screen_replies_without_echo_and_raster_has_same_frame_controls(self):
        process, line = self.connect()
        line.sendall(b"\x1d\x1c !A\x1c \"B\x1c7oA\x1f7o\x1e$")
        self.expect_bytes(line, b"\x1fA\x1e$")
        record = json.loads((self.display / "firmware.window").read_bytes())
        self.assertEqual(record, {"pid": process.pid, "raster": "firmware.pgm", "width": 648, "height": 392})
        magic, size, depth, pixels = (self.display / record["raster"]).read_bytes().split(b"\n", 3)
        self.assertEqual((magic, size, depth, len(pixels)), (b"P5", b"648 392", b"255", 648 * 392))

        def cell(row, col):
            x, y = 4 + 8 * col, 4 + 16 * row
            return b"".join(pixels[648 * scan + x:648 * scan + x + 8] for scan in range(y, y + 16))

        mark = cell(23, 79)
        self.assertEqual(mark, cell(0, 1))
        self.assertNotEqual(mark, cell(0, 2))
        self.assertNotEqual(mark, cell(0, 0))
        line.shutdown(socket.SHUT_WR)
        self.assertEqual(line.recv(1), b"")
        self.assertEqual(process.wait(timeout=TIMEOUT), 0)
        self.assertFalse(self.display.exists())

    def test_unsupported_report_aborts_and_removes_display(self):
        process, line = self.connect()
        self.fence(line)
        line.sendall(b"\x1b[6n")
        self.assertEqual(line.recv(1), b"")
        self.assertEqual(process.wait(timeout=TIMEOUT), 97)
        self.assertFalse(self.display.exists())

    def test_sigterm_closes_serial_and_removes_display(self):
        process, line = self.connect()
        self.fence(line)
        process.terminate()
        self.assertEqual(line.recv(1), b"")
        self.assertEqual(process.wait(timeout=TIMEOUT), 0)
        self.assertFalse(self.display.exists())

    def test_sigkill_closes_serial_but_state_requires_owner_cleanup(self):
        process, line = self.connect()
        self.fence(line)
        process.kill()
        self.assertEqual(line.recv(1), b"")
        self.assertEqual(process.wait(timeout=TIMEOUT), -signal.SIGKILL)
        self.assertTrue((self.display / "firmware.window").is_file())
        self.assertEqual((self.cfg / "machine.cfg").read_bytes(), b"F4 synthetic configuration\n")
        self.assertEqual((self.nvram / "machine.nv").read_bytes(), b"F4 synthetic NVRAM\n")
        self.vault.cleanup()
        self.assertFalse(self.root.exists())


if __name__ == "__main__":
    unittest.main()
