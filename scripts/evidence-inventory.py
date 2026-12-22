#!/usr/bin/env python3
import argparse
import hashlib
import json
import pathlib
import subprocess
import zlib


MEDIA = {".png", ".gif", ".svg", ".mp4", ".txt"}
LIMITS = {".png": 256 * 1024, ".gif": 512 * 1024, ".svg": 512 * 1024}


def pages_budget():
    path = pathlib.Path(__file__).resolve().parent.parent / "src/pages-budget.txt"
    return {fields[0]: int(fields[1]) for fields in map(str.split, path.read_text().splitlines()) if fields}


SITE_BYTE_LIMIT = pages_budget()["site-bytes"]
NEW_MEDIA_BYTE_LIMIT = 100 * 1024 * 1024


def git(root, *args, data=None):
    return subprocess.run(["git", "-C", str(root), *args], input=data,
                          stdout=subprocess.PIPE, stderr=subprocess.PIPE, check=True).stdout


def regular_files(root):
    if root.is_symlink():
        raise ValueError("inventory root must not be a symlink")
    if not root.exists():
        return
    for path in sorted(root.rglob("*")):
        if path.is_symlink():
            raise ValueError("inventory does not follow symlinks")
        if path.is_file():
            yield path


def inventory(root, site=None, baseline_file=None):
    if baseline_file is None:
        algorithm = git(root, "rev-parse", "--show-object-format").decode().strip()
        baseline = {entry.split()[2].decode() for entry in
                    git(root, "ls-tree", "-r", "-z", "HEAD").split(b"\0") if entry}
        baseline_name = "HEAD"
        counts = dict(line.split(": ", 1) for line in git(root, "count-objects", "-v").decode().splitlines())
        pack_bytes = int(counts["size-pack"]) * 1024
    else:
        pinned = json.loads(baseline_file.read_text(encoding="utf-8"))
        if (set(pinned) != {"schema", "revision", "sha256"} or pinned["schema"] != 1 or
                not isinstance(pinned["revision"], str) or len(pinned["revision"]) != 40 or
                not isinstance(pinned["sha256"], list) or
                any(not isinstance(value, str) or len(value) != 64 or
                    any(char not in "0123456789abcdef" for char in value) for value in pinned["sha256"])):
            raise ValueError("invalid pinned media baseline")
        algorithm = "sha1"
        baseline = set(pinned["sha256"])
        baseline_name = pinned["revision"]
        pack_bytes = None
    unique = {}
    records = []
    oversized = []
    for directory in ("results", "library", "goldens"):
        for path in regular_files(root / directory):
            if path.suffix.lower() not in MEDIA:
                continue
            data = path.read_bytes()
            sha256 = hashlib.sha256(data).hexdigest()
            blob = b"blob " + str(len(data)).encode() + b"\0" + data
            oid = hashlib.new(algorithm, blob).hexdigest()
            if sha256 not in unique:
                header_size = 1
                size = len(data) >> 4
                while size:
                    header_size += 1
                    size >>= 7
                unique[sha256] = {"bytes": len(data), "new": (sha256 if baseline_file else oid) not in baseline,
                                  "packed": header_size + len(zlib.compress(data))}
            relative = path.relative_to(root).as_posix()
            records.append({"path": relative, "bytes": len(data), "sha256": sha256})
            if unique[sha256]["new"] and len(data) > LIMITS.get(path.suffix.lower(), float("inf")):
                oversized.append(relative)
    new = [item for item in unique.values() if item["new"]]
    hash_bytes = hashlib.new(algorithm).digest_size
    pack_growth = (12 + hash_bytes + 8 + 1024 + 2 * hash_bytes +
                   sum(item["packed"] + hash_bytes + 8 for item in new)) if new else 0
    site_bytes = sum(path.stat().st_size for path in regular_files(site)) if site is not None else None
    if site is not None and not site.is_dir():
        raise ValueError("site directory does not exist")
    new_unique = sum(item["bytes"] for item in new)
    return {"schema": 1, "files": records, "file_count": len(records),
            "logical_bytes": sum(item["bytes"] for item in records),
            "unique_content_bytes": sum(item["bytes"] for item in unique.values()),
            "unique_content_count": len(unique), "new_unique_bytes": new_unique,
            "baseline": baseline_name, "git_size_pack_bytes": pack_bytes,
            "projected_pack_growth_bytes": pack_growth,
            "projected_pack_bytes": pack_bytes + pack_growth if pack_bytes is not None else None,
            "projection_method": "independent zlib objects plus pack/index framing; no delta compression; estimate, not a git repack measurement",
            "site_bytes": site_bytes, "oversized_files": oversized,
            "new_media_budget_ok": new_unique <= NEW_MEDIA_BYTE_LIMIT,
            "site_budget_ok": site_bytes <= SITE_BYTE_LIMIT if site_bytes is not None else None}


def storage_problems(result):
    if not result["new_media_budget_ok"]:
        yield (f'{result["new_unique_bytes"]} new media bytes since {result["baseline"]} '
               f'exceed the {NEW_MEDIA_BYTE_LIMIT} byte limit')
    if result["site_bytes"] is None:
        yield "site measurement is required"
    elif not result["site_budget_ok"]:
        yield f'{result["site_bytes"]} site bytes exceed the {SITE_BYTE_LIMIT} byte limit'
    for path in result["oversized_files"]:
        yield f'{path} exceeds the {LIMITS[pathlib.Path(path).suffix.lower()]} byte file limit'


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--root", type=pathlib.Path, required=True)
    parser.add_argument("--out", type=pathlib.Path)
    parser.add_argument("--site", type=pathlib.Path)
    parser.add_argument("--baseline", type=pathlib.Path)
    parser.add_argument("--format", choices=("json", "tsv"), default="json")
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    try:
        result = inventory(args.root, args.site, args.baseline)
    except (ValueError, OSError, subprocess.CalledProcessError) as error:
        parser.exit(2, "inventory failed: " + str(error) + "\n")
    if args.format == "json":
        text = json.dumps(result, indent=2, sort_keys=True) + "\n"
    else:
        text = "path\tbytes\tsha256\n" + "".join(
            "{path}\t{bytes}\t{sha256}\n".format(**item) for item in result["files"])
    if args.out:
        args.out.write_text(text, encoding="utf-8")
    else:
        print(text, end="")
    if args.check:
        problems = list(storage_problems(result))
        if problems:
            parser.exit(1, "storage admission failed\n" + "\n".join(problems) + "\n")


if __name__ == "__main__":
    main()
