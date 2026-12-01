import collections
import csv
import os
import re
import sys

LOCK_ORDER = ["f1", "f3", "b1x", "v1", "c11", "tmux", "gvt", "st", "gui", "xterm", "glyph", "f2"]
GPU = {"alacritty", "foot", "ghostty", "kitty", "wezterm", "wezterm-kitty-keyboard", "rio", "contour", "common-term"}
SIM = "terminal-simulator-vt100"
GVT = "ghostty-vt"
TMUX = "tmux-in-xterm"
RU_BEHAVIOURS = {
    "charset": ["dec-vt100/charset/special-graphics-draws-lines", "dec-vt100/charset/scs-uk-set-shows-pound"],
    "scroll": ["dec-vt100/scroll/decstbm-homes-cursor", "dec-vt100/scroll/decstbm-rejects-single-line-region",
               "dec-vt100/scroll/decstbm-defaults-to-full-screen", "dec-vt100/scroll/ind-moves-down-one-line",
               "dec-vt100/scroll/ind-stays-on-bottom-margin", "dec-vt100/scroll/ind-scrolls-only-the-region",
               "dec-vt100/scroll/ri-stays-on-top-margin", "dec-vt100/scroll/ri-scrolls-only-the-region",
               "dec-vt100/scroll/index-outside-region-never-scrolls"],
    "c1": ["dec-vt100/sgr/sgr-attributes-combine", "dec-vt100/sgr/sgr-persists-across-cursor-moves",
           "dec-vt100/sgr/erase-leaves-cells-unattributed", "dec-vt420/rectangles/deccra-copies-rectangle",
           "dec-vt420/rectangles/decfra-fills-rectangle", "dec-vt420/rectangles/decera-erases-rectangle",
           "dec-vt420/rectangles/decsera-skips-protected-cells", "dec-vt420/rectangles/deccara-changes-attributes",
           "dec-vt420/rectangles/decrara-reverses-attributes", "dec-vt420/rectangles/decsace-selects-rectangle-or-stream"],
    "v1": ["kitty-graphics-protocol/graphics/opaque-rgb-placement"],
}
POUND = "dec-vt100/charset/scs-uk-set-shows-pound"
DECSTBM = "dec-vt100/scroll/decstbm-homes-cursor"
DECSTBM_ORIGIN = "dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode"
PROTECTION = ["dec-vt220/erase/decsc-saves-protection-state", "dec-vt220/erase/decsed-skips-protected-cells",
              "dec-vt220/erase/decsel-skips-protected-cells", "dec-vt420/rectangles/decsera-skips-protected-cells"]
PRINTERS = ["dec-vt102/printer/mc-zero-prints-screen", "dec-vt102/printer/mc-five-routes-to-printer",
            "dec-vt102/printer/mc-four-resumes-display", "dec-vt102/printer/decpex-selects-print-extent",
            "dec-vt102/printer/decpff-controls-form-feed"]
LS2SS2 = ["ecma-35/invocation/ls2-invokes-g2-until-shift-in", "ecma-35/invocation/ss2-invokes-g2-for-one-character"]
DECSTR = "dec-vt220/reset/decstr-resets-character-sets"
F2A = "dec-vt100/cursor/decsc-saves-character-set"
B1_OSC8 = {"xterm-102", "xterm-220", "xterm-220-8bit", "xterm-220-udk", "xterm-320"}
CPR = "ecma-48/reports/cpr-reply#answered"


def read_tsv(path):
    with open(path, newline="") as handle:
        return list(csv.DictReader(handle, delimiter="\t"))


def write_tsv(path, header, rows):
    with open(path, "w", newline="") as handle:
        handle.write("\t".join(header) + "\n")
        for row in rows:
            handle.write("\t".join(str(row.get(key, "")) for key in header) + "\n")


class Inputs:
    def __init__(self, args):
        self.worktree, self.wave2, self.m5b, self.census, self.base, self.out = args
        self.cards = read_tsv(os.path.join(self.base, "cards.tsv"))
        self.refs = read_tsv(os.path.join(self.base, "references.tsv"))
        self.exemplars = read_tsv(os.path.join(self.base, "exemplars.tsv"))
        self.unobs = [row for row in read_tsv(os.path.join(self.base, "unobs.out")) if row.get("behaviour")]
        self.census_rows = read_tsv(self.census)
        self.input_policies = {(r["subject"], r["render_profile"]): r["input_policy"]
                               for r in read_tsv(os.path.join(self.m5b, "e0-policy-inventory.tsv"))}
        self.observed = collections.defaultdict(set)
        for r in self.refs:
            self.observed[(r["subject"], r["run_standard"], r["run_level"])].add(r["observed"])
        for r in self.cards:
            self.observed[(r["subject"], r["standard"], r["cap"])].add(r["observed"])
        self.caps = {}
        self.card_rows = collections.defaultdict(list)
        for row in self.cards:
            self.card_rows[(row["subject"], row["standard"], row["behaviour"])].append(row)

    def cap_of(self, run):
        if run not in self.caps:
            text = open(os.path.join(self.worktree, run), encoding="utf-8", errors="replace").read(20000)
            match = re.search(r":max-level\s+(\S+)", text)
            self.caps[run] = match.group(1).rstrip(")").lower() if match else "nil"
        return self.caps[run]

    def card(self, subject, standard, behaviour):
        rows = self.card_rows.get((subject, standard, behaviour))
        if not rows:
            return None
        return rows[0]

def route_of(subject):
    if subject == GVT:
        return "legacy-library"
    if subject == TMUX:
        return "legacy-multiplexer"
    if subject == SIM:
        return "e2e-vt100"
    return "e2e"


def adapter_of(subject):
    if subject.startswith("xterm"):
        return "xterm"
    if subject == SIM:
        return "vt100"
    if subject == "wezterm-kitty-keyboard":
        return "wezterm"
    return subject


def profile_for(owner, subject, standard):
    if subject == GVT:
        return "library"
    if subject == TMUX:
        return "multiplexer"
    if subject == SIM or owner == "glyph":
        return "m4-glyph"
    if subject == "kitty" and standard == "osc8-hyperlinks":
        return "m3-static/osc8-socket-only"
    return "m3-static"


class Claim:
    def __init__(self, source, owner, purpose, subject, standard, level, cap, use, roots=None, behaviours=None,
                 profile=None, note=""):
        self.source = source
        self.owner = owner
        self.purpose = purpose
        self.subject = subject
        self.standard = standard
        self.level = level
        self.cap = cap
        self.use = use
        self.roots = list(roots or [])
        self.behaviours = list(behaviours or [])
        self.profile = profile or profile_for(owner, subject, standard)
        self.note = note

    def scope(self):
        epoch = "freeze+a1b-code" if self.owner == "glyph" else ("freeze+f1" if self.owner in ("f2", "f3", "f1") else "freeze")
        if self.purpose == "pilot":
            epoch = "pre-freeze"
        if self.purpose == "admission":
            epoch = "c11-pin"
        return (self.purpose, route_of(self.subject), self.subject, self.standard, self.cap, "t", self.profile, epoch)


def source_rows_and_claims(inp):
    sources, claims, exclusions = [], [], []

    def source(sid, kind, subject, standard, level, cap, case, detail=""):
        sources.append({"source_id": sid, "kind": kind, "subject": subject, "standard": standard, "level": level,
                        "cap": cap, "case": case, "detail": detail})
        return sid

    def exclude(sid, name, reason):
        exclusions.append({"source_id": sid, "exclusion": name, "reason": reason})

    def wave2_owner(name, subject, standard, level, cap):
        if name == "B1":
            if subject == "xterm-420" and standard == "dec-vt100":
                return ("b1x", "import") if cap == "1" else ("b1x", "comparator")
            return ("xterm", "import")
        if name in ("B2", "B2-post-readmission"):
            return ("tmux", "import")
        if name == "B3":
            return ("st", "import")
        if name == "V1":
            return ("v1", "import")
        if name == "L1":
            if subject == GVT:
                return ("gvt", "import")
            if subject in ("st", "urxvt"):
                return ("st", "import")
            if subject in B1_OSC8:
                return ("xterm", "import")
            return ("gui", "import")
        raise ValueError(name)

    for name in ("B1", "B2", "B3", "B2-post-readmission"):
        path = os.path.join(inp.wave2, f"{name}-cases.tsv" if name == "B2-post-readmission" else f"{name}-roster-cases.tsv")
        for number, row in enumerate(read_tsv(path), start=2):
            sid = source(f"{os.path.basename(path)}:{number}", f"wave2-{row['role']}", row["subject"], row["standard"],
                         row["level"], row["cap"], row["case"])
            owner, purpose = wave2_owner(name, row["subject"], row["standard"], row["level"], row["cap"])
            if row["role"] == "root":
                use = "comparator only: sealed, never imported" if purpose == "comparator" else f"{name} census root"
                claims.append(Claim(sid, owner, purpose, row["subject"], row["standard"], row["level"], row["cap"],
                                    use, roots=[row["case"]]))
            else:
                claims.append(Claim(sid, owner, purpose, row["subject"], row["standard"], row["level"], row["cap"],
                                    "prerequisite", roots=[], note="expect-prerequisite:" + row["case"]))
    for name in ("L1", "V1"):
        path = os.path.join(inp.wave2, f"{name}-roster.tsv")
        for number, row in enumerate(read_tsv(path), start=2):
            owner, purpose = wave2_owner(name, row["subject"], row["standard"], row["level"], row["cap"])
            for index, case in enumerate(row["cases"].split(";"), start=1):
                sid = source(f"{name}-roster.tsv:{number}#{index}", "wave2-root", row["subject"], row["standard"],
                             row["level"], row["cap"], case)
                use = f"{name} census root" if row["expected_pairs"] != "0" else f"{name} scope without census pair"
                if name == "L1" and row["subject"] == GVT:
                    use = "ESC Y delivery proof for S1 (escy)"
                claims.append(Claim(sid, owner, purpose, row["subject"], row["standard"], row["level"], row["cap"],
                                    use, roots=[case]))

    stale = [r for r in inp.refs if r["stale_reason"] != "nil" and r["superseded_by"] == "nil"]
    ru_all = {b for group in RU_BEHAVIOURS.values() for b in group}
    for r in stale:
        if r["behaviour"].startswith("osc8-hyperlinks/") and r["subject"] in (GVT, "ghostty", "xterm"):
            sid = source(f"freeze-ref:{r['behaviour']}|{r['subject']}|{r['run']}", "freeze-OSC8-reference",
                         r["subject"], r["run_standard"], r["effective"], r["run_level"], r["behaviour"], r["run"])
            owner = "gvt" if r["subject"] == GVT else "gui"
            claims.append(Claim(sid, owner, "import", r["subject"], r["run_standard"], r["effective"], r["run_level"],
                                "OSC 8 reference candidate for " + r["run"], roots=r["cases"].split(";")))
            if r["draft"] == "unrecorded":
                exclude(sid, "residual-old-key", "draft scope unrecorded; fresh entry only, no supersession")
    for r in stale:
        if r["behaviour"] in PRINTERS and r["subject"].startswith("xterm"):
            sid = source(f"Ru-ref:{r['behaviour']}|{r['subject']}|{r['run']}", "Ru-printer-reference", r["subject"],
                         r["run_standard"], r["effective"], r["run_level"], r["behaviour"], r["stale_reason"])
            if not any((c.subject, c.standard, c.cap, c.purpose) == (r["subject"], r["run_standard"], r["run_level"], "import")
                       and set(r["cases"].split(";")) & set(c.roots) for c in claims):
                exclude(sid, "printer-reference-outside-roster", "FV: re-audit sidecar wording; no matching printer roots at the old cap. Keep this key open; do not import another scope.")
                continue
            claims.append(Claim(sid, "xterm", "import", r["subject"], r["run_standard"], r["effective"], r["run_level"],
                                "printer reference re-audit", roots=r["cases"].split(";")))
            continue
        if r["behaviour"] not in ru_all:
            continue
        group = next(g for g, items in RU_BEHAVIOURS.items() if r["behaviour"] in items)
        sid = source(f"Ru-ref:{r['behaviour']}|{r['subject']}|{r['run']}", f"Ru-reference-{group}", r["subject"],
                     r["run_standard"], r["effective"], r["run_level"], r["behaviour"], r["stale_reason"])
        cap = r["run_level"]
        subject, standard = r["subject"], r["run_standard"]
        residuals = []
        if r["draft"] not in ("t", "nil"):
            residuals.append("draft scope unrecorded: no supersession link is lawful; fresh entry beside, old key stays open")
        cases = r["cases"].split(";") if r["cases"] not in ("nil", "") else []
        if subject == "xterm-420" and standard == "dec-vt100" and cap == "nil":
            exclude(sid, "uncapped-xterm-420-dec-vt100",
                    "only the b1x private comparator runs this scope; importing it would add an unrequested level-4 scope "
                    "to the capped card; old key stays open")
            continue
        if subject in ("kitty", "ghostty") and standard == "kitty-graphics-protocol":
            owner = "v1"
        elif subject == GVT:
            owner = "gvt"
        elif subject == SIM:
            owner = "f2"
            if r["draft"] not in ("t", "nil") and r["behaviour"] not in RU_BEHAVIOURS["charset"] + [DECSTBM]:
                exclude(sid, "F0-legacy-simulator",
                        "one of F0's legacy simulator references without a recorded draft scope; F2 runs F0's list plus the "
                        "simulator items R-u names (charset references, split card, exemplars); no link to the 135; old key stays open")
                continue
        elif subject.startswith("xterm") and r["behaviour"] in RU_BEHAVIOURS["charset"] and subject != "xterm-220-8bit":
            owner = "glyph"
        elif subject == "xterm-420" and standard == "dec-vt100" and cap == "1":
            owner = "b1x"
        elif subject == "xterm-102" and r["profile"] == "m4-glyph":
            owner = "glyph"
        elif subject.startswith("xterm"):
            owner = "xterm"
        else:
            exclude(sid, "no-owner", "no wave-13 step owns this subject")
            continue
        behaviours = [r["behaviour"]]
        if r["behaviour"] == DECSTBM:
            behaviours.append(DECSTBM_ORIGIN)
            if any(c.endswith("#origin-mode-set") for c in cases):
                residuals.append("case #origin-mode-set moved to " + DECSTBM_ORIGIN +
                                 ": no replacement can cover the old case list; old key stays open")
        level = r["effective"]
        note = "; ".join(residuals)
        claims.append(Claim(sid, owner, "import", subject, standard, level, cap,
                            f"reference candidate for {r['subject']} {r['run']}", behaviours=behaviours,
                            note=note + (";" if note else "") + "ref-cases:" + ",".join(cases)))
        if residuals:
            exclusions.append({"source_id": sid, "exclusion": "residual-old-key", "reason": note})

    pound_scopes = sorted({(r["subject"], r["standard"], r["cap"], r["level"], r["run"]) for r in inp.cards
                           if r["behaviour"] == POUND})
    for subject, standard, cap, level, run in pound_scopes:
        text = open(os.path.join(inp.worktree, run), encoding="utf-8", errors="replace").read(400000)
        match = re.search(r'"standards/dec-vt100/behaviours/charset\.lisp"\s+"([0-9a-f]{64})"', text)
        pin = match.group(1) if match else None
        import hashlib
        current = hashlib.sha256(open(os.path.join(inp.worktree, "standards/dec-vt100/behaviours/charset.lisp"), "rb").read()).hexdigest()
        if pin == current:
            continue
        sid = source(f"Ru-pound:{subject}/{standard}/{cap}", "Ru-pound-demo", subject, standard, level, cap, POUND,
                     f"selected {run} predates the current pound demo text")
        if subject in GPU:
            owner = "gui"
        elif subject == GVT:
            owner = "gvt"
        elif subject in ("st", "urxvt"):
            owner = "st"
        elif subject == TMUX:
            owner = "tmux"
        elif subject == SIM:
            owner = "f2"
        elif subject == "xterm-220-8bit":
            owner = "xterm"
        elif subject.startswith("xterm"):
            owner = "glyph"
        else:
            exclude(sid, "no-owner", "no wave-13 step owns this subject")
            continue
        profile = "m4-glyph" if subject in GPU or owner == "glyph" else None
        note = "G2: pane text never votes on glyphs" if subject == TMUX else ""
        claims.append(Claim(sid, owner, "import", subject, standard, level, cap, "pound demo picture refresh",
                            behaviours=[POUND], profile=profile, note=note))
    old_decstbm = sorted({(r["subject"], r["standard"], r["cap"], r["level"]) for r in inp.cards
                          if r["behaviour"] == DECSTBM and r["case"].endswith("#origin-mode-set")})
    wave2_scopes = set()
    for name in ("B1", "B2", "B3"):
        for row in read_tsv(os.path.join(inp.wave2, f"{name}-roster.tsv")):
            if DECSTBM_ORIGIN in row["cases"]:
                wave2_scopes.add((row["subject"], row["standard"], row["cap"]))
    for subject, standard, cap, level in old_decstbm:
        sid = source(f"Ru-decstbm-card:{subject}/{standard}/{cap}", "Ru-split-card", subject, standard, level, cap,
                     DECSTBM, "card shows the old three-case result")
        if (subject, standard, cap) in wave2_scopes:
            claims.append(Claim(sid, {"tmux-in-xterm": "tmux", "st": "st", "urxvt": "st"}.get(subject, "xterm"),
                                "import", subject, standard, level, cap, "split card refresh",
                                behaviours=[DECSTBM, DECSTBM_ORIGIN]))
            continue
        if subject == GVT:
            owner = "gvt"
        elif subject == SIM:
            owner = "f2"
        elif subject == "xterm-420" and standard == "dec-vt100" and cap == "1":
            owner = "b1x"
        else:
            owner = "xterm"
        kind = "persona addition" if standard.endswith("-terminal") else "split card refresh"
        claims.append(Claim(sid, owner, "import", subject, standard, level, cap, kind,
                            behaviours=[DECSTBM, DECSTBM_ORIGIN]))
    for behaviour in (DECSTBM, DECSTBM_ORIGIN):
        sid = source(f"Ru-exemplar:{behaviour}", "Ru-simulator-exemplar", SIM, "dec-vt100", "1", "nil",
                     behaviour + "#demo", "library exemplar from the genuine VT100 firmware")
        claims.append(Claim(sid, "f2", "import", SIM, "dec-vt100", "1", "nil", "exemplar candidate",
                            roots=[behaviour + "#demo"]))
    sid = source("Ru-exemplar:" + POUND, "Ru-simulator-exemplar", SIM, "dec-vt100", "1", "nil", POUND + "#demo",
                 "library exemplar shows the old pound demo")
    claims.append(Claim(sid, "f2", "import", SIM, "dec-vt100", "1", "nil", "exemplar candidate", roots=[POUND + "#demo"]))
    for (subject, standard, behaviour), rows in sorted(inp.card_rows.items()):
        if (subject, standard, behaviour) == ("xterm-220", "dec-vt220", DECSTR):
            sid = source("freeze-exemplar:" + DECSTR, "freeze-DECSTR-exemplar", subject, standard, rows[0]["level"],
                         rows[0]["cap"], behaviour, "declared xterm stand-in; current selection has no demo")
            claims.append(Claim(sid, "glyph", "import", subject, standard, rows[0]["level"], rows[0]["cap"],
                                "DECSTR stand-in exemplar candidate", behaviours=[behaviour]))
        if subject == GVT and behaviour == DECSTR:
            for row in rows:
                sid = source(f"freeze-card:{subject}/{standard}/{row['case']}", "freeze-DECSTR-card", subject, standard,
                             row["level"], row["cap"], row["case"], f"selected {row['run']} used the old demo")
                claims.append(Claim(sid, "gvt", "import", subject, standard, row["level"], row["cap"],
                                    "refresh the selected DECSTR cases together", roots=[row["case"]]))
        if subject == GVT and behaviour in PROTECTION and "2026-11-19" in rows[0]["run"]:
            sid = source(f"Ru-protection:{subject}/{standard}/{behaviour}", "Ru-protection", subject, standard,
                         rows[0]["level"], rows[0]["cap"], behaviour, f"selected {rows[0]['run']} skipped attributes")
            claims.append(Claim(sid, "gvt", "import", subject, standard, rows[0]["level"], rows[0]["cap"],
                                "protection card refresh", behaviours=[behaviour]))
    b1_printer_scopes = set()
    for row in read_tsv(os.path.join(inp.wave2, "B1-roster.tsv")):
        if "dec-vt102/printer/" in row["cases"]:
            b1_printer_scopes.add((row["subject"], row["standard"], row["cap"]))
    for (subject, standard, behaviour), rows in sorted(inp.card_rows.items()):
        if subject.startswith("xterm") and behaviour in PRINTERS:
            cap = rows[0]["cap"]
            if (subject, standard, cap) in b1_printer_scopes:
                continue
            sid = source(f"Ru-printer:{subject}/{standard}/{behaviour}", "Ru-printer-legacy", subject, standard,
                         rows[0]["level"], cap, behaviour, f"selected {rows[0]['run']} predates the print route")
            claims.append(Claim(sid, "xterm", "import", subject, standard, rows[0]["level"], cap,
                                "printer evidence refresh", behaviours=[behaviour]))

    census_slice = {(r["subject"], r["behaviour"]): r["slice"] for r in inp.census_rows}
    wave2_keys = set()
    for name in ("B1", "B2", "B3", "L1", "V1"):
        for row in read_tsv(os.path.join(inp.wave2, f"{name}-roster.tsv")):
            for case in row["cases"].split(";"):
                wave2_keys.add((row["subject"], row["standard"], row["level"], row["cap"], case.split("#")[0].split("(")[0]))
    seen = set()
    for row in inp.unobs:
        cap = inp.cap_of(row["run"])
        key = (row["subject"], row["standard"], row["effective_level"], cap, row["behaviour"])
        if key in seen:
            continue
        seen.add(key)
        slice_ = census_slice.get((row["subject"], row["behaviour"].replace("/", "-")), "NEW")
        if key in wave2_keys:
            continue
        subject, standard, level, _, behaviour = key
        in_scope = slice_ in ("B1", "B2", "B3", "L1", "V1", "P2", "P3", "A1") or (slice_ == "NEW" and behaviour == DECSTR)
        if not in_scope:
            continue
        sid = source(f"census:{subject}/{standard}/{level}/{cap}/{behaviour}", f"census-{slice_}", subject, standard,
                     level, cap, behaviour, f"{row['class']} {row['reason']} {row['detail']}")
        if behaviour in LS2SS2:
            claims.append(Claim(sid, "glyph", "import", subject, standard, level, cap, "A1b LS2/SS2 control drawing",
                                behaviours=[behaviour]))
        elif behaviour == DECSTR and subject != "xterm-220-8bit":
            claims.append(Claim(sid, "glyph", "import", subject, standard, level, cap,
                                "DECSTR two-snapshot demo (A1b design)", behaviours=[behaviour]))
        elif behaviour == DECSTR:
            exclude(sid, "G3-eight-bit", "upstream is an ecma-35 glyph row on the eight-bit fixture; no eight-bit controls (G3)")
        elif behaviour == POUND and subject == "xterm-102":
            exclude(sid, "xterm-102-pound-no-match",
                    "fresh A1 pair at the current pin; hollow box matches neither reading; a terminal finding A1b cannot change")
        elif behaviour == "kitty-graphics-protocol/graphics/opaque-rgb-placement":
            claims.append(Claim(sid, "v1", "import", subject, standard, level, cap, "persona addition (V1)",
                                behaviours=[behaviour]))
        elif behaviour == "ecma-48/sgr/sgr-cancel-codes-clear-one-rendition" and subject == "xterm-102":
            exclude(sid, "level-2-behaviour-on-level-1-card",
                    "no roster can select a Level 2 behaviour at Level 1; needs a card decision, not a run (B1 review)")
        elif behaviour == "dec-vt100/cursor/decsc-saves-origin-mode":
            exclude(sid, "upstream-blocked-by-real-fail",
                    "upstream cup-honours-origin-mode is itself blocked by the measured CPR-under-origin-mode fail (B2/B3 reviews)")
        elif subject == GVT and "decscl" in behaviour:
            exclude(sid, "upstream-S1-M3",
                    "upstream decrqss-reports-conformance-level is outside the level-2 library claim (S1/M3); rerun changes nothing")
        elif subject == SIM:
            exclude(sid, "B4-simulator-route", "upstream needs the B4 screen-memory route, not in wave 13")
        else:
            exclude(sid, "unassigned", "no wave-13 rule")

    for number, row in enumerate(read_tsv(os.path.join(inp.m5b, "f0-f2-plan.tsv")), start=2):
        sid = source(f"f0-f2-plan.tsv:{number}", f"F2-{row['role']}", SIM, row["run_standard"], "1", "nil", row["case"])
        if row["role"] == "selected":
            claims.append(Claim(sid, "f2", "import", SIM, row["run_standard"], "1", "nil", "F0 label restoration (recompute after freeze)",
                                roots=[row["case"]]))
        else:
            claims.append(Claim(sid, "f2", "import", SIM, row["run_standard"], "1", "nil", "prerequisite",
                                note="expect-prerequisite:" + row["case"]))
    sid = source("F2a:" + F2A, "F2a", SIM, "dec-vt100", "1", "nil", F2A, "the one linkable stale glyph pair; report separately")
    claims.append(Claim(sid, "f2", "import", SIM, "dec-vt100", "1", "nil", "F2a supersession candidate (reported separately)",
                        roots=[F2A + "#restores-line-drawing", F2A + "#restores-ascii"]))
    sid = source("F1-pilot:ecma-35", "F1-pilot", SIM, "ecma-35", "1", "nil", "ecma-35 (full draft roster)")
    claims.append(Claim(sid, "f1", "pilot", SIM, "ecma-35", "1", "nil", "pilot: two roles, never imported", behaviours=["*"]))
    sid = source("F3-diagnostic", "F3-diagnostic", SIM, "dec-vt100", "1", "nil", "five F3 timing cases",
                 "measured on 33ef10179; two sealed diagnostic roles only")
    exclude(sid, "f3-diagnostic-only", "measurement complete; no production import or RIS vote")
    for subject in (GVT, TMUX):
        sid = source(f"c11-admission:{subject}", "C11-admission", subject, "ecma-48", "2" if subject == GVT else "1",
                     "nil", CPR, "E1 template C, two separate leases; only for permitted digest-only drift")
        claims.append(Claim(sid, "c11", "admission", subject, "ecma-48", "2" if subject == GVT else "1", "nil",
                            "conditional admission (two single-role leases)", roots=[CPR]))
    return sources, claims, exclusions


def scopes_request(inp, claims):
    scopes = {}
    for claim in claims:
        key = (claim.subject, claim.standard, claim.cap)
        scopes.setdefault(key, f"S{len(scopes) + 1:03d}")
    rows = [{"scope": sid, "subject": k[0], "standard": k[1], "cap": k[2], "draft": "t"} for k, sid in scopes.items()]
    write_tsv(os.path.join(inp.out, "scopes-request.tsv"), ["scope", "subject", "standard", "cap", "draft"], rows)
    return scopes


def load_scopes(inp):
    request = read_tsv(os.path.join(inp.out, "scopes-request.tsv"))
    names = {r["scope"]: (r["subject"], r["standard"], r["cap"]) for r in request}
    table = collections.defaultdict(list)
    for row in read_tsv(os.path.join(inp.out, "scopes.tsv")):
        table[names[row["scope"]]].append(row)
    return table


def generations(inp, claims, scope_cases, exclusions):
    gens = collections.OrderedDict()
    for claim in claims:
        cases = scope_cases.get((claim.subject, claim.standard, claim.cap), [])
        available = {row["case"] for row in cases if row["case"] != "ERROR"}
        roots = []
        for case in claim.roots:
            if case in available:
                roots.append(case)
            else:
                exclusions.append({"source_id": claim.source, "exclusion": "not-selectable",
                                   "reason": f"{case} is not selectable in {claim.subject}/{claim.standard}/cap {claim.cap} on this pin"})
        for behaviour in claim.behaviours:
            found = [row["case"] for row in cases if row["case"] != "ERROR" and (behaviour == "*" or row["behaviour"] == behaviour)]
            if not found:
                exclusions.append({"source_id": claim.source, "exclusion": "not-selectable",
                                   "reason": f"{behaviour} is not selectable in {claim.subject}/{claim.standard}/cap {claim.cap} on this pin"})
            roots.extend(found)
        claim.resolved = roots
        key = (claim.owner,) + claim.scope()
        gens.setdefault(key, []).append(claim)
    return gens


def wave2_generations(wave2):
    result = []
    for name in ("B1", "B2", "B3"):
        groups = collections.OrderedDict()
        for row in read_tsv(os.path.join(wave2, f"{name}-roster-cases.tsv")):
            groups.setdefault((row["subject"], row["standard"], row["level"], row["cap"]), []).append(
                (row["case"], row["role"]))
        for (subject, standard, level, cap), cases in groups.items():
            result.append((f"{len(result) + 1:03d}-{name}", subject, standard, cap, cases))
    for file in ("B2-post-readmission.tsv", "L1-roster.tsv", "V1-roster.tsv"):
        for row in read_tsv(os.path.join(wave2, file)):
            cases = [(c.replace("(prerequisite)", ""), "prerequisite" if c.endswith("(prerequisite)") else "root")
                     for c in row["cases"].split(";")]
            result.append((f"{len(result) + 1:03d}-{file.split('.')[0]}", row["subject"], row["standard"], row["cap"], cases))
    return result


def main():
    command, *args = sys.argv[1:]
    if command == "drift":
        wave2, out = args
        rows = [{"generation": g, "subject": s, "standard": t, "cap": c, "draft": "t",
                 "roots": ";".join(case for case, role in cases if role == "root")}
                for g, s, t, c, cases in wave2_generations(wave2)]
        write_tsv(os.path.join(out, "drift-request.tsv"), ["generation", "subject", "standard", "cap", "draft", "roots"], rows)
        return
    inp = Inputs(args)
    sources, claims, exclusions = source_rows_and_claims(inp)
    if command == "scopes":
        scopes_request(inp, claims)
        return
    scope_cases = load_scopes(inp)
    gens = generations(inp, claims, scope_cases, exclusions)
    order = {owner: index for index, owner in enumerate(LOCK_ORDER)}
    keys = sorted(gens, key=lambda k: (order[k[0]], k[1] != "import", k[3], k[4], k[5]))
    names, counters = {}, collections.Counter()
    for key in keys:
        counters[key[0]] += 1
        names[key] = f"{key[0]}/{counters[key[0]]:02d}"
    if command == "plan":
        rows = []
        for key in keys:
            roots = []
            for claim in gens[key]:
                for case in claim.resolved:
                    if case not in roots:
                        roots.append(case)
            if not roots:
                continue
            _, purpose, route, subject, standard, cap, draft, profile, epoch = key
            ordered = [row["case"] for row in scope_cases[(subject, standard, cap)] if row["case"] in roots]
            rows.append({"generation": names[key], "subject": subject, "standard": standard, "cap": cap,
                         "draft": draft, "roots": ";".join(ordered)})
        write_tsv(os.path.join(inp.out, "plan-request.tsv"), ["generation", "subject", "standard", "cap", "draft", "roots"], rows)
        return
    if command == "ledger":
        ledger(inp, sources, claims, exclusions, gens, keys, names, scope_cases)


def command_template(purpose, route, subject, standard, cap, profile):
    cases = "--case ROOT... (ledger roots, in order)"
    if purpose == "admission":
        return f"E1 template C: python3 -I scripts/e2e-legacy.py {subject} R/generation ecma-48 '{CPR}' (two separate leases)"
    if purpose == "pilot":
        return (f"env TTEST_CORE= TTEST_E2E_VT100=PINNED bin/ttest e2e --terminal vt100 --subject {subject} --standard {standard} "
                f"--include-draft --render-profile m4-glyph --repeat-captures 2 --display-base 310 --work-dir WORK --out OUT")
    if route.startswith("legacy"):
        return f"python3 -I scripts/e2e-legacy.py --roster --out ABS/run.lisp {subject} FRESH_WORK {standard} ROOT..."
    vt = "TTEST_E2E_VT100=PINNED " if route == "e2e-vt100" else ""
    capped = "" if cap == "nil" else f" --max-level {cap}"
    tail = "; seal, never import" if purpose == "comparator" else ""
    return (f"env TTEST_CORE= {vt}bin/ttest e2e --terminal {adapter_of(subject)} --subject {subject} --standard {standard} "
            f"--include-draft --render-profile {profile.split('/')[0]} --repeat-captures 2 --display-base 310 "
            f"--work-dir WORK --out OUT{capped} {cases}{tail}")


def ledger(inp, sources, claims, exclusions, gens, keys, names, scope_cases):
    plan = collections.defaultdict(list)
    for row in read_tsv(os.path.join(inp.out, "plan.tsv")):
        plan[row["generation"]].append(row)
    animated = {(k, row["case"]) for k, rows in scope_cases.items() for row in rows if row["animated"] == "t"}
    overrides = {(scope, r["case"]): r["override_in"] for scope, cases in scope_cases.items() for r in cases}
    exemplar = {}
    for row in inp.exemplars:
        exemplar[(row["behaviour"], row["override_in"])] = f"{row['system']} {row['standard']} {row['run']} {row['test']}"
    references = collections.defaultdict(list)
    for row in inp.refs:
        if row["superseded_by"] == "nil":
            state = "stale" if row["stale_reason"] != "nil" else "current"
            references[(row["behaviour"], row["subject"], row["run_standard"], row["run_level"])].append(f"{state}:{row['run']}")
    gen_rows, case_rows = [], []
    planned_behaviours = collections.defaultdict(set)
    for key in keys:
        if key[1] == "import":
            for row in plan.get(names[key], []):
                planned_behaviours[(key[3], key[4], key[5])].add(row["behaviour"])
    mapping = collections.defaultdict(list)
    for key in keys:
        name = names[key]
        owner, purpose, route, subject, standard, cap, draft, profile, epoch = key
        scope = (subject, standard, cap)
        observed = ",".join(sorted(inp.observed[scope] - {"nil"})) or "unrecorded"
        policy = profile.split("/")[0]
        input_policy = inp.input_policies[(subject, policy)]
        claim_list = gens[key]
        levels = sorted({c.level for c in claim_list if c.level})
        ordered = plan.get(name, [])
        errors = [row for row in ordered if row["case"] == "ERROR"]
        roots = [row for row in ordered if row["role"] == "root"]
        prereqs = [row for row in ordered if row["role"] == "prerequisite"]
        by_root = collections.defaultdict(list)
        for claim in claim_list:
            for case in claim.resolved:
                by_root[case].append(claim)
        scheduled_sources = collections.defaultdict(set)
        actual = {row["case"] for row in ordered}
        for claim in claim_list:
            if "expect-prerequisite:" in claim.note:
                case = claim.note.split("expect-prerequisite:")[1]
                if case in actual:
                    scheduled_sources[case].add(claim.source)
                    mapping[claim.source].append(f"{name}:{case}")
                else:
                    exclusions.append({"source_id": claim.source, "exclusion": "prerequisite-not-needed",
                                       "reason": f"{case} is not scheduled by the resolver in {name}"})
            elif claim.resolved:
                for case in claim.resolved:
                    mapping[claim.source].append(f"{name}:{case}")
        anim = [row["case"] for row in ordered if ((subject, standard, cap), row["case"]) in animated]
        gen_rows.append({"generation": name, "branch": f"w13-{owner}", "purpose": purpose, "route": route,
                         "command": command_template(purpose, route, subject, standard, cap, profile),
                         "subject": subject, "adapter": adapter_of(subject), "standard": standard,
                         "level": ",".join(levels) or "?", "cap": cap, "draft": draft, "profile": profile,
                         "epoch": epoch, "observed": observed, "input": input_policy, "roots": len(roots), "prerequisites": len(prereqs), "roles": 2,
                         "instances": 2 * (len(roots) + len(prereqs)), "animated": ";".join(anim),
                         "errors": ";".join(row["behaviour"] for row in errors),
                         "leases": f"{name}-primary;{name}-repeat" if purpose == "admission" else name,
                         "sources": len({c.source for c in claim_list})})
        for row in ordered:
            if row["case"] == "ERROR":
                continue
            behaviour = row["behaviour"]
            card = inp.card(subject, standard, behaviour)
            prev = card["run"] if card else "-"
            prev_cap = card["cap"] if card else "-"
            prev_profile = card["profile"] if card else "-"
            claimers = by_root.get(row["case"], [])
            uses = sorted({c.use for c in claimers}) or (["prerequisite"] if row["role"] == "prerequisite" else ["?"])
            if purpose != "import":
                replacement = "not imported"
            elif (prev_profile == "m4-glyph" and not profile.startswith("m4-glyph") and row["role"] == "root"
                  and subject.startswith("xterm")):
                replacement = "PROFILE-REGRESSION m4-glyph card row replaced by a run without the glyph observer"
            elif not card:
                replacement = "new card row"
            elif prev_cap != cap:
                same = card["level"] in levels
                replacement = (f"CARD-CAP-SHIFT cap {prev_cap}->{cap}, "
                               + ("same effective level" if same else f"EFFECTIVE LEVEL {card['level']}->{','.join(levels)}"))
                if row["role"] == "prerequisite":
                    replacement += "; prerequisite: the card row follows whichever generation of this card is imported last"
                elif behaviour in planned_behaviours[(subject, standard, prev_cap)]:
                    replacement += "; resolved if the cap-" + prev_cap + " generation is imported after this one"
                else:
                    replacement += "; NET card change: hold for a coordinator decision before import"
            else:
                replacement = "replaces card selection"
            notes = sorted({c.note for c in claimers if c.note and "expect-prerequisite" not in c.note})
            case_rows.append({"generation": name, "branch": f"w13-{owner}", "ordinal": row["ordinal"],
                              "purpose": purpose, "subject": subject, "standard": standard,
                              "level": ",".join(levels) or "?", "cap": cap, "profile": profile, "observed": observed, "input": input_policy,
                              "draft": draft, "case": row["case"], "behaviour": behaviour, "role": row["role"],
                              "animated": "t" if ((subject, standard, cap), row["case"]) in animated else "",
                              "sources": ";".join(sorted({c.source for c in claimers} | scheduled_sources[row["case"]])),
                              "use": "; ".join(uses), "previous_run": prev, "previous_cap": prev_cap,
                              "previous_profile": prev_profile,
                              "replacement": replacement,
                              "references": ";".join(references.get((behaviour, subject, standard, cap), [])) or "-",
                              "exemplar": exemplar.get((behaviour, overrides[(scope, row["case"])]), "-"),
                              "notes": " | ".join(notes)})
    for s in sources:
        s["maps_to"] = ";".join(mapping.get(s["source_id"], []))
        s["exclusions"] = ";".join(sorted({e["exclusion"] for e in exclusions if e["source_id"] == s["source_id"]}))
    write_tsv(os.path.join(inp.out, "sources.tsv"),
              ["source_id", "kind", "subject", "standard", "level", "cap", "case", "detail", "maps_to", "exclusions"], sources)
    write_tsv(os.path.join(inp.out, "generations.tsv"),
              ["generation", "branch", "purpose", "route", "subject", "adapter", "standard", "level", "cap", "draft",
               "profile", "epoch", "roots", "prerequisites", "roles", "instances", "animated", "errors", "sources",
               "command", "observed", "input", "leases"], gen_rows)
    write_tsv(os.path.join(inp.out, "ledger.tsv"),
              ["generation", "branch", "ordinal", "purpose", "subject", "standard", "level", "cap", "profile", "input",
               "draft", "case", "behaviour", "role", "animated", "sources", "use", "previous_run", "previous_cap",
               "previous_profile", "replacement", "references", "exemplar", "notes", "observed"], case_rows)
    write_tsv(os.path.join(inp.out, "exclusions.tsv"), ["source_id", "exclusion", "reason"], exclusions)


if __name__ == "__main__":
    main()
