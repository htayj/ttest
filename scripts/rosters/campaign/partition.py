"""Build campaign/plan-request.tsv and exclusions.tsv from cases.tsv (resolved on the base).
usage: partition.py CAP_E CAP_S   (cases per generation including prerequisites)"""
import csv, collections, sys
CAPS = {"ecma-48": int(sys.argv[1]), "dec-vt102": int(sys.argv[2])}
rows = list(csv.DictReader(open("cases.tsv"), delimiter="\t"))
SUBJ = ["alacritty", "foot", "ghostty", "kitty", "wezterm", "rio", "contour"]
SCALED_OUT = {"dec-vt100/rendering/decswl-draws-single-width-again", "dec-vt100/rendering/erase-draws-single-width-again"}
out = [("generation", "subject", "standard", "cap", "draft", "roots")]
excl = [("subject", "standard", "behaviour", "cases", "class", "reason")]
route_excl = []
for std, tag in (("ecma-48", "e"), ("dec-vt102", "s")):
    for s in SUBJ:
        rs = [r for r in rows if r["subject"] == s and r["standard"] == std]
        glyph = {r["behaviour"] for r in rs if "glyph" in r["glyph"].split(",")}
        drop = glyph | (SCALED_OUT & {r["behaviour"] for r in rs})
        for b in sorted(drop):
            n = sum(1 for r in rs if r["behaviour"] == b)
            if b in SCALED_OUT:
                c, why = "no-counted-case", "only :glyph-scaled and demo cases; the scaled observer is admitted on the eight UTF-8 xterm subjects only"
            elif s in ("rio", "contour"):
                c, why = "no-admitted-profile", "the glyph observer needs m4-glyph, which is not admitted for this adapter"
            else:
                c, why = "held-glyph-pair", "the existing m4-glyph selection stands; a static run would displace it with a result that has no glyph observer"
            excl.append((s, std, b, str(n), c, why))
        keep = [r for r in rs if r["behaviour"] not in drop]
        order, fam = [], collections.defaultdict(list)
        for r in keep:
            if r["behaviour"] not in fam:
                order.append(r["behaviour"])
            fam[r["behaviour"]].append(r["case"])
        ass = {r["case"]: [a for a in r["assumes"].split(";") if a] for r in keep}
        def closure(cases):
            seen, todo = set(cases), list(cases)
            while todo:
                for a in ass[todo.pop()]:
                    if a not in seen:
                        seen.add(a); todo.append(a)
            return seen
        parts, cur = [], []
        for b in order:
            cand = cur + fam[b]
            if cur and len(closure(cand)) > CAPS[std]:
                parts.append(cur); cur = list(fam[b])
            else:
                cur = cand
        parts.append(cur)
        # Route exclusions must not shift the original part boundaries.
        route_absent = set()
        if s == "foot":
            for r in keep:
                if r["animated"] == "t" and r["case"].endswith("#demo"):
                    route_absent.add(r["case"])
                    route_excl.append((s, std, r["behaviour"], "1", "route-absent",
                                       "foot (Wayland) has no admitted animation capture"))
        elif (s, std) == ("ghostty", "dec-vt102"):
            for name in ("decckm-selects-cursor-encoding", "deckpam-selects-application-keypad",
                         "deckpnm-restores-numeric-keypad"):
                b = f"dec-vt100/keyboard/{name}"
                route_absent.update(fam[b])
                route_excl.append((s, std, b, str(len(fam[b])), "route-absent",
                                   "Ghostty (GTK4/XI2) selects no core key events; X11 RECORD cannot prove press delivery"))
        for i, p in enumerate(parts, 1):
            out.append((f"core/{tag}{i}-{s}", s, std, "nil", "t",
                        ";".join(case for case in p if case not in route_absent)))
        if s == "alacritty":
            print(std, [(len(p), len(closure(p)) - len(p)) for p in parts])
open("plan-request.tsv", "w").write("".join("\t".join(x) + "\n" for x in out))
open("exclusions.tsv", "w").write("".join("\t".join(x) + "\n" for x in excl + route_excl))
