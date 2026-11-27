# Recovering from malformed UTF bytes

One vector each tests a stray continuation, a wrong continuation, an overlong encoding and a value beyond U+10FFFF. After an error, decoding resumes at the next byte, including any remaining continuation bytes.

## What you should see

Every offending byte becomes EF BF BD, the encoding of U+FFFD; the following printable guard is unchanged.

## The original

No native late-era origin capture; the early era is not executed.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [Hello World or Καλημέρα κόσμε or こんにちは 世界 (Pike, Thompson)](https://www.cl.cam.ac.uk/~mgk25/ucs/UTF-8-Plan9-paper.pdf), Proc. Winter 1993 USENIX, pp. 43-50
- [Plan 9 from User Space: host text windows and libutf](https://github.com/9fans/plan9port/tree/f39a2407b6e6ace6af68e466bfa2f362b9a9dd36), Pinned plan9port 0-unstable-2025-11-10 — src/lib9/utf/rune.c chartorune

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`plan9-utf/decode/invalid-sequence-becomes-rune-error` · status draft · origin plan9-utf · home `plan9-utf`</sub>
