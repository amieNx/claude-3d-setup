# Knowledge base

Short rules that Claude reads when it needs them. Nothing here retrains Claude.

- `docs/` holds the rules, one subject per file.
- `VERSION` is the version of the whole set.
- `manifest.json` lists every file with its checksum. It is made by a script; do not edit it.

**To change a rule:** edit the file, raise `VERSION`, run `python scripts/build_manifests.py`, and commit.

| Change | Version |
|---|---|
| Wording only | 0.1.0 to 0.1.1 |
| New rule or new file | 0.1.0 to 0.2.0 |
| A rule now says the opposite | 0.x to 1.0.0 |

The company's own design QC files are **not** in this repository. Add them only after management approves.
