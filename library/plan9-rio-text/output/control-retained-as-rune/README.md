# Keeping an uninterpreted control in retained text

The test reads a C0 control back from the text buffer. It does not judge whether anything moved, changed colour, or made a sound.

## What you should see

The captured octets show A, byte 01 in hexadecimal, and B.

## The original

Native rio origin capture is pending; host observations are not exemplars.

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [rio(1)](https://github.com/9front/9front/blob/front/sys/man/1/rio), 9front front branch — Terminal output
- [Plan 9 from User Space: host text windows and libutf](https://github.com/9fans/plan9port/tree/f39a2407b6e6ace6af68e466bfa2f362b9a9dd36), Pinned plan9port 0-unstable-2025-11-10 — src/cmd/9term/wind.c WCwrite and win.c stdoutproc

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`plan9-rio-text/output/control-retained-as-rune` · status draft · origin plan9-rio-text · home `plan9-rio-text`</sub>
