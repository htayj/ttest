# How Rio in an isolated X11 window did against OSC 8 hyperlinks

Rio running on a private display with a fixed font and a fresh configuration, drawn by the software Vulkan driver. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 5 behaviours: 5 pass.

<sub>Verification of the rules themselves: 5 draft.</sub>

<sub>ttest scorecard · terminal `rio` 0.5.28 · standard `osc8-hyperlinks`</sub>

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

![Closing a link twice leaves ordinary text on Rio in an isolated X11 window (test demo)](../media/e0/e062f63e5dcdec9e4090d46de993c2b5789628d28e617bb8c10465f1b3a9abaa.png)

![Closing a link twice leaves ordinary text on Rio in an isolated X11 window (test demo)](../media/57/57e84cb9084279a7bbd02fdf3063ac5a7ec22e64719955bf872764cfd9fc7038.png)

![Closing a link twice leaves ordinary text on Rio in an isolated X11 window (test demo)](../media/27/27b53d6f1c5b10ddb6e9bc3c63fcf7b1ef299d89c56865b9c876edc192549f83.png)

![Closing a link twice leaves ordinary text on Rio in an isolated X11 window (test demo)](../media/57/57e84cb9084279a7bbd02fdf3063ac5a7ec22e64719955bf872764cfd9fc7038.png)

![Closing a link twice leaves ordinary text on Rio in an isolated X11 window (test scored)](../media/75/75bc7e8133c5912190729a0d712dfc10fa6fb0db32799a36d2017dd5e04a2c85.png)

![Closing a link twice leaves ordinary text on Rio in an isolated X11 window (test scored)](../media/5d/5da70fd6f3447e7274c399cfd740d8afcfb87b7d1551d02b29cfb79ba26e555a.png)

![Closing a link twice leaves ordinary text on Rio in an isolated X11 window (test scored)](../media/75/75bc7e8133c5912190729a0d712dfc10fa6fb0db32799a36d2017dd5e04a2c85.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/osc8-hyperlinks/cells/close-already-closed/README.md)

<sub>`osc8-hyperlinks/cells/close-already-closed` · status draft · tests `osc8-hyperlinks/cells/close-already-closed#demo` ✅, `osc8-hyperlinks/cells/close-already-closed#scored` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T174646Z-9f5c`, primary cold run of a paired acquisition, recorded 2026-12-22T17:46:46Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `17162c25bf3f3747076198a8894719e7e0cd7b44`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 1585b744ad6db8deb9208595063faf5d22a62e9941c2fcaccde4df22b738fbbb.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="osc8-hyperlinks-cells-direct-switch-changes-target"></a>

## ✅ Switching directly to a different link

The demo prints A with one destination, changes directly to a second destination and prints B, then closes the link setting.

**What you should see:** Row 6 contains AB. The expected lines list a different reserved destination for each letter. Cell URI readback checks the difference; identical-looking letters in a screenshot do not prove it.

![Switching directly to a different link on Rio in an isolated X11 window (test demo)](../media/bc/bc24a30b235c7ebbab49f8d053bc9df4e3e87a7478f57a5101a86e292ea27a54.png)

![Switching directly to a different link on Rio in an isolated X11 window (test demo)](../media/db/dbe3c49806ecff0c44f75861d469f166c8744819d83ad3256bac7500a8f3b859.png)

![Switching directly to a different link on Rio in an isolated X11 window (test demo)](../media/be/bea5fdda3318d1d3f2f5213112ae46604cdaa1c7964e183b43af94407e8ffdc4.png)

![Switching directly to a different link on Rio in an isolated X11 window (test demo)](../media/db/dbe3c49806ecff0c44f75861d469f166c8744819d83ad3256bac7500a8f3b859.png)

![Switching directly to a different link on Rio in an isolated X11 window (test demo)](../media/be/bea5fdda3318d1d3f2f5213112ae46604cdaa1c7964e183b43af94407e8ffdc4.png)

![Switching directly to a different link on Rio in an isolated X11 window (test demo)](../media/db/dbe3c49806ecff0c44f75861d469f166c8744819d83ad3256bac7500a8f3b859.png)

![Switching directly to a different link on Rio in an isolated X11 window (test demo)](../media/be/bea5fdda3318d1d3f2f5213112ae46604cdaa1c7964e183b43af94407e8ffdc4.png)

![Switching directly to a different link on Rio in an isolated X11 window (test demo)](../media/db/dbe3c49806ecff0c44f75861d469f166c8744819d83ad3256bac7500a8f3b859.png)

![Switching directly to a different link on Rio in an isolated X11 window (test demo)](../media/6c/6c51009d2689d3fa83524183b75e318719d1ca389b19a38f66422ac05ccb041d.png)

![Switching directly to a different link on Rio in an isolated X11 window (test demo)](../media/c7/c70d1ef552f89f61e76082356d48bb4c3a68ce7afe481290875649eee67ecb80.png)

![Switching directly to a different link on Rio in an isolated X11 window (test demo)](../media/6c/6c51009d2689d3fa83524183b75e318719d1ca389b19a38f66422ac05ccb041d.png)

![Switching directly to a different link on Rio in an isolated X11 window (test demo)](../media/c7/c70d1ef552f89f61e76082356d48bb4c3a68ce7afe481290875649eee67ecb80.png)

![Switching directly to a different link on Rio in an isolated X11 window (test demo)](../media/6c/6c51009d2689d3fa83524183b75e318719d1ca389b19a38f66422ac05ccb041d.png)

![Switching directly to a different link on Rio in an isolated X11 window (test demo)](../media/c7/c70d1ef552f89f61e76082356d48bb4c3a68ce7afe481290875649eee67ecb80.png)

![Switching directly to a different link on Rio in an isolated X11 window (test demo)](../media/6c/6c51009d2689d3fa83524183b75e318719d1ca389b19a38f66422ac05ccb041d.png)

![Switching directly to a different link on Rio in an isolated X11 window (test scored)](../media/3c/3cc6e90b9cd8d6d93118dff4204a3dae30917c6aefbe8379b0ed03cfeee9f9b6.png)

![Switching directly to a different link on Rio in an isolated X11 window (test scored)](../media/a3/a3d2c1d6032ef2a838c772711e6a3b8a908a1e8eee1eb152a085ade496ef55ee.png)

![Switching directly to a different link on Rio in an isolated X11 window (test scored)](../media/3c/3cc6e90b9cd8d6d93118dff4204a3dae30917c6aefbe8379b0ed03cfeee9f9b6.png)

![Switching directly to a different link on Rio in an isolated X11 window (test scored)](../media/a3/a3d2c1d6032ef2a838c772711e6a3b8a908a1e8eee1eb152a085ade496ef55ee.png)

![Switching directly to a different link on Rio in an isolated X11 window (test scored)](../media/3c/3cc6e90b9cd8d6d93118dff4204a3dae30917c6aefbe8379b0ed03cfeee9f9b6.png)

![Switching directly to a different link on Rio in an isolated X11 window (test scored)](../media/a3/a3d2c1d6032ef2a838c772711e6a3b8a908a1e8eee1eb152a085ade496ef55ee.png)

![Switching directly to a different link on Rio in an isolated X11 window (test scored)](../media/3c/3cc6e90b9cd8d6d93118dff4204a3dae30917c6aefbe8379b0ed03cfeee9f9b6.png)

![Switching directly to a different link on Rio in an isolated X11 window (test scored)](../media/e3/e33baf07e10016d32726ae8eb1406683c54af217e8ad2010b09ce3a5166c9b74.png)

![Switching directly to a different link on Rio in an isolated X11 window (test scored)](../media/a8/a82da4dde30986dce9203eacaa660abde6d63d1d667264a9fab8416885c76117.png)

![Switching directly to a different link on Rio in an isolated X11 window (test scored)](../media/e3/e33baf07e10016d32726ae8eb1406683c54af217e8ad2010b09ce3a5166c9b74.png)

![Switching directly to a different link on Rio in an isolated X11 window (test scored)](../media/a8/a82da4dde30986dce9203eacaa660abde6d63d1d667264a9fab8416885c76117.png)

![Switching directly to a different link on Rio in an isolated X11 window (test scored)](../media/e3/e33baf07e10016d32726ae8eb1406683c54af217e8ad2010b09ce3a5166c9b74.png)

![Switching directly to a different link on Rio in an isolated X11 window (test scored)](../media/a8/a82da4dde30986dce9203eacaa660abde6d63d1d667264a9fab8416885c76117.png)

![Switching directly to a different link on Rio in an isolated X11 window (test scored)](../media/e3/e33baf07e10016d32726ae8eb1406683c54af217e8ad2010b09ce3a5166c9b74.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/osc8-hyperlinks/cells/direct-switch-changes-target/README.md)

<sub>`osc8-hyperlinks/cells/direct-switch-changes-target` · status draft · tests `osc8-hyperlinks/cells/direct-switch-changes-target#demo` ✅, `osc8-hyperlinks/cells/direct-switch-changes-target#scored` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T174646Z-9f5c`, primary cold run of a paired acquisition, recorded 2026-12-22T17:46:46Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `17162c25bf3f3747076198a8894719e7e0cd7b44`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 1585b744ad6db8deb9208595063faf5d22a62e9941c2fcaccde4df22b738fbbb.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor"></a>

## ✅ A link stops before the next letter

The demo prints a linked A, closes the link setting, and prints B immediately next to it. A points to the reserved example address and B has no link.

**What you should see:** Row 6 contains AB. The expected lines name A's destination and say B has no link. Only cell URI readback, not the visible letters or their styling, checks those destinations.

![A link stops before the next letter on Rio in an isolated X11 window (test demo)](../media/ed/eda4f3a9c704ce00e29864409085012f1bdc4e7472512385e013b994f4a5cf54.png)

![A link stops before the next letter on Rio in an isolated X11 window (test demo)](../media/45/45d06dc169096a6787bf5a2ad4f1dc965b4517a2267d884e42cf6cc27ef7d36a.png)

![A link stops before the next letter on Rio in an isolated X11 window (test demo)](../media/17/17a602b26352928bb9fd1e5692c950a0cbcaf46dd86f040f628dd3567bbc7087.png)

![A link stops before the next letter on Rio in an isolated X11 window (test demo)](../media/45/45d06dc169096a6787bf5a2ad4f1dc965b4517a2267d884e42cf6cc27ef7d36a.png)

![A link stops before the next letter on Rio in an isolated X11 window (test demo)](../media/17/17a602b26352928bb9fd1e5692c950a0cbcaf46dd86f040f628dd3567bbc7087.png)

![A link stops before the next letter on Rio in an isolated X11 window (test demo)](../media/45/45d06dc169096a6787bf5a2ad4f1dc965b4517a2267d884e42cf6cc27ef7d36a.png)

![A link stops before the next letter on Rio in an isolated X11 window (test demo)](../media/92/9201658282a73dd3d6e2af7d79a6d88035030ea90fca84ad975c9dad3a9fed7e.png)

![A link stops before the next letter on Rio in an isolated X11 window (test demo)](../media/73/7360679c7f853b4baa653eade5b559646d4e6ffaf9c6f6d121751d515b7adce8.png)

![A link stops before the next letter on Rio in an isolated X11 window (test demo)](../media/92/9201658282a73dd3d6e2af7d79a6d88035030ea90fca84ad975c9dad3a9fed7e.png)

![A link stops before the next letter on Rio in an isolated X11 window (test demo)](../media/73/7360679c7f853b4baa653eade5b559646d4e6ffaf9c6f6d121751d515b7adce8.png)

![A link stops before the next letter on Rio in an isolated X11 window (test demo)](../media/92/9201658282a73dd3d6e2af7d79a6d88035030ea90fca84ad975c9dad3a9fed7e.png)

![A link stops before the next letter on Rio in an isolated X11 window (test scored)](../media/95/95efd8ac5bbaa58ff1d3beda3b7ae515c0069c255e69da3589d2be347d1bd262.png)

![A link stops before the next letter on Rio in an isolated X11 window (test scored)](../media/e7/e79d8958642b9b3b081f92d96404060bf260c7ab832dabf9b1f8b30d151c107c.png)

![A link stops before the next letter on Rio in an isolated X11 window (test scored)](../media/95/95efd8ac5bbaa58ff1d3beda3b7ae515c0069c255e69da3589d2be347d1bd262.png)

![A link stops before the next letter on Rio in an isolated X11 window (test scored)](../media/e7/e79d8958642b9b3b081f92d96404060bf260c7ab832dabf9b1f8b30d151c107c.png)

![A link stops before the next letter on Rio in an isolated X11 window (test scored)](../media/95/95efd8ac5bbaa58ff1d3beda3b7ae515c0069c255e69da3589d2be347d1bd262.png)

![A link stops before the next letter on Rio in an isolated X11 window (test scored)](../media/06/06d75449331e1c9f9de3994e573a6c97cb581397a2fa7b1bedec513b109db11d.png)

![A link stops before the next letter on Rio in an isolated X11 window (test scored)](../media/45/45c71425099baaebbcae379b4ff38bc152a7f7af674e58f448061dbd0a3aa4d3.png)

![A link stops before the next letter on Rio in an isolated X11 window (test scored)](../media/06/06d75449331e1c9f9de3994e573a6c97cb581397a2fa7b1bedec513b109db11d.png)

![A link stops before the next letter on Rio in an isolated X11 window (test scored)](../media/45/45c71425099baaebbcae379b4ff38bc152a7f7af674e58f448061dbd0a3aa4d3.png)

![A link stops before the next letter on Rio in an isolated X11 window (test scored)](../media/06/06d75449331e1c9f9de3994e573a6c97cb581397a2fa7b1bedec513b109db11d.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor/README.md)

<sub>`osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor` · status draft · tests `osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor#demo` ✅, `osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor#scored` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T174646Z-9f5c`, primary cold run of a paired acquisition, recorded 2026-12-22T17:46:46Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `17162c25bf3f3747076198a8894719e7e0cd7b44`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 1585b744ad6db8deb9208595063faf5d22a62e9941c2fcaccde4df22b738fbbb.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="osc8-hyperlinks-cells-overwrite-clears-link"></a>

## ✅ Replacing a letter removes its old link

The demo paints linked AB, closes the link setting, moves back over A and replaces it with an ordinary X. B is left untouched.

**What you should see:** Row 6 contains XB. X should have no link, while B still points to the expected address printed below. The library checks cell URIs; the window picture cannot establish them.

![Replacing a letter removes its old link on Rio in an isolated X11 window (test scored)](../media/a2/a2563d97b9cc8ddcb0bf538f7c5f9714e6ff6f4176aa724d7be917e631ba3236.png)

![Replacing a letter removes its old link on Rio in an isolated X11 window (test scored)](../media/6b/6bb4352cdd069d01ba70f8d5009c61aaecae999a7aaa53d700542dd06bc71d68.png)

![Replacing a letter removes its old link on Rio in an isolated X11 window (test scored)](../media/a2/a2563d97b9cc8ddcb0bf538f7c5f9714e6ff6f4176aa724d7be917e631ba3236.png)

![Replacing a letter removes its old link on Rio in an isolated X11 window (test scored)](../media/6b/6bb4352cdd069d01ba70f8d5009c61aaecae999a7aaa53d700542dd06bc71d68.png)

![Replacing a letter removes its old link on Rio in an isolated X11 window (test scored)](../media/a2/a2563d97b9cc8ddcb0bf538f7c5f9714e6ff6f4176aa724d7be917e631ba3236.png)

![Replacing a letter removes its old link on Rio in an isolated X11 window (test scored)](../media/46/46f9f6b514087d6546ba19b744e0632f923fbe0a4e2df0d81edfa4647fbbb1f5.png)

![Replacing a letter removes its old link on Rio in an isolated X11 window (test scored)](../media/f8/f84a042e8ff7ada8b739b0842d769e3c78db0f05dbb3138ee21ab54caf1d2172.png)

![Replacing a letter removes its old link on Rio in an isolated X11 window (test scored)](../media/46/46f9f6b514087d6546ba19b744e0632f923fbe0a4e2df0d81edfa4647fbbb1f5.png)

![Replacing a letter removes its old link on Rio in an isolated X11 window (test scored)](../media/f8/f84a042e8ff7ada8b739b0842d769e3c78db0f05dbb3138ee21ab54caf1d2172.png)

![Replacing a letter removes its old link on Rio in an isolated X11 window (test scored)](../media/46/46f9f6b514087d6546ba19b744e0632f923fbe0a4e2df0d81edfa4647fbbb1f5.png)

![Replacing a letter removes its old link on Rio in an isolated X11 window (test demo)](../media/02/02b1ac02532d7bf6dc39cd75a79aca23a62a7b0f4891aba24142631934ce2827.png)

![Replacing a letter removes its old link on Rio in an isolated X11 window (test demo)](../media/21/21d4d7676ba904631b5bf9f64d71af53f1a90d5f5cf202e53389410c7a905e60.png)

![Replacing a letter removes its old link on Rio in an isolated X11 window (test demo)](../media/71/719569d7358c09fc0b17c6d6c7059a1899ee34ffe0ed70198477cc4980f10c01.png)

![Replacing a letter removes its old link on Rio in an isolated X11 window (test demo)](../media/21/21d4d7676ba904631b5bf9f64d71af53f1a90d5f5cf202e53389410c7a905e60.png)

![Replacing a letter removes its old link on Rio in an isolated X11 window (test demo)](../media/71/719569d7358c09fc0b17c6d6c7059a1899ee34ffe0ed70198477cc4980f10c01.png)

![Replacing a letter removes its old link on Rio in an isolated X11 window (test demo)](../media/21/21d4d7676ba904631b5bf9f64d71af53f1a90d5f5cf202e53389410c7a905e60.png)

![Replacing a letter removes its old link on Rio in an isolated X11 window (test demo)](../media/2c/2cb6398a7a9da3894e075f44b10d92fb0d93647fc0a7343e5f139e7c90346d75.png)

![Replacing a letter removes its old link on Rio in an isolated X11 window (test demo)](../media/d0/d00f88064a43c1225b176769639cff1dea0b25e594a402ae8cba550986eb0c9f.png)

![Replacing a letter removes its old link on Rio in an isolated X11 window (test demo)](../media/2c/2cb6398a7a9da3894e075f44b10d92fb0d93647fc0a7343e5f139e7c90346d75.png)

![Replacing a letter removes its old link on Rio in an isolated X11 window (test demo)](../media/d0/d00f88064a43c1225b176769639cff1dea0b25e594a402ae8cba550986eb0c9f.png)

![Replacing a letter removes its old link on Rio in an isolated X11 window (test demo)](../media/2c/2cb6398a7a9da3894e075f44b10d92fb0d93647fc0a7343e5f139e7c90346d75.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/osc8-hyperlinks/cells/overwrite-clears-link/README.md)

<sub>`osc8-hyperlinks/cells/overwrite-clears-link` · status draft · tests `osc8-hyperlinks/cells/overwrite-clears-link#scored` ✅, `osc8-hyperlinks/cells/overwrite-clears-link#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T174646Z-9f5c`, primary cold run of a paired acquisition, recorded 2026-12-22T17:46:46Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `17162c25bf3f3747076198a8894719e7e0cd7b44`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 1585b744ad6db8deb9208595063faf5d22a62e9941c2fcaccde4df22b738fbbb.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="osc8-hyperlinks-parser-st-keeps-control-text-invisible"></a>

## ✅ Link instructions stay invisible

The demo writes A, asks for a link on B, then closes the link setting and writes C. The address and the invisible instructions must not appear as extra text, even if the terminal ignores the link request.

**What you should see:** Row 6 must start with ABC followed by blank space. The expected line below also says ABC. This picture checks visible text only; it cannot show whether B has a stored link.

![Link instructions stay invisible on Rio in an isolated X11 window (test demo)](../media/cd/cd29b324ed2d8e03a76b573ef060483b390751d0a0f5e6450ec1cc9ed60aeb65.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/osc8-hyperlinks/parser/st-keeps-control-text-invisible/README.md)

<sub>`osc8-hyperlinks/parser/st-keeps-control-text-invisible` · status draft · tests `osc8-hyperlinks/parser/st-keeps-control-text-invisible#scored` ✅, `osc8-hyperlinks/parser/st-keeps-control-text-invisible#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T185454Z-8e42`, primary cold run of a paired acquisition, recorded 2026-12-19T18:54:54Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 17dc23a07f92e35a3185d6f289cf457b7208f3c1597c2d467beac3a8b7770158.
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

- Run `2026-12-22T174646Z-9f5c`: primary cold run of a paired acquisition · no level limit · 4 behaviours
- device attributes (DA1): `?62;4;6;22;52c`
- secondary device attributes (DA2): `>0;528;1c`
- version (XTVERSION): `Rio 0.5.28`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- terminal's own screen copy: `:rio`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- For these hyperlink checks only, ttest bound F8 to Rio’s Copy hints for stored links. It checked the start and extent of each highlight against a fresh control, copied each address by its label on the private display, and checked that the original screen returned. No address was opened.
- Run `2026-12-22T174057Z-c850`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?62;4;6;22;52c`
- secondary device attributes (DA2): `>0;528;1c`
- version (XTVERSION): `Rio 0.5.28`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- terminal's own screen copy: `:rio`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- For these hyperlink checks only, ttest bound F8 to Rio’s Copy hints for stored links. It checked the start and extent of each highlight against a fresh control, copied each address by its label on the private display, and checked that the original screen returned. No address was opened.
- Run `2026-12-19T185454Z-8e42`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?62;4;6;22;52c`
- secondary device attributes (DA2): `>0;528;1c`
- version (XTVERSION): `Rio 0.5.28`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- terminal's own plain text copy: `:rio`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- For plain text checks, ttest selects the 24 visible rows as a rectangle on the private X11 display. It checks a fresh marker, the rightmost column and the cleared screen before each test. Each read requires a new selection and verified release. This reader cannot verify cell attributes.

</details>
