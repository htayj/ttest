# kitty--xterm-terminal

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Turning to the next page of the terminal's memory](../../library/dec-vt420/pages/np-moves-to-home-of-next-page/README.md) · demo <sub>draft</sub> | not-applicable ×2 | detection: DECRQM says ?64 is not recognised (0) |  | [2026-12-23T050655Z-81df](../kitty/pairs/2026-12-23T050655Z-81df.tar.zst) |
| home-of-next-page <sub>draft</sub> | not-applicable ×2 | detection: DECRQM says ?64 is not recognised (0) |  | [2026-12-23T050655Z-81df](../kitty/pairs/2026-12-23T050655Z-81df.tar.zst) |
| [Turning back to the previous page of the terminal's memory](../../library/dec-vt420/pages/pp-moves-to-home-of-preceding-page/README.md) · demo <sub>draft</sub> | not-applicable ×2 | detection: DECRQM says ?64 is not recognised (0) |  | [2026-12-23T050655Z-81df](../kitty/pairs/2026-12-23T050655Z-81df.tar.zst) |
| home-of-preceding-page <sub>draft</sub> | not-applicable ×2 | detection: DECRQM says ?64 is not recognised (0) |  | [2026-12-23T050655Z-81df](../kitty/pairs/2026-12-23T050655Z-81df.tar.zst) |
| [Asking where the cursor is, including the page](../../library/dec-vt420/reports/decxcpr-reports-page/README.md) · position-and-page <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | fail ×2 | expected an answer like `ESC [ ? 5 ; 1 0 ; 1 R`; it answered `ESC [ ? 5 ; 1 0 R` |  | [2026-12-23T050655Z-81df](../kitty/pairs/2026-12-23T050655Z-81df.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | fail ×2 | expected an answer like `ESC [ ? 5 ; 1 0 ; 1 R`; it answered `ESC [ ? 5 ; 1 0 R` | <img src="../media/06/062e23daa2f807c4432e78671fca2eca8a6dbf084928027db8face4bb3050528.png" alt="Captured terminal output" width="240"> | [2026-12-23T050655Z-81df](../kitty/pairs/2026-12-23T050655Z-81df.tar.zst) |
| [Asking the terminal where the cursor is](../../library/ecma-48/reports/cpr-reply/README.md) · answered <sub>verified</sub> | pass ×2 |  |  | [2026-12-23T050655Z-81df](../kitty/pairs/2026-12-23T050655Z-81df.tar.zst) |
| home-is-one-one <sub>verified</sub> | pass ×2 |  |  | [2026-12-23T050655Z-81df](../kitty/pairs/2026-12-23T050655Z-81df.tar.zst) |
| reports-position <sub>verified</sub> | pass ×2 |  |  | [2026-12-23T050655Z-81df](../kitty/pairs/2026-12-23T050655Z-81df.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/97/97263c476846e689fe20ebbc309dcc62930511dabfe3be82a2f73773a8ada677.png" alt="Captured terminal output" width="240"> | [2026-12-23T050655Z-81df](../kitty/pairs/2026-12-23T050655Z-81df.tar.zst) |
| [Copying to the clipboard from a program, and reading it back](../../library/osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection/README.md) · clipboard <sub>Awaiting re-verification (recorded: verified)</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-12-20T111117Z-f416](../kitty/pairs/2026-12-20T111117Z-f416.tar.zst) |
| primary <sub>Awaiting re-verification (recorded: verified)</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-12-20T111117Z-f416](../kitty/pairs/2026-12-20T111117Z-f416.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | unsupported ×2 | no reply before the sentinel | <img src="../media/b1/b1f7d49dcfb1b493fa3cc8cdab28ce435cf498e626da83d521582595cbb64a5a.png" alt="Captured terminal output" width="240"> | [2026-12-20T111117Z-f416](../kitty/pairs/2026-12-20T111117Z-f416.tar.zst) |
| [Backspacing from the start of a line into the line above](../../library/xterm/wrap/xtrevwrap-backspace-returns-to-wrapped-line/README.md) · back-across-wrap <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-12-20T080629Z-39ec](../kitty/pairs/2026-12-20T080629Z-39ec.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  | <img src="../media/c4/c47c67970271dab12b60db909019d3830dee65731058e204fe8db638494ccaf6.png" alt="Captured terminal output" width="240"> | [2026-12-20T080629Z-39ec](../kitty/pairs/2026-12-20T080629Z-39ec.tar.zst) |
