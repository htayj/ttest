# Recovering from malformed UTF bytes

One vector each tests a stray continuation, a wrong continuation, an overlong encoding and a value beyond U+10FFFF. After an error, decoding resumes at the next byte, including any remaining continuation bytes.

## What you should see

Every offending byte becomes EF BF BD, the encoding of U+FFFD; the following printable guard is unchanged.

## The original

No native late-era origin capture; the early era is not executed.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Documented: a cited passage states the rule.

- [9front manual: UTF encoding and rune conversion](https://github.com/9front/9front/tree/d7e009b7866219fa6b2302941b939759ef2c2b68/sys/man), d7e009b7866219fa6b2302941b939759ef2c2b68, utf(6) and rune(2) — rune(2), chartorune error result; utf(6), shortest Unicode encoding: “For malformed UTF, chartorune returns U+FFFD and consumes one byte. Conversion resumes at the following byte, so additional bad continuation bytes produce their own replacements.”

<sub>Audited 2026-11-27</sub>

## Sources

- [Hello World or Καλημέρα κόσμε or こんにちは 世界 (Pike, Thompson)](https://www.cl.cam.ac.uk/~mgk25/ucs/UTF-8-Plan9-paper.pdf), Proc. Winter 1993 USENIX, pp. 43-50
- [Plan 9 from User Space: host text windows and libutf](https://github.com/9fans/plan9port/tree/f39a2407b6e6ace6af68e466bfa2f362b9a9dd36), Pinned plan9port 0-unstable-2025-11-10 — src/lib9/utf/rune.c chartorune

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`plan9-utf/decode/invalid-sequence-becomes-rune-error` · status draft · origin plan9-utf · home `plan9-utf`</sub>
