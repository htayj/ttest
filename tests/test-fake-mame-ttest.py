import importlib.util
import json
import os
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
FAKE_MAME = ROOT / "tests/fake-mame-ttest.py"
HEADER = b"TTEST-F4-SYNTHETIC-FIRMWARE\n"
TIMEOUT = 10
spec = importlib.util.spec_from_file_location("mame_route", ROOT / "scripts/e2e-mame-route.py")
ROUTE = importlib.util.module_from_spec(spec)
spec.loader.exec_module(ROUTE)
fake_spec = importlib.util.spec_from_file_location("fake_mame", FAKE_MAME)
FAKE = importlib.util.module_from_spec(fake_spec)
fake_spec.loader.exec_module(FAKE)


class FakeMameTest(unittest.TestCase):
    def setUp(self):
        self.scratch = tempfile.TemporaryDirectory()
        self.addCleanup(self.scratch.cleanup)
        self.root = Path(self.scratch.name)
        self.sets = self.root / "sets"
        self.canary = b"f4-canary-" + os.urandom(8).hex().encode()
        for set_name in ("vt52", "vt240", "lk201", "upd7220"):
            (self.sets / set_name).mkdir(parents=True)
            for index in (0, 1):
                (self.sets / set_name / f"{set_name}-synthetic-{index}.bin").write_bytes(HEADER + self.canary + b"\n")
        self.vault = self.root / "vault"
        for name in ROUTE.VAULT_DIRECTORIES:
            (self.vault / name).mkdir(parents=True)
        self.command = [sys.executable, "-I", "-B", str(FAKE_MAME)]

    def invoke(self, *args, env=None):
        return subprocess.run(self.command + list(args), cwd=self.root, env={} if env is None else env,
                              capture_output=True, timeout=TIMEOUT)

    def test_audit_grammar_matches_the_pinned_verifier(self):
        good = self.invoke("-noreadconfig", "-rompath", str(self.sets), "-verifyroms", "vt52", env={"HOME": str(self.root)})
        self.assertEqual((good.returncode, good.stdout, good.stderr),
                         (0, b"romset vt52 is good\n1 romsets found, 1 were OK.\n", b""))
        warned = self.invoke("-noreadconfig", "-rompath", str(self.sets), "-verifyroms", "vt52")
        self.assertEqual(warned.stderr, b"Warning: osd_subst_env variable HOME not found.\n")
        empty = self.root / "empty"
        empty.mkdir()
        absent = self.invoke("-noreadconfig", "-rompath", str(empty), "-verifyroms", "lk201", env={"HOME": "/"})
        self.assertEqual((absent.returncode, absent.stdout, absent.stderr), (2, b"", b'romset "lk201" not found!\n'))
        (self.sets / "vt52" / "vt52-synthetic-1.bin").write_bytes(b"not firmware")
        bad = self.invoke("-noreadconfig", "-rompath", str(self.sets), "-verifyroms", "vt52", env={"HOME": "/"})
        self.assertEqual(bad.returncode, 2)
        self.assertIn(b"romset vt52 is bad", bad.stdout)
        self.assertEqual(self.invoke("-noreadconfig", "-rompath", str(self.sets), "-verifyroms", "nope", env={"HOME": "/"}).returncode, 5)
        for result in (good, absent, bad):
            self.assertNotIn(self.canary, result.stdout + result.stderr)

    def test_listroms_names_the_synthetic_manifest_without_reading_sets(self):
        listed = self.invoke("-noreadconfig", "-listroms", "vt240", env={"HOME": "/"})
        self.assertEqual(listed.returncode, 0)
        self.assertTrue(listed.stdout.startswith(b'ROMs required for driver "vt240".\n'))
        for name in (b"vt240-synthetic-0.bin", b"lk201-synthetic-1.bin", b"upd7220-synthetic-0.bin"):
            self.assertIn(name, listed.stdout)

    def launch_argv(self, driver, port, **changes):
        route = {"driver": driver, "bios": "vt240" if driver == "vt240" else None,
                 "slot": "host" if driver == "vt240" else "eia"}
        argv = [driver] + (["-bios", "vt240"] if route["bios"] else [])
        argv += ["-noreadconfig", "-rompath", str(self.sets)]
        for name in ("home", "cfg", "nvram", "input", "state", "snap", "diff", "comment"):
            flag = {"home": "-homepath", "snap": "-snapshot_directory"}.get(name, f"-{name}_directory")
            argv += [flag, str(self.vault / name)]
        argv += [f"-{route['slot']}", "null_modem", "-bitb", f"socket.127.0.0.1:{port}",
                 "-video", "none", "-sound", "none", "-skip_gameinfo"]
        for old, new in changes.items():
            argv[argv.index(old)] = new
        return argv

    def screen(self):
        display = self.root / "display"
        display.mkdir()
        module, screen_class = FAKE.screen_class()
        return module, screen_class(str(display), "firmware", (648, 392), (4, 4)), display

    def test_vt52_screen_draws_and_reads_back_without_ansi(self):
        module, screen, display = self.screen()
        record = json.loads((display / "firmware.window").read_text())
        self.assertEqual(record["text"], [4, 4, 8, 16])
        self.assertEqual(screen.feed(b"\x1bH\x1bJ\x1bY%;ROUTE\x1bZ"), b"\x1b/K")
        self.assertEqual(screen.feed(b"\x1f%;\x1f%?"), b"\x1fR\x1fE")
        self.assertEqual(screen.feed(b"\x1bY%;\x1bK\x1f%;"), b"\x1f ")

    def test_ansi_query_aborts_the_vt52_screen(self):
        module, screen, display = self.screen()
        with self.assertRaises(module.Abort):
            screen.feed(b"\x1b[6n")
        self.assertTrue(list(display.glob("ABORT-*")))

    def test_launch_refuses_other_options_and_missing_sets(self):
        port = 9
        for changes in ({"-video": "-window"}, {"null_modem": "rs232"}, {"-eia": "-host"}):
            result = self.invoke(*self.launch_argv("vt52", port, **changes), env={"HOME": "/"})
            self.assertEqual(result.returncode, 1, changes)
        vt240 = self.launch_argv("vt240", port)
        result = self.invoke(*(["vt240"] + vt240[3:]), env={"HOME": "/"})
        self.assertEqual(result.returncode, 1)
        for name in ("lk201-synthetic-0.bin", "lk201-synthetic-1.bin"):
            (self.sets / "lk201" / name).unlink()
        missing = self.invoke(*vt240, env={"HOME": "/"})
        self.assertEqual(missing.returncode, 2)
        self.assertIn(b"Required files are missing", missing.stderr)


if __name__ == "__main__":
    unittest.main()
