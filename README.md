# homebrew-tap

Homebrew casks for [Azzurro](https://azzurro.blue/),
[Patina](https://patina.video/) and [rPGP](https://rpgp.app/) on macOS, and
formulas for [brb](https://github.com/jzbz/brb) and
[gflex](https://github.com/jzbz/gflex) on Linux.

    brew tap jzbz/tap
    brew install --cask azzurro
    brew install --cask patina
    brew install --cask rpgp
    brew install brb
    brew install gflex

or, without tapping first:

    brew install --cask jzbz/tap/azzurro
    brew install --cask jzbz/tap/patina
    brew install --cask jzbz/tap/rpgp
    brew install jzbz/tap/brb
    brew install jzbz/tap/gflex

One tap rather than one per app: a tap is only a repository with `Casks/` and
`Formula/` directories, nothing in it is per-project, and a second one would be
a second thing to tap for no gain.

Each cask is generated from a template kept in the app's own repository, under
`packaging/homebrew/`, by a script that writes nothing until the release checks
out. It downloads the published macOS zip and the release's `SHA256SUMS` and
`SHA256SUMS.asc`, requires exactly one good signature over the sums by the
release key, named by its full fingerprint, and then requires the zip's one line
in them to match the zip's hash. A file that cannot be fetched, a missing line
or a mismatch stops it, and no cask comes out. The Linux formulas pin the
published static binaries (and `brb.sh`) against the same signed `SHA256SUMS`
files.

So every hash in this repository was checked against the release key's signature
when written, but neither a cask nor a formula carries a signature of its own:
what a Homebrew user trusts is this repository's git history (and Apple's notary
for the macOS casks). The `SHA256SUMS.asc` on each release is the one artifact
that survives a compromise of either, and verifying it is worth doing by hand.
