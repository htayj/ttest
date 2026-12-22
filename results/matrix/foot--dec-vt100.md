# foot--dec-vt100

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Two rows make one tall line](../../library/dec-vt100/rendering/decdhl-draws-two-halves/README.md) · glyph <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs an integral UTF-8 m4-glyph capture profile |  <sub>Screen measurements</sub> <img src="../media/f8/f8015c9d238b348ff5d44e48eb73a4ebc719e91b3065a0c0b43a0a8aa7eaf1c5.png" alt="letter size before the control" width="240"><img src="../media/1a/1a0fe75d0bcbf7c0b4e39ae39fd67cdfc9870bc15e7cbc70edac5d26408f3105.png" alt="the same rows with fresh normal letters below them" width="240"> | [2026-12-22T140115Z-f319](../foot/pairs/2026-12-22T140115Z-f319.tar.zst) |
| [A line of wider letters](../../library/dec-vt100/rendering/decdwl-doubles-glyph-width/README.md) · glyph <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs an integral UTF-8 m4-glyph capture profile |  <sub>Screen measurements</sub> <img src="../media/01/01a97b523fcc1db9cb0fdb53990147047d3bd214fc84fc0e3858e676c711229b.png" alt="letter size before the control" width="240"><img src="../media/85/858cf74da29f680eb2d0e519d98d8d8c7d3265bac0dc0c4196b66f94a1c92ffb.png" alt="the same rows with fresh normal letters below them" width="240"> | [2026-12-22T140115Z-f319](../foot/pairs/2026-12-22T140115Z-f319.tar.zst) |
| [A wide line drawn at normal width again](../../library/dec-vt100/rendering/decswl-draws-single-width-again/README.md) · glyph <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-20T012108Z-5cdb](../foot/pairs/2026-12-20T012108Z-5cdb.tar.zst) |
| [An erased wide line drawn at normal width again](../../library/dec-vt100/rendering/erase-draws-single-width-again/README.md) · ed-two <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-20T012108Z-5cdb](../foot/pairs/2026-12-20T012108Z-5cdb.tar.zst) |
| ed-zero-from-above <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-20T012108Z-5cdb](../foot/pairs/2026-12-20T012108Z-5cdb.tar.zst) |
