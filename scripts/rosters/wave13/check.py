import collections
import copy
import csv
import hashlib
import os
import re
import sys


def rows(path):
    with open(path, newline="") as handle:
        return list(csv.DictReader(handle, delimiter="\t"))


class Ledger:
    def __init__(self, directory):
        self.directory = directory
        self.plan = rows(os.path.join(directory, "plan.tsv"))
        self.cases = rows(os.path.join(directory, "ledger.tsv"))
        self.gens = rows(os.path.join(directory, "generations.tsv"))
        self.sources = rows(os.path.join(directory, "sources.tsv"))
        self.exclusions = rows(os.path.join(directory, "exclusions.tsv"))


def scope_of(row):
    return (row["subject"], row["standard"], row["cap"])


def uniqueness(ledger):
    problems = []
    seen = {}
    for row in ledger.cases:
        if row["role"] != "root":
            continue
        key = (row["subject"], row["standard"], row["cap"], row["level"], row["case"])
        if key in seen:
            problems.append(f"duplicate root {key} in {seen[key]} and {row['generation']}")
        else:
            seen[key] = row["generation"]
    for row in ledger.cases:
        if (row["role"] == "root" and row["purpose"] == "import" and row["previous_profile"] == "m4-glyph"
                and not row["profile"].startswith("m4-glyph") and row["subject"].startswith("xterm")):
            problems.append(f"glyph-decided card row {row['subject']}/{row['standard']} {row['case']} would be replaced by "
                            f"{row['generation']} ({row['profile']}), which has no glyph observer")
    per_gen = collections.Counter((row["generation"], row["case"]) for row in ledger.cases)
    problems += [f"case scheduled twice in one plan: {key}" for key, count in per_gen.items() if count > 1]
    return problems


def splits(ledger):
    problems = []
    compatible = collections.defaultdict(list)
    for gen in ledger.gens:
        compatible[(gen["purpose"], gen["route"], gen["subject"], gen["standard"], gen["cap"], gen["draft"],
                    gen["profile"], gen["epoch"])].append(gen["generation"])
    for key, names in compatible.items():
        if len(names) > 1:
            problems.append(f"compatible scope split across {names}: {key}")
    scopes = collections.defaultdict(list)
    for gen in ledger.gens:
        if gen["purpose"] == "import":
            scopes[(gen["subject"], gen["standard"], gen["cap"])].append(gen)
    for key, gens in scopes.items():
        if len(gens) > 1:
            profiles = {(g["profile"], g["epoch"]) for g in gens}
            glyph = [g for g in gens if (g["profile"], g["branch"]) == ("m4-glyph", "w13-glyph")]
            glyph_behaviours = {"ls2-invokes-g2-until-shift-in", "ss2-invokes-g2-for-one-character", "decstr-resets-character-sets",
                                "special-graphics-draws-lines", "scs-uk-set-shows-pound"}
            if (len(profiles) < len(gens) or len(gens) != 2 or len(glyph) != 1
                    or {g["profile"] for g in gens} != {"m3-static", "m4-glyph"} or not key[0].startswith("xterm")
                    or any(r["role"] == "root" and r["generation"] == glyph[0]["generation"]
                           and r["behaviour"].rsplit("/", 1)[-1] not in glyph_behaviours for r in ledger.cases)):
                problems.append(f"import scope {key} split without a policy difference: {[g['generation'] for g in gens]}")
    declared = {g["generation"]: g for g in ledger.gens}
    counts = collections.Counter(row["generation"] for row in ledger.cases)
    for name, gen in declared.items():
        if counts[name] != int(gen["roots"]) + int(gen["prerequisites"]):
            problems.append(f"{name} declares {gen['roots']}+{gen['prerequisites']} cases but the ledger has {counts[name]}")
        fields = ("subject", "standard", "purpose", "cap", "level", "observed", "branch", "profile", "input", "draft")
        if any(tuple(r[k] for k in fields) != tuple(gen[k] for k in fields) for r in ledger.cases if r["generation"] == name):
            problems.append(f"{name}: case does not match generation policy, level, purpose or owner")
        for row in ledger.cases:
            if row["generation"] == name and scope_of(row) != scope_of(gen):
                problems.append(f"{name} holds a case from another scope: {row['case']}")
                break
    for name in counts:
        if name not in declared:
            problems.append(f"ledger rows for undeclared generation {name}")
    return problems


def expected_sources(paths):
    wave2, m5b, base, census_path, worktree = paths
    expected = {}

    def add(sid, subject, standard, cap, case, roles):
        expected[sid] = (subject, standard, cap, case, roles)

    for name, file in (("B1", "B1-roster-cases.tsv"), ("B2", "B2-roster-cases.tsv"), ("B3", "B3-roster-cases.tsv"),
                       ("B2p", "B2-post-readmission-cases.tsv")):
        for line, row in enumerate(rows(os.path.join(wave2, file)), start=2):
            roles = {"root"} if row["role"] == "root" else {"root", "prerequisite"}
            add(f"{file}:{line}", row["subject"], row["standard"], row["cap"], row["case"], roles)
    for file in ("L1-roster.tsv", "V1-roster.tsv"):
        for line, row in enumerate(rows(os.path.join(wave2, file)), start=2):
            for index, case in enumerate(row["cases"].split(";"), start=1):
                add(f"{file}:{line}#{index}", row["subject"], row["standard"], row["cap"], case, {"root"})
    for line, row in enumerate(rows(os.path.join(m5b, "f0-f2-plan.tsv")), start=2):
        roles = {"root"} if row["role"] == "selected" else {"root", "prerequisite"}
        add(f"f0-f2-plan.tsv:{line}", "terminal-simulator-vt100", row["run_standard"], "nil", row["case"], roles)
    named = {
        "charset.lisp": ["special-graphics-draws-lines", "scs-uk-set-shows-pound"],
        "scroll.lisp": ["decstbm-homes-cursor", "decstbm-rejects-single-line-region", "decstbm-defaults-to-full-screen",
                        "ind-moves-down-one-line", "ind-stays-on-bottom-margin", "ind-scrolls-only-the-region",
                        "ri-stays-on-top-margin", "ri-scrolls-only-the-region", "index-outside-region-never-scrolls"],
        "sgr.lisp": ["sgr-attributes-combine", "sgr-persists-across-cursor-moves", "erase-leaves-cells-unattributed"],
        "rectangles.lisp": ["deccra-copies-rectangle", "decfra-fills-rectangle", "decera-erases-rectangle",
                            "decsera-skips-protected-cells", "deccara-changes-attributes", "decrara-reverses-attributes",
                            "decsace-selects-rectangle-or-stream"],
        "placement.lisp": ["opaque-rgb-placement"],
    }
    slugs = {slug for group in named.values() for slug in group}
    for row in rows(os.path.join(base, "references.tsv")):
        if row["stale_reason"] == "nil" or row["superseded_by"] != "nil":
            continue
        if row["behaviour"].startswith("osc8-hyperlinks/") and row["subject"] in ("ghostty-vt", "ghostty", "xterm"):
            add(f"freeze-ref:{row['behaviour']}|{row['subject']}|{row['run']}", row["subject"], row["run_standard"],
                row["run_level"], row["behaviour"], {"behaviour"})
        if (row["behaviour"].rsplit("/", 1)[1] in slugs or
                (row["subject"].startswith("xterm") and row["behaviour"].startswith("dec-vt102/printer/"))):
            add(f"Ru-ref:{row['behaviour']}|{row['subject']}|{row['run']}", row["subject"], row["run_standard"],
                row["run_level"], row["behaviour"], {"behaviour"})
    cards = rows(os.path.join(base, "cards.tsv"))
    charset = os.path.join(worktree, "standards/dec-vt100/behaviours/charset.lisp")
    digest = hashlib.sha256(open(charset, "rb").read()).hexdigest()
    runs = {}
    for row in cards:
        if row["behaviour"].endswith("/scs-uk-set-shows-pound"):
            runs[(row["subject"], row["standard"], row["cap"])] = row["run"]
    for (subject, standard, cap), run in runs.items():
        text = open(os.path.join(worktree, run), encoding="utf-8", errors="replace").read()
        if f'"standards/dec-vt100/behaviours/charset.lisp" "{digest}"' not in text:
            add(f"Ru-pound:{subject}/{standard}/{cap}", subject, standard, cap, "dec-vt100/charset/scs-uk-set-shows-pound",
                {"behaviour"})
    for row in cards:
        if row["case"] == "dec-vt100/scroll/decstbm-homes-cursor#origin-mode-set":
            add(f"Ru-decstbm-card:{row['subject']}/{row['standard']}/{row['cap']}", row["subject"], row["standard"],
                row["cap"], "dec-vt100/scroll/decstbm-homes-cursor", {"behaviour"})
    protection = {"decsc-saves-protection-state", "decsed-skips-protected-cells", "decsel-skips-protected-cells",
                  "decsera-skips-protected-cells"}
    b1_printer = {(r["subject"], r["standard"], r["cap"]) for r in rows(os.path.join(wave2, "B1-roster-cases.tsv"))
                  if "/printer/" in r["case"]}
    for row in cards:
        tail = row["behaviour"].rsplit("/", 1)[1]
        if (row["subject"], row["standard"], tail) == ("xterm-220", "dec-vt220", "decstr-resets-character-sets"):
            add("freeze-exemplar:" + row["behaviour"], row["subject"], row["standard"], row["cap"], row["behaviour"], {"behaviour"})
        if row["subject"] == "ghostty-vt" and row["behaviour"] == "dec-vt220/reset/decstr-resets-character-sets":
            add(f"freeze-card:{row['subject']}/{row['standard']}/{row['case']}", row["subject"], row["standard"],
                row["cap"], row["case"], {"root"})
        if row["subject"] == "ghostty-vt" and tail in protection and "/2026-11-19T" in row["run"]:
            add(f"Ru-protection:{row['subject']}/{row['standard']}/{row['behaviour']}", row["subject"], row["standard"],
                row["cap"], row["behaviour"], {"behaviour"})
        if (row["subject"].startswith("xterm") and row["behaviour"].startswith("dec-vt102/printer/")
                and (row["subject"], row["standard"], row["cap"]) not in b1_printer):
            add(f"Ru-printer:{row['subject']}/{row['standard']}/{row['behaviour']}", row["subject"], row["standard"],
                row["cap"], row["behaviour"], {"behaviour"})
    for behaviour in ("dec-vt100/scroll/decstbm-homes-cursor", "dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode",
                      "dec-vt100/charset/scs-uk-set-shows-pound"):
        add(f"Ru-exemplar:{behaviour}", "terminal-simulator-vt100", "dec-vt100", "nil", behaviour + "#demo", {"root"})
    slices = {(r["subject"], r["behaviour"]): r["slice"] for r in rows(census_path)}
    roster = set()
    for file in ("B1-roster.tsv", "B2-roster.tsv", "B3-roster.tsv", "L1-roster.tsv", "V1-roster.tsv"):
        for row in rows(os.path.join(wave2, file)):
            for case in row["cases"].split(";"):
                roster.add((row["subject"], row["standard"], row["cap"], re.sub(r"#.*", "", case)))
    caps = {}
    for row in rows(os.path.join(base, "unobs.out")):
        if not row.get("behaviour"):
            continue
        if row["run"] not in caps:
            text = open(os.path.join(worktree, row["run"]), encoding="utf-8", errors="replace").read(20000)
            match = re.search(r":max-level\s+(\d+)", text)
            caps[row["run"]] = match.group(1) if match else "nil"
        cap = caps[row["run"]]
        slice_ = slices.get((row["subject"], row["behaviour"].replace("/", "-")))
        if (row["subject"], row["standard"], cap, row["behaviour"]) in roster:
            continue
        if slice_ in ("B1", "B2", "B3", "L1", "V1", "P2", "P3", "A1") or (slice_ is None and row["behaviour"].endswith("decstr-resets-character-sets")):
            add(f"census:{row['subject']}/{row['standard']}/{row['effective_level']}/{cap}/{row['behaviour']}",
                row["subject"], row["standard"], cap, row["behaviour"], {"behaviour"})
    sim = "terminal-simulator-vt100"
    f2a = "dec-vt100/cursor/decsc-saves-character-set"
    add("F2a:" + f2a, sim, "dec-vt100", "nil", f2a, {"behaviour"})
    add("F1-pilot:ecma-35", sim, "ecma-35", "nil", "ecma-35 (full draft roster)", {"pilot"})
    add("F3-diagnostic", sim, "dec-vt100", "nil", "five F3 timing cases", {"diagnostic"})
    for subject in ("ghostty-vt", "tmux-in-xterm"):
        add("c11-admission:" + subject, subject, "ecma-48", "nil", "ecma-48/reports/cpr-reply#answered", {"root"})
    return expected


def completeness(ledger, paths):
    problems = []
    expected = expected_sources(paths)
    recorded = {s["source_id"]: s for s in ledger.sources}
    excluded = collections.defaultdict(set)
    for row in ledger.exclusions:
        excluded[row["source_id"]].add(row["exclusion"])
    index = collections.defaultdict(set)
    for row in ledger.cases:
        index[(row["subject"], row["standard"], row["cap"], row["case"])].add(row["role"])
        index[(row["subject"], row["standard"], row["cap"], "behaviour:" + row["behaviour"])].add(row["role"])
    ids = {r["source_id"] for r in ledger.sources}
    if len(ids) != len(ledger.sources) or set(excluded) - ids:
        problems.append("duplicate source id or exclusion with no source row")
    links = collections.defaultdict(set)
    for row in ledger.cases:
        for sid in filter(None, row["sources"].split(";")):
            links[sid].add(row["generation"] + ":" + row["case"])
    if set(links) - ids:
        problems.append("case cites an unknown source row")
    scopes = {r["scope"]: scope_of(r) for r in rows(os.path.join(ledger.directory, "scopes-request.tsv"))}
    selectable = collections.defaultdict(set)
    for r in rows(os.path.join(ledger.directory, "scopes.tsv")):
        selectable[scopes[r["scope"]]].add(r["case"])
    targets = {(row["generation"] + ":" + row["case"]): row for row in ledger.cases}
    hard = {"uncapped-xterm-420-dec-vt100", "G3-eight-bit", "xterm-102-pound-no-match", "level-2-behaviour-on-level-1-card",
            "upstream-blocked-by-real-fail", "upstream-S1-M3", "B4-simulator-route", "f3-diagnostic-only", "no-owner", "F0-legacy-simulator",
            "printer-reference-outside-roster", "not-selectable", "unassigned", "prerequisite-not-needed"}
    for sid, (subject, standard, cap, case, roles) in expected.items():
        if sid not in recorded:
            problems.append(f"source row missing from the ledger: {sid}")
            continue
        source = recorded[sid]
        if scope_of(source) != (subject, standard, cap) or source["case"] != case:
            problems.append(f"{sid} records the wrong scope or case")
        mapped = set(filter(None, source["maps_to"].split(";")))
        if mapped != links[sid] or set(filter(None, source["exclusions"].split(";"))) != excluded[sid]:
            problems.append(f"{sid}: forward and reverse mappings disagree")
        purpose = ("pilot" if "pilot" in roles else "admission" if sid.startswith("c11-admission:") else
                   "comparator" if (subject, standard, cap) == ("xterm-420", "dec-vt100", "nil") else "import")
        for link in mapped:
            row = targets.get(link)
            if (not row or row["purpose"] != purpose or scope_of(row) != (subject, standard, cap)
                    or row["level"] != source["level"] or not (row["role"] in roles and row["case"] == case
                    or "pilot" in roles and row["role"] == "root"
                    or "behaviour" in roles and row["role"] == "root" and (row["behaviour"] == case
                    or case == "dec-vt100/scroll/decstbm-homes-cursor" and row["behaviour"] == case + "-in-origin-mode"))):
                problems.append(f"{sid} maps to wrong target {link}")
        if "pilot" in roles:
            if {link.partition(":")[2] for link in mapped} != selectable[(subject, standard, cap)]:
                problems.append(f"{sid} omits a pilot case or adds a foreign case")
            continue
        if sid.startswith("F2a:") and {link.partition(":")[2] for link in mapped} != {case + "#restores-line-drawing", case + "#restores-ascii"}:
            problems.append(f"{sid}: F2a must cover both historical scored cases")
        if "printer-reference-outside-roster" in excluded[sid] and (not sid.startswith("Ru-ref:dec-vt102/printer/")
                or index.get((subject, standard, cap, "behaviour:" + case))):
            problems.append(f"{sid}: not an out-of-scope printer reference")
        if excluded[sid] & hard:
            if sid.startswith(("B1-", "B2-", "B3-", "L1-", "V1-", "f0-")):
                problems.append(f"{sid}: historical receipt not reproduced at the pin")
            continue
        key = case if "behaviour" not in roles else "behaviour:" + case
        found = index.get((subject, standard, cap, key), set())
        wanted = roles - {"behaviour"} or {"root"}
        if not found & wanted:
            problems.append(f"{sid} maps to no {'/'.join(sorted(wanted))} in {subject}/{standard}/cap {cap}: {case}")
    for sid in recorded:
        if sid not in expected:
            problems.append(f"ledger source not derivable from the inputs: {sid}")
    for s in ledger.sources:
        if not s["maps_to"] and not s["exclusions"]:
            problems.append(f"source with neither a generation nor a named exclusion: {s['source_id']}")
    return problems


def counts(ledger, paths):
    wave2 = paths[0]
    census = {(r["subject"], r["behaviour"]): r["slice"] for r in rows(paths[3])}
    problems = []

    def pairs(file, roles=("root",)):
        result = collections.Counter()
        keys = set()
        for row in rows(os.path.join(wave2, file)):
            if row["role"] in roles:
                key = (row["subject"], row["behaviour"].replace("/", "-"))
                if key not in keys:
                    keys.add(key)
                    result[census.get(key, "-")] += 1
        return result

    b1 = pairs("B1-roster-cases.tsv")
    b1_rows = rows(os.path.join(wave2, "B1-roster-cases.tsv"))
    b1_gens = {(r["subject"], r["standard"], r["level"], r["cap"]) for r in b1_rows}
    checks = [("B1 generations", len(b1_gens), 21), ("B1 cold instances", 2 * len(b1_rows), 2696),
              ("B1 selectable pairs", b1["B1"], 168), ("B1 P2 pairs", b1["P2"], 18), ("B1 P3 pairs", b1["P3"], 10)]
    b2_rows = rows(os.path.join(wave2, "B2-roster-cases.tsv"))
    b2 = pairs("B2-roster-cases.tsv")
    checks += [("B2 distinct pairs", b2["B2"], 32), ("B2 instances", 2 * len(b2_rows), 314)]
    checks += [("B2 original scope pairs", len({(r["subject"], r["standard"], r["behaviour"]) for r in b2_rows
               if r["role"] == "root" and census.get((r["subject"], r["behaviour"].replace("/", "-"))) == "B2"}), 47)]
    b3_rows = rows(os.path.join(wave2, "B3-roster-cases.tsv"))
    b3 = pairs("B3-roster-cases.tsv")
    checks += [("B3 pairs", b3["B3"], 42), ("B3 instances", 2 * len(b3_rows), 364)]
    l1 = rows(os.path.join(wave2, "L1-roster.tsv"))
    l1_scopes = [r for r in l1 if r["expected_pairs"] != "0"]

    link = {(r["subject"], c.split("#")[0]) for r in l1_scopes for c in r["cases"].split(";") if "/cells/" in c}
    grid = {(r["subject"], c.split("#")[0]) for r in l1_scopes for c in r["cases"].split(";") if "/cells/" not in c}
    checks += [("L1 original scopes", len(l1_scopes), 19), ("L1 LINK pairs", len(link), 68), ("L1 GRID pairs", len(grid), 7),
               ("non-L1 ESC Y scopes", len(l1) - len(l1_scopes), 7)]
    v1 = rows(os.path.join(wave2, "V1-roster.tsv"))
    v1_pairs = {(r["subject"], r["cases"].split("#")[0]) for r in v1}
    v1_cases = sum(len(r["cases"].split(";")) for r in v1)
    checks += [("V1 distinct pairs", len(v1_pairs), 17), ("V1 original scopes", len(v1), 18),
               ("V1 case pairs", v1_cases, 36), ("V1 starts", 2 * v1_cases, 72)]
    pound = {s["source_id"] for s in ledger.sources if s["source_id"].startswith("Ru-pound:")}
    pound_subjects = {sid.split(":")[1].split("/")[0] for sid in pound}
    decstbm = {s["source_id"] for s in ledger.sources if s["source_id"].startswith("Ru-decstbm-card:")}
    protection = {s["source_id"] for s in ledger.sources if s["source_id"].startswith("Ru-protection:")}
    checks += [("R-u pound scopes", len(pound), 23), ("R-u pound subjects", len(pound_subjects), 18),
               ("R-u protection rows", len(protection), 14)]
    for label, actual, wanted in checks:
        if actual != wanted:
            problems.append(f"count {label}: {actual}, plan says {wanted}")
    old_cards = [s for s in decstbm]
    wave2_split = {(r["subject"], r["standard"], r["cap"]) for r in rows(os.path.join(wave2, "B1-roster-cases.tsv"))
                   + rows(os.path.join(wave2, "B2-roster-cases.tsv")) + rows(os.path.join(wave2, "B3-roster-cases.tsv"))
                   if r["behaviour"] == "dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode"}
    extra = [sid for sid in old_cards if tuple(sid.split(":", 1)[1].split("/")) not in wave2_split]
    persona = [sid for sid in extra if "-terminal/" in sid]
    if len(extra) - len(persona) != 18:
        problems.append(f"count R-u extra split card scopes: {len(extra) - len(persona)}, plan says 18")
    return problems, len(persona)


def drift(directory, wave2):
    for name in ("B1-roster", "B2-roster", "B3-roster", "B2-post-readmission"):
        by_scope = collections.defaultdict(list)
        for r in rows(os.path.join(wave2, name + "-cases.tsv")):
            by_scope[(scope_of(r), r["level"])].append(r["case"] + ("(prerequisite)" if r["role"] == "prerequisite" else ""))
        summary = rows(os.path.join(wave2, name + ".tsv"))
        if len(summary) != len(by_scope) or any(by_scope[(scope_of(r), r["level"])] != r["cases"].split(";") for r in summary):
            return [f"{name}: generation summary and ordered case receipt disagree"]
    path = os.path.join(directory, "drift-plan.tsv")
    if not os.path.exists(path):
        return ["drift-plan.tsv is missing: the wave-2 rosters were not re-resolved on this pin"]
    planned = collections.defaultdict(list)
    for row in rows(path):
        planned[row["generation"]].append((row["case"], row["role"]))
    recorded = []
    for name in ("B1", "B2", "B3"):
        groups = {}
        for row in rows(os.path.join(wave2, f"{name}-roster-cases.tsv")):
            groups.setdefault((row["subject"], row["standard"], row["level"], row["cap"]), []).append((row["case"], row["role"]))
        recorded += list(groups.values())
    for file in ("B2-post-readmission.tsv", "L1-roster.tsv", "V1-roster.tsv"):
        for row in rows(os.path.join(wave2, file)):
            recorded.append([(c.replace("(prerequisite)", ""), "prerequisite" if c.endswith("(prerequisite)") else "root")
                             for c in row["cases"].split(";")])
    names = sorted(planned)
    if len(names) != len(recorded):
        return [f"drift: {len(names)} re-resolved generations for {len(recorded)} recorded ones"]
    return [f"drift: {name} no longer resolves to its recorded ordered case list"
            for name, cases in zip(names, recorded) if planned[name] != cases]


def check(ledger, paths):
    problems = uniqueness(ledger) + splits(ledger) + completeness(ledger, paths)
    fields = ("generation", "ordinal", "case", "behaviour", "role")
    def projection(table):
        return [tuple(r[k] for k in fields) for r in table]
    if projection(ledger.plan) != projection(ledger.cases) or any(r["role"] == "error" for r in ledger.plan):
        problems.append("ordered resolver plans do not match the ledger")
    base = paths[2]
    input_policy = {(r["subject"], r["render_profile"]): r["input_policy"] for r in rows(os.path.join(paths[1], "e0-policy-inventory.tsv"))}
    for g in ledger.gens:
        if input_policy.get((g["subject"], g["profile"].split("/")[0])) != g["input"]:
            problems.append(f"{g['generation']}: missing or incorrect receipt input policy")
    exemplars = {(r["behaviour"], r["override_in"]): " ".join(r[k] for k in ("system", "standard", "run", "test"))
                 for r in rows(os.path.join(base, "exemplars.tsv"))}
    scopes = {r["scope"]: scope_of(r) for r in rows(os.path.join(ledger.directory, "scopes-request.tsv"))}
    resolved = {(scopes[r["scope"]], r["case"]): r for r in rows(os.path.join(ledger.directory, "scopes.tsv"))}
    if any(r["case"] == "ERROR" for r in resolved.values()):
        problems.append("unresolved scope cannot authorize an exclusion")
    for r in ledger.cases:
        selector = resolved.get((scope_of(r), r["case"]))
        if not selector or r["exemplar"] != exemplars.get((r["behaviour"], selector["override_in"]), "-"):
            problems.append(f"{r['generation']} {r['case']}: wrong library exemplar")
    count_problems, _ = counts(ledger, paths)
    return problems + count_problems


def planted(ledger):
    duplicate = copy.deepcopy(ledger)
    victim = next(r for r in duplicate.cases if r["role"] == "root" and r["purpose"] == "import")
    clone = dict(victim, generation="planted/01", branch="w13-planted", purpose="comparator", profile="m4-glyph")
    duplicate.cases.append(clone)
    duplicate.gens.append(dict(next(g for g in duplicate.gens if g["generation"] == victim["generation"]),
                               generation="planted/01", branch="w13-planted", purpose="comparator", profile="m4-glyph",
                               roots="1", prerequisites="0"))
    split = copy.deepcopy(ledger)
    gen = next(g for g in split.gens if g["purpose"] == "import" and int(g["roots"]) >= 4 and int(g["prerequisites"]) == 0)
    moved = [r for r in split.cases if r["generation"] == gen["generation"]][-2:]
    for row in moved:
        row["generation"] = "planted/02"
        row["branch"] = "w13-planted"
    gen["roots"] = str(int(gen["roots"]) - 2)
    split.gens.append(dict(gen, generation="planted/02", branch="w13-planted", roots="2", prerequisites="0"))
    dropped = copy.deepcopy(ledger)
    source = next(s for s in dropped.sources if s["source_id"].startswith("L1-roster.tsv:"))
    subject, standard, cap, case = source["subject"], source["standard"], source["cap"], source["case"]
    dropped.cases = [r for r in dropped.cases
                     if not (r["subject"], r["standard"], r["cap"], r["case"]) == (subject, standard, cap, case)]
    for g in dropped.gens:
        g["roots"] = str(sum(1 for r in dropped.cases if r["generation"] == g["generation"] and r["role"] == "root"))
    misrouted = copy.deepcopy(ledger)
    misrouted.sources[0]["maps_to"] = "invented/01:absent"
    wrong_input = copy.deepcopy(ledger)
    wrong_input.gens[0]["input"] = wrong_input.gens[0]["route"]
    wrong_exemplar = copy.deepcopy(ledger)
    next(r for r in wrong_exemplar.cases if r["exemplar"] != "-")["exemplar"] = "-"
    return {"route instead of input policy": wrong_input,
            "lost current exemplar": wrong_exemplar,
            "source pointing at a nonexistent generation": misrouted,
            "duplicate case under another owner, profile and purpose": duplicate,
            "compatible scope split into two generations": split,
            "source row whose only case was removed": dropped}


def main():
    directory, *paths = sys.argv[1:]
    ledger = Ledger(directory)
    problems = check(ledger, paths) + drift(directory, paths[0])
    for problem in problems:
        print("FAIL", problem)
    _, persona = counts(ledger, paths)
    print(f"ledger: {len(ledger.sources)} source rows, {len(ledger.gens)} generations, {len(ledger.cases)} case rows, "
          f"{len(ledger.exclusions)} exclusion records, {persona} persona split card scope(s)")
    failures = 0
    for label, mutant in planted(ledger).items():
        found = check(mutant, paths)
        if label.startswith("duplicate case"):
            found = [f for f in found if f.startswith("duplicate root")]
        if label.startswith("compatible scope"):
            found = [f for f in found if f.startswith("compatible scope split")]
        status = "rejected" if found else "ACCEPTED"
        failures += 0 if found else 1
        print(f"planted {label}: {status}" + (f" ({found[0]})" if found else ""))
    print("OK" if not problems and not failures else "NOT OK")
    sys.exit(1 if problems or failures else 0)


if __name__ == "__main__":
    main()
