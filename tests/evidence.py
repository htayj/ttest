import hashlib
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
    same_tree(work / "repair-serial", work / "repair-parallel")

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


def main():
    tests = [test_plain_layout, test_train_is_deterministic, test_round_trip, test_materialize, test_refusals,
             test_parallel_checks, test_fileset, test_source_snapshot, test_interruption, test_pack_in_place,
             test_deliberate_import,
             test_unpack_in_place, test_unpack_tracked]
    for test in tests:
        with tempfile.TemporaryDirectory() as directory:
            test(Path(directory))
    print(f"evidence.py: {len(tests)} tests passed")


if __name__ == "__main__":
    main()
