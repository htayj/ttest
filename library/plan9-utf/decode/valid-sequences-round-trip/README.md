# Keeping valid UTF bytes intact

The late Plan 9 encoding carries characters in one to four bytes. This test compares the bytes written with the bytes in the retained text, up through U+10FFFF. It does not test glyphs.

## What you should see

The captured hexadecimal bytes exactly match the original sequence.

## The original

No native late-era origin capture; the early era is not executed.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Documented: a cited passage states the rule.

- [9front manual: UTF encoding and rune conversion](https://github.com/9front/9front/tree/d7e009b7866219fa6b2302941b939759ef2c2b68/sys/man), d7e009b7866219fa6b2302941b939759ef2c2b68, utf(6) and rune(2) — utf(6) conversion cases 001–100 and shortest encoding; rune(2), chartorune and runetochar: “The late Unicode representation uses one through four bytes in the shortest encoding. Decoding and re-encoding the tested valid values, including the supplementary-plane endpoints, preserves the bytes.”

This is the late encoding, not a claim that the early Plan 9 encoding used four bytes.

<sub>Audited 2026-11-27</sub>

## Sources

- [Hello World or Καλημέρα κόσμε or こんにちは 世界 (Pike, Thompson)](https://www.cl.cam.ac.uk/~mgk25/ucs/UTF-8-Plan9-paper.pdf), Proc. Winter 1993 USENIX, pp. 43-50
- [Plan 9 from User Space: host text windows and libutf](https://github.com/9fans/plan9port/tree/f39a2407b6e6ace6af68e466bfa2f362b9a9dd36), Pinned plan9port 0-unstable-2025-11-10 — src/lib9/utf/rune.c

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`plan9-utf/decode/valid-sequences-round-trip` · status draft · origin plan9-utf · home `plan9-utf`</sub>
