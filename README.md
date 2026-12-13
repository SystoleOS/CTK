# CTK — SystoleOS fork

This is **not** the official CTK repository.  It is the [SystoleOS](https://github.com/SystoleOS/guix-systole) fork of [commontk/CTK](https://github.com/commontk/CTK), the Common Toolkit.

SystoleOS packages CTK in the [guix-systole](https://github.com/SystoleOS/guix-systole) Guix channel.  This fork is where the patches the channel applies are kept as git commits, on top of the exact upstream commit the package builds, so that they can be reviewed, rebased onto new upstream versions and contributed back upstream.

## Branches

| Branch | On top of (upstream) | guix-systole package | Vendored as |
|---|---|---|---|
| [`Systole-patches-5.12`](https://github.com/SystoleOS/CTK/tree/Systole-patches-5.12) | `5056664a20` | `ctk-for-slicer-5.12` | `systole/systole/packages/patches/ctk/ (0002, 0006-0009)` |
| [`Systole-patches-5.10`](https://github.com/SystoleOS/CTK/tree/Systole-patches-5.10) | `82cae57816` | `ctk-for-slicer-5.10` | `systole/systole/packages/patches/ctk/ (0001-0005)` |
| [`Systole-patches-5.8`](https://github.com/SystoleOS/CTK/tree/Systole-patches-5.8) | `82cae57816` | `ctk` | `systole/systole/packages/patches/ctk/ (0001-0003)` |

Branches under `archive/` are superseded patch branches, kept for their history.  Other branches come from upstream.

## Changing a patch

guix-systole does not fetch from this fork: it vendors the patches.  A patch branch is always the upstream commit plus exactly the vendored patches, so to change one:

1. commit on (or rebase) the patch branch;
2. regenerate the vendored series from it, e.g. `git format-patch --zero-commit --no-signature -o <guix-systole>/<dir> <upstream-commit>..<branch>`;
3. build the package and send the change to guix-systole.

## Contributing

Changes that make sense for everyone belong upstream: open them against [commontk/CTK](https://github.com/commontk/CTK).  Issues with the SystoleOS packaging go to [guix-systole](https://github.com/SystoleOS/guix-systole/issues).
