import contextlib
import hashlib
import itertools
import time
import importlib.util
import io
import os
from pathlib import Path
from unittest.mock import patch
import random
import shutil
import stat
import subprocess
import sys
import tarfile
import tempfile

ROOT = Path(__file__).resolve().parents[1]
TOOL = ROOT / "scripts/evidence.py"
PAIRS = ("alpha/pairs/2026-01-01T000000Z-aaaa", "alpha/pairs/2026-01-02T000000Z-bbbb")
REFERENCE = "beta/references/2026-01-03T000000Z-cccc"
LEGACY = "alpha/run-2026-01-04T000000Z.lisp"
PICTURE = bytes(range(256)) * 9
DELIBERATE_IMPORT_COMMANDS = (
    ("python3", "-IB", "scripts/evidence.py", "pack", "{unit}"),
    ("python3", "-IB", "scripts/evidence.py", "materialize"),
    ("git", "add", "{unit}.tar.zst", "{media}"),
    ("python3", "-IB", "scripts/evidence.py", "check", "--materialized", "--git"),
)


def tool_module():
    spec = importlib.util.spec_from_file_location("evidence_under_test", TOOL)
    module = importlib.util.module_from_spec(spec)
    sys.modules[spec.name] = module
    spec.loader.exec_module(module)
    return module


def run_command(command, *, input=None, cwd=None):
    completed = subprocess.run(command, input=input, cwd=cwd, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
    return completed.returncode, completed.stdout.decode(errors="replace"), completed.stderr.decode(errors="replace")


def run(results, *arguments, input=None):
    return run_command([sys.executable, "-IB", str(TOOL), "--results", str(results), *arguments], input=input)


def ok(results, *arguments):
    status, out, error = run(results, *arguments)
    assert status == 0, (arguments, out, error)
    return out


def refused(results, needle, *arguments):
    status, out, error = run(results, *arguments)
    assert status == 1, (arguments, status, out, error)
    assert needle in out + error, (needle, out, error)
    return error


def text(seed, size):
    generator = random.Random(seed)
    words = ["(:result", ":outcome", ":pass", ":fail", ":observed", "(:cursor", ":transcript", "#(27 91 72)",
             ":evidence", "(:kind :png", ":path", "\"dec-vt100/wrap\"", ":ms", "12)", "nil", ":sha256"]
    out = []
    while sum(map(len, out)) < size:
        out.append(" ".join(generator.choice(words) for _ in range(12)) + f" {generator.randrange(10**6)}\n")
    return "".join(out).encode()


def write(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(data)


def fixture(base):
    results = base / "results"
    index = "".join(f'("{pair}/run.lisp" :pair :ratchet)\n' for pair in PAIRS)
    write(results / "acquisitions.lisp", (index + f'("{REFERENCE}/run.lisp" :single)\n').encode())
    write(results / "index-snapshot.lisp", b"(:snapshot)\n")
    write(results / "matrix/alpha.md", b"# matrix\n")
    write(results / "keyboard-rosters/k.sexp", b"(:roster)\n")
    write(results / "alpha/dec-vt100.card.md", b"# card\n")
    write(results / "alpha/known-dec-vt100.lisp", b"(known :subject :alpha)\n")
    for number, pair in enumerate(PAIRS):
        unit = results / pair
        write(unit / "run.lisp", text(number, 60000))
        write(unit / "run.lisp.repeat.lisp", text(number + 10, 60000))
        write(unit / "run.lisp.complete.lisp", text(number + 20, 3000))
        write(unit / "run.lisp.card.md", text(number + 30, 4000))
        write(unit / "run.lisp.card.txt", text(number + 40, 2000))
        write(unit / "run.lisp.evidence/dec-vt100/wrap/a--demo.png", PICTURE)
        write(unit / "run.lisp.evidence/dec-vt100/wrap/a--demo.svg", f"<svg>{number}</svg>".encode())
        write(unit / "run.lisp.evidence/dec-vt100/wrap/a--demo.txt", b"screen text\n")
        write(unit / "instances/1/1/semantic-config.lisp", b"(:policy :same)\n")
    write(results / REFERENCE / "run.lisp", text(50, 40000))
    write(results / REFERENCE / "run.lisp.card.md", text(51, 3000))
    write(results / LEGACY, text(60, 30000))
    write(results / (LEGACY + ".card.md"), b"# legacy card\n")
    write(results / (LEGACY + ".card.txt"), b"legacy card\n")
    write(results / (LEGACY + ".evidence/x/y.png"), PICTURE[::-1])
    write(results / "alpha/width/alpha.width-summary.lisp", text(70, 2000))
    write(results / "beta/aborts/one.lisp", text(80, 1000))
    return results


def files(root):
    out = {}
    for path in sorted(root.rglob("*")):
        if path.is_file() and not path.is_symlink():
            out[path.relative_to(root).as_posix()] = path.read_bytes()
    return out


def same_tree(left, right, ignore=()):
    a = {key: value for key, value in files(left).items() if key not in ignore}
    b = {key: value for key, value in files(right).items() if key not in ignore}
    assert a.keys() == b.keys(), (sorted(a.keys() ^ b.keys()))
    for key in a:
        assert a[key] == b[key], key


def dictionary(work, results, name="dict-1"):
    path = work / name
    ok(results, "train", "--all", "--size", "4096", "--out", str(path))
    return path


def packed(work, results, dict_path, name="packed"):
    out = work / name / "results"
    ok(results, "pack", "--all", "--dict", str(dict_path), "--out", str(out))
    return out


def copy(source, target):
    shutil.copytree(source, target, symlinks=True)
    for path in target.rglob("*"):
        if path.is_file():
            os.chmod(path, 0o644)
    return target


def materialized(work, source, name):
    target = copy(source, work / name / "results")
    ok(target, "materialize")
    return target


def test_plain_layout(work):
    results = fixture(work / "plain")
    assert ok(results, "layout").strip() == "plain"
    assert "plain layout" in ok(results, "check")
    assert "nothing to materialize" in ok(results, "materialize")
    assert not (results / ".materialized").exists()
    refused(results, "plain layout", "check", "--materialized")
    write(results / "alpha/strange/x.lisp", b"x")
    refused(results, "unrecognised path alpha/strange/", "check")


def test_train_is_deterministic(work):
    results = fixture(work / "train")
    first = dictionary(work / "train", results)
    second = work / "train/other/dict-1"
    ok(results, "train", "--all", "--size", "4096", "--out", str(second))
    assert first.read_bytes() == second.read_bytes()
    refused(results, "already exists", "train", "--all", "--size", "4096", "--out", str(first))
    refused(results, "named dict-N", "train", "--all", "--out", str(work / "train/dictionary"))


def test_round_trip(work):
    results = fixture(work / "round")
    dict_path = dictionary(work / "round", results)
    one = packed(work / "round", results, dict_path, "one")
    two = packed(work / "round", results, dict_path, "two")
    status, out, error = run(results, "pack", "--all", "--jobs", "2", "--dict", str(dict_path),
                             "--out", str(work / "round/three/results"))
    assert status == 0, error
    same_tree(one, two)
    same_tree(one, work / "round/three/results")
    bundles = sorted(path.relative_to(one).as_posix() for path in one.rglob("*.tar.zst"))
    assert bundles == sorted([f"{pair}.tar.zst" for pair in PAIRS] + [f"{REFERENCE}.tar.zst", f"{LEGACY}.tar.zst",
                                                                     "alpha/width.tar.zst", "beta/aborts.tar.zst"])
    media = sorted(path.relative_to(one).as_posix() for path in (one / "media").rglob("*") if path.is_file())
    distinct = {hashlib.sha256(data).hexdigest() + Path(name).suffix
                for name, data in files(results).items()
                if Path(name).suffix in (".png", ".svg", ".txt") and not name.endswith(".card.txt")
                and not name.startswith(("matrix/", "keyboard-rosters/"))}
    assert [Path(item).name for item in media] == sorted(distinct), media
    assert not (one / "alpha/pairs" / PAIRS[0].rsplit("/", 1)[1]).exists()
    assert (one / "alpha/dec-vt100.card.md").read_bytes() == b"# card\n"
    assert (one / LEGACY).exists() is False and (one / (LEGACY + ".card.md")).exists()
    assert (one / ".gitignore").read_bytes() == tool_module().IGNORE_TEXT.encode()
    assert "bundled layout" in ok(one, "check") and "not materialized" in ok(one, "check")
    assert ok(one, "layout").strip() == "bundled"
    plain = work / "round/plain/results"
    ok(one, "unpack", "--to", str(plain))
    same_tree(results, plain)
    manifest = ok(one, "show", str(one / f"{PAIRS[0]}.tar.zst"))
    assert manifest.startswith("(:bundle :schema 1\n :unit \"alpha/pairs/2026-01-01T000000Z-aaaa/\"")
    status = subprocess.run([sys.executable, "-IB", str(TOOL), "--results", str(one), "show",
                             str(one / f"{PAIRS[0]}.tar.zst"), f"{PAIRS[0]}/run.lisp"], stdout=subprocess.PIPE)
    assert status.stdout == (results / PAIRS[0] / "run.lisp").read_bytes()
    picture = f"{PAIRS[0]}/run.lisp.evidence/dec-vt100/wrap/a--demo.png"
    status = subprocess.run([sys.executable, "-IB", str(TOOL), "--results", str(one), "show",
                             str(one / f"{PAIRS[0]}.tar.zst"), picture], stdout=subprocess.PIPE)
    assert status.stdout == PICTURE
    outside = work / "round/textconv.tar.zst"
    outside.write_bytes((one / f"{PAIRS[0]}.tar.zst").read_bytes())
    assert ok(one, "show", str(outside)) == manifest
    archive = subprocess.run(["zstd", "-q", "-D", str(one / "bundles/dict-1"), "-dc", str(one / f"{PAIRS[0]}.tar.zst")],
                             stdout=subprocess.PIPE, check=True).stdout
    with tarfile.open(fileobj=io.BytesIO(archive)) as tar:
        names = tar.getnames()
    assert names[0] == "BUNDLE.lisp" and f"{PAIRS[0]}/run.lisp" in names and picture not in names


def test_materialize(work):
    results = fixture(work / "mat")
    one = packed(work / "mat", results, dictionary(work / "mat", results))
    target = materialized(work / "mat", one, "tree")
    same_tree(results, target, ignore={".gitignore", ".materialized", ".materialize-owned", ".materialize.lock"}
              | {key for key in files(target) if key.startswith(("media/", "bundles/")) or key.endswith(".tar.zst")})
    check = ok(target, "check", "--materialized")
    assert "materialized; ok" in check, check
    picture = target / PAIRS[0] / "run.lisp.evidence/dec-vt100/wrap/a--demo.png"
    store = target / "media" / hashlib.sha256(PICTURE).hexdigest()[:2] / (hashlib.sha256(PICTURE).hexdigest() + ".png")
    assert picture.stat().st_ino == store.stat().st_ino
    assert stat.S_IMODE((target / PAIRS[1] / "run.lisp").stat().st_mode) == 0o444
    module = tool_module()
    sidecar = target / (LEGACY + ".error.txt")
    write(sidecar, b"run diagnostic\n")
    write(target / "alpha/run-failed.lisp.error.txt", b"failed before writing head\n")
    ok(target, "check", "--materialized", "--reader")
    metadata = [target / name for name in (".materialized", ".materialize-owned")]
    before = [(info.st_ino, info.st_mtime_ns) for info in map(Path.stat, metadata)]
    with patch.object(module.os, "sync") as sync:
        assert module.materialize(target, jobs=1) == 0
        assert module.materialize(target, jobs=4) == 0
        sync.assert_not_called()
    assert [(info.st_ino, info.st_mtime_ns) for info in map(Path.stat, metadata)] == before
    assert sidecar.read_bytes() == b"run diagnostic\n"
    stamp = (target / ".materialized").read_text()
    assert module.read_stamp(target)["digest"] == module.layout_digest(target)
    assert f'"{LEGACY}.evidence/"' in stamp and f'"{PAIRS[0]}/"' in stamp


def test_parallel_checks(work):
    plain = fixture(work / "source")
    duplicate = plain / PAIRS[0] / "run.lisp.evidence/dec-vt100/wrap/z--duplicate.png"
    write(duplicate, PICTURE)
    source = packed(work, plain, dictionary(work, plain))
    clean = materialized(work, source, "clean")

    def completed(results, jobs, *args, env=None):
        options = ["--jobs", str(jobs)] if jobs is not None else []
        process = subprocess.run([sys.executable, "-IB", str(TOOL), "--results", str(results),
                                  *args, *options], capture_output=True, env=env)
        return process.returncode, process.stdout, process.stderr

    def compare(tree, *args):
        serial = completed(tree, 1, *args)
        assert completed(tree, 4, *args) == serial, (args, serial)
        return serial

    checks = [("check",), ("check", "--materialized"), ("check", "--materialized", "--reader")]
    for args in checks + [("materialize",)]:
        assert compare(clean, *args)[0] == 0
    invalid = dict(os.environ, TTEST_EVIDENCE_JOBS="0")
    for args in [("check",), ("materialize",)]:
        status, _, error = completed(clean, None, *args, env=invalid)
        assert status == 2 and b"--jobs must be positive" in error, error
        assert completed(clean, 1, *args, env=invalid) == completed(clean, 1, *args)

    damaged = copy(clean, work / "damaged")
    write(damaged / f"{PAIRS[0]}/run.lisp", b"changed")
    (damaged / f"{PAIRS[1]}/run.lisp.repeat.lisp").unlink()
    write(damaged / f"{REFERENCE}/stray.lisp", b"stray member")
    for args in checks:
        status, out, error = compare(damaged, *args)
        assert status == 1, (out, error)
        for message in (b"run.lisp (changed)", b"run.lisp.repeat.lisp (missing)", b"stray.lisp"):
            assert message in error, (message, error)
    serial = completed(copy(damaged, work / "repair-serial"), 1, "materialize")
    parallel = completed(copy(damaged, work / "repair-parallel"), 4, "materialize")
    assert parallel == serial and serial[0] == 0, (serial, parallel)
    same_tree(work / "repair-serial", work / "repair-parallel", ignore={".materialized"})
    module = tool_module()
    stamps = [module.read_stamp(work / name) for name in ("repair-serial", "repair-parallel")]
    assert all(module.fast_verdict(work / name, stamp) is None
               for name, stamp in zip(("repair-serial", "repair-parallel"), stamps))
    assert stamps[0]["units"] == stamps[1]["units"] and stamps[0]["digest"] == stamps[1]["digest"]

    write(damaged / f"{REFERENCE}.tar.zst", b"invalid zstd frame")
    write(damaged / "beta/pairs/2026-01-05T000000Z-dddd/run.lisp", b"unindexed pair")
    digest = hashlib.sha256(PICTURE).hexdigest()
    media = f"media/{digest[:2]}/{digest}.png"
    (damaged / media).unlink()
    write(damaged / ".materialized", b"\xff")
    for args in checks:
        status, out, error = compare(damaged, *args)
        assert status == 1, (out, error)
        missing = f"media store file {media} is missing".encode()
        corrupt = f"{REFERENCE}.tar.zst: not a zstd frame".encode()
        assert error.count(missing) == 2 and error.index(missing) < error.index(corrupt), error
        assert b"results/.materialized is unreadable" in error, error
        assert error.startswith(b"warning:") == ("--reader" in args), error
    serial = completed(copy(damaged, work / "faults-serial"), 1, "materialize")
    parallel = completed(copy(damaged, work / "faults-parallel"), 4, "materialize")
    assert parallel == serial and serial[0] == 1, (serial, parallel)
    assert b"refusing to materialize" in serial[2] and corrupt in serial[2], serial
    same_tree(work / "faults-serial", work / "faults-parallel")


def test_fileset(work):
    plain = fixture(work / "source")
    bundled = packed(work, plain, dictionary(work, plain))
    run_path = f"{PAIRS[0]}/run.lisp"
    for source in (plain, bundled):
        sandbox = work / ("full" if source == plain else "compressed")
        sandbox.mkdir()
        filtered = sandbox / "input"
        slice_results = sandbox / "results"
        (sandbox / "scripts").symlink_to(ROOT / "scripts")
        for name in ("acquisitions.lisp", PAIRS[0], PAIRS[0] + ".tar.zst", "bundles", "media", ".gitignore"):
            path = source / name
            if path.is_dir():
                copy(path, filtered / name)
            elif path.is_file():
                write(filtered / name, path.read_bytes())
        subprocess.run(["bash", str(ROOT / "scripts/prepare-evidence-fileset.sh"), str(filtered), run_path],
                       cwd=sandbox, env=dict(os.environ, TMPDIR=str(sandbox)), check=True)
        assert (slice_results / "acquisitions.lisp").read_text() == f'("{run_path}" :pair :ratchet)\n'
        ok(slice_results, "check", "--snapshot")
        ok(slice_results, "materialize")
        if source == bundled:
            ok(slice_results, "check", "--reader", "--materialized")
        assert (slice_results / run_path).read_bytes() == (plain / run_path).read_bytes()


def test_source_snapshot(work):
    plain = fixture(work / "source")
    source = packed(work, plain, dictionary(work, plain))
    ok(source, "check", "--snapshot")
    (plain / ".materialize-tmp").mkdir()
    refused(plain, ".materialize-tmp does not belong in a source snapshot", "check", "--snapshot")
    member = f"{PAIRS[0]}/run.lisp"
    write(source / member, (plain / member).read_bytes())
    refused(source, "not materialized", "check", "--snapshot")
    shutil.rmtree(source / PAIRS[0])
    ok(source, "materialize")
    refused(source, "does not belong in a source snapshot", "check", "--snapshot")
    (source / "acquisitions.lisp").unlink()
    for args in [("check",), ("check", "--materialized", "--reader"), ("materialize",),
                 ("unpack", "--to", str(work / "missing-index"))]:
        refused(source, "require a regular acquisitions.lisp", *args)


def damage_cases(work, source):
    module = tool_module()
    first = f"{PAIRS[0]}.tar.zst"

    def case(name):
        return materialized(work / "damage", source, name)

    target = case("flipped")
    data = bytearray((target / first).read_bytes())
    data[len(data) // 2] ^= 0xFF
    os.chmod(target / first, 0o644)
    (target / first).write_bytes(bytes(data))
    refused(target, first, "check")
    refused(target, "refusing to materialize", "materialize")
    assert not (target / ".materialized").exists()

    target = case("trailing")
    os.chmod(target / first, 0o644)
    with open(target / first, "ab") as stream:
        stream.write(b"\0" * 8)
    refused(target, first, "check")
    refused(target, "refusing to materialize", "materialize")

    target = case("canonical")
    bundle = module.read_bundle(target, first, module.load_dictionaries(target))
    members = [("BUNDLE.lisp", bundle.text.encode())] + [(item["path"], bundle.members[item["path"]])
                                                         for item in bundle.files if not item["media"]]
    raw = module.tar_bytes(members) + b"\0" * 512
    os.chmod(target / first, 0o644)
    (target / first).write_bytes(module.compress(raw, bundle.dictionary))
    refused(target, "not in canonical form", "check")

    target = case("dictionary-recorded")
    bundle = module.read_bundle(target, first, module.load_dictionaries(target))
    forged = module.render_manifest(bundle.unit.key, "0" * 64, bundle.files)
    members = [("BUNDLE.lisp", forged.encode())] + [(item["path"], bundle.members[item["path"]])
                                                     for item in bundle.files if not item["media"]]
    os.chmod(target / first, 0o644)
    (target / first).write_bytes(module.compress(module.tar_bytes(members), bundle.dictionary))
    refused(target, "different dictionary", "check")
    refused(target, "different dictionary", "materialize")

    target = case("media-changed")
    digest = hashlib.sha256(PICTURE).hexdigest()
    store = target / "media" / digest[:2] / f"{digest}.png"
    store.unlink()
    store.write_bytes(PICTURE[:-1] + b"x")
    refused(target, "does not match its name", "check")
    refused(target, "does not match its name", "materialize")

    target = case("media-missing")
    store = target / "media" / digest[:2] / f"{digest}.png"
    store.unlink()
    refused(target, "is missing", "check")
    refused(target, "is missing", "materialize")

    target = copy(source, work / "damage/shard/results")
    shard = target / "media" / digest[:2]
    saved = work / "damage/real-shard"
    shard.rename(saved)
    shard.symlink_to(saved, target_is_directory=True)
    refused(target, "symlinked media store directory", "materialize")
    assert not (target / PAIRS[0]).exists() and not (target / ".materialized").exists()

    target = case("dictionary-missing")
    (target / "bundles/dict-1").unlink()
    refused(target, "needs dictionary id", "check")
    refused(target, "needs dictionary id", "materialize")

    target = case("dictionary-other")
    other = work / "damage/other"
    other_results = fixture(other)
    write(other_results / "gamma/pairs/x/run.lisp", text(999, 90000))
    replacement = work / "damage/replacement/dict-1"
    ok(other_results, "train", "--all", "--size", "2048", "--out", str(replacement))
    os.chmod(target / "bundles/dict-1", 0o644)
    (target / "bundles/dict-1").write_bytes(replacement.read_bytes())
    refused(target, "needs dictionary id", "check")

    target = case("stray-bundles-file")
    write(target / "bundles/notes.txt", b"x")
    refused(target, "is not a dictionary", "check")
    refused(target, "is not a dictionary", "materialize")

    target = case("file-changed")
    run_file = target / PAIRS[1] / "run.lisp"
    os.chmod(run_file, 0o644)
    run_file.write_bytes(run_file.read_bytes().replace(b":pass", b":fail", 1))
    refused(target, "not as bundled", "check")
    assert "1 written" in ok(target, "materialize")
    ok(target, "check", "--materialized")

    target = case("extra-file")
    write(target / PAIRS[1] / "notes.txt", b"x")
    refused(target, "not as bundled", "check")
    ok(target, "materialize")
    assert not (target / PAIRS[1] / "notes.txt").exists()
    ok(target, "check", "--materialized")

    target = case("unit-missing")
    shutil.rmtree(target / REFERENCE)
    refused(target, "not materialized", "check")
    ok(target, "materialize")
    ok(target, "check", "--materialized")

    target = case("stray-unit")
    write(target / "alpha/pairs/2026-01-09T000000Z-dddd/run.lisp", b"(run)\n")
    refused(target, "has no bundle", "check")
    refused(target, "without a bundle", "materialize")

    target = case("stray-media")
    write(target / "media/00/stray.png", b"x")
    refused(target, "not used by any bundle", "check")

    target = case("unknown-path")
    write(target / "alpha/notes/x.lisp", b"x")
    refused(target, "unrecognised path", "check")
    refused(target, "unrecognised paths", "materialize")

    target = case("index-missing")
    index = target / "acquisitions.lisp"
    index.write_text("".join(line + "\n" for line in index.read_text().splitlines() if PAIRS[1] not in line))
    refused(target, "has no acquisition index entry", "check")

    target = case("vanished-indexed-bundle")
    (target / first).unlink()
    refused(target, "has no bundle", "materialize")
    assert (target / PAIRS[0] / "run.lisp").is_file()
    refused(target, "has no bundle", "unpack", "--to", str(work / "incomplete"))
    assert not (work / "incomplete").exists()

    target = case("index-wrong-file")
    index = target / "acquisitions.lisp"
    index.write_text(index.read_text().replace("/run.lisp", "/absent.lisp", 1))
    refused(target, "is missing from its bundle", "check")
    refused(target, "is missing from its bundle", "materialize")

    target = case("index-duplicate")
    index = target / "acquisitions.lisp"
    index.write_text(index.read_text() + index.read_text().splitlines()[0] + "\n")
    refused(target, "repeated acquisition", "check")

    target = case("index-extra")
    with open(target / "acquisitions.lisp", "a") as stream:
        stream.write('("alpha/pairs/2026-01-09T000000Z-dddd/run.lisp" :pair :ratchet)\n')
    refused(target, "has no bundle", "check")

    target = case("stamp-stale")
    os.chmod(target / first, 0o644)
    (target / first).rename(target / "alpha/pairs/2026-01-01T000000Z-aaab.tar.zst")
    refused(target, "does not match the bundles", "check")

    target = case("ignore-rules")
    (target / ".gitignore").write_text("/*/pairs/*/\n")
    refused(target, "ignore rules", "check")


def test_refusals(work):
    results = fixture(work / "damage")
    damage_cases(work, packed(work / "damage", results, dictionary(work / "damage", results)))


def interrupted(module, target, calls):
    original = module.write_unit
    count = [0]

    def failing(*arguments):
        count[0] += 1
        if count[0] == calls:
            raise KeyboardInterrupt("simulated interruption")
        return original(*arguments)

    module.write_unit = failing
    try:
        module.materialize(target)
    except KeyboardInterrupt:
        pass
    else:
        raise AssertionError("materialize was not interrupted")
    finally:
        module.write_unit = original


def test_interruption(work):
    results = fixture(work / "stop")
    one = packed(work / "stop", results, dictionary(work / "stop", results))
    module = tool_module()
    target = copy(one, work / "stop/fresh/results")
    interrupted(module, target, 3)
    assert not (target / ".materialized").exists()
    assert (target / PAIRS[0]).is_dir()
    refused(target, "not materialized (interrupted materialize?)", "check")
    ok(target, "materialize")
    ok(target, "check", "--materialized")

    target = materialized(work / "stop", one, "again")
    run_file = target / PAIRS[0] / "run.lisp"
    os.chmod(run_file, 0o644)
    run_file.write_bytes(b"changed")
    interrupted(module, target, 1)
    assert not (target / ".materialized").exists()
    assert set((target / ".materialize-owned").read_text().split()) >= {f"{PAIRS[0]}/"}
    ok(target, "materialize")
    ok(target, "check", "--materialized")

    target = copy(one, work / "stop/killed/results")
    driver = ("import importlib.util, os, sys\n"
              f"spec = importlib.util.spec_from_file_location('evidence_killed', {str(TOOL)!r})\n"
              "module = importlib.util.module_from_spec(spec)\n"
              "sys.modules[spec.name] = module\n"
              "spec.loader.exec_module(module)\n"
              "original = module.write_unit\n"
              "count = [0]\n"
              "def killed(*arguments):\n"
              "    count[0] += 1\n"
              "    if count[0] == 2:\n"
              "        os._exit(9)\n"
              "    return original(*arguments)\n"
              "module.write_unit = killed\n"
              f"sys.exit(module.main(['--results', {str(target)!r}, 'materialize']))\n")
    status = subprocess.run([sys.executable, "-IB", "-c", driver]).returncode
    assert status == 9, status
    assert not (target / ".materialized").exists()
    refused(target, "not materialized", "check")
    ok(target, "materialize")
    ok(target, "check", "--materialized")


def test_pack_in_place(work):
    results = fixture(work / "inplace")
    dict_path = dictionary(work / "inplace", results)
    target = copy(results, work / "inplace/tree/results")
    run_file = target / PAIRS[0] / "run.lisp"
    inode = run_file.stat().st_ino
    ok(target, "pack", str(target / PAIRS[0]), "--dict", str(dict_path))
    refused(target, "without a bundle", "materialize")
    ok(target, "pack", "--all")
    assert ok(target, "layout").strip() == "bundled"
    refused(target, "not materialized", "check")
    assert "0 written" in ok(target, "materialize")
    assert run_file.stat().st_ino == inode
    ok(target, "check", "--materialized")
    before = (target / f"{PAIRS[0]}.tar.zst").read_bytes()
    assert "0 bundle(s) written" in ok(target, "pack", "--all")
    assert (target / f"{PAIRS[0]}.tar.zst").read_bytes() == before
    os.chmod(run_file, 0o644)
    run_file.write_bytes(b"different")
    refused(target, "bundles are immutable", "pack", "--all")

    target = copy(results, work / "inplace/foreign/results")
    ok(target, "pack", "--all", "--no-dict")
    (target / REFERENCE / "run.lisp").write_bytes(b"edited before materialize")
    refused(target, "was not written by materialize", "materialize")


def git(repository, *arguments, input=None):
    return subprocess.run(["git", "-C", str(repository), *arguments], input=input, check=True,
                          stdout=subprocess.PIPE, stderr=subprocess.PIPE,
                          env=dict(os.environ, GIT_AUTHOR_NAME="t", GIT_AUTHOR_EMAIL="t@example.invalid",
                                   GIT_COMMITTER_NAME="t", GIT_COMMITTER_EMAIL="t@example.invalid",
                                   GIT_CONFIG_GLOBAL="/dev/null", GIT_CONFIG_NOSYSTEM="1")).stdout.decode().strip()


def test_deliberate_import(work):
    source = fixture(work / "source")
    repository = work / "repository"
    results = copy(packed(work, source, dictionary(work, source)), repository / "results")
    git(repository, "init", "-q")
    write(repository / "scripts/evidence.py", TOOL.read_bytes())
    ok(results, "materialize")
    git(repository, "add", "results")
    ok(results, "check", "--materialized", "--git")
    index = results / "acquisitions.lisp"
    original_index = index.read_bytes()

    def step(command, *extra, refusal=None):
        if command[0] == "git":
            return git(repository, *command[1:], *extra)
        status, out, error = run_command((*command, *extra), cwd=repository)
        assert status == (1 if refusal else 0), (command, status, out, error)
        if refusal:
            assert refusal in out + error, (refusal, out, error)
        return error

    run_name = "run-new.lisp"
    scratch = work / "scratch/alpha" / run_name
    write(scratch, (source / LEGACY).read_bytes())
    refused(results, "is not inside", "pack", str(scratch))

    for relative, entry in ((f"alpha/{run_name}", None),
                            ("alpha/pairs/new", ":pair :ratchet"),
                            ("beta/references/new", ":single")):
        unit = "results/" + relative
        picture = PICTURE + relative.encode()
        digest = hashlib.sha256(picture).hexdigest()
        media = f"results/media/{digest[:2]}/{digest}.png"
        pack, materialize, stage, check = (
            tuple(arg.format(unit=unit, media=media) for arg in command)
            for command in DELIBERATE_IMPORT_COMMANDS
        )
        target = repository / unit
        head = target / "run.lisp" if entry else target
        if entry:
            write(head, scratch.read_bytes())
            write(head.with_name(head.name + ".evidence") / "proof.png", picture)
        else:
            evidence = scratch.with_name(scratch.name + ".evidence")
            sidecar = scratch.with_name(scratch.name + ".error.txt")
            write(evidence / "proof.png", picture)
            write(sidecar, b"plain diagnostic\n")
            shutil.copyfile(scratch, head)
            copy(evidence, head.with_name(head.name + ".evidence"))
            shutil.copyfile(sidecar, head.with_name(head.name + ".error.txt"))
        diagnostic = "move it out of results/ (scratch runs belong outside)"
        error = refused(results, diagnostic, "check", "--materialized")
        assert "python3 -IB scripts/evidence.py pack UNIT" in error
        if entry:
            assert "add its acquisition index entry" in error
        else:
            refused(results, diagnostic, "materialize")
        step(pack)
        if entry:
            assert (results / ".materialized").exists()
            step(materialize, refusal="has no acquisition index entry")
            assert not (results / ".materialized").exists()
            with index.open("ab") as stream:
                stream.write(f'("{relative}/run.lisp" {entry})\n'.encode())
        else:
            assert index.read_bytes() == original_index
        step(materialize)
        error = step(check, refusal="is not tracked by git")
        assert f"{relative}.tar.zst is not tracked by git" in error
        assert f"{media.removeprefix('results/')} is not tracked by git" in error
        step(stage, *(('results/acquisitions.lisp',) if entry else ()))
        step(check)
        assert head.relative_to(repository).as_posix() not in git(repository, "ls-files").splitlines()


def test_unpack_in_place(work):
    results = fixture(work / "back/source")
    one = packed(work / "back", results, dictionary(work / "back", results))
    target = materialized(work / "back", one, "tree")
    module = tool_module()
    before = files(target)
    def interrupt(left, right):
        raise KeyboardInterrupt
    module.exchange_directories = interrupt
    try:
        module.unpack_in_place(target, False)
    except KeyboardInterrupt:
        pass
    else:
        raise AssertionError("unpack was not interrupted")
    assert files(target) == before
    ok(target, "check", "--materialized")
    ok(target, "unpack", "--in-place")
    same_tree(results, target)
    assert ok(target, "layout").strip() == "plain"
    assert all(stat.S_IMODE(path.stat().st_mode) == 0o644 for path in target.rglob("*") if path.is_file())
    assert "plain layout" in ok(target, "check")


def test_unpack_tracked(work):
    results = fixture(work / "git/source")
    one = packed(work / "git", results, dictionary(work / "git", results))
    plain_repository = work / "git/plain"
    copy(results, plain_repository / "results")
    git(plain_repository, "init", "-q")
    git(plain_repository, "add", "-A")
    expected = git(plain_repository, "write-tree")
    repository = work / "git/bundled"
    copy(one, repository / "results")
    git(repository, "init", "-q")
    git(repository, "add", "-A")
    git(repository, "commit", "-q", "-m", "bundled")
    ok(repository / "results", "materialize")
    assert git(repository, "status", "--porcelain") == "", git(repository, "status", "--porcelain")
    ok(repository / "results", "check", "--materialized", "--git")
    git(repository, "add", "-f", f"results/{PAIRS[0]}/run.lisp")
    refused(repository / "results", "plain acquisition file tracked by git", "check", "--git")
    git(repository, "rm", "-q", "--cached", f"results/{PAIRS[0]}/run.lisp")
    ok(repository / "results", "unpack", "--in-place", "--track")
    assert git(repository, "write-tree") == expected
    assert not (repository / "results/media").exists() and not list((repository / "results").rglob("*.tar.zst"))
    assert ok(repository / "results", "layout").strip() == "plain"


BARE = "alpha/bare.lisp"
MEMBER = PAIRS[0] + "/run.lisp"


def change_byte(path):
    data = path.read_bytes()
    path.chmod(0o644)
    path.write_bytes(bytes([data[0] ^ 1]) + data[1:] if data else data)


def add_entry(path, kind):
    path.parent.mkdir(parents=True, exist_ok=True)
    if kind == "directory":
        path.mkdir()
    elif kind == "symlink":
        path.symlink_to("missing")
    elif kind == "fifo":
        os.mkfifo(path)
    else:
        path.write_bytes(b"unexpected")


def invoke(module, results, command, *options):
    out, err = io.StringIO(), io.StringIO()
    with contextlib.redirect_stdout(out), contextlib.redirect_stderr(err):
        code = module.main(["--results", str(results), command, "--jobs", "1", *options])
    return code, out.getvalue(), err.getvalue()


class IdentityFixture:
    def __init__(self, work):
        self.tool = tool_module()
        plain = fixture(work / "source")
        write(plain / BARE, b"(run)\n")
        self.plain = plain
        self.source = packed(work, plain, dictionary(work, plain))
        self.root = work / "tree/results"
        self.stamp = self.root / self.tool.STAMP
        self.member = self.root / MEMBER
        self.count = len(self.tool.scan(self.source).bundles)
        assert self.count == 7

    def fresh(self, *, sealed=True):
        if self.root.exists():
            shutil.rmtree(self.root)
        copy(self.source, self.root)
        if sealed:
            self.materialize()
        return self.root

    def materialize(self, *, identity=True, status=0, clock=None):
        module = self.tool
        now = time.time_ns() + 3_000_000_000 if clock is None else clock
        with (patch.object(module.os, "sync"), patch.object(module.time, "time_ns", return_value=now),
              patch.object(module.time, "sleep") as wait):
            result = invoke(module, self.root, "materialize")
        assert result[0] == status, result
        if status == 0:
            stamp = module.read_stamp(self.root)
            assert ("identity" in stamp) == identity, result
            if identity:
                sealed = stamp["identity"]
                assert stamp.keys() == module.STAMP_BINDINGS.keys()
                assert sealed["units"] == len(stamp["units"])
                lines = "".join(entry + "\n" for entry in stamp["units"])
                assert sealed["units-sha256"] == hashlib.sha256(lines.encode()).hexdigest()
                assert stamp["digest"] == sealed["layout"] == module.layout_digest(self.root)
            else:
                assert "materialize: identity not recorded:" in result[2], result
        return result, wait

    def write_stamp(self, stamp):
        self.stamp.write_text(self.tool.render_stamp(stamp["digest"], stamp["units"], stamp.get("identity")))

    def check(self, *options, force=False):
        module = self.tool
        with (patch.dict(os.environ, TTEST_EVIDENCE_FULL="1" if force else "0"),
              patch.object(module, "decode_bundle", wraps=module.decode_bundle) as decode,
              patch.object(module, "verify_tree", wraps=module.verify_tree) as verify,
              patch.object(module, "fast_verdict", wraps=module.fast_verdict) as fast,
              patch.object(module, "read_stamp", wraps=module.read_stamp) as stamp):
            result = invoke(module, self.root, "check", "--materialized", *options)
        if force or "--reader" not in options or "--git" in options or "--snapshot" in options:
            fast.assert_not_called()
            stamp.assert_called_once_with(self.root, identity=False)
        if not verify.called:
            assert not decode.called and fast.called
        self.decoded = decode.call_count
        self.full = verify.called
        return result

    def equivalent(self, status=None, *, reason=None, message=None, ci=False):
        if reason is not None:
            actual = self.tool.fast_verdict(self.root, self.tool.read_stamp(self.root))
            assert actual in (reason if isinstance(reason, tuple) else (reason,)), (reason, actual)
        reader = self.check("--reader")
        if reason:
            assert self.full, reader
        if message == "does not list the units of the bundles present":
            assert self.decoded == self.count, reader
        forced = self.check("--reader", force=True)
        assert forced == reader, (forced, reader)
        if status is not None:
            assert reader[0] == status, reader
        if message:
            assert message in reader[2], reader
        if ci:
            nonreader = self.check()
            if reader[0] == 0 and reader[2].startswith("warning: "):
                assert nonreader[0] == 1 and reader[2].replace("warning: ", "check: ") == nonreader[2], nonreader
            else:
                assert nonreader[0] == forced[0], (reader, nonreader)
        return reader


def identity_clean(case):
    m = case.tool
    root = case.fresh()
    stamp = m.read_stamp(root)
    assert m.fast_verdict(root, stamp) is None
    before = m.file_identity(case.stamp.stat())
    result, wait = case.materialize()
    wait.assert_not_called()
    assert "0 written" in result[1] and m.file_identity(case.stamp.stat()) == before
    assert case.check("--reader")[0] == 0 and not case.full and case.decoded == 0
    case.equivalent(0)
    assert case.decoded == case.count
    assert case.check("--reader", "--snapshot")[0] == 1 and case.decoded == case.count
    link = Path("run.lisp.evidence/dec-vt100/wrap/a--demo.png")
    shared = [root / pair / link for pair in PAIRS]
    assert shared[0].samefile(shared[1]) and shared[0].stat().st_nlink == 3
    assert m.fast_verdict(root, stamp) is None
    for path in ("alpha/pairs/stray", "beta/references/new"):
        write(root / path / "run.lisp", b"unindexed")
        case.equivalent(0, message="warning:", ci=True)
        assert case.check("--reader")[0] == 0 and case.decoded == 0
    for options in ((), ("--git",), ("--reader", "--git")):
        case.check(*options)
        assert case.decoded == case.count


def identity_invariants(case):
    m = case.tool
    for when in ("first", "repeat", "after"):
        root = case.fresh(sealed=when != "first")
        write(root / "media/00/unused.png", PICTURE)
        if when != "after":
            result, _ = case.materialize(identity=False)
            assert "unused.png" in result[2]
        case.equivalent(1, reason="F7" if when == "after" else "F1", message="not used by any bundle")
    for relative in (m.IGNORE, "alpha/stray.lisp"):
        root = case.fresh(sealed=False)
        write(root / relative, b"wrong")
        if relative == m.IGNORE:
            case.materialize(identity=False)
        else:
            case.materialize(status=1)
            assert not case.stamp.exists()
        case.equivalent(1, reason="F1")
    for kind in ("symlink", "fifo", "directory"):
        for prefix in ("media", PAIRS[0]):
            root = case.fresh(sealed=False)
            add_entry(root / prefix / "extra", kind)
            if prefix == "media":
                case.materialize(identity=False)
            else:
                case.materialize(status=1)
                assert not case.stamp.exists()
            case.equivalent(1, reason="F1")
    for kind, name in (("file", ".extra"), ("directory", "sub"), ("symlink", "dict-9"),
                       ("file", "other"), ("fifo", "pipe")):
        root = case.fresh()
        add_entry(root / "bundles" / name, kind)
        case.equivalent(1, reason="F8", message="not a dictionary")
        case.materialize(status=1)
        assert not case.stamp.exists()
        case.equivalent(1)
    for edit in ("hidden", "empty", "remove", "link", "root-link"):
        root = case.fresh()
        media = root / "media"
        path = next(media.rglob("*.png"))
        if edit == "hidden":
            write(media / ".hidden", b"unexpected")
        elif edit == "empty":
            (media / "empty").mkdir()
        elif edit == "remove":
            path.unlink()
        else:
            path = media if edit == "root-link" else path
            saved = root.parent / edit
            path.rename(saved)
            path.symlink_to(saved)
        case.equivalent(1, reason=("F2", "F7", "F9"))


def identity_sidecars(case):
    for edit, when in itertools.product(("extra", "empty", "missing"), ("after", "first", "repeat")):
        root = case.fresh(sealed=when != "first")
        if edit == "missing":
            if when == "first":
                write(root / LEGACY, (case.plain / LEGACY).read_bytes())
            else:
                shutil.rmtree(root / (LEGACY + ".evidence"))
        else:
            side = root / (BARE + ".evidence")
            side.mkdir()
            if edit == "extra":
                write(side / "extra", b"extra")
        if when == "after":
            case.equivalent(1, reason=("F4", "F6"), message="not as bundled")
        elif when == "first":
            result, _ = case.materialize(status=1)
            assert "was not written by materialize" in result[2] and not case.stamp.exists()
            case.equivalent(1)
        else:
            result, _ = case.materialize()
            assert "1 written" in result[1]
            case.equivalent(0)


def identity_edits(case):
    m = case.tool
    root = case.fresh()
    original = case.member.stat()
    change_byte(case.member)
    os.utime(case.member, ns=(original.st_atime_ns, original.st_mtime_ns))
    assert case.member.stat().st_ctime_ns != original.st_ctime_ns
    case.equivalent(1, reason="F9", message="(changed)")
    case.fresh()
    case.member.touch()
    case.equivalent(0, reason="F9")
    case.materialize()
    assert m.fast_verdict(root, m.read_stamp(root)) is None
    case.equivalent(0)
    for edit in ("extra", "remove", "replace"):
        case.fresh()
        if edit == "extra":
            write(case.member.parent / "extra", b"more")
        elif edit == "remove":
            case.member.unlink()
        else:
            shutil.copy2(case.member, root / "replacement")
            os.replace(root / "replacement", case.member)
        case.equivalent(0 if edit == "replace" else 1, reason="F9" if edit == "replace" else "F6")
    for relative in (BARE + m.SUFFIX, "bundles/dict-1", m.INDEX):
        case.fresh()
        change_byte(root / relative)
        case.equivalent(1, reason="F9" if relative == m.INDEX else "F11")
    for schema in (None, 999):
        case.fresh()
        stamp = m.read_stamp(root)
        if schema is None:
            del stamp["identity"]
        else:
            stamp["identity"]["schema"] = schema
        case.write_stamp(stamp)
        case.equivalent(0, reason="F1")


def identity_intervening_edits(case):
    m = case.tool
    for repeat, point in itertools.product((False, True), ("reading", "confirm", "before", "after")):
        root = case.fresh(sealed=repeat)
        if repeat:
            stamp = m.read_stamp(root)
            del stamp["identity"]
            case.write_stamp(stamp)
        changed = []
        digest, confirm, replace = m.hashlib.file_digest, m.fast_verdict, m.os.replace

        def edit(phase):
            if not changed and phase == point:
                change_byte(case.member)
                changed.append(phase)

        def reading(stream, algorithm):
            result = digest(stream, algorithm)
            if (isinstance(stream.name, int) and case.member.exists()
                    and os.path.samestat(os.fstat(stream.fileno()), case.member.stat())):
                edit("reading")
            return result

        def confirming(*args, **kwargs):
            edit("confirm")
            return confirm(*args, **kwargs)

        def replacing(source, target):
            if target == case.stamp:
                edit("before")
            replace(source, target)
            if target == case.stamp:
                edit("after")

        with (patch.object(m.hashlib, "file_digest", reading), patch.object(m, "fast_verdict", confirming),
              patch.object(m.os, "replace", replacing), patch.object(m, "verify_tree", wraps=m.verify_tree) as verify):
            late = point in ("before", "after")
            repaired = repeat and point == "reading"
            result, _ = case.materialize(identity=late or repaired)
            passes = 3 if repaired else 1 if late else 2
            assert changed == [point] and verify.call_count == passes, (repeat, point, result)
        if repaired:
            assert "1 written" in result[1] and case.member.read_bytes() == (case.plain / MEMBER).read_bytes()
            case.equivalent(0)
        else:
            case.equivalent(1, reason="F9" if late else "F1", message="changed")
    for repeat, future in itertools.product((False, True), repeat=2):
        root = case.fresh(sealed=repeat)
        ignore = root / m.IGNORE
        now = time.time_ns()
        timestamp = now + (10_000_000_000 if future else -500_000_000)
        os.utime(ignore, ns=(timestamp, timestamp))
        with patch.object(m, "verify_tree", wraps=m.verify_tree) as verify:
            result, wait = case.materialize(identity=False, clock=now)
            verify.assert_called_once()
        assert "timestamp" in result[2]
        if repeat:
            wait.assert_not_called()
        else:
            wait.assert_called_once_with(1.5)
        case.equivalent(0, reason="F1")


def identity_forgery_control(case):
    m = case.tool
    git(case.root.parent, "init", "-q")
    for layout in (False, True):
        root = case.fresh()
        git(root.parent, "add", "results")
        for options in ((), ("--git",)):
            assert case.check(*options)[0] == 0 and case.decoded == case.count
        stamp = m.read_stamp(root)
        if layout:
            change_byte(root / (BARE + m.SUFFIX))
            stamp["digest"] = stamp["identity"]["layout"] = m.layout_digest(root)
        else:
            change_byte(case.member)
            _, bundles, errors = m.read_all_bundles(root, m.scan(root))
            assert not errors
            paths = {item[key] for bundle in bundles for item in bundle.files
                     for key in ("path", "media") if item[key]}
            identities = {path: m.file_identity((root / path).stat()) for path in paths | {m.INDEX, m.IGNORE}}
            stamp["identity"]["sha256"] = m.identities_digest(identities)
        case.write_stamp(stamp)
        assert case.check("--reader")[0] == 0 and case.decoded == 0
        assert case.check("--reader", force=True)[0] == 1 and case.decoded == case.count
        for options in ((), ("--git",)):
            assert case.check(*options)[0] == 1 and case.decoded == case.count


def identity_changed_bundle_count(case):
    m = case.tool
    root = case.fresh()
    bundle = m.Unit(BARE).bundle
    for present in (False, True):
        if present:
            shutil.copyfile(case.source / bundle, root / bundle)
        else:
            (root / bundle).unlink()
        with patch.object(m, "verify_tree", wraps=m.verify_tree) as verify:
            case.materialize()
        # The rebuilt tree still gets a full verification before sealing.
        # A second scan against the previous stamp could never succeed.
        verify.assert_called_once()
        assert verify.call_args.args[2] is None and verify.call_args.kwargs["capture"]
        assert (root / BARE).is_file() == present
        case.equivalent(0, ci=True)


def identity_coverage(case):
    root = case.fresh()
    m = case.tool

    def observe(force):
        dirs, opened, stats, checked = set(), set(), set(), set()

        def record(function, seen):
            def call(path, *args, **kwargs):
                if isinstance(path, (str, os.PathLike)) and Path(path).is_relative_to(root):
                    seen.add(Path(path).relative_to(root).as_posix())
                return function(path, *args, **kwargs)
            return call

        with (patch("builtins.open", record(open, opened)), patch.object(io, "open", record(io.open, opened)),
              patch.object(os, "scandir", record(os.scandir, dirs)), patch.object(os, "stat", record(os.stat, stats)),
              patch.object(os, "lstat", record(os.lstat, stats)),
              patch.object(m, "identities_digest", wraps=m.identities_digest) as identities):
            assert case.check("--reader", force=force)[0] == 0 and case.full == force
            if not force:
                checked.update(identities.call_args.args[0])
        return dirs, opened, stats, checked

    full_dirs, full_open, full_stats, _ = observe(True)
    fast_dirs, fast_open, fast_stats, checked = observe(False)
    assert full_dirs <= fast_dirs, full_dirs - fast_dirs
    assert full_open <= fast_open | checked, full_open - fast_open - checked
    assert checked <= fast_stats and full_stats <= fast_stats | fast_open | fast_dirs, full_stats - fast_stats - fast_open - fast_dirs
    assert fast_open == set(m.layout_files(root)) | {m.STAMP, m.INDEX, m.IGNORE}, fast_open
    case.equivalent(0)


def identity_layout_binding(case):
    root = case.fresh()
    m = case.tool
    layout = m.layout_files(root)
    bundles = sorted(m.scan(root).bundles)
    changes = [(path,) for path in layout] + list(itertools.combinations(bundles, 2)) + [(BARE,)]
    for change in changes:
        case.fresh()
        stamp = m.read_stamp(root)
        if change == (BARE,):
            path = case.plain / BARE
            path.write_bytes(b"other run")
            dictionary = ("dict-1", (root / "bundles/dict-1").read_bytes())
            _, data, _, _ = m.encode_unit(case.plain, BARE, [BARE], dictionary)
            path.write_bytes(b"(run)\n")
            (root / (BARE + m.SUFFIX)).write_bytes(data)
            m.read_bundle(root, BARE + m.SUFFIX, m.load_dictionaries(root))
        elif len(change) == 2:
            a, b = (root / relative for relative in change)
            original = a.read_bytes()
            a.write_bytes(b.read_bytes())
            b.write_bytes(original)
        else:
            change_byte(root / change[0])
        case.equivalent(1, reason="F11", ci=True)
        stamp["digest"] = m.layout_digest(root)
        case.write_stamp(stamp)
        case.equivalent(1, reason="F3", ci=True)


def identity_stamp_binding(case):
    root = case.fresh()
    m = case.tool
    stamp = m.read_stamp(root)
    assert stamp.keys() == m.STAMP_BINDINGS.keys() == {"schema", "digest", "units", "identity"}
    assert m.plist(m.read_forms(case.stamp.read_text(), m.STAMP)[0][1:],
                   ("schema", "digest", "units"), m.STAMP) == m.read_stamp(root, identity=False)
    lines = stamp["units"]
    size = case.stamp.stat().st_size
    variants = [lines[::-1]]
    for i, line in enumerate(lines):
        if i + 1 < len(lines):
            variants.append(lines[:i] + [lines[i + 1], line] + lines[i + 2:])
        variants.extend((lines[:i] + [line] + lines[i:], lines[:i] + lines[i + 1:]))
    for units in variants:
        case.write_stamp(dict(stamp, units=units))
        if len(units) == len(lines):
            assert case.stamp.stat().st_size == size
        case.equivalent(1, reason="F3", message="does not list the units of the bundles present", ci=True)
    case.write_stamp(dict(stamp, digest="0" * 64))
    case.equivalent(1, reason="F3", ci=True)
    case.write_stamp(stamp)
    case.stamp.write_text(case.stamp.read_text().replace(":schema 1", ":schema 9", 1))
    case.equivalent(1, reason="F1", ci=True)


def identity_family(case):
    m = case.tool
    root = case.fresh()
    directories = {root, root / m.WORK} | {path for path in root.rglob("*") if path.is_dir()}
    paths = sorted(path for path in root.rglob("*") if path.is_file())
    for key in m.stamped_keys(m.read_stamp(root)):
        directories.update(root / entry for entry in m.Unit(key).possible_entries())
    for parent, kind in itertools.product(sorted(directories), ("file", "dot", "directory", "symlink", "fifo")):
        case.fresh()
        if parent.is_file():
            parent.unlink()
        add_entry(parent / (".extra" if kind == "dot" else "extra"), kind)
        case.equivalent(ci=True)
    for path, edit in itertools.product(paths, ("delete", "rewrite", "touch", "replace", "chmod")):
        case.fresh()
        if edit == "delete":
            path.unlink()
        elif edit == "rewrite":
            change_byte(path)
        elif edit == "touch":
            path.touch()
        elif edit == "replace":
            shutil.copy2(path, root / "replacement")
            os.replace(root / "replacement", path)
        else:
            path.chmod(stat.S_IMODE(path.stat().st_mode) ^ stat.S_IXUSR)
        case.equivalent(ci=True)


COVERED = ("member", "media", "index", "ignore", "bundle", "dictionary")


def covered_path(case, name):
    m = case.tool
    root = case.root
    return {"member": root / MEMBER, "media": min((root / "media").rglob("*.png")), "index": root / m.INDEX,
            "ignore": root / m.IGNORE, "bundle": root / (BARE + m.SUFFIX),
            "dictionary": root / "bundles/dict-1"}[name]


def identity_drift_by_class(case):
    m = case.tool
    for name, point in itertools.product(COVERED[1:], ("reading", "confirm", "before", "after")):
        root = case.fresh()
        stamp = m.read_stamp(root)
        del stamp["identity"]
        case.write_stamp(stamp)
        target = covered_path(case, name)
        changed, reads = [], {}
        real_open, real_fstat, real_replace, real_confirm = m.os.open, m.os.fstat, m.os.replace, m.fast_verdict

        def edit(phase):
            if not changed and phase == point:
                change_byte(target)
                changed.append(phase)

        def opening(path, flags, *args, **kwargs):
            descriptor = real_open(path, flags, *args, **kwargs)
            if not kwargs and Path(path) == target:
                reads[descriptor] = 0
            return descriptor

        def fstating(descriptor, **kwargs):
            if descriptor in reads:
                reads[descriptor] += 1
                if reads[descriptor] == 2:
                    del reads[descriptor]
                    edit("reading")
            return real_fstat(descriptor, **kwargs)

        def confirming(*args, **kwargs):
            if kwargs.get("confirm") is not None:
                edit("confirm")
            return real_confirm(*args, **kwargs)

        def replacing(source, destination, **kwargs):
            if Path(destination) == case.stamp:
                edit("before")
            real_replace(source, destination, **kwargs)
            if Path(destination) == case.stamp:
                edit("after")

        with (patch.object(m.os, "open", opening), patch.object(m.os, "fstat", fstating),
              patch.object(m.os, "replace", replacing), patch.object(m, "fast_verdict", confirming),
              patch.object(m.os, "sync"), patch.object(m.time, "sleep"),
              patch.object(m.time, "time_ns", return_value=time.time_ns() + 3_000_000_000)):
            result = invoke(m, root, "materialize")
        late = point in ("before", "after")
        stamp = m.read_stamp(root)
        assert changed == [point] and bool(stamp and "identity" in stamp) == late, (name, point, result)
        case.equivalent(1, reason=("F11" if name in ("bundle", "dictionary") else "F9") if late else "F1")


def identity_racy_by_class(case):
    m = case.tool
    for name, repeat, future in itertools.product(COVERED, (False, True), (False, True)):
        root = case.fresh(sealed=repeat)
        target = covered_path(case, name)
        if not target.exists():
            continue
        clock = time.time_ns() + 3_000_000_000
        moment = clock + (10_000_000_000 if future else -500_000_000)
        os.utime(target, ns=(moment, moment))
        with patch.object(m, "verify_tree", wraps=m.verify_tree) as verify:
            result, _ = case.materialize(identity=False, clock=clock)
            verify.assert_called_once()
        names = {path.relative_to(root).as_posix() for path in root.rglob("*")
                 if path.is_file() and path.samefile(target)}
        assert any(f"{relative} has a recent or future timestamp" in result[2] for relative in names), result
        case.equivalent(0, reason="F1")


def identity_links_and_stamp_text(case):
    m = case.tool

    def relink(root):
        member = root / PAIRS[0] / "run.lisp.evidence/dec-vt100/wrap/a--demo.svg"
        source = next(path for path in (root / "media").rglob("*.svg") if path.samefile(member))
        member.unlink()
        os.link(source, member)

    links = ((relink, 0, "F9"),
             (lambda root: os.link(root / MEMBER, root.parent / "outside"), 0, "F9"),
             (lambda root: os.link(min((root / "media").rglob("*.png")), root / PAIRS[0] / "extra.png"), 1, "F6"),
             (lambda root: os.link(root / "bundles/dict-1", root / "bundles/dict-2"), 1, "F11"))
    for edit, status, reason in links:
        root = case.fresh()
        (root.parent / "outside").unlink(missing_ok=True)
        edit(root)
        case.equivalent(status, reason=reason)

    def escaped(text):
        start = text.index(':digest "') + len(':digest "')
        end = text.index('"', start)
        return text[:start] + "".join("\\" + character for character in text[start:end]) + text[end:]

    def inside(text):
        head, marker, identity = text.partition("; :identity")
        return head.rstrip()[:-1] + "\n" + marker + identity + ")\n"

    rewrites = ((lambda text: text.replace("\n", "\r\n"), None),
                (lambda text: "; note\n" + text + "; note\n", None),
                (escaped, None),
                (lambda text: text + text[text.index("; :identity"):], None),
                (inside, "F1"),
                (lambda text: text + "; :identity (:schema 2)\n", "F1"))
    for rewrite, reason in rewrites:
        root = case.fresh()
        case.stamp.write_text(rewrite(case.stamp.read_text()))
        assert m.fast_verdict(root, m.read_stamp(root)) == reason
        case.equivalent(0, reason=reason)


def test_identity(work):
    case = IdentityFixture(work)
    for scenario in (identity_clean, identity_invariants, identity_sidecars, identity_edits,
                     identity_intervening_edits, identity_forgery_control, identity_changed_bundle_count, identity_coverage,
                     identity_stamp_binding, identity_layout_binding, identity_family,
                     identity_drift_by_class, identity_racy_by_class, identity_links_and_stamp_text):
        scenario(case)


def main():
    tests = [test_plain_layout, test_train_is_deterministic, test_round_trip, test_materialize, test_refusals,
             test_parallel_checks, test_fileset, test_source_snapshot, test_interruption, test_pack_in_place,
             test_deliberate_import,
             test_unpack_in_place, test_unpack_tracked, test_identity]
    for test in tests:
        with tempfile.TemporaryDirectory() as directory:
            test(Path(directory))
    print(f"evidence.py: {len(tests)} tests passed")


if __name__ == "__main__":
    main()
