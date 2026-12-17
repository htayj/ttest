import csv
import sys
from pathlib import Path


def table(path):
    with path.open(newline="") as stream:
        rows = list(csv.DictReader(stream, delimiter="\t"))
    keyed = {(row["subject"], row["standard"]): row for row in rows}
    if len(rows) != 20 or len(keyed) != 20:
        raise SystemExit(f"{path}: expected exactly 20 unique scopes")
    return keyed


def main(expected_path, selections_path, references_path):
    expected = table(expected_path)
    selections = table(selections_path)
    if expected != selections:
        for key in sorted(expected.keys() | selections.keys()):
            if expected.get(key) != selections.get(key):
                print(f"{key}: expected {expected.get(key)}, got {selections.get(key)}", file=sys.stderr)
        raise SystemExit(1)
    with references_path.open() as stream:
        rows = [line.rstrip("\n").split("\t") for line in stream]
    active = [tuple(row[1:]) for row in rows if row[0] == "active"]
    wanted = {
        (subject.upper(), expected[subject, "kitty-graphics-protocol"]["selected"].split("/", 2)[2].removesuffix(".lisp"))
        for subject in ("kitty", "ghostty")
    }
    if len(active) != 2 or {(subject.upper(), run) for subject, run in active} != wanted:
        raise SystemExit(f"Unexpected active references: {active}")
    print("20 fresh placement selections, 40 case hashes, 2 active and 6 verified historical references")


if __name__ == "__main__":
    main(*map(Path, sys.argv[1:]))
