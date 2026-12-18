import argparse
from collections import defaultdict
from copy import deepcopy
import csv
from fractions import Fraction
from math import ceil
from pathlib import Path
import re
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE.parent / "wave13"))
from check import rows

PIN = "7509a3cdd0bc7b4434b60db481098e26f308e15e"
MAX_SLOTS = 100
ROLES = 2
ENCODE_ALLOWANCE = 120
PILOT_RATE = 15
PLANNING_RATE = 7
CPR = "ecma-48/reports/cpr-reply"
CPR_SUBJECTS = {"alacritty", "foot", "ghostty", "kitty", "wezterm"}
FOOT_ANIMATION_REASON = "foot (Wayland) has no admitted animation capture"
GHOSTTY_PRESS_REASON = "Ghostty (GTK4/XI2) selects no core key events; X11 RECORD cannot prove press delivery"
PRE_A62_PLAN = "cc691e49b23b056cf63619e5681d020751f2f3ce:scripts/rosters/campaign/plan.tsv"
METRICS = ("roots", "prerequisites", "instances", "behaviours", "draft_roots", "animated")
GEN_FIELDS = (
    "generation branch purpose route subject adapter standard level cap draft profile epoch "
    "roots prerequisites roles instances animated errors sources command observed input leases "
    "behaviours draft_roots prerequisite_behaviours first_root last_root planning_watchdog pilot_watchdog"
).split()


class Invalid(ValueError):
    pass


def require(condition, reason):
    if not condition:
        raise Invalid(reason)


def unique(records, key, label):
    index = {}
    for record in records:
        value = key(record)
        require(value not in index, f"duplicate {label}: {value}")
        index[value] = record
    return index


def scope(row):
    return row["subject"], row["standard"]


def watchdog(instances, animated, rate):
    return max(1800, ceil(Fraction(3, 2) * instances * rate)) + ROLES * ENCODE_ALLOWANCE * animated


def check_plan_delta(previous, current, presses):
    generation = "core/s2-ghostty"
    removed = [r for r in previous if r["generation"] == generation and r["case"] in presses]
    require(len(removed) == 6 and {r["case"] for r in removed} == presses and
            all(r["role"] == "root" for r in removed), "A62 must remove six s2-ghostty roots")
    expected = []
    ordinal = 0
    for row in previous:
        if row["generation"] == generation:
            if row["case"] in presses:
                continue
            ordinal += 1
            row = dict(row, ordinal=str(ordinal))
        expected.append(row)
    require(current == expected, "unexpected A62 plan change outside the six deletions and s2-ghostty ordinals")


def validate(data):
    scopes = unique(data["scopes-request"], scope, "scope")
    cases = defaultdict(list)
    exclusions = defaultdict(list)
    plans = defaultdict(list)
    presses = defaultdict(set)
    for row in data["presses"]:
        presses[scope(row)].add(row["case"])
    for row in data["cases"]:
        cases[scope(row)].append(row)
    for row in data["exclusions"]:
        exclusions[scope(row)].append(row)
    for row in data["plan"]:
        require(row["role"] in {"root", "prerequisite"}, f"resolver error: {row}")
        plans[row["generation"]].append(row)
    requests = unique(data["plan-request"], lambda r: r["generation"], "request")
    require(set(plans) == set(requests), "plan and request generation sets differ")
    require(set(cases) == set(scopes) and set(exclusions) <= set(scopes), "scope inventory differs")
    selections = unique(data["selections"], lambda r: (*scope(r), r["behaviour"]), "selection")
    parts = defaultdict(list)
    for generation, request in requests.items():
        key = scope(request)
        require(key in scopes, f"unknown scope: {key}")
        subject, standard = key
        tag = {"ecma-48": "e", "dec-vt102": "s"}[standard]
        match = re.fullmatch(fr"core/({tag}[1-9][0-9]*)-{re.escape(subject)}", generation)
        require(match, f"invalid part: {generation}")
        require(request["cap"] == scopes[key]["cap"] == "nil" and
                request["draft"] == scopes[key]["draft"] == "t", f"scope flags: {generation}")
        parts[key].append((int(match[1][1:]), match[1], generation))
    require(set(parts) == set(scopes), "missing scope parts")

    summaries = {}
    for key, scope_parts in parts.items():
        subject, standard = key
        case_index = unique(cases[key], lambda r: r["case"], "scope case")
        families = defaultdict(set)
        for case_id, row in case_index.items():
            families[row["behaviour"]].add(case_id)
        excluded = unique(exclusions[key], lambda r: r["behaviour"], "exclusion")
        animation_exclusions = set()
        press_exclusions = set()
        for behaviour, row in list(excluded.items()):
            if row["class"] == "route-absent" and row["reason"] == GHOSTTY_PRESS_REASON:
                members = families[behaviour]
                require(key == ("ghostty", "dec-vt102") and row["cases"] == "2" and
                        members == {f"{behaviour}#scored", f"{behaviour}#demo"} and members <= presses[key],
                        f"invalid press exclusion: {key} {behaviour}")
                press_exclusions.update(members)
            elif row["class"] == "route-absent":
                demo = f"{behaviour}#demo"
                require(subject == "foot" and row["cases"] == "1" and row["reason"] == FOOT_ANIMATION_REASON
                        and demo in families.get(behaviour, ()) and case_index[demo]["animated"] == "t"
                        and len(families[behaviour]) > 1,
                        f"invalid animation exclusion: {key} {behaviour}")
                animation_exclusions.add(demo)
                families[behaviour].remove(demo)
                del excluded[behaviour]
                continue
            require(behaviour in families and len(families[behaviour]) == int(row["cases"]),
                    f"invalid exclusion family: {key} {behaviour}")
            selection = selections.get((*key, behaviour))
            if row["class"] == "held-glyph-pair":
                require(selection and selection["profile"] == "m4-glyph",
                        f"missing held m4-glyph selection: {key} {behaviour}")
            else:
                require(not selection, f"excluded cell is not blank: {key} {behaviour}")
        if subject == "foot":
            require(animation_exclusions == {case for case, row in case_index.items() if row["animated"] == "t"},
                    f"missing animation exclusion: {key}")
        if subject == "ghostty":
            require(press_exclusions == presses[key], f"missing press exclusion: {key}")
        if standard == "dec-vt102" and subject in CPR_SUBJECTS:
            cpr_selection = selections.get((*key, CPR))
            require(cpr_selection and cpr_selection["profile"] == "m4-glyph",
                    f"missing planned CPR replacement: {key}")
        prior = set()
        for number, part, generation in sorted(scope_parts):
            planned = plans[generation]
            roots = requests[generation]["roots"].split(";")
            require(len(roots) == len(set(roots)), f"duplicate root: {generation}")
            require(all(case in case_index for case in roots), f"unknown root: {generation}")
            require(roots == sorted(roots, key=lambda case: int(case_index[case]["ordinal"])),
                    f"root order differs from scope: {generation}")
            require(len(planned) <= MAX_SLOTS, f"case-slot cap exceeded: {generation}")
            require(roots == [r["case"] for r in planned if r["role"] == "root"],
                    f"root rows differ from request: {generation}")
            unique(planned, lambda r: r["case"], "plan case")
            role = {"root": defaultdict(set), "prerequisite": defaultdict(set)}
            for ordinal, row in enumerate(planned, 1):
                case = case_index.get(row["case"])
                require(case and row["behaviour"] == case["behaviour"] and
                        row["source_hash"] == case["source_hash"] and int(row["ordinal"]) == ordinal,
                        f"plan case differs from scope: {generation} {row['case']}")
                require("glyph" not in case["glyph"].split(","),
                        f"glyph behaviour in static part: {generation} {row['behaviour']}")
                role[row["role"]][row["behaviour"]].add(row["case"])
            root_families, prereq_families = role["root"], role["prerequisite"]
            for behaviour, members in root_families.items():
                require(behaviour not in prior and behaviour not in excluded and members == families[behaviour],
                        f"root split, exclusion, or duplicate family: {generation} {behaviour}")
            for behaviour, members in prereq_families.items():
                require(behaviour in prior and members == families[behaviour],
                        f"missing prerequisite family or earlier root: {generation} {behaviour}")
            closure = set(roots)
            pending = list(roots)
            while pending:
                for prerequisite in filter(None, case_index[pending.pop()]["assumes"].split(";")):
                    require(prerequisite in case_index, f"missing scope prerequisite: {generation} {prerequisite}")
                    if prerequisite not in closure:
                        closure.add(prerequisite)
                        pending.append(prerequisite)
            require(closure == {r["case"] for r in planned}, f"missing prerequisite family or extra case: {generation}")
            for behaviour in root_families.keys() | prereq_families.keys():
                selected = selections.get((*key, behaviour))
                if selected and not (standard == "dec-vt102" and subject in CPR_SUBJECTS and behaviour == CPR):
                    raise Invalid(f"static part would displace {selected['profile']} selection: {key} {behaviour}")
            prior.update(root_families)
            summaries[generation] = (part, subject, generation_row(requests[generation], planned, case_index))
        require(prior | excluded.keys() == families.keys(), f"scope coverage differs: {key}")
    check_totals(summaries, data["expected"])
    check_plan_delta(data["previous-plan"], data["plan"], presses[("ghostty", "dec-vt102")])
    return [summaries[generation][2] for generation in requests]


def generation_row(request, planned, cases):
    generation = request["generation"]
    subject, standard = scope(request)
    roots = request["roots"].split(";")
    prerequisites = [r for r in planned if r["role"] == "prerequisite"]
    animated = [r["case"] for r in planned if cases[r["case"]]["animated"] == "t"]
    instances = ROLES * len(planned)
    paste = "middle" if subject == "contour" else "shift-insert"
    input_policy = ("(:paste :shift-insert-primary :repeat nil :holds nil :pointer nil :layout :us)"
                    if subject == "foot" else
                    f"(:paste :{paste} :repeat nil :layout :us :caps-lock nil :num-lock nil)")
    return dict(
        generation=generation, branch="epoch", purpose="import", route="e2e", subject=subject,
        adapter=subject, standard=standard, level="nil", cap=request["cap"], draft=request["draft"],
        profile="m3-static", epoch=PIN, roots=len(roots), prerequisites=len(prerequisites), roles=ROLES,
        instances=instances, animated=";".join(animated), errors="", sources=len({r["source_hash"] for r in planned}),
        command=f"vt {subject} {subject} m3-static {standard} --include-draft --case ROOT... (ledger roots, in order)",
        observed="", input=input_policy, leases=generation,
        behaviours=len({cases[r]["behaviour"] for r in roots}),
        draft_roots=sum(cases[r]["status"] == "draft" for r in roots),
        prerequisite_behaviours=";".join(dict.fromkeys(r["behaviour"] for r in prerequisites)),
        first_root=roots[0], last_root=roots[-1],
        planning_watchdog=watchdog(instances, len(animated), PLANNING_RATE),
        pilot_watchdog=watchdog(instances, len(animated), PILOT_RATE),
    )


def check_totals(summaries, totals):
    expected = unique(totals, lambda r: r["part"], "expected part")
    by_part, by_subject = defaultdict(list), defaultdict(list)
    for part, subject, row in summaries.values():
        by_part[part].append(row)
        by_subject[subject].append(row)
    defaults = set(by_part) | {"campaign", "subject"}
    overrides = {f"{part}-{subject}" for part, subject, _ in summaries.values()}
    overrides.update(f"subject-{subject}" for subject in by_subject)
    require(defaults <= set(expected) <= defaults | overrides, "wrong total: unexpected part set")

    def metrics(group):
        return {key: sum(len(list(filter(None, r[key].split(";")))) if key == "animated" else r[key]
                         for r in group) for key in METRICS}

    def compare(label, group, target, *, per_part=False):
        require(len(group) == int(target["generations"]), f"wrong total: {label} generations")
        targets = {key: int(target[key]) for key in METRICS}
        require(all(metrics([row]) == targets and row["standard"] == target["standard"] for row in group)
                if per_part else metrics(group) == targets, f"wrong total: {label} metrics")

    for part, group in by_part.items():
        default_group = []
        for row in group:
            label = f"{part}-{row['subject']}"
            if label in expected:
                compare(label, [row], expected[label], per_part=True)
            else:
                default_group.append(row)
        compare(part, default_group, expected[part], per_part=True)
    for subject, group in by_subject.items():
        require({part for part, owner, _ in summaries.values() if owner == subject} == set(by_part),
                f"wrong total: missing part for {subject}")
        compare(subject, group, expected.get(f"subject-{subject}", expected["subject"]))
    compare("campaign", [row for _, _, row in summaries.values()], expected["campaign"])


def planted(data):
    def reject(label, message, mutate):
        copy = deepcopy(data)
        mutate(copy)
        try:
            validate(copy)
        except Invalid as exc:
            require(message in str(exc), f"{label} failed for the wrong reason: {exc}")
            print(f"rejected {label}: {exc}")
        else:
            raise Invalid(f"planted defect accepted: {label}")

    def duplicate(copy):
        row = copy["plan-request"][0]
        row["roots"] += ";" + row["roots"].split(";")[0]

    def glyph(copy):
        request = next(r for r in copy["plan-request"] if r["standard"] == "dec-vt102")
        glyph_case = next(r for r in copy["cases"] if scope(r) == scope(request) and "glyph" in r["glyph"].split(","))
        planned = [r for r in copy["plan"] if r["generation"] == request["generation"]]
        old = planned[0]["case"]
        index = {r["case"]: int(r["ordinal"]) for r in copy["cases"] if scope(r) == scope(request)}
        planned[0].update({key: glyph_case[key] for key in ("case", "behaviour", "source_hash")})
        ordered = sorted(planned, key=lambda r: index[r["case"]])
        for ordinal, row in enumerate(ordered, 1):
            row["ordinal"] = str(ordinal)
        copy["plan"] = [r for r in copy["plan"] if r not in planned] + ordered
        request["roots"] = ";".join(r["case"] for r in ordered if r["role"] == "root")
        require(old not in request["roots"].split(";"), "glyph control did not replace a root")

    def missing(copy):
        first = next(r for r in copy["plan"] if r["role"] == "prerequisite")
        copy["plan"] = [r for r in copy["plan"] if not (r["generation"] == first["generation"] and
                                                         r["behaviour"] == first["behaviour"])]
        for ordinal, row in enumerate((r for r in copy["plan"] if r["generation"] == first["generation"]), 1):
            row["ordinal"] = str(ordinal)

    def total(copy):
        next(r for r in copy["expected"] if r["part"] == "campaign")["instances"] = "0"

    def missing_animation(copy):
        copy["exclusions"].remove(next(r for r in copy["exclusions"] if r["reason"] == FOOT_ANIMATION_REASON))

    def press_exclusion(copy):
        return next(r for r in copy["exclusions"] if r["reason"] == GHOSTTY_PRESS_REASON)

    def missing_press(copy):
        copy["exclusions"].remove(press_exclusion(copy))

    def extra_press(copy):
        copy["exclusions"].append(dict(press_exclusion(copy), behaviour=CPR))

    def wrong_subject_press(copy):
        copy["exclusions"].append(dict(press_exclusion(copy), subject="alacritty"))

    def unrelated_plan_change(copy):
        plan = copy["plan"]
        boundary = next(i for i, row in enumerate(plan) if row["generation"] != plan[0]["generation"])
        plan[boundary - 1], plan[boundary] = plan[boundary], plan[boundary - 1]

    reject("missing animation exclusion", "missing animation exclusion", missing_animation)
    reject("missing press exclusion", "missing press exclusion", missing_press)
    reject("extra press exclusion", "invalid press exclusion", extra_press)
    reject("wrong-subject press exclusion", "invalid press exclusion", wrong_subject_press)
    reject("unrelated plan change", "unexpected A62 plan change", unrelated_plan_change)
    reject("duplicate root", "duplicate root", duplicate)
    reject("static glyph behaviour", "glyph behaviour in static part", glyph)
    reject("missing prerequisite family", "missing prerequisite family", missing)
    reject("wrong total", "wrong total", total)


def main():
    parser = argparse.ArgumentParser(description="Check the frozen Core VT campaign roster, without launches")
    parser.add_argument("scratch", type=Path, help="existing directory for fresh launch-free resolver output")
    parser.add_argument("--write-generations", action="store_true")
    parser.add_argument("--acquisition-root", type=Path, default=ROOT,
                        help="pinned worktree without imported campaign pairs")
    args = parser.parse_args()
    scratch = args.scratch.resolve(strict=True)
    pin = subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=args.acquisition_root, text=True).strip()
    require(pin == PIN, f"expected acquisition pin {PIN}, got {pin}")
    require(scratch != HERE, "scratch directory must be separate from the tracked roster")
    for script, script_args in (
        (HERE / "cases.lisp", [HERE / "scopes-request.tsv", scratch / "cases.tsv", scratch / "presses.tsv"]),
        (HERE.parent / "wave13/resolve.lisp", ["plan", HERE / "plan-request.tsv", scratch / "plan.tsv"]),
        (HERE / "selections.lisp", [HERE / "scopes-request.tsv", scratch / "selections.tsv"]),
    ):
        subprocess.run(["sbcl", "--script", script, *script_args], cwd=args.acquisition_root, check=True)
    for name in ("cases.tsv", "plan.tsv"):
        require((HERE / name).read_bytes() == (scratch / name).read_bytes(), f"fresh resolver disagrees: {name}")
    data = {name: rows(HERE / f"{name}.tsv") for name in
            ("scopes-request", "cases", "plan", "plan-request", "exclusions", "expected")}
    data["selections"] = rows(scratch / "selections.tsv")
    data["presses"] = rows(scratch / "presses.tsv")
    previous = subprocess.check_output(["git", "show", PRE_A62_PLAN], cwd=ROOT, text=True)
    data["previous-plan"] = list(csv.DictReader(previous.splitlines(), delimiter="\t"))
    generation_rows = validate(data)
    target = HERE / "generations.tsv"
    if args.write_generations:
        with target.open("w", newline="") as handle:
            writer = csv.DictWriter(handle, fieldnames=GEN_FIELDS, delimiter="\t", lineterminator="\n")
            writer.writeheader()
            writer.writerows(generation_rows)
    require(rows(target) == [{key: str(value) for key, value in row.items()} for row in generation_rows],
            "generation metadata differs (including animated case names and watchdogs)")
    planted(data)
    print(f"checked {len(generation_rows)} generations, {sum(row['instances'] for row in generation_rows)} instances")


if __name__ == "__main__":
    try:
        main()
    except (Invalid, subprocess.CalledProcessError) as exc:
        sys.exit(str(exc))
