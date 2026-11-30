# Fixik — FoxHound experimental copy

This repository is intended as a separate sandbox for experimenting with FoxHound, a GPL-3.0 project.

**Upstream:** https://github.com/readmet3xt-lab/foxhound
**Snapshot workflow:** `.github/workflows/copy-upstream.yml` (manual run from GitHub Actions)

The workflow copies the current upstream snapshot into this repository, excluding upstream Git metadata and upstream GitHub Actions workflows. It does not merge upstream history. After the snapshot, we can make experimental changes here without touching the original.

Please review upstream license and `docs/asset-policy.md`. This repo must not contain game dumps, extracted game assets, or proprietary NVIDIA SDK files.
