# Erasing the previous character with a backspace

A text window can delete the previous character instead of moving a cursor over it. An ASCII letter and a two-byte character are tested in separate output batches.

## What you should see

The retained text contains A followed by X. The previous character was already present before the backspace arrived.

## The original

Research muxterm origin capture is pending; plan9port is only a host observation.

<a id="in-plan9port-win-text"></a>

## In Plan 9 from User Space: acme win text-window subset <sub>`plan9port-win-text`</sub>

`plan9port-win-text` replaces this behaviour's tests and description for this standard.<sub> Status: draft</sub>

**How win treats an output backspace**

In win, a filter strips the backspace before the text reaches acme. This is not equivalent to a rio text window deleting the previous character.

**What you should see:** The transcript still contains the letter or two-byte character immediately before the stripped backspace.

Host deviation only, not a Research muxterm exemplar.

### How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

### Sources

- [Plan 9 from User Space: host text windows and libutf](https://github.com/9fans/plan9port/tree/f39a2407b6e6ace6af68e466bfa2f362b9a9dd36), Pinned plan9port 0-unstable-2025-11-10 — src/cmd/9term/win.c stdoutproc and src/cmd/9term/rcstart.c dropcrnl

## How scored terminals did

No whole-standard score is shown for this behaviour.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [rio(1)](https://github.com/9front/9front/blob/front/sys/man/1/rio), 9front front branch — Terminal output
- [Plan 9 from User Space: host text windows and libutf](https://github.com/9fans/plan9port/tree/f39a2407b6e6ace6af68e466bfa2f362b9a9dd36), Pinned plan9port 0-unstable-2025-11-10 — src/cmd/9term/wind.c WCwrite

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`plan9-rio-text/output/backspace-deletes-preceding-rune` · status draft · origin research-muxterm · home `plan9-rio-text`</sub>
