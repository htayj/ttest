# xterm-420--xterm-alt-screen

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Declared diagnostic; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Leaving the second screen wipes it behind you](../../library/xterm-alt-screen/alt-screen/1047-clears-alternate-screen-on-exit/README.md) · left-empty <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 | Readback: screen checksum (DECRQCRA) |  | [2026-11-21T133650Z-0604](../xterm-420/pairs/2026-11-21T133650Z-0604.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 | Readback: screen checksum (DECRQCRA) | <img src="../media/7c/7cf30c9a8d07451de7a45ba60ef68b2ffcd3aac9519f5fdad0e34c719e10df64.png" alt="Captured terminal output" width="240"> | [2026-11-21T133650Z-0604](../xterm-420/pairs/2026-11-21T133650Z-0604.tar.zst) |
| [Remembering the cursor position with the screen-switching codes](../../library/xterm-alt-screen/alt-screen/1048-saves-and-restores-cursor/README.md) · cursor-returns <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-11-21T133650Z-0604](../xterm-420/pairs/2026-11-21T133650Z-0604.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  | <img src="../media/09/09e5342b13002c29fde582605e3444265a83083e9b5f6a136a7d72a8188eb67f.png" alt="Captured terminal output" width="240"> | [2026-11-21T133650Z-0604](../xterm-420/pairs/2026-11-21T133650Z-0604.tar.zst) |
| [A full-screen program starts on an empty second screen](../../library/xterm-alt-screen/alt-screen/1049-clears-alternate-screen-on-entry/README.md) · stale-text-cleared <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 | Readback: screen checksum (DECRQCRA) |  | [2026-11-21T133650Z-0604](../xterm-420/pairs/2026-11-21T133650Z-0604.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 | Readback: screen checksum (DECRQCRA) | <img src="../media/bc/bc95c8e0e4b03d904d528ba30c7d2010351a229db6fd9ec27c4186727b5c0f2a.png" alt="Captured terminal output" width="240"> | [2026-11-21T133650Z-0604](../xterm-420/pairs/2026-11-21T133650Z-0604.tar.zst) |
| [The shell's text comes back after a full-screen program exits](../../library/xterm-alt-screen/alt-screen/1049-restores-normal-screen-on-exit/README.md) · contents-return <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 | Readback: screen checksum (DECRQCRA) |  | [2026-11-21T133650Z-0604](../xterm-420/pairs/2026-11-21T133650Z-0604.tar.zst) |
| mode-reported <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-11-21T133650Z-0604](../xterm-420/pairs/2026-11-21T133650Z-0604.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 | Readback: screen checksum (DECRQCRA) | <img src="../media/4d/4d4df5d69a74b73dc9020af014341faaba05063f69ed6db316e1a29cde359658.png" alt="Captured terminal output" width="240"> | [2026-11-21T133650Z-0604](../xterm-420/pairs/2026-11-21T133650Z-0604.tar.zst) |
| [Coming back from a full-screen program with the cursor where it was](../../library/xterm-alt-screen/alt-screen/1049-saves-and-restores-cursor/README.md) · cursor-returns <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-11-21T133650Z-0604](../xterm-420/pairs/2026-11-21T133650Z-0604.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  | <img src="../media/fb/fbd801c829be32c08e8e62f8bfd960c34d2b8c7086597e0c7d0514e08ec5d4af.png" alt="Captured terminal output" width="240"> | [2026-11-21T133650Z-0604](../xterm-420/pairs/2026-11-21T133650Z-0604.tar.zst) |
