(in-package #:ttest)

(defparameter *site-commit-variable* "TTEST_SITE_COMMIT")

(defparameter *site-generator-meta* "<meta name=\"generator\" content=\"ttest\">")

(defparameter *site-navigation*
  '((:overview "Overview" (:overview))
    (:library "Library" (:library))
    (:standards "Standards" (:standards))
    (:terminals "Terminals" (:made-of))
    (:gaps "Gaps" (:gaps))))

(defparameter *site-css* "
:root {
  color-scheme: light dark;
  --bg: #fcfcfb;
  --fg: #1c1c21;
  --muted: #565663;
  --border: #d5d5dd;
  --surface: #f1f1f5;
  --code-bg: #ececf1;
  --link: #0a55c4;
  --link-visited: #6a3a9e;
  --focus: #c25e00;
  --screen-bg: #17181c;
  --screen-fg: #e4e4e4;
  --pass-bg: #e1f3e4;
  --pass-fg: #135228;
  --fail-bg: #fbe4e4;
  --fail-fg: #8c1a1a;
  --warn-bg: #fdf1d3;
  --warn-fg: #6a4600;
  --other-bg: #e9e9ef;
  --other-fg: #33333d;
  --most-bg: #ecf6dc;
  --most-fg: #2d4a0f;
}

@media (prefers-color-scheme: dark) {
  :root {
    --bg: #15161a;
    --fg: #e7e7ea;
    --muted: #a5a5b2;
    --border: #3a3b44;
    --surface: #1e1f25;
    --code-bg: #272830;
    --link: #8ab4ff;
    --link-visited: #c6a4f5;
    --focus: #ffb454;
    --screen-bg: #0d0e11;
    --screen-fg: #e4e4e4;
    --pass-bg: #163a22;
    --pass-fg: #b8f0c6;
    --fail-bg: #4a1c1c;
    --fail-fg: #ffc9c9;
    --warn-bg: #43350f;
    --warn-fg: #ffe3a1;
    --other-bg: #2c2d35;
    --other-fg: #d9d9e2;
    --most-bg: #27361a;
    --most-fg: #d6efb4;
  }
}

*, *::before, *::after { box-sizing: border-box; }

html { -webkit-text-size-adjust: 100%; text-size-adjust: 100%; }

body {
  margin: 0;
  background: var(--bg);
  color: var(--fg);
  font-family: system-ui, -apple-system, \"Segoe UI\", Roboto, \"Helvetica Neue\", Arial, sans-serif;
  font-size: 1rem;
  line-height: 1.6;
  overflow-wrap: break-word;
}

a { color: var(--link); text-underline-offset: 0.15em; }
a:visited { color: var(--link-visited); }

a:focus-visible, summary:focus-visible, .table-wrap:focus-visible, .capture-frame:focus-visible {
  outline: 3px solid var(--focus);
  outline-offset: 2px;
  border-radius: 2px;
}

.skip {
  position: absolute;
  left: -999px;
  top: 0.5rem;
  padding: 0.4rem 0.8rem;
  background: var(--bg);
  color: var(--fg);
  z-index: 1;
}
.skip:focus { left: 0.5rem; }

.site-header {
  background: var(--surface);
  border-bottom: 1px solid var(--border);
}

.site-header nav {
  max-width: 62rem;
  margin: 0 auto;
  padding: 0.6rem 1rem;
  display: flex;
  flex-wrap: wrap;
  align-items: baseline;
  gap: 0.25rem 1.25rem;
}

.site-header .brand { font-weight: 700; color: var(--fg); text-decoration: none; }

.site-header ul {
  list-style: none;
  margin: 0;
  padding: 0;
  display: flex;
  flex-wrap: wrap;
  gap: 0 0.5rem;
}

.site-header li + li::before { content: \"·\"; color: var(--muted); margin-right: 0.5rem; }
.site-header a[aria-current=\"page\"] { font-weight: 700; color: var(--fg); }

main {
  max-width: 62rem;
  margin: 0 auto;
  padding: 1.25rem 1rem 3rem;
}

h1, h2, h3 { line-height: 1.25; }
h1 { font-size: 1.85rem; margin: 0.5rem 0 1rem; }
h2 {
  font-size: 1.35rem;
  margin: 2.5rem 0 0.75rem;
  padding-top: 1.25rem;
  border-top: 1px solid var(--border);
}
h3 { font-size: 1.1rem; margin: 1.75rem 0 0.5rem; }

p, ul { margin: 0.75rem 0; }
li { margin: 0.25rem 0; }

small { color: var(--muted); font-size: 0.85em; }

code, pre {
  font-family: ui-monospace, SFMono-Regular, Menlo, Consolas, \"DejaVu Sans Mono\", \"Liberation Mono\", monospace;
}

code {
  font-size: 0.9em;
  background: var(--code-bg);
  padding: 0.05em 0.3em;
  border-radius: 4px;
}

p code, li code, figcaption code { overflow-wrap: anywhere; }
td code, th code { overflow-wrap: normal; white-space: nowrap; }

pre {
  max-width: 100%;
  overflow-x: auto;
  padding: 0.75rem;
  background: var(--code-bg);
  border-radius: 6px;
}

pre code { background: none; padding: 0; overflow-wrap: normal; }

pre.screen {
  background: var(--screen-bg);
  color: var(--screen-fg);
  font-size: 0.78rem;
  line-height: 1.25;
  margin: 0.5rem 0 0;
}

.table-wrap {
  max-width: 100%;
  overflow-x: auto;
  margin: 1rem 0;
  border: 1px solid var(--border);
  border-radius: 6px;
}

table { border-collapse: collapse; width: 100%; font-size: 0.95rem; }

th, td {
  padding: 0.45rem 0.65rem;
  text-align: left;
  vertical-align: top;
  border-bottom: 1px solid var(--border);
}

thead th { background: var(--surface); font-weight: 600; }
tbody tr:last-child td { border-bottom: none; }
th.num, td.num { text-align: right; font-variant-numeric: tabular-nums; white-space: nowrap; }

.matrix-wrap { max-height: min(80vh, 54rem); overflow: auto; }
table.matrix { border-collapse: separate; border-spacing: 0; font-size: 0.9rem; }
.matrix th, .matrix td {
  padding: 0;
  vertical-align: middle;
  border-bottom: 1px solid var(--border);
  border-right: 1px solid var(--border);
}
.matrix thead th {
  position: sticky;
  top: 0;
  z-index: 2;
  padding: 0.5rem 0.3rem;
  vertical-align: bottom;
  text-align: center;
  background: var(--surface);
}
.matrix tbody th {
  position: sticky;
  left: 0;
  z-index: 1;
  min-width: 12rem;
  max-width: 15rem;
  padding: 0.3rem 0.6rem;
  line-height: 1.3;
  font-weight: 600;
  text-align: left;
  background: var(--bg);
}
.matrix thead th:first-child { left: 0; z-index: 3; text-align: left; padding: 0.5rem 0.6rem; }
.matrix .col-label {
  display: inline-block;
  writing-mode: vertical-rl;
  transform: rotate(180deg);
  white-space: nowrap;
  line-height: 1.2;
}
.matrix td { text-align: center; white-space: nowrap; font-variant-numeric: tabular-nums; }
.matrix .score { display: flex; min-width: 4.6rem; }
.matrix .score a, .matrix .score a:visited {
  flex: 1;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 0.3rem 0.4rem;
  color: inherit;
  text-decoration: none;
}
.matrix .score a:is(:hover, :focus-visible) { text-decoration: underline; outline: 2px solid currentColor; outline-offset: -2px; }
.matrix tbody tr:is(:hover, :focus-within) th, .test-totals tbody tr:is(:hover, :focus-within) th { background: var(--surface); }
.matrix tbody tr:is(:hover, :focus-within) td { box-shadow: inset 0 -2px var(--border); }
.score-all { background: var(--pass-bg); color: var(--pass-fg); }
.score-most { background: var(--most-bg); color: var(--most-fg); }
.score-some { background: var(--warn-bg); color: var(--warn-fg); }
.score-low { background: var(--fail-bg); color: var(--fail-fg); }
.score-small { background: var(--other-bg); color: var(--other-fg); }
.score-none { color: var(--muted); }
.matrix .part { position: relative; }
.matrix .part::before, .matrix .part::after {
  content: \"\";
  position: absolute;
  left: 0;
  bottom: 0;
  height: 3px;
  background: currentColor;
  pointer-events: none;
}
.matrix .part::before { width: 100%; opacity: 0.15; }
.matrix .part::after { width: var(--measured); opacity: 0.6; }
.part-0 { --measured: 3%; }
.part-1 { --measured: 10%; }
.part-2 { --measured: 20%; }
.part-3 { --measured: 30%; }
.part-4 { --measured: 40%; }
.part-5 { --measured: 50%; }
.part-6 { --measured: 60%; }
.part-7 { --measured: 70%; }
.part-8 { --measured: 80%; }
.part-9 { --measured: 90%; }
.matrix .count { display: block; min-width: 2.5rem; padding: 0.3rem 0.4rem; font-variant-numeric: tabular-nums; }
.test-totals { border-collapse: separate; border-spacing: 0; }
.test-totals-wrap { max-height: min(80vh, 52rem); }
.test-totals thead th { position: sticky; top: 0; z-index: 2; }
.test-totals tbody th { position: sticky; left: 0; z-index: 1; background: var(--bg); }
.test-totals thead th:first-child { left: 0; z-index: 3; }
.test-totals tbody tr:is(:hover, :focus-within) td { background: var(--surface); }
.test-totals td:nth-child(2) { font-weight: 600; }
/* A link from a chart can open the middle of a long table. */
@media screen {
  main:has(.test-results) h1 {
    position: sticky;
    top: 0;
    z-index: 2;
    background: var(--bg);
    padding-block: 0.55rem;
    font-size: 1.35rem;
    border-bottom: 1px solid var(--border);
  }
  main:has(.test-results) h2, .test-results a:target { scroll-margin-top: 6.5rem; }
}
.test-results tbody th { width: 29%; font-weight: 400; }
.test-results tbody tr:is(:hover, :focus-within) { background: var(--surface); }
.test-results :is(td, th, code) { overflow-wrap: anywhere; white-space: normal; }
.test-results td:first-of-type { min-width: 6rem; }
.test-results td:last-child { min-width: 6rem; }
.test-results td span { font-weight: 600; }
.test-results tbody th a[href], .test-results td a[href^=\"#t-\"] {
  display: inline-block;
  max-width: 100%;
  vertical-align: top;
}
.test-results .test-passed { color: var(--pass-fg); }
.test-results .test-failed { color: var(--fail-fg); }
.test-results .test-unsupported { color: var(--warn-fg); }
#coverage-links { display: flex; flex-wrap: wrap; gap: 0.25rem 1.25rem; }
#coverage-links a { padding-block: 0.25rem; overflow-wrap: anywhere; }
.case-coverage-wrap { max-height: min(76vh, 44rem); }
.case-coverage { border-collapse: separate; border-spacing: 0; font-variant-numeric: tabular-nums; }
.case-coverage thead th { position: sticky; top: 0; z-index: 2; }
.case-coverage tbody th { position: sticky; left: 0; background: var(--bg); min-width: 7rem; }
.case-coverage thead th:first-child { left: 0; z-index: 3; }
.case-coverage td { text-align: right; vertical-align: middle; }
.case-coverage a:target { scroll-margin-top: 6rem; }
.case-coverage tr:has(:target) > * { background: var(--code-bg); box-shadow: inset 0 -2px var(--focus); }
.case-coverage-wrap + details li { margin-block: 0.75rem; }
.case-coverage-wrap + details li a:target { scroll-margin-top: 1.5rem; }
.case-coverage-wrap + details li:has(:target) { background: var(--code-bg); outline: 2px solid var(--focus); }
table.made-of th.num { white-space: normal; width: 4.5rem; }
table.made-of td:first-child { min-width: 10rem; }
table.gaps td:first-child { width: 50%; }
table.gaps code { white-space: normal; overflow-wrap: anywhere; }
table.gaps .terminal { white-space: nowrap; }
.test-chart-wrap, .compare-wrap { max-height: min(80vh, 48rem); overflow: auto; }
table.test-chart, table.compare { width: auto; border-collapse: separate; border-spacing: 0; font-size: 0.9rem; }
.test-chart th, .test-chart td, .compare th, .compare td { padding: 0.25rem 0.45rem; vertical-align: middle; border-bottom: 1px solid var(--border); border-right: 1px solid var(--border); }
.test-chart thead th, .compare thead th { position: sticky; top: 0; z-index: 2; vertical-align: bottom; text-align: center; background: var(--surface); }
.test-chart thead th:first-child, .compare thead th:first-child { left: 0; z-index: 3; text-align: left; }
.test-chart tbody th, .compare tbody th { position: sticky; left: 0; z-index: 1; min-width: 14rem; max-width: 22rem; line-height: 1.3; font-weight: 400; text-align: left; background: var(--bg); }
.test-chart tbody th code, .compare tbody th code { white-space: normal; overflow-wrap: anywhere; }
@media (max-width: 40rem) { .compare tbody th { min-width: 6rem; max-width: 8.5rem; font-size: 0.85rem; overflow-wrap: anywhere; } }
.test-chart .col-label, .compare .col-label { display: inline-block; writing-mode: vertical-rl; transform: rotate(180deg); white-space: nowrap; line-height: 1.2; }
.compare td { text-align: center; white-space: nowrap; }
.compare td a, .compare td a:visited { color: inherit; text-decoration: none; }
.compare tbody tr:last-child th, .compare tbody tr:last-child td { font-weight: 600; background: var(--surface); }
main:has(.test-chart) { max-width: 74rem; }
.test-chart-wrap { scroll-padding: 14rem 0 0 14rem; }
.test-chart td { position: relative; padding: 0; text-align: center; font-weight: 600; }
.test-chart td a, .test-chart td a:visited { display: block; min-width: 2rem; line-height: 2.2rem; color: inherit; text-decoration: none; }
.test-chart td a span::before { content: \"\"; position: absolute; inset: 0; }
.test-chart td:has(.test-passed) { background: var(--pass-bg); color: var(--pass-fg); }
.test-chart td:has(.test-failed) { background: var(--fail-bg); color: var(--fail-fg); }
.test-chart td:has(.test-unsupported) { background: var(--warn-bg); color: var(--warn-fg); }
.test-chart td:has(.test-inconclusive, .test-blocked) { background: var(--other-bg); color: var(--other-fg); }
.test-chart td:has(.test-excluded) { color: var(--muted); }
.test-chart td a:is(:hover, :focus-visible) { outline: 2px solid currentColor; outline-offset: -2px; }
.test-chart tbody tr:is(:hover, :focus-within) > * { box-shadow: inset 0 -2px var(--muted); }
.test-chart tr:has(:target) > *, .test-results tr:has(:target) > * { box-shadow: inset 0 2px var(--focus), inset 0 -2px var(--focus); }
.test-chart tr:has(:target) th, .test-results tr:has(:target) { background: var(--surface); }
@media print {
  .test-chart-wrap, .compare-wrap { max-height: none; overflow: visible; }
  .test-chart thead th, .test-chart tbody th, .compare thead th, .compare tbody th { position: static; }
}

@media (max-width: 40rem) {
  .site-header nav { gap: 0.25rem; font-size: 0.9rem; }
  .site-header li + li::before { display: none; }
  .site-header ul { gap: 0 0.75rem; }
  .test-chart-wrap { scroll-padding-left: 8.5rem; }
  .test-chart tbody th { min-width: 7rem; max-width: 8.5rem; font-size: 0.85rem; overflow-wrap: anywhere; }
  .test-results tr:has(:target) > * { box-shadow: none; }
  .test-results tr:has(:target) { outline: 2px solid var(--focus); outline-offset: -2px; }
  .matrix tbody th { min-width: 7rem; max-width: 8.5rem; font-size: 0.85rem; }
  .test-totals th:first-child { min-width: 7rem; max-width: 8.5rem; }
  .test-totals th, .test-totals td { font-size: 0.85rem; padding: 0.45rem; }
  .test-results thead { position: absolute; width: 1px; height: 1px; overflow: hidden; clip-path: inset(50%); }
  .test-results tbody tr { display: block; padding: 0.5rem 0.7rem; border-bottom: 1px solid var(--border); }
  .test-results tbody tr:last-child { border-bottom: none; }
  .test-results tbody th, .test-results tbody td { display: block; padding: 0.1rem 0; width: auto; border: none; }
  .test-results tbody th { font-weight: 600; }
  .test-results td:first-of-type::before { content: \"Test \"; }
  .test-results td:last-child:not(:empty)::before { content: \"Recorded for \"; }
  table.gaps thead { display: none; }
  table.gaps tr { display: block; padding: 0.45rem 0.65rem; border-bottom: 1px solid var(--border); }
  table.gaps tbody tr:last-child { border-bottom: none; }
  table.gaps td, table.gaps td:first-child { display: block; width: auto; padding: 0.1rem 0; border-bottom: none; }
  table.gaps td:nth-child(2)::before { content: \"Passes: \"; font-weight: 600; }
  table.gaps td:nth-child(3)::before { content: \"Fails or lacks it: \"; font-weight: 600; }
}

.page-nav {
  position: sticky;
  top: 0;
  z-index: 4;
  display: flex;
  gap: 1.5rem;
  align-items: center;
  background: var(--bg);
  border-bottom: 1px solid var(--border);
}
.page-nav strong { color: var(--muted); }
.page-nav ul { display: flex; flex: 1; flex-wrap: wrap; gap: 0 1.25rem; list-style: none; margin: 0; padding: 0; }
.page-nav li { margin: 0; }
.page-nav li:last-child { margin-inline-start: auto; font-weight: 600; }
.page-nav a { display: inline-block; padding: 0.5rem 0; }
main:has(.page-nav) :is([id], a, summary) { scroll-margin-top: 3.5rem; }
main:has(.page-nav) #about { margin-top: 1.25rem; padding: 0; border: 0; }
main:has(.page-nav) #about + p { font-size: 1.1rem; }
main:has(.page-nav) h4 { font-size: 1.15rem; line-height: 1.35; margin: 2rem 0 0.5rem; }
main:has(.page-nav) [id^=\"b-\"] {
  font-size: 1.05rem;
  line-height: 1.35;
  margin: 2.25rem 0 0.5rem;
  padding-top: 1rem;
  border-top: 1px solid var(--border);
}
main:has(.page-nav) :is(h4, h5):target { box-shadow: inset 0.25rem 0 var(--focus); padding-left: 0.75rem; }
main:has(.page-nav) > p, main:has(.page-nav) details > p { max-width: 46rem; }
details[id^=\"from-\"] { padding: 0 1rem; }
details[id^=\"from-\"]:target { border-color: var(--focus); }
details[id^=\"from-\"] > summary {
  margin-inline: -1rem;
  padding: 0.65rem 1rem;
  border-radius: 6px;
  background: var(--surface);
}
details[id^=\"from-\"] > summary h3 { display: inline; font-size: 1rem; }
@media screen and (min-width: 42rem) and (min-height: 28rem) {
  details[id^=\"from-\"][open] > summary { position: sticky; top: calc(2.6rem + 1px); z-index: 3; }
  main:has(.page-nav) details[id^=\"from-\"] :is([id], a) { scroll-margin-top: 6.75rem; }
}
@media (max-width: 42rem) {
  .page-nav strong { display: none; }
  .page-nav ul { gap: 0 0.75rem; }
  details[id^=\"from-\"] { padding: 0 0.5rem; }
  details[id^=\"from-\"] > summary { margin-inline: -0.5rem; padding-inline: 0.5rem; }
}
@media (max-width: 27rem) { .page-nav .terminal-count { display: none; } }
@media (max-width: 19rem), (max-height: 19rem) { .page-nav { position: static; } }
.illustration { max-width: 46rem; padding: 0.75rem; border: 2px dashed var(--muted); border-radius: 6px; }
.illustration pre.screen { margin: 0; }
.illustration .row-number { color: #9a9aa6; user-select: none; }
.illustration .cursor { background: var(--screen-fg); color: var(--screen-bg); }
.illustration .sync-wait { color: white; background: #ad2222; }
.illustration .sync-done { color: black; background: #5ebc54; }
.illustration :is(.red, .green, .blue) { display: inline-block; vertical-align: top; }
.illustration :is(.red, .green, .blue)::before {
  content: \"\";
  display: block;
  width: 16px;
  height: 16px;
  margin-bottom: 0.35rem;
}
.illustration .red::before { background: #f00; }
.illustration .green::before { background: #0f0; }
.illustration .blue::before { background: #00f; }
.exchange { display: flex; flex-wrap: wrap; align-items: center; gap: 0.75rem 1.5rem; }
.exchange svg { flex: 1 1 20rem; max-width: min(100%, 26rem); height: auto; }
.exchange ol { flex: 1 1 15rem; min-width: 0; margin: 0; padding-left: 1.5rem; }
.exchange li { margin: 0.4rem 0; }
.exchange code { display: inline-block; max-width: 100%; text-wrap: balance; }
.exchange .meaning { display: block; }
.exchange text { fill: var(--fg); font: 14px ui-monospace, Menlo, Consolas, \"DejaVu Sans Mono\", monospace; text-anchor: middle; }
.exchange .name { font: 600 14px system-ui, sans-serif; }
.exchange .number { font: 600 13px system-ui, sans-serif; }
.exchange rect, .exchange circle { fill: var(--bg); stroke: var(--muted); }
.exchange .actor { fill: var(--surface); }
.exchange .state { fill: var(--pass-bg); }
.exchange .key { stroke-width: 1.5; }
.exchange .lane { stroke: var(--border); stroke-dasharray: 4 4; }
.exchange .arrow { stroke: var(--link); stroke-width: 2; }
.exchange .head { fill: var(--link); }
@media (max-width: 30rem) {
  .illustration { padding: 0.5rem; }
  .exchange { gap: 0.5rem; }
}
.motion-play, .motion-poster { display: none; }
@media print, (prefers-reduced-motion: reduce) {
  .motion { display: none; }
  .motion-poster { display: block; }
}
@media screen and (prefers-reduced-motion: reduce) {
  .motion-play { display: block; }
}
.yellow-on-blue { background: #0000c0; color: #ffff55; }
@media print { .page-nav { position: static; } }
figure { margin: 1rem 0; }
a.thumbnail { display: inline-block; vertical-align: top; }
a.thumbnail img, img.thumbnail { width: 15rem; max-width: 60vw; }
a.thumbnail:hover img, a.thumbnail:focus img { border-color: currentColor; }

.gallery summary { overflow-wrap: anywhere; }
.gallery > div {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(min(15rem, 100%), 1fr));
  gap: 1rem;
  margin-top: 0.75rem;
}
.gallery figure { margin: 0; }
.gallery img.thumbnail { width: 100%; max-width: 100%; }
.gallery figcaption { font-style: normal; }

img {
  display: block;
  max-width: 100%;
  height: auto;
  border: 1px solid var(--border);
  border-radius: 4px;
}

figcaption { margin-top: 0.35rem; color: var(--muted); font-size: 0.9rem; font-style: italic; }
.capture figcaption {
  display: flex;
  align-items: center;
  flex-wrap: wrap;
  gap: 0.2rem 1rem;
  margin: 0 0 0.35rem;
}
.capture label { display: none; }
@media screen {
  @supports selector(figure:has(input:checked)) {
    .capture label {
      display: inline-flex;
      align-items: center;
      gap: 0.4rem;
      min-height: 2rem;
      color: var(--fg);
      cursor: pointer;
      font-style: normal;
    }
    .capture input { margin: 0; width: 1rem; height: 1rem; cursor: pointer; }
    .capture :is(input, .capture-frame) { scroll-margin-top: 7rem; }
    .capture:has(input:checked) .capture-frame { overflow-x: auto; }
    .capture:has(input:checked) img { max-width: none; min-width: 60rem; }
  }
}

details {
  margin: 1rem 0;
  border: 1px solid var(--border);
  border-radius: 6px;
  padding: 0.5rem 0.75rem;
}

summary { cursor: pointer; font-weight: 600; }

.outcome {
  display: inline-block;
  padding: 0 0.45em;
  border: 1px solid currentColor;
  border-radius: 0.35em;
  font-size: 0.85em;
  font-weight: 600;
  line-height: 1.5;
  white-space: nowrap;
  background: var(--other-bg);
  color: var(--other-fg);
}

h2 .outcome { vertical-align: 0.15em; margin-right: 0.2em; }

.outcome-pass { background: var(--pass-bg); color: var(--pass-fg); }
.outcome-fail, .outcome-error { background: var(--fail-bg); color: var(--fail-fg); }
.outcome-deviant, .outcome-unsupported, .outcome-unobservable,
.outcome-blocked, .outcome-not-checked-yet { background: var(--warn-bg); color: var(--warn-fg); }
.outcome-by-design { color: var(--muted); }

.site-footer {
  border-top: 1px solid var(--border);
  color: var(--muted);
  font-size: 0.9rem;
}

.site-footer p { max-width: 62rem; margin: 0 auto; padding: 1rem; }

@media print {
  .site-header { display: none; }
  figure, table { break-inside: avoid; }
  .matrix-wrap { max-height: none; overflow: visible; }
  .matrix thead th, .matrix tbody th { position: static; }
  .test-totals-wrap { max-height: none; overflow: visible; }
  .test-totals thead th, .test-totals tbody th { position: static; }
  .case-coverage-wrap { max-height: none; overflow: visible; }
  .case-coverage thead th, .case-coverage tbody th { position: static; }
  a { color: inherit; }
}
")

(defun site-commit (root)
  (let ((given (uiop:getenv *site-commit-variable*)))
    (if (and given (plusp (length given)))
        given
        (let ((sha (git-output root "rev-parse" "--short" "HEAD"))
              (changes (git-output root "status" "--porcelain")))
          (cond ((null sha) "unknown")
                ((and changes (string/= changes "")) (format nil "~A-dirty" sha))
                (t sha))))))

(defun site-page-title (document)
  (let ((title (document-title document)))
    (if (string= title "ttest")
        "ttest scorecard"
        (format nil "~A · ttest scorecard" title))))

(defun site-navigation-html (location current)
  (let ((resolver (make-resolver :html location)))
    (format nil "<ul>~{~A~}</ul>"
            (loop for (key label target) in *site-navigation*
                  collect (format nil "<li><a href=\"~A\"~:[~; aria-current=\"page\"~]>~A</a></li>"
                                  (html-escape (funcall resolver target)) (eq key current) label)))))

(defvar *site-behaviour-ids* :unchecked)

(defvar *site-files* nil)

(defvar *site-root* nil)

(defvar *site-media-names* nil)

(defun register-site-file (files path source)
  (let ((other (gethash path files)))
    (cond ((null other) (setf (gethash path files) source))
          ((or (equal (namestring other) (namestring source))
               (equal (media-sha256 other) (media-sha256 source))))
          (t (error "~A and ~A have different contents but would both publish to ~A" other source path)))))

(defun site-media-source (target)
  (ecase (first target)
    (:evidence
     (destructuring-bind (directory path) (rest target)
       (unless directory
         (error "Evidence ~A has no run directory to publish from" path))
       (checked-media-path (merge-pathnames directory *site-root*) path)))
    (:acquisition-file (checked-media-path *site-root* (second target)))))

(defun site-media-name (source)
  (let ((type (pathname-type source)))
    (unless type
      (error "Evidence ~A has no file type to publish with" source))
    (format nil "~A.~(~A~)" (media-sha256 source) type)))

(defun publish-site-media (target)
  (let* ((source (site-media-source target))
         (key (namestring source))
         (media (list :media (or (gethash key *site-media-names*)
                                 (setf (gethash key *site-media-names*) (site-media-name source))))))
    (register-site-file *site-files* (target-path media :html) source)
    media))

(defun site-resolver (location)
  (let ((fallback (make-resolver :html location)))
    (lambda (target)
      (cond ((and (consp target) (eq (first target) :flavoured))
             (funcall (site-resolver location) (third target)))
            ((and (consp target) (member (first target) '(:evidence :acquisition-file)))
             (funcall fallback (publish-site-media target)))
            ((and (consp target) (eq (first target) :behaviour)
                  (not (eq *site-behaviour-ids* :unchecked))
                  (not (member (second target) *site-behaviour-ids* :test #'string=)))
             nil)
            (t (funcall fallback target))))))

(defun site-page (document location commit &key current)
  (let ((resolver (site-resolver location)))
    (with-output-to-string (stream)
      (format stream "<!doctype html>~%<html lang=\"en\">~%<head>~%<meta charset=\"utf-8\">~%")
      (format stream "<meta name=\"viewport\" content=\"width=device-width, initial-scale=1\">~%~A~%<meta name=\"ttest-revision\" content=\"~A\">~%"
              *site-generator-meta* (html-escape commit))
      (format stream "<title>~A</title>~%<link rel=\"stylesheet\" href=\"~A\">~%</head>~%<body>~%"
              (html-escape (site-page-title document))
              (html-escape (relative-href location "style.css")))
      (format stream "<a class=\"skip\" href=\"#main\">Skip to the content</a>~%")
      (format stream "<header class=\"site-header\"><nav aria-label=\"Site\"><a class=\"brand\" href=\"~A\">ttest scorecard</a>~A</nav></header>~%"
              (html-escape (funcall resolver '(:overview)))
              (site-navigation-html location current))
      (format stream "<main id=\"main\">~%")
      (dolist (block (document-blocks document))
        (write-string (render-html-block block resolver) stream))
      (format stream "</main>~%")
      (format stream "<footer class=\"site-footer\"><p>Generated by ttest.</p></footer>~%")
      (format stream "</body>~%</html>~%"))))

(defun site-card-location (subject)
  (list "cards" subject))

(defun anchor-measured-own-row (page score)
  (let* ((heading (search "<h3>Measured set</h3>" page))
         (end (and heading (search "</table>" page :start2 heading)))
         (label (getf (projected-score-row score :provisional :own) :label))
         (row (and end (search (format nil "<tr><td>~A</td>" (html-escape label)) page
                               :start2 heading :end2 end))))
    (unless row (error "Cannot anchor ~A in the measured score table" label))
    (concatenate 'string (subseq page 0 row) (format nil "<tr id=\"~A\">" *own-row-anchor*)
                 (subseq page (+ row (length "<tr>"))))))

(defun site-card-pages (catalog runs commit encode)
  (loop for scored in runs
        for run = (getf scored :run)
        for standard = (run-standard-id run)
        for score = (getf scored :score)
        for page = (site-page (scorecard-document score
                                                  :card-directory (uiop:pathname-directory-pathname (getf scored :path))
                                                  :directory (getf scored :directory))
                              (site-card-location (run-subject run)) commit)
        collect (cons (card-site-path (run-subject run) standard)
                      (funcall encode (if (eq :own (nth-value 1 (standard-role catalog standard)))
                                          (anchor-measured-own-row page score) page)))))

(defun site-exemplar-files (catalog library-directory)
  (loop for (id override-in) in (append (mapcar (lambda (behaviour) (list (behaviour-id behaviour) nil))
                                                (all-behaviours catalog))
                                        (mapcar (lambda (override)
                                                  (list (override-of override) (override-in override)))
                                                (all-overrides catalog)))
        for directory = (merge-pathnames (uiop:parse-unix-namestring (exemplar-subdirectory id override-in))
                                         library-directory)
        append (loop for item in (loop for record in (getf (read-exemplar-provenance library-directory id override-in) :evidence)
                                     unless (eq (getf record :kind) :txt)
                                       append (loop for path in (evidence-paths record) collect (list :path path)))
                     for source = (probe-file (merge-pathnames (uiop:parse-unix-namestring (getf item :path))
                                                               directory))
                     when source
                       collect (cons (target-path (list :exemplar id override-in (getf item :path)) :html)
                                     source))))

(defun site-library-pages (catalog root library-directory commit cards &key (encode #'identity))
  (append
   (loop for (nil site-path location document current)
           in (library-documents catalog root library-directory :site t :cards cards)
         collect (cons site-path (funcall encode (site-page document location commit :current current))))
   (map-test-results cards
                     (lambda (target location document)
                       (cons (target-path target :html)
                             (funcall encode (site-page document location commit :current :library)))))))

(defun site-contents (catalog root commit &key (encode #'identity))
  ;; The evidence walk reads every run once. The scorecards make their own
  ;; projections, so there is no need to keep the full transcripts here.
  (let ((*retain-run-snapshots* nil))
    (when (missing-media catalog root (merge-pathnames "library/" root))
      (error "Site publication has missing, unsafe or hash-mismatched evidence")))
  (let* ((library-directory (merge-pathnames "library/" root))
         (runs (current-scorecards catalog root))
         (*site-behaviour-ids* (mapcar #'behaviour-id (all-behaviours catalog)))
         (*site-root* root)
         (*site-files* (make-hash-table :test 'equal))
         (*site-media-names* (make-hash-table :test 'equal))
         (pages (append (list (cons "index.html"
                                    (funcall encode (site-page (overview-document catalog runs) '() commit :current :overview)))
                              (cons "style.css" (funcall encode (string-left-trim '(#\Newline) *site-css*))))
                        (site-card-pages catalog runs commit encode)
                        (site-library-pages catalog root library-directory commit runs :encode encode))))
    (loop for (path . source) in (site-exemplar-files catalog library-directory)
          do (register-site-file *site-files* path source))
    (values (sort pages #'string< :key #'car)
            (sort (loop for path being the hash-keys of *site-files* using (hash-value source)
                        collect (cons path source))
                  #'string< :key #'car))))

(defparameter *site-top-level-entries* '("index.html" "style.css" "cards/" "library/"))

(defparameter *png-signature* #(137 80 78 71 13 10 26 10))

(defparameter *png-metadata-chunks* '("tEXt" "iTXt" "zTXt" "eXIf" "tIME"))

(defun read-octets (path)
  (with-open-file (stream path :element-type '(unsigned-byte 8))
    (let ((octets (make-array (file-length stream) :element-type '(unsigned-byte 8))))
      (read-sequence octets stream)
      octets)))

(defun big-endian-u32 (octets start)
  (loop for index from start below (+ start 4)
        for value = (aref octets index) then (+ (* value 256) (aref octets index))
        finally (return value)))

(defun png-without-metadata (octets)
  (when (and (> (length octets) (length *png-signature*))
             (every #'= *png-signature* (subseq octets 0 (length *png-signature*))))
    (loop with position = (length *png-signature*)
          with kept = (list (subseq octets 0 position))
          while (< position (length octets))
          do (when (> (+ position 12) (length octets))
               (return nil))
             (let ((end (+ position 12 (big-endian-u32 octets position)))
                   (type (map 'string #'code-char (subseq octets (+ position 4) (+ position 8)))))
               (when (> end (length octets))
                 (return nil))
               (unless (member type *png-metadata-chunks* :test #'string=)
                 (push (subseq octets position end) kept))
               (setf position end))
          finally (return (apply #'concatenate '(vector (unsigned-byte 8)) (nreverse kept))))))

(defun site-file-size (source)
  (let ((octets (read-octets source)))
    (when (string-equal (pathname-type source) "png")
      (let ((stripped (png-without-metadata octets)))
        (when (and stripped (not (equalp stripped octets)))
          (error "~A carries PNG metadata chunks; the site publishes evidence bytes unchanged, so strip them before recording the evidence"
                 source))))
    (length octets)))

(defun previous-site-p (directory)
  (let ((index (probe-file (merge-pathnames "index.html" directory))))
    (and index (search *site-generator-meta* (uiop:read-file-string index :external-format :utf-8)))))

(defun site-entry-name (entry)
  (if (uiop:directory-pathname-p entry)
      (format nil "~A/" (car (last (pathname-directory entry))))
      (file-namestring entry)))

(defun site-owned-entry-p (entry)
  (let ((resolved (probe-file entry)))
    (and (member (site-entry-name entry) *site-top-level-entries* :test #'string=)
         resolved
         (string= (uiop:native-namestring resolved) (uiop:native-namestring entry)))))

(defun prepare-site-directory (directory)
  (when (uiop:directory-exists-p directory)
    (let* ((base (truename directory))
           (entries (append (uiop:directory-files base) (uiop:subdirectories base))))
      (when entries
        (let ((foreign (remove-if #'site-owned-entry-p entries)))
          (cond ((not (previous-site-p base))
                 (error 'ttest-error
                        :message (format nil "~A is not empty and does not hold a site ttest built; refusing to replace it"
                                         (uiop:native-namestring directory))))
                (foreign
                 (error 'ttest-error
                        :message (format nil "~A holds ~{~A~^, ~}, which a ttest site build does not write; refusing to replace it"
                                         (uiop:native-namestring directory)
                                         (mapcar #'site-entry-name foreign))))))
        (dolist (entry entries)
          (if (uiop:directory-pathname-p entry)
              (uiop:delete-directory-tree entry :validate t)
              (delete-file entry))))))
  (ensure-directories-exist directory))

(defparameter *site-manifest-limit* (pages-budget "manifest-bytes"))

(defparameter *site-manifest-entry-overhead* (pages-budget "manifest-entry-overhead"))

(defun site-manifest-estimate (paths)
  (let ((directories (make-hash-table :test 'equal)))
    (dolist (path paths)
      (loop for end = (position #\/ path) then (position #\/ path :start (1+ end))
            while end
            do (setf (gethash (subseq path 0 end) directories) t)))
    (loop for path in (append paths (loop for directory being the hash-keys of directories collect directory))
          sum (+ (length (sb-ext:string-to-octets path :external-format :utf-8)) *site-manifest-entry-overhead*))))

(defun check-site-manifest (paths)
  (let ((estimate (site-manifest-estimate paths)))
    (unless (<= estimate *site-manifest-limit*)
      (error "The site's ~D files need an estimated ~D-byte Pages manifest, over the budget of ~D bytes (manifest-bytes in src/pages-budget.txt)"
             (length paths) estimate *site-manifest-limit*))
    estimate))

(defun write-site (catalog root directory)
  (let ((commit (site-commit root)))
    ;; Encode each page as soon as it is rendered. Keep just the bytes that
    ;; will be written, and finish all budget checks before replacing a site.
    (multiple-value-bind (pages files) (site-contents catalog root commit :encode #'utf8-octets)
      (check-storage-admission 0 (+ (loop for (nil . bytes) in pages sum (length bytes))
                                    (loop for (nil . source) in files sum (site-file-size source))))
      (check-site-manifest (append (mapcar #'car pages) (mapcar #'car files)))
      (prepare-site-directory directory)
      (write-rendered-pages directory pages)
      (loop for (relative . source) in files
            for target = (merge-pathnames (uiop:parse-unix-namestring relative) directory)
            do (ensure-directories-exist target)
               (uiop:copy-file source target))
      (values (mapcar #'car pages) (mapcar #'car files) commit))))
