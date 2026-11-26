import json
import os
from pathlib import Path
import re
import select
import sys
import termios
import time
import tty


def read_chunk(deadline):
    remaining = deadline - time.monotonic()
    if remaining <= 0:
        raise TimeoutError("keyboard probe exceeded its deadline")
    if select.select([0], [], [], min(0.02, remaining))[0]:
        data = os.read(0, 4096)
        if not data:
            raise EOFError("PTY closed during keyboard probe")
        return data
    return b""


def probe(work, name, flags):
    reply = f"\x1b[?{flags}u".encode()
    titles = {"off": "Autorepeat off", "on": "Autorepeat on", "plain": "Event types off"}
    expected = {"off": "press, release", "on": "press, repeats (:2), release (:3)", "plain": "plain presses only"}
    os.write(1, (f"\x1b[2J\x1b[H{titles[name]} | Hold Escape once, then release\r\n"
                 f"Expected: {expected[name]}\r\nObserved PTY bytes (ESC is one byte):\r\n"
                 f"\x1b[={flags}u\x1b[?u").encode())
    data = b""
    deadline = time.monotonic() + 20
    while len(data) < len(reply):
        data += read_chunk(deadline)
    if data != reply:
        raise ValueError(f"flag negotiation returned {data!r}")
    (work / f"{name}.ready").touch(exist_ok=False)
    chunks = []
    wire = bytearray()
    fenced = False
    while not (fenced and wire.endswith(reply)):
        if not fenced and (work / f"{name}.released").exists():
            os.write(1, b"\x1b[?u")
            fenced = True
        chunk = read_chunk(deadline)
        if chunk:
            wire.extend(chunk)
            chunks.append([time.monotonic_ns(), chunk.hex()])
            if len(wire) > 4096:
                raise ValueError("hold exceeded byte budget")
            visible = bytes(wire)
            if fenced and visible.endswith(reply):
                visible = visible[:-len(reply)]
            os.write(1, b"\x1b[4;1H\x1b[J" + visible.replace(b"\x1b", b"ESC").replace(b"u", b"u\r\n")
                     if all(b == 27 or 32 <= b < 127 for b in visible) else b"[nonprinting input]")
    record = dict(name=name, flags=flags, chunks=chunks, input=wire[:-len(reply)].hex(), fence=reply.hex())
    (work / f"{name}.json").write_text(json.dumps(record) + "\n")
    while not (work / f"{name}.next").exists():
        if read_chunk(deadline):
            raise ValueError("unexpected input after fence")


def verify(path, name, count):
    record = json.loads(Path(path).read_text())
    flags = 1 if name == "plain" else 3
    fence = f"\x1b[?{flags}u".encode()
    chunks = b"".join(bytes.fromhex(data) for _, data in record["chunks"])
    data = bytes.fromhex(record["input"])
    press = rb"\x1b\[27(?:;1:1)?u"
    repeat = b"\x1b[27;1:2u"
    release = b"\x1b[27;1:3u"
    if record["name"] != name or record["flags"] != flags or chunks != data + fence or record["fence"] != fence.hex():
        raise ValueError("PTY receipt and ordered chunks disagree")
    if not 0 <= count <= 256 or (count == 0) != (name == "off"):
        raise ValueError("invalid server repeat count")
    pattern = rb"(?:\x1b\[27u){%d}" % (count + 1) if name == "plain" else press + re.escape(repeat * count + release)
    if not re.fullmatch(pattern, data):
        raise ValueError(f"{name}: received {data!r} for {count} server repeats")


def main():
    work = Path(sys.argv[1])
    old = termios.tcgetattr(0)
    try:
        tty.setraw(0)
        for name, flags in [("off", 3), ("on", 3), ("plain", 1)]:
            probe(work, name, flags)
    finally:
        os.write(1, b"\x1b[=0u")
        termios.tcsetattr(0, termios.TCSANOW, old)


if __name__ == "__main__":
    if sys.argv[1] == "verify":
        verify(sys.argv[2], sys.argv[3], int(sys.argv[4]))
    else:
        main()
