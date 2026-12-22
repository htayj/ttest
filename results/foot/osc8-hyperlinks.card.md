# How foot on an isolated Wayland display did against OSC 8 hyperlinks

foot running in a private headless sway display, with an 80-column, 24-row text area and fixed DejaVu Sans Mono fonts. Keys and primary-selection paste are delivered through Wayland; screenshots show the text area without window borders.

The newest results recorded outcomes for 5 behaviours: 5 pass.

<sub>Verification of the rules themselves: 5 draft.</sub>

<sub>ttest scorecard · terminal `foot` 1.28.0 · standard `osc8-hyperlinks`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 5 behaviours in [OSC 8 hyperlinks](../../library/README.md#osc8-hyperlinks).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Closing a link twice leaves ordinary text](#osc8-hyperlinks-cells-close-already-closed) | The demo closes the link setting twice, then prints X. |
| ✅ pass | [Switching directly to a different link](#osc8-hyperlinks-cells-direct-switch-changes-target) | The demo prints A with one destination, changes directly to a second destination and prints B, then closes the link setting. |
| ✅ pass | [A link stops before the next letter](#osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor) | The demo prints a linked A, closes the link setting, and prints B immediately next to it. |
| ✅ pass | [Replacing a letter removes its old link](#osc8-hyperlinks-cells-overwrite-clears-link) | The demo paints linked AB, closes the link setting, moves back over A and replaces it with an ordinary X. |
| ✅ pass | [Link instructions stay invisible](#osc8-hyperlinks-parser-st-keeps-control-text-invisible) | The demo writes A, asks for a link on B, then closes the link setting and writes C. |

<a id="osc8-hyperlinks-cells-close-already-closed"></a>

## ✅ Closing a link twice leaves ordinary text

The demo closes the link setting twice, then prints X. X should be ordinary text, with no stored destination.

**What you should see:** Row 6 contains X. The expected line says that X has no link. A library cell readback checks that invisible property; a window picture cannot prove it.

![Closing a link twice leaves ordinary text on foot on an isolated Wayland display (test demo)](../media/25/254714ead1172d2cea76079d3dfc193d5761ae019adeb9e75be4293e196147af.png)

![Closing a link twice leaves ordinary text on foot on an isolated Wayland display (test demo)](../media/47/4712dd26b9e4efa6ad6ee8e12e5cee9f699723482352ae12c0725f3abd0ed14b.png)

![Closing a link twice leaves ordinary text on foot on an isolated Wayland display (test demo)](../media/9c/9ca54edc67caeb5daa4b81817efc7706ea24a19592866b8a8e3f6c136f40e7ca.png)

![Closing a link twice leaves ordinary text on foot on an isolated Wayland display (test demo)](../media/47/4712dd26b9e4efa6ad6ee8e12e5cee9f699723482352ae12c0725f3abd0ed14b.png)

![Closing a link twice leaves ordinary text on foot on an isolated Wayland display (test demo)](../media/9c/9ca54edc67caeb5daa4b81817efc7706ea24a19592866b8a8e3f6c136f40e7ca.png)

![Closing a link twice leaves ordinary text on foot on an isolated Wayland display (test demo)](../media/47/4712dd26b9e4efa6ad6ee8e12e5cee9f699723482352ae12c0725f3abd0ed14b.png)

![Closing a link twice leaves ordinary text on foot on an isolated Wayland display (test scored)](../media/26/26502a4aa7738a7d18752c2de19a8cdb3201e3c1ee9d6a889516c1d0a12882cc.png)

![Closing a link twice leaves ordinary text on foot on an isolated Wayland display (test scored)](../media/f7/f765df8a211efdebe59a42e9ca551849f921ead3f8d3d318da57b716e3ad860d.png)

![Closing a link twice leaves ordinary text on foot on an isolated Wayland display (test scored)](../media/26/26502a4aa7738a7d18752c2de19a8cdb3201e3c1ee9d6a889516c1d0a12882cc.png)

![Closing a link twice leaves ordinary text on foot on an isolated Wayland display (test scored)](../media/f7/f765df8a211efdebe59a42e9ca551849f921ead3f8d3d318da57b716e3ad860d.png)

![Closing a link twice leaves ordinary text on foot on an isolated Wayland display (test scored)](../media/26/26502a4aa7738a7d18752c2de19a8cdb3201e3c1ee9d6a889516c1d0a12882cc.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/osc8-hyperlinks/cells/close-already-closed/README.md)

<sub>`osc8-hyperlinks/cells/close-already-closed` · status draft · tests `osc8-hyperlinks/cells/close-already-closed#demo` ✅, `osc8-hyperlinks/cells/close-already-closed#scored` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T174310Z-b67d`, primary cold run of a paired acquisition, recorded 2026-12-22T17:43:10Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `17162c25bf3f3747076198a8894719e7e0cd7b44`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment dfc3ff3b57fec21ed487234384a7b68b62223215c3a256106462499023e80dc3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="osc8-hyperlinks-cells-direct-switch-changes-target"></a>

## ✅ Switching directly to a different link

The demo prints A with one destination, changes directly to a second destination and prints B, then closes the link setting.

**What you should see:** Row 6 contains AB. The expected lines list a different reserved destination for each letter. Cell URI readback checks the difference; identical-looking letters in a screenshot do not prove it.

![Switching directly to a different link on foot on an isolated Wayland display (test demo)](../media/ed/ed2f55037b807126a35cdf6893923b13c3a8f64b79badee7cb2f3ec5dbe7a400.png)

![Switching directly to a different link on foot on an isolated Wayland display (test demo)](../media/f2/f2731045da9938ac1fd611b90953e76b016286e9f6da9b55b553f112504a6b13.png)

![Switching directly to a different link on foot on an isolated Wayland display (test demo)](../media/85/85696b0d7b3e738f0d77791ac785b89d9e132e7617b9bb272f92eb35bfec736e.png)

![Switching directly to a different link on foot on an isolated Wayland display (test demo)](../media/f2/f2731045da9938ac1fd611b90953e76b016286e9f6da9b55b553f112504a6b13.png)

![Switching directly to a different link on foot on an isolated Wayland display (test demo)](../media/85/85696b0d7b3e738f0d77791ac785b89d9e132e7617b9bb272f92eb35bfec736e.png)

![Switching directly to a different link on foot on an isolated Wayland display (test demo)](../media/f2/f2731045da9938ac1fd611b90953e76b016286e9f6da9b55b553f112504a6b13.png)

![Switching directly to a different link on foot on an isolated Wayland display (test demo)](../media/85/85696b0d7b3e738f0d77791ac785b89d9e132e7617b9bb272f92eb35bfec736e.png)

![Switching directly to a different link on foot on an isolated Wayland display (test demo)](../media/f2/f2731045da9938ac1fd611b90953e76b016286e9f6da9b55b553f112504a6b13.png)

![Switching directly to a different link on foot on an isolated Wayland display (test demo)](../media/85/85696b0d7b3e738f0d77791ac785b89d9e132e7617b9bb272f92eb35bfec736e.png)

![Switching directly to a different link on foot on an isolated Wayland display (test demo)](../media/f2/f2731045da9938ac1fd611b90953e76b016286e9f6da9b55b553f112504a6b13.png)

![Switching directly to a different link on foot on an isolated Wayland display (test demo)](../media/d7/d76c7199c3d4c4df23481f215d4fa8fe0da875d781984cf8df2ce820c2d5b123.png)

![Switching directly to a different link on foot on an isolated Wayland display (test demo)](../media/c0/c07e63bf06bdeeee9b0657fc7a38e3b310cc1d7f89b02f8931dd448dbf87f310.png)

![Switching directly to a different link on foot on an isolated Wayland display (test demo)](../media/d7/d76c7199c3d4c4df23481f215d4fa8fe0da875d781984cf8df2ce820c2d5b123.png)

![Switching directly to a different link on foot on an isolated Wayland display (test demo)](../media/c0/c07e63bf06bdeeee9b0657fc7a38e3b310cc1d7f89b02f8931dd448dbf87f310.png)

![Switching directly to a different link on foot on an isolated Wayland display (test demo)](../media/d7/d76c7199c3d4c4df23481f215d4fa8fe0da875d781984cf8df2ce820c2d5b123.png)

![Switching directly to a different link on foot on an isolated Wayland display (test demo)](../media/c0/c07e63bf06bdeeee9b0657fc7a38e3b310cc1d7f89b02f8931dd448dbf87f310.png)

![Switching directly to a different link on foot on an isolated Wayland display (test demo)](../media/d7/d76c7199c3d4c4df23481f215d4fa8fe0da875d781984cf8df2ce820c2d5b123.png)

![Switching directly to a different link on foot on an isolated Wayland display (test demo)](../media/c0/c07e63bf06bdeeee9b0657fc7a38e3b310cc1d7f89b02f8931dd448dbf87f310.png)

![Switching directly to a different link on foot on an isolated Wayland display (test demo)](../media/d7/d76c7199c3d4c4df23481f215d4fa8fe0da875d781984cf8df2ce820c2d5b123.png)

![Switching directly to a different link on foot on an isolated Wayland display (test scored)](../media/10/1078002767ec13de8325a4ef146301838266e9663041f0486dbd63eafc85dd0b.png)

![Switching directly to a different link on foot on an isolated Wayland display (test scored)](../media/0e/0e259685dff5151ef525d48035a08fd7e8603174cf0f8c10cba15ac37a53723b.png)

![Switching directly to a different link on foot on an isolated Wayland display (test scored)](../media/10/1078002767ec13de8325a4ef146301838266e9663041f0486dbd63eafc85dd0b.png)

![Switching directly to a different link on foot on an isolated Wayland display (test scored)](../media/0e/0e259685dff5151ef525d48035a08fd7e8603174cf0f8c10cba15ac37a53723b.png)

![Switching directly to a different link on foot on an isolated Wayland display (test scored)](../media/10/1078002767ec13de8325a4ef146301838266e9663041f0486dbd63eafc85dd0b.png)

![Switching directly to a different link on foot on an isolated Wayland display (test scored)](../media/0e/0e259685dff5151ef525d48035a08fd7e8603174cf0f8c10cba15ac37a53723b.png)

![Switching directly to a different link on foot on an isolated Wayland display (test scored)](../media/10/1078002767ec13de8325a4ef146301838266e9663041f0486dbd63eafc85dd0b.png)

![Switching directly to a different link on foot on an isolated Wayland display (test scored)](../media/0e/0e259685dff5151ef525d48035a08fd7e8603174cf0f8c10cba15ac37a53723b.png)

![Switching directly to a different link on foot on an isolated Wayland display (test scored)](../media/10/1078002767ec13de8325a4ef146301838266e9663041f0486dbd63eafc85dd0b.png)

![Switching directly to a different link on foot on an isolated Wayland display (test scored)](../media/9c/9c17ea2f7836fd1dfc5b017e63ff5559ed903fdd82cd627817a62b7156746020.png)

![Switching directly to a different link on foot on an isolated Wayland display (test scored)](../media/6c/6c6967c084e6c4a112a1bf2dba8079738d9aa96095e1acf1674377fd01549568.png)

![Switching directly to a different link on foot on an isolated Wayland display (test scored)](../media/9c/9c17ea2f7836fd1dfc5b017e63ff5559ed903fdd82cd627817a62b7156746020.png)

![Switching directly to a different link on foot on an isolated Wayland display (test scored)](../media/6c/6c6967c084e6c4a112a1bf2dba8079738d9aa96095e1acf1674377fd01549568.png)

![Switching directly to a different link on foot on an isolated Wayland display (test scored)](../media/9c/9c17ea2f7836fd1dfc5b017e63ff5559ed903fdd82cd627817a62b7156746020.png)

![Switching directly to a different link on foot on an isolated Wayland display (test scored)](../media/6c/6c6967c084e6c4a112a1bf2dba8079738d9aa96095e1acf1674377fd01549568.png)

![Switching directly to a different link on foot on an isolated Wayland display (test scored)](../media/9c/9c17ea2f7836fd1dfc5b017e63ff5559ed903fdd82cd627817a62b7156746020.png)

![Switching directly to a different link on foot on an isolated Wayland display (test scored)](../media/6c/6c6967c084e6c4a112a1bf2dba8079738d9aa96095e1acf1674377fd01549568.png)

![Switching directly to a different link on foot on an isolated Wayland display (test scored)](../media/9c/9c17ea2f7836fd1dfc5b017e63ff5559ed903fdd82cd627817a62b7156746020.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/osc8-hyperlinks/cells/direct-switch-changes-target/README.md)

<sub>`osc8-hyperlinks/cells/direct-switch-changes-target` · status draft · tests `osc8-hyperlinks/cells/direct-switch-changes-target#demo` ✅, `osc8-hyperlinks/cells/direct-switch-changes-target#scored` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T174310Z-b67d`, primary cold run of a paired acquisition, recorded 2026-12-22T17:43:10Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `17162c25bf3f3747076198a8894719e7e0cd7b44`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment dfc3ff3b57fec21ed487234384a7b68b62223215c3a256106462499023e80dc3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor"></a>

## ✅ A link stops before the next letter

The demo prints a linked A, closes the link setting, and prints B immediately next to it. A points to the reserved example address and B has no link.

**What you should see:** Row 6 contains AB. The expected lines name A's destination and say B has no link. Only cell URI readback, not the visible letters or their styling, checks those destinations.

![A link stops before the next letter on foot on an isolated Wayland display (test demo)](../media/38/38f643847dcc34c224ac85cb86b421c6a307e93a189e8b0dca87a050969b7fc6.png)

![A link stops before the next letter on foot on an isolated Wayland display (test demo)](../media/fb/fb3a5af6abdfd63664190b4206adaedfb1cc493a974b52363855051807830884.png)

![A link stops before the next letter on foot on an isolated Wayland display (test demo)](../media/02/02a48cedaf4768c7a42700deafcd507cd75d2769296fd50fdee82a9b3dc9705f.png)

![A link stops before the next letter on foot on an isolated Wayland display (test demo)](../media/fb/fb3a5af6abdfd63664190b4206adaedfb1cc493a974b52363855051807830884.png)

![A link stops before the next letter on foot on an isolated Wayland display (test demo)](../media/02/02a48cedaf4768c7a42700deafcd507cd75d2769296fd50fdee82a9b3dc9705f.png)

![A link stops before the next letter on foot on an isolated Wayland display (test demo)](../media/fb/fb3a5af6abdfd63664190b4206adaedfb1cc493a974b52363855051807830884.png)

![A link stops before the next letter on foot on an isolated Wayland display (test demo)](../media/02/02a48cedaf4768c7a42700deafcd507cd75d2769296fd50fdee82a9b3dc9705f.png)

![A link stops before the next letter on foot on an isolated Wayland display (test demo)](../media/fb/fb3a5af6abdfd63664190b4206adaedfb1cc493a974b52363855051807830884.png)

![A link stops before the next letter on foot on an isolated Wayland display (test demo)](../media/01/01ca36c26c6d904aa354cf1d83a67176266f219c2012ea1398a17de2c68fcd4d.png)

![A link stops before the next letter on foot on an isolated Wayland display (test demo)](../media/76/76001b1ab9f1ee1239dec4b51e0f2f86008b5ccd669120f1f24d96af40988304.png)

![A link stops before the next letter on foot on an isolated Wayland display (test demo)](../media/01/01ca36c26c6d904aa354cf1d83a67176266f219c2012ea1398a17de2c68fcd4d.png)

![A link stops before the next letter on foot on an isolated Wayland display (test demo)](../media/76/76001b1ab9f1ee1239dec4b51e0f2f86008b5ccd669120f1f24d96af40988304.png)

![A link stops before the next letter on foot on an isolated Wayland display (test demo)](../media/01/01ca36c26c6d904aa354cf1d83a67176266f219c2012ea1398a17de2c68fcd4d.png)

![A link stops before the next letter on foot on an isolated Wayland display (test demo)](../media/76/76001b1ab9f1ee1239dec4b51e0f2f86008b5ccd669120f1f24d96af40988304.png)

![A link stops before the next letter on foot on an isolated Wayland display (test demo)](../media/01/01ca36c26c6d904aa354cf1d83a67176266f219c2012ea1398a17de2c68fcd4d.png)

![A link stops before the next letter on foot on an isolated Wayland display (test scored)](../media/08/0826094f884b4bc3633e112fbb0c5e56c5f878fc7b8a6146ec6b4bfafed5d23f.png)

![A link stops before the next letter on foot on an isolated Wayland display (test scored)](../media/37/374eaf4683907190fdbb6bd3d91074a2badf3d169037b3ea61d1d6028e4253bc.png)

![A link stops before the next letter on foot on an isolated Wayland display (test scored)](../media/08/0826094f884b4bc3633e112fbb0c5e56c5f878fc7b8a6146ec6b4bfafed5d23f.png)

![A link stops before the next letter on foot on an isolated Wayland display (test scored)](../media/37/374eaf4683907190fdbb6bd3d91074a2badf3d169037b3ea61d1d6028e4253bc.png)

![A link stops before the next letter on foot on an isolated Wayland display (test scored)](../media/08/0826094f884b4bc3633e112fbb0c5e56c5f878fc7b8a6146ec6b4bfafed5d23f.png)

![A link stops before the next letter on foot on an isolated Wayland display (test scored)](../media/37/374eaf4683907190fdbb6bd3d91074a2badf3d169037b3ea61d1d6028e4253bc.png)

![A link stops before the next letter on foot on an isolated Wayland display (test scored)](../media/08/0826094f884b4bc3633e112fbb0c5e56c5f878fc7b8a6146ec6b4bfafed5d23f.png)

![A link stops before the next letter on foot on an isolated Wayland display (test scored)](../media/51/51a23a79cf60386de4a54b75b6ac62ed084e9e669a3b566c6e40afae003765c9.png)

![A link stops before the next letter on foot on an isolated Wayland display (test scored)](../media/35/3529af5b75fec97d3310e9d0f17348bb2111e70d14444ec8815f36d8773513b7.png)

![A link stops before the next letter on foot on an isolated Wayland display (test scored)](../media/51/51a23a79cf60386de4a54b75b6ac62ed084e9e669a3b566c6e40afae003765c9.png)

![A link stops before the next letter on foot on an isolated Wayland display (test scored)](../media/35/3529af5b75fec97d3310e9d0f17348bb2111e70d14444ec8815f36d8773513b7.png)

![A link stops before the next letter on foot on an isolated Wayland display (test scored)](../media/51/51a23a79cf60386de4a54b75b6ac62ed084e9e669a3b566c6e40afae003765c9.png)

![A link stops before the next letter on foot on an isolated Wayland display (test scored)](../media/35/3529af5b75fec97d3310e9d0f17348bb2111e70d14444ec8815f36d8773513b7.png)

![A link stops before the next letter on foot on an isolated Wayland display (test scored)](../media/51/51a23a79cf60386de4a54b75b6ac62ed084e9e669a3b566c6e40afae003765c9.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor/README.md)

<sub>`osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor` · status draft · tests `osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor#demo` ✅, `osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor#scored` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T174310Z-b67d`, primary cold run of a paired acquisition, recorded 2026-12-22T17:43:10Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `17162c25bf3f3747076198a8894719e7e0cd7b44`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment dfc3ff3b57fec21ed487234384a7b68b62223215c3a256106462499023e80dc3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="osc8-hyperlinks-cells-overwrite-clears-link"></a>

## ✅ Replacing a letter removes its old link

The demo paints linked AB, closes the link setting, moves back over A and replaces it with an ordinary X. B is left untouched.

**What you should see:** Row 6 contains XB. X should have no link, while B still points to the expected address printed below. The library checks cell URIs; the window picture cannot establish them.

![Replacing a letter removes its old link on foot on an isolated Wayland display (test scored)](../media/71/71cc8f4f90af8fd2136fb1a13cde2da1a2af22889b890713f5357da4707c50ce.png)

![Replacing a letter removes its old link on foot on an isolated Wayland display (test scored)](../media/db/db0f340ca3f4745065ffc30f61330d199c8a1d3b12cbed020f93495282507b15.png)

![Replacing a letter removes its old link on foot on an isolated Wayland display (test scored)](../media/71/71cc8f4f90af8fd2136fb1a13cde2da1a2af22889b890713f5357da4707c50ce.png)

![Replacing a letter removes its old link on foot on an isolated Wayland display (test scored)](../media/db/db0f340ca3f4745065ffc30f61330d199c8a1d3b12cbed020f93495282507b15.png)

![Replacing a letter removes its old link on foot on an isolated Wayland display (test scored)](../media/71/71cc8f4f90af8fd2136fb1a13cde2da1a2af22889b890713f5357da4707c50ce.png)

![Replacing a letter removes its old link on foot on an isolated Wayland display (test scored)](../media/db/db0f340ca3f4745065ffc30f61330d199c8a1d3b12cbed020f93495282507b15.png)

![Replacing a letter removes its old link on foot on an isolated Wayland display (test scored)](../media/71/71cc8f4f90af8fd2136fb1a13cde2da1a2af22889b890713f5357da4707c50ce.png)

![Replacing a letter removes its old link on foot on an isolated Wayland display (test scored)](../media/65/65416cfb51c33bff1845d7d2e00fb55689b78e8c4744599244a95f494ce53296.png)

![Replacing a letter removes its old link on foot on an isolated Wayland display (test scored)](../media/cc/cc7e9e5dd7f57b2973ce05e48b69154a8a1044b6cfad35d12903bf71d2a0161d.png)

![Replacing a letter removes its old link on foot on an isolated Wayland display (test scored)](../media/65/65416cfb51c33bff1845d7d2e00fb55689b78e8c4744599244a95f494ce53296.png)

![Replacing a letter removes its old link on foot on an isolated Wayland display (test scored)](../media/cc/cc7e9e5dd7f57b2973ce05e48b69154a8a1044b6cfad35d12903bf71d2a0161d.png)

![Replacing a letter removes its old link on foot on an isolated Wayland display (test scored)](../media/65/65416cfb51c33bff1845d7d2e00fb55689b78e8c4744599244a95f494ce53296.png)

![Replacing a letter removes its old link on foot on an isolated Wayland display (test scored)](../media/cc/cc7e9e5dd7f57b2973ce05e48b69154a8a1044b6cfad35d12903bf71d2a0161d.png)

![Replacing a letter removes its old link on foot on an isolated Wayland display (test scored)](../media/65/65416cfb51c33bff1845d7d2e00fb55689b78e8c4744599244a95f494ce53296.png)

![Replacing a letter removes its old link on foot on an isolated Wayland display (test demo)](../media/91/9114cdd1d0ad241896db1593c042f5e378d029607ac59a211404a49d275d23a0.png)

![Replacing a letter removes its old link on foot on an isolated Wayland display (test demo)](../media/40/4071bf930c56f52bca4600d30731b5c0173f2a38fdae4ff918ea051681bce84c.png)

![Replacing a letter removes its old link on foot on an isolated Wayland display (test demo)](../media/9c/9c267f9e244cec2a5c17f4d20d66ff349d2145072a32c4843667d0d836d7dbc4.png)

![Replacing a letter removes its old link on foot on an isolated Wayland display (test demo)](../media/40/4071bf930c56f52bca4600d30731b5c0173f2a38fdae4ff918ea051681bce84c.png)

![Replacing a letter removes its old link on foot on an isolated Wayland display (test demo)](../media/9c/9c267f9e244cec2a5c17f4d20d66ff349d2145072a32c4843667d0d836d7dbc4.png)

![Replacing a letter removes its old link on foot on an isolated Wayland display (test demo)](../media/40/4071bf930c56f52bca4600d30731b5c0173f2a38fdae4ff918ea051681bce84c.png)

![Replacing a letter removes its old link on foot on an isolated Wayland display (test demo)](../media/9c/9c267f9e244cec2a5c17f4d20d66ff349d2145072a32c4843667d0d836d7dbc4.png)

![Replacing a letter removes its old link on foot on an isolated Wayland display (test demo)](../media/40/4071bf930c56f52bca4600d30731b5c0173f2a38fdae4ff918ea051681bce84c.png)

![Replacing a letter removes its old link on foot on an isolated Wayland display (test demo)](../media/d8/d8d196f884ea9eb8bf32647157cb507f60f62035378a90948ecf1368dfd1e562.png)

![Replacing a letter removes its old link on foot on an isolated Wayland display (test demo)](../media/86/86c94767c118905dab10d12bf6eff8604bb4bab0eaca767dc95d4632ac3d688b.png)

![Replacing a letter removes its old link on foot on an isolated Wayland display (test demo)](../media/d8/d8d196f884ea9eb8bf32647157cb507f60f62035378a90948ecf1368dfd1e562.png)

![Replacing a letter removes its old link on foot on an isolated Wayland display (test demo)](../media/86/86c94767c118905dab10d12bf6eff8604bb4bab0eaca767dc95d4632ac3d688b.png)

![Replacing a letter removes its old link on foot on an isolated Wayland display (test demo)](../media/d8/d8d196f884ea9eb8bf32647157cb507f60f62035378a90948ecf1368dfd1e562.png)

![Replacing a letter removes its old link on foot on an isolated Wayland display (test demo)](../media/86/86c94767c118905dab10d12bf6eff8604bb4bab0eaca767dc95d4632ac3d688b.png)

![Replacing a letter removes its old link on foot on an isolated Wayland display (test demo)](../media/d8/d8d196f884ea9eb8bf32647157cb507f60f62035378a90948ecf1368dfd1e562.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/osc8-hyperlinks/cells/overwrite-clears-link/README.md)

<sub>`osc8-hyperlinks/cells/overwrite-clears-link` · status draft · tests `osc8-hyperlinks/cells/overwrite-clears-link#scored` ✅, `osc8-hyperlinks/cells/overwrite-clears-link#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T174310Z-b67d`, primary cold run of a paired acquisition, recorded 2026-12-22T17:43:10Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `17162c25bf3f3747076198a8894719e7e0cd7b44`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment dfc3ff3b57fec21ed487234384a7b68b62223215c3a256106462499023e80dc3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="osc8-hyperlinks-parser-st-keeps-control-text-invisible"></a>

## ✅ Link instructions stay invisible

The demo writes A, asks for a link on B, then closes the link setting and writes C. The address and the invisible instructions must not appear as extra text, even if the terminal ignores the link request.

**What you should see:** Row 6 must start with ABC followed by blank space. The expected line below also says ABC. This picture checks visible text only; it cannot show whether B has a stored link.

![Link instructions stay invisible on foot on an isolated Wayland display (test demo)](../media/f3/f3eda1ca7a39fb0b5d07a875ee18b80650c3670a65a7969aec79fff779347e61.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/osc8-hyperlinks/parser/st-keeps-control-text-invisible/README.md)

<sub>`osc8-hyperlinks/parser/st-keeps-control-text-invisible` · status draft · tests `osc8-hyperlinks/parser/st-keeps-control-text-invisible#scored` ✅, `osc8-hyperlinks/parser/st-keeps-control-text-invisible#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T185435Z-23da`, primary cold run of a paired acquisition, recorded 2026-12-19T18:54:35Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 4d3268a798f92e63537711882f313e3b8f5e39e310032b2571ba50108464e128.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

## The numbers

**Det-score** is the share of behaviours with a definite answer that passed: passes divided by passes, failures, documented deviations and missing required features. It shows as — when fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead.

**Coverage** is the share of the behaviours that apply to this terminal whose outcome could be determined at all; the rest could not be observed or the test hit an error.

The **measured set** counts every behaviour whose rule can be scored: verified rules, rules still being verified, rules awaiting re-verification and drafts. A measurement records what the terminal did, not how recently the rule was checked. Results for a rule that is disputed or unsettled are shown but never scored. The **verified-only set** counts only the behaviours whose rule is verified today.

Each table has one row for the whole standard and one row per standard its behaviours come from; *(own)* marks the behaviours that standard defines itself or changes for this one, and another standard appears only when it contributes behaviours to that set. The columns count behaviours: *n* in the set, then *pass*, *fail*, *dev* (deviates in a documented way), *unsup* (a required feature is missing), *unobs* (could not be observed), *n/a* (does not apply to this terminal) and *err* (the test could not run).

The **probe** records what the terminal said about itself when asked (its device attributes, version and screen size); it is reported, never scored.

### Measured set

Statuses counted: verified, verified-provisional, awaiting-reverification, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| osc8-hyperlinks | — (5/5, n<10) | 100% (5/5) | 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 |
| osc8-hyperlinks (own) | — (5/5, n<10) | 100% (5/5) | 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| osc8-hyperlinks | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| osc8-hyperlinks (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-22T174310Z-b67d`: primary cold run of a paired acquisition · no level limit · 4 behaviours
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- terminal's own screen copy: `:foot`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- For these hyperlink checks only, ttest bound F8 to Foot’s URL copy mode. It located the underlined cells between two fresh links, checked each copied address against the bytes received by the application, and verified that the screen returned unchanged. The clipboard was private. No address was opened.
- Run `2026-12-22T174026Z-d4f7`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- terminal's own screen copy: `:foot`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- For these hyperlink checks only, ttest bound F8 to Foot’s URL copy mode. It located the underlined cells between two fresh links, checked each copied address against the bytes received by the application, and verified that the screen returned unchanged. The clipboard was private. No address was opened.
- Run `2026-12-19T185435Z-23da`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- terminal's own plain text copy: `:foot`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- For text checks, Foot sends the visible screen through pipe-visible to a private file. Before each test ttest checks a fresh marker, the right edge and the cleared screen. This reader covers 24 rows and cannot verify cell attributes.

</details>
