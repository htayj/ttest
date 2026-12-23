# Telnet NVT · Test by test

[Compare totals](../telnet-nvt.md#results) · [All targets](../../../README.md). Select a mark to open the exact result on that terminal.

**✓** Passed · **×** Failed · **U** Unsupported · **?** Inconclusive · **B** Blocked · **–** Not applicable

| Test · Telnet NVT | [GNU Telnet](inetutils-telnet.md) | [Plink](plink-telnet.md) |
|---|---|---|
| <a id="c-a7ef669ef90b"></a><a id="t-a7ef669ef90b"></a>[The client declines an option it cannot use](../../telnet-nvt/negotiation/refuses-unsupported-option/README.md) `demo` | [✓](inetutils-telnet.md#t-a7ef669ef90b "GNU Telnet · Passed") | [✓](plink-telnet.md#t-a7ef669ef90b "Plink · Passed") |
| <a id="c-57f980f5f186"></a><a id="t-57f980f5f186"></a>[The client declines an option it cannot use](../../telnet-nvt/negotiation/refuses-unsupported-option/README.md) `second-option` | [✓](inetutils-telnet.md#t-57f980f5f186 "GNU Telnet · Passed") | [✓](plink-telnet.md#t-57f980f5f186 "Plink · Passed") |
| <a id="c-2eb258126636"></a><a id="t-2eb258126636"></a>[Return sends a line break](../../telnet-nvt/input/return-sends-nvt-newline/README.md) `demo` | [✓](inetutils-telnet.md#t-2eb258126636 "GNU Telnet · Passed") | [B](plink-telnet.md#t-2eb258126636 "Plink · Blocked") |
| <a id="c-c1cbfba8304e"></a><a id="t-c1cbfba8304e"></a>[A reserved byte travels as data](../../telnet-nvt/input/doubles-iac-in-binary-data/README.md) `demo` | [✓](inetutils-telnet.md#t-c1cbfba8304e "GNU Telnet · Passed") | [✓](plink-telnet.md#t-c1cbfba8304e "Plink · Passed") |
| <a id="c-76e3155085bf"></a><a id="t-76e3155085bf"></a>[Wrapping at the right edge](../../dumb/output/auto-margin-wraps/README.md) `demo` | [–](inetutils-telnet.md#t-76e3155085bf "GNU Telnet · Not applicable") | [–](plink-telnet.md#t-76e3155085bf "Plink · Not applicable") |
| <a id="c-ea808f963a25"></a><a id="t-ea808f963a25"></a>[Leaving unfamiliar controls uninterpreted](../../dumb/output/unknown-controls-have-no-effect/README.md) `demo` | [–](inetutils-telnet.md#t-ea808f963a25 "GNU Telnet · Not applicable") | [–](plink-telnet.md#t-ea808f963a25 "Plink · Not applicable") |
| <a id="c-0e9698818674"></a><a id="t-0e9698818674"></a>[Leaving unfamiliar controls uninterpreted](../../dumb/output/unknown-controls-have-no-effect/README.md) `erase` | [–](inetutils-telnet.md#t-0e9698818674 "GNU Telnet · Not applicable") | [–](plink-telnet.md#t-0e9698818674 "Plink · Not applicable") |
| <a id="c-1135f1de9f8b"></a><a id="t-1135f1de9f8b"></a>[Leaving unfamiliar controls uninterpreted](../../dumb/output/unknown-controls-have-no-effect/README.md) `colour` | [–](inetutils-telnet.md#t-1135f1de9f8b "GNU Telnet · Not applicable") | [–](plink-telnet.md#t-1135f1de9f8b "Plink · Not applicable") |
| <a id="c-378ae7c49b53"></a><a id="t-378ae7c49b53"></a>[Returning to the start of a line](../../ecma-48/controls/cr-moves-to-line-home/README.md) `interior` | [–](inetutils-telnet.md#t-378ae7c49b53 "GNU Telnet · Not applicable") | [–](plink-telnet.md#t-378ae7c49b53 "Plink · Not applicable") |
| <a id="c-0f4aa024aa27"></a><a id="t-0f4aa024aa27"></a>[Returning to the start of a line](../../ecma-48/controls/cr-moves-to-line-home/README.md) `demo` | [–](inetutils-telnet.md#t-0f4aa024aa27 "GNU Telnet · Not applicable") | [–](plink-telnet.md#t-0f4aa024aa27 "Plink · Not applicable") |
| <a id="c-1a49a3a678c8"></a><a id="t-1a49a3a678c8"></a>[Moving down without returning left](../../ecma-48/controls/lf-moves-to-following-line/README.md) `interior` | [–](inetutils-telnet.md#t-1a49a3a678c8 "GNU Telnet · Not applicable") | [–](plink-telnet.md#t-1a49a3a678c8 "Plink · Not applicable") |
| <a id="c-b83d65ced371"></a><a id="t-b83d65ced371"></a>[Moving down without returning left](../../ecma-48/controls/lf-moves-to-following-line/README.md) `demo` | [–](inetutils-telnet.md#t-b83d65ced371 "GNU Telnet · Not applicable") | [–](plink-telnet.md#t-b83d65ced371 "Plink · Not applicable") |
