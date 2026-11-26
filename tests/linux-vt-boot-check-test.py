import hashlib
import json
import os
from pathlib import Path
import runpy
import subprocess
import tempfile
import unittest


ROOT = Path(__file__).resolve().parents[1]
check = runpy.run_path(str(ROOT / "scripts/linux-vt-boot-check.py"))


class BootIdentity(unittest.TestCase):
    def test_tag_release_and_archive_must_belong_to_one_pin(self):
        pins = json.loads(subprocess.check_output([
            "nix-instantiate", "--eval", "--strict", "--json", ROOT / "nix/linux-vt-kernel-pins.nix",
        ]))
        first, other = pins["5_15"], pins["6_16"]
        receipt = dict(tag=first["tag"], release=first["release"], source_sha256=first["sha256"])
        check["check_source"](receipt, pins)
        for field, value in (("tag", other["tag"]), ("release", other["release"]), ("source_sha256", other["sha256"])):
            with self.subTest(field=field), self.assertRaisesRegex(RuntimeError, "pinned kernel source"):
                check["check_source"](dict(receipt, **{field: value}), pins)

    def test_build_rejects_unpinned_archive_before_extraction(self):
        with tempfile.TemporaryDirectory() as tmp:
            archive = Path(tmp) / "archive"
            archive.write_bytes(b"not the pinned source")
            fake = {"5_15": dict(tag="v5.15.226", release="5.15.226", sha256=hashlib.sha256(archive.read_bytes()).hexdigest())}
            work = Path(tmp) / "work"
            result = subprocess.run(["bash", ROOT / "scripts/build-linux-vt-kernel.sh", "5_15", archive, work],
                                    env=dict(os.environ, TTEST_LINUX_VT_KERNEL_PINS=json.dumps(fake)), capture_output=True)
            self.assertNotEqual(result.returncode, 0)
            self.assertIn(b"FAILED", result.stdout)
            self.assertFalse(work.exists())

    def test_running_machine_and_display(self):
        machine = "pc-i440fx-11.1-machine"
        card = {"class_info": {"class": 0x0300}, "id": {"vendor": 0x1234, "device": 0x1111}}
        def hardware(active, *devices):
            return check["check_hardware"](active, [{"devices": devices}])
        self.assertEqual(hardware(machine, card), card["id"])
        with self.assertRaisesRegex(RuntimeError, "active QEMU machine"):
            hardware("pc-i440fx-10.2-machine", card)
        for devices in ([], [card, card], [dict(card, id={"vendor": 0x1013, "device": 0x00B8})],
                        [dict(card, class_info={"class": 0x0380})]):
            with self.subTest(devices=devices), self.assertRaisesRegex(RuntimeError, "standard VGA"):
                hardware(machine, *devices)


if __name__ == "__main__":
    unittest.main()
