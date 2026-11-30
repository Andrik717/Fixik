# Fixik

**Fixik — experimental Windows compatibility and graphics-performance project.**

Fixik is an independent development sandbox focused on improving compatibility, frame pacing, texture streaming, memory management, and graphics performance for a Windows game runtime. The project is currently based on the open-source VIctory/FoxHound codebase and is being actively modified and tested.

> **Use only files and software you are legally entitled to use.** Fixik does not distribute game data, copyrighted assets, proprietary SDKs, or original game executables. Fixik is an unofficial project and is not affiliated with or endorsed by any game publisher, Microsoft/Xbox, NVIDIA, AMD, or the upstream authors.

## Project goals

- Improve stability and reduce hangs, rendering errors, and device-loss issues.
- Investigate CPU-side bottlenecks, frame-time spikes, and stuttering.
- Improve texture loading, streaming, and memory-pressure handling.
- Reduce unnecessary copies and GPU/CPU synchronization where safe.
- Make testing reproducible through automated CI checks.
- Document changes, known issues, and results instead of relying on guesses.

## Current status

This is a work in progress. The repository is a development snapshot, not a finished consumer release. Automated CI checks are being added; successful CI does not replace testing on real hardware. Performance improvements must be measured and verified before being described as achieved.

## Development and verification

The project uses Rust and targets Windows. CI runs workspace checks and tests on Windows, including Clippy with the default and all-feature configurations.

Check the **Actions** tab for the current verification status. Keep test results and hardware-specific measurements documented with the relevant changes.

## Experimental changes

Changes in this repository are independent experiments. They may be unstable, incomplete, or unsuitable for everyday use. Back up files and configuration before testing. Do not use unofficial builds that bundle game files or unknown DLLs.

## Upstream and licensing

Fixik is derived from the [VIctory](https://github.com/Marvisak/VIctory) project and incorporates code from the [FoxHound](https://github.com/readmet3xt-lab/foxhound) fork. The upstream code is distributed under **GPL-3.0-or-later**. This repository retains the applicable license and copyright notices; see [LICENSE](LICENSE) and notices in source files. Modifications and redistribution must comply with those terms.

Fixik is an independent experimental fork. The name, documentation, goals, and future changes here are maintained separately, while required upstream attribution and licensing information remain intact.

## Contributing / reporting issues

When reporting a problem, include:
- Windows version and hardware (CPU, GPU, RAM).
- Reproduction steps and whether the issue occurs consistently.
- Logs, crash details, or screenshots when available.
- Whether the issue is present in upstream or only in this experimental branch, if you have compared.

## Disclaimer

This project is provided without warranty. Use at your own risk. No game files or proprietary assets are included or supplied by this repository.
