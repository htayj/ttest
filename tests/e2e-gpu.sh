#!/usr/bin/env bash
set -euo pipefail
root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
if [[ ${1:-} != --fixture || ${2:-} != animation ]]; then
    exec bash "$root/tests/e2e-classic.sh" --group gpu "$@"
fi
[[ $# == 4 && $3 == --out && $4 == /* && ! -e $4 ]] || exit 64
out=$4
: "${XDG_CACHE_HOME:?task-specific cache required}"
: "${TTEST_E2E_DISPLAY_MIN:?assigned display range required}"
: "${TTEST_E2E_DISPLAY_MAX:?assigned display range required}"
mkdir -p "$out"
printf '(:fixture :animation :status :partial)\n' > "$out/result.lisp"
python3 -I - "$out" <<'PY'
import pathlib, sys
root = pathlib.Path(sys.argv[1]) / 'catalog'
(root / 'standards/animation-fixture/behaviours').mkdir(parents=True)
(root / 'subjects').mkdir()
(root / 'standards/index.lisp').write_text('(standard :id :animation-fixture :kind :spec :status :draft :name "Animation acquisition fixture")\n')
(root / 'standards/sources.lisp').write_text('(source :id :fixture :title "Local animation fixture" :url "https://example.invalid/fixture" :edition "1" :retrieved "2026-11-16")\n')
for terminal in ('kitty', 'ghostty', 'xterm'):
    (root / f'subjects/{terminal}.lisp').write_text(f'(subject :id :{terminal} :program "{terminal}" :version "fixture" :declared-claims (:animation-fixture) :config (:backend :tty :e2e-adapter :{terminal}) :plain-title "Disposable terminal" :explain "A fresh window for temporal acquisition.")\n')
header = r'''(behaviour :id animation-fixture/rendering/hold :origin :animation-fixture :status :draft
 :title "Bounded synchronized-output observations" :description "Hold, automatic release, and explicit release are recorded without universal timeout assertions."
 :plain-title "Red WAIT followed by green DONE"
 :explain "Red WAIT is replaced by green DONE while visible updates are held. A short run releases explicitly; a long run waits for automatic release before sampling again."
 :you-should-see "Red WAIT before the hold and in the first held frames. Green DONE appears after explicit release. The long diagnostic also records any automatic release and a later sample, without claiming that its timing is a standards requirement."
 :sequences ((:csi "?2026" #\h)) :sources ((:doc :fixture))
 :exemplar (:system :kitty :caveat "Local harness fixture, not a standards exemplar.")
 :area :rendering :observability (:mode :pixels :reports-only) :encoding-axis :any :detection :none
 :notes "The mode query is a channel check only, never proof of pixel behavior." :tests ('''
before = r'''(:send (:csi "2" #\J) (:csi "1;1" #\H) (:text "Red WAIT held; green DONE released")
 (:csi "5;1" #\H) (:csi "41;97" #\m) (:text "WAIT") (:csi "0" #\m) (:csi "?25" #\l))
 (:snapshot :name "before")
 (:send (:csi "?2026" #\h) (:csi "5;1" #\H) (:csi "42;30" #\m) (:text "DONE") (:csi "0" #\m))'''
def shot(name, frames=5, interval=20, period=40):
    return f'(:snapshot :name "{name}" :settle :immediate :animation (:frames {frames} :interval-ms {interval} :period-ms {period} :region-cells (5 1 5 4)))'
cases = []
for name in ('short', 'auto-release', 'encoding-ghostty', 'encoding-kitty'):
    if name == 'short':
        held = shot('held')
    elif name == 'auto-release':
        held = shot('held', 31, 100, 1500) + shot('late')
    else:
        frames = 21 if name == 'encoding-ghostty' else 41
        held = shot('held', frames, 10, (frames - 1) * 5) + shot('late')
    cases.append(f'''(test :slug :{name} :kind :mode :geometry (24 80) :steps ({before} {held}
      (:send (:csi "?2026" #\\l)) (:expect-mode (:dec 2026) :reset) {shot('released')})
      :restore ((:send (:csi "?2026" #\\l) (:csi "?25" #\\h))))''')
text = header + '\n'.join(cases) + '))\n'
for name, drawing in (
        ('text-blink', r'(:csi "?25" #\l) (:csi "5;1" #\H) (:csi "5" #\m) (:text "BLINK") (:csi "0" #\m)'),
        ('cursor-blink', r'(:csi "5;1" #\H) (:csi "?25" #\h) (:csi "1 " #\q)')):
    text += f'''(behaviour :id animation-fixture/rendering/{name} :origin :animation-fixture :status :draft
 :title "{name}" :description "Timed acquisition of a deliberately blinking target."
 :plain-title "A flashing target" :explain "The word BLINK or the block cursor flashes at the left of row five."
 :you-should-see "A flashing word or cursor in the animation, not a still substituted for motion."
 :sequences ((:csi "5" #\\m)) :sources ((:doc :fixture))
 :exemplar (:system :xterm :caveat "Local harness fixture, not a standards exemplar.")
 :area :rendering :observability (:pixels :cursor) :encoding-axis :any :detection :none
 :tests ((test :slug :demo :kind :cursor :geometry (24 80)
 :steps ((:send (:csi "2" #\\J) {drawing}) (:expect-cursor 5 {6 if name == 'text-blink' else 1})
 (:snapshot :name "blink" :animation (:frames 41 :interval-ms 100 :period-ms 2000 :region-cells (5 1 5 5))))
 :restore ((:send (:csi "0" #\\m) (:csi "2 " #\\q) (:csi "?25" #\\h))))))\n'''
(root / 'standards/animation-fixture/behaviours/cases.lisp').write_text(text)
PY
for terminal in kitty ghostty; do
    for route in short auto-release encoding-overhead; do
        repeats=1
        [[ $route != short ]] || repeats=2
        case_name=$route
        [[ $route != encoding-overhead ]] || case_name=encoding-$terminal
        "$root/bin/ttest" e2e --terminal "$terminal" --standard animation-fixture --include-draft \
            --catalog-root "$out/catalog" --case "animation-fixture/rendering/hold#$case_name" \
            --repeat-captures "$repeats" --out "$out/$terminal-$route/run.lisp" > "$out/$terminal-$route.log" 2>&1
    done
done
for route in text-blink cursor-blink; do
    "$root/bin/ttest" e2e --terminal xterm --standard animation-fixture --include-draft \
        --catalog-root "$out/catalog" --case "animation-fixture/rendering/$route#demo" \
        --repeat-captures 1 --out "$out/xterm-$route/run.lisp" > "$out/xterm-$route.log" 2>&1
done
python3 -I - "$out" <<'PY'
import hashlib, json, pathlib, re, subprocess, sys
root = pathlib.Path(sys.argv[1])
records = []
for job in sorted(root.glob('*/run.lisp')):
    manifest = pathlib.Path(str(job) + '.complete.lisp').read_text()
    for path, size, digest in re.findall(r':path "([^"]+)" :size (\d+) :sha256 "([a-f0-9]+)"', manifest):
        data = (job.parent / path).read_bytes()
        assert len(data) == int(size) and hashlib.sha256(data).hexdigest() == digest
    for captures in sorted(pathlib.Path(str(job) + '.work').glob('instances/*/*/captures')):
        evidence = {}
        for timing_path in sorted(captures.glob('*.timing.json')):
            timing = json.loads(timing_path.read_text())
            stem = str(timing_path)[:-len('.timing.json')]
            analysis = pathlib.Path(stem + '.animation.lisp').read_text()
            x, y, w, h = map(int, re.search(r':region \((\d+) (\d+) (\d+) (\d+)\)', analysis).groups())
            frames = int(re.search(r':frames (\d+)', analysis)[1])
            raw = subprocess.check_output(['magick', stem + '.gif', '-coalesce', '-crop',
                f'{w}x{h}+{x}+{y}', '+repage', '-alpha', 'off', '-depth', '8', 'RGB:-'])
            assert len(raw) == frames * w * h * 3
            samples = timing['samples']
            assert len(samples) == frames
            assert all(a['end_ns'] < b['start_ns'] for a, b in zip(samples, samples[1:]))
            assert all(abs((s['wall_ns']-timing['wall_started_ns']) -
                           (s['end_ns']-timing['started_ns'])) < 50_000_000 for s in samples)
            colors = []
            for start in range(0, len(raw), w*h*3):
                rgb = raw[start:start+w*h*3]
                red = sum(r > 100 and g < 30 and b < 30 for r,g,b in zip(rgb[::3], rgb[1::3], rgb[2::3]))
                green = sum(g > 100 and r < 30 and b < 30 for r,g,b in zip(rgb[::3], rgb[1::3], rgb[2::3]))
                colors.append('red' if red > w*h/3 else 'green' if green > w*h/3 else 'other')
            phase = pathlib.Path(stem).name.rsplit('-', 1)[-1]
            evidence[phase] = dict(colors=colors, timing=timing)
            if phase == 'blink':
                assert ':status :change-seen' in analysis, 'blink motion not acquired'
        if 'held' in evidence:
            before = next(captures.glob('*-before.png'))
            rgb = subprocess.check_output(['magick', str(before), '-crop', f'{w}x{h}+{x}+{y}',
                                            '+repage', '-depth', '8', 'RGB:-'])
            assert sum(r > 100 and g < 30 and b < 30 for r,g,b in zip(rgb[::3],rgb[1::3],rgb[2::3])) > w*h/3
            held = evidence['held']['colors']
            assert evidence['released']['colors'] == ['green'] * 5
            diagnostic = 'held-before-explicit-release'
            if held[0] == 'green':
                diagnostic = 'too-late-first-sample'
            elif 'green' in held:
                diagnostic = 'automatic-release-during-acquisition'
            if 'auto-release' in job.parent.name:
                assert diagnostic == 'automatic-release-during-acquisition'
                assert evidence['late']['colors'] == ['green'] * 5
            elif 'encoding-overhead' in job.parent.name:
                assert set(held) == {'red'}, diagnostic
                assert evidence['late']['colors'] == ['green'] * 5
                diagnostic = 'automatic-release-between-acquisition-and-next-step'
            else:
                assert held == ['red'] * 5, diagnostic
            if 'late' in evidence:
                evidence['late']['diagnostic'] = 'too-late-first-sample'
                assert evidence['held']['timing']['completed_ns'] < evidence['late']['timing']['started_ns']
        else:
            diagnostic = 'blink-motion-acquired'
        records.append(dict(job=job.parent.name, instance=str(captures.parent),
                            diagnostic=diagnostic, evidence=evidence))
(root / 'decoded-phases.json').write_text(json.dumps(records, indent=2) + '\n')
(root / 'result.lisp').write_text('(:fixture :animation :status :done :foot :unavailable :reason "Native animation acquisition is not admitted")\n')
for record in records:
    print(record['job'], record['diagnostic'])
PY
