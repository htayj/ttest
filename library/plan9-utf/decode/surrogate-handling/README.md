# Recording how the host handles a surrogate

A surrogate is not a Unicode scalar. The pinned host library can decode it without replacing it. This comparison records the actual bytes, not a requirement that terminals accept surrogates.

## What you should see

The hex transcript shows whether ED A0 80 survived between A and Z.

## The original

Host comparison only; no native origin capture.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Reviewed; no qualifying evidence was found for the whole rule.

## Sources

- [Plan 9 from User Space: host text windows and libutf](https://github.com/9fans/plan9port/tree/f39a2407b6e6ace6af68e466bfa2f362b9a9dd36), Pinned plan9port 0-unstable-2025-11-10 — src/lib9/utf/rune.c chartorune; no surrogate-range check

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`plan9-utf/decode/surrogate-handling` · status draft · origin plan9-utf · home `plan9-utf`</sub>
