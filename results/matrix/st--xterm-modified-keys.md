# st--xterm-modified-keys

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Changing the spelling of Control-1](../../library/xterm-modified-keys/encoding/format-other-keys-selects-csi-u/README.md) · demo <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 4 9 ; 5 u`; it sent `1` | <img src="../media/14/14ccca6f9805a4ee8c685fbb20619c3dc6e2773e036e472928db7667bd0c245f.png" alt="Captured terminal output" width="240"> | [2026-11-16T220227Z-c4cb](../st/pairs/2026-11-16T220227Z-c4cb.tar.zst) |
| scored <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 4 9 ; 5 u`; it sent `1` |  | [2026-11-16T220200Z-1440](../st/pairs/2026-11-16T220200Z-1440.tar.zst) |
| [Spelling out Control-1](../../library/xterm-modified-keys/encoding/modify-other-keys-level-one/README.md) · demo <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 2 7 ; 5 ; 4 9 ~`; it sent `1` | <img src="../media/22/22e6e95581caff034f7790ed6ab314dac923ff659e3a6765abd1ef5213374ca7.png" alt="Captured terminal output" width="240"> | [2026-11-16T220159Z-95ad](../st/pairs/2026-11-16T220159Z-95ad.tar.zst) |
| scored <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 2 7 ; 5 ; 4 9 ~`; it sent `1` |  | [2026-11-16T220132Z-49cf](../st/pairs/2026-11-16T220132Z-49cf.tar.zst) |
| [Telling Control-Space apart from a zero byte](../../library/xterm-modified-keys/encoding/modify-other-keys-level-two/README.md) · demo <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 2 7 ; 5 ; 3 2 ~`; it sent `0x00` | <img src="../media/fc/fc183d0113e54a7d60436e097357d33b0214bdedc7d59d19ae25973d012c34b7.png" alt="Captured terminal output" width="240"> | [2026-11-16T220123Z-77cd](../st/pairs/2026-11-16T220123Z-77cd.tar.zst) |
| scored <sub>verified</sub> | fail ×2 | expected the terminal to send `ESC [ 2 7 ; 5 ; 3 2 ~`; it sent `0x00` |  | [2026-11-16T215925Z-13ea](../st/pairs/2026-11-16T215925Z-13ea.tar.zst) |
| [Asking the keyboard to report Ctrl and Alt combinations in full](../../library/xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys/README.md) · demo <sub>Awaiting re-verification (recorded: verified)</sub> | unsupported ×2 | no reply before the sentinel | <img src="../media/c3/c363b690368f7d1a56bd83ce7ba8d7e95fcc09f8e6cc5500076a254821c9d640.png" alt="Captured terminal output" width="240"> | [2026-11-16T220226Z-b4f6](../st/pairs/2026-11-16T220226Z-b4f6.tar.zst) |
| reset-to-initial <sub>Awaiting re-verification (recorded: verified)</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-11-16T220151Z-1f54](../st/pairs/2026-11-16T220151Z-1f54.tar.zst) |
| set-and-query <sub>Awaiting re-verification (recorded: verified)</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-11-16T215950Z-7d37](../st/pairs/2026-11-16T215950Z-7d37.tar.zst) |
| [Asking for the keyboard setting through the general settings report](../../library/xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss/README.md) · reported <sub>Awaiting re-verification (recorded: verified)</sub> | unobservable ×2 | no route: needs one of :decrqss |  | [2026-11-16T220254Z-39cc](../st/pairs/2026-11-16T220254Z-39cc.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | unobservable ×2 | no route: needs one of :decrqss | <img src="../media/3d/3dd8b10dd921957ab9e053c5b02eaed09f87a5cc6ac796d58f7d8a3a2728a007.png" alt="Captured terminal output" width="240"> | [2026-11-16T220015Z-4424](../st/pairs/2026-11-16T220015Z-4424.tar.zst) |
