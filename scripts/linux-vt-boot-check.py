import gzip
import hashlib
import json
import os
from pathlib import Path
import secrets
import socket
import struct
import subprocess
import sys
import time
import zlib


COMMAND_LINE = (
    "console=ttyS0,115200 rdinit=/init vga=0x318 fbcon=nodefer "
    "fbcon=font:VGA8x16 vt.default_utf8=1 logo.nologo loglevel=4 panic=-1"
)
HEADER = struct.Struct("<4sBBBBIIII")


def require(condition, message):
    if not condition:
        raise RuntimeError(message)


def connect(path, guest):
    deadline = time.monotonic() + 30
    client = socket.socket(socket.AF_UNIX)
    while guest.poll() is None and time.monotonic() < deadline:
        try:
            client.connect(str(path))
            return client
        except (FileNotFoundError, ConnectionRefusedError):
            time.sleep(0.025)
    client.close()
    raise RuntimeError(f"Could not connect to {path}; guest status: {guest.poll()}")


def read_exact(channel, count):
    data = channel.read(count)
    require(len(data) == count, "Relay closed mid-frame")
    return data


def relay_request(client, stream, generation, kind, seq):
    header = HEADER.pack(b"TVT1", kind, 1, len(generation), 0, seq, 0xFFFFFFFF, 0, 0)
    client.sendall(header[:20] + struct.pack("<I", zlib.crc32(header[:20] + generation)) + generation)
    reply = read_exact(stream, HEADER.size)
    magic, command, vt, gen_len, reserved, index, ref, size, crc = HEADER.unpack(reply)
    require((magic, command, vt, gen_len, reserved, index, ref) ==
            (b"TVT1", kind | 0x80, 1, len(generation), 0, seq, seq), "Wrong relay frame")
    require(size <= 1 << 20, "Oversized relay frame")
    body = read_exact(stream, gen_len + size)
    require(body[:gen_len] == generation and zlib.crc32(reply[:20] + body) == crc,
            "Wrong relay generation or checksum")
    return body[gen_len:]


def fields(payload):
    values = []
    for _ in range(5):
        require(len(payload) >= 4, "Missing relay identity field")
        size = struct.unpack_from("<I", payload)[0]
        require(len(payload) >= 4 + size, "Truncated relay identity field")
        values.append(payload[4:4 + size])
        payload = payload[4 + size:]
    require(not payload, "Unexpected extra relay identity data")
    return values


def qmp(client, stream, command, request_id, **arguments):
    client.sendall(json.dumps({"execute": command, "id": request_id, "arguments": arguments}).encode() + b"\n")
    while True:
        reply = json.loads(stream.readline(1 << 20))
        if "event" not in reply:
            require(reply.get("id") == request_id and "return" in reply, f"QMP failed: {reply}")
            return reply["return"]


def sha(data):
    return hashlib.sha256(data).hexdigest()


def check_source(receipt, pins):
    require(any((receipt["release"], receipt["tag"], receipt["source_sha256"]) ==
                (pin["release"], pin["tag"], pin["sha256"]) for pin in pins.values()),
            "Build receipt does not match a pinned kernel source")


def check_hardware(machine, buses):
    require(machine == "pc-i440fx-11.1-machine", f"Unexpected active QEMU machine: {machine}")
    displays = [dev for bus in buses for dev in bus["devices"] if dev["class_info"]["class"] >> 8 == 3]
    require(len(displays) == 1 and displays[0]["class_info"]["class"] == 0x0300 and
            (displays[0]["id"]["vendor"], displays[0]["id"]["device"]) == (0x1234, 0x1111),
            "Expected exactly one standard VGA display on the active PCI bus")
    return displays[0]["id"]


def main(build, initramfs, work):
    receipt = json.loads((build / "build.json").read_text())
    pins = Path(__file__).resolve().parents[1] / "nix/linux-vt-kernel-pins.nix"
    check_source(receipt, json.loads(subprocess.check_output(["nix-instantiate", "--eval", "--strict", "--json", pins])))
    kernel = build / "image/bzImage"
    require(sha(kernel.read_bytes()) == receipt["image_sha256"], "Kernel image differs from build receipt")
    work.mkdir()
    script = Path(__file__).with_name("e2e-guest.sh")
    namespace = Path(os.environ["NAMESPACE"])
    generation = secrets.token_hex(12).encode()
    with (work / "qemu.log").open("xb") as log:
        start = time.monotonic()
        guest = subprocess.Popen(
            ["bash", str(script), str(kernel), str(initramfs), COMMAND_LINE],
            stdin=subprocess.DEVNULL, stdout=log, stderr=subprocess.STDOUT,
            env=dict(os.environ, TTEST_GUEST_LOG=str(work / "boot.log")),
        )
        try:
            with connect(namespace / "relay.sock", guest) as relay, relay.makefile("rb") as stream:
                relay.settimeout(120)
                require(read_exact(stream, 11) == b"TVT1-READY\n", "Relay did not reach readiness")
                relay.settimeout(10)
                require(relay_request(relay, stream, generation, 1, 0) == b"ttest-linux-vt-relay 1",
                        "Wrong relay banner")
                boot_wall = time.monotonic() - start
                release, active, consoles, fb, config_gz = fields(relay_request(relay, stream, generation, 16, 1))
                size = relay_request(relay, stream, generation, 17, 2)
                font = relay_request(relay, stream, generation, 23, 3)
            require(release.decode() == receipt["release"], "Unexpected booted kernel release")
            require(sha(gzip.decompress(config_gz)) == receipt["config_sha256"], "Boot config hash differs")
            require(active == b"1" and fb.strip() == b"VESA VGA" and
                    any(b"frame buffer device" in row and row.endswith(b"\t1") for row in consoles.splitlines()),
                    "TTY1 is not on the bound VESA framebuffer console")
            require(struct.unpack("<HHHH", size)[:2] == (48, 128), "Unexpected console geometry")
            require(len(font) == 12 + 256 * 32 and struct.unpack_from("<III", font) == (8, 16, 256),
                    "Unexpected built-in console font")
            with connect(namespace / "qmp.sock", guest) as monitor, monitor.makefile("rb") as messages:
                monitor.settimeout(10)
                greeting = json.loads(messages.readline(1 << 20))["QMP"]
                require(greeting["version"]["qemu"] == {"major": 11, "minor": 1, "micro": 2},
                        "Unexpected QEMU version")
                qmp(monitor, messages, "qmp_capabilities", 1)
                machine = qmp(monitor, messages, "qom-get", 2, path="/machine", property="type")
                pci_id = check_hardware(machine, qmp(monitor, messages, "query-pci", 3))
                kvm = qmp(monitor, messages, "query-kvm", 4)
                qmp(monitor, messages, "quit", 5)
            require(guest.wait(timeout=10) == 0, "QEMU did not stop cleanly")
        finally:
            if guest.poll() is None:
                guest.terminate()
                try:
                    guest.wait(timeout=5)
                except subprocess.TimeoutExpired:
                    guest.kill()
                    guest.wait()
    receipt.update(
        boot_wall_seconds=boot_wall, initramfs_sha256=sha(initramfs.read_bytes()),
        qemu=greeting["version"], machine=machine.removesuffix("-machine"), video="std", video_pci_id=pci_id,
        kvm=kvm["enabled"],
        driver="fbcon/vesafb", active_vt=1, rows=48, columns=128, resolution=[1024, 768],
        font=[8, 16, 256], command_line=COMMAND_LINE,
    )
    (work / "boot.json").write_text(json.dumps(receipt, indent=2) + "\n")


if __name__ == "__main__":
    main(*(Path(value).resolve() for value in sys.argv[1:]))
