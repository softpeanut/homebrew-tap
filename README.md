# Homebrew tap

Install CSV Preflight, a local CSV structure checker for Node.js 20 or newer:

```sh
brew install softpeanut/tap/csv-preflight
csv-preflight input.csv --output normalized.csv --report issues.csv
```

CSV Preflight checks encoding, quoted fields, headers, row widths, and duplicate rows. It keeps
processing local and refuses to overwrite existing output files. See the
[project documentation](https://github.com/softpeanut/csv-preflight) for its exact contract and
fixed-scope cleanup options.

The formula is pinned to an immutable upstream commit and checksum.
