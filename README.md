# Fixik

**Fixik — experimental Windows compatibility and graphics-performance project.**

Fixik is an independent fork and development project focused on compatibility, frame pacing, texture streaming, memory management, and graphics performance for a Windows runtime.

## Project goals

- Improve stability and reduce hangs, rendering errors, and device-loss problems.
- Investigate CPU-side bottlenecks, frame-time spikes, and stuttering.
- Improve texture loading, streaming, and memory-pressure handling.
- Reduce unnecessary copies and GPU/CPU synchronization where safe.
- Make tests repeatable and report measured results honestly.

## Current status

Fixik is experimental and not a finished consumer release. The source now builds a Fixik-named runtime and launcher. Internal crate namespaces and tuning switches retain their inherited names while compatibility aliases and migrations are tested. The code is being audited and modified. No performance gains are claimed for Fixik until measured on a reproducible test and hardware.

## Build on Windows

Requirements:
- Windows 10/11 64-bit.
- Rust toolchain from `rust-toolchain.toml`.
- Visual Studio Build Tools with C++ workload.
- PowerShell.

From the repository root:

```powershell
cargo build --release --locked -p fixik
.\scripts\build-launcher.ps1
```

The launcher output is `target\launcher\Fixik.exe`. The runtime executable is `fixik.exe` (Windows displays it as Fixik). Internal crate namespaces retain their inherited `victory_*` names for now.

For a local configuration file, copy `fixik.example.toml` to `fixik.toml` and edit the paths to your own files. The new `FIXIK_*` path variables take priority; legacy `VICTORY_*` configuration variables and existing cache/data folders remain supported during migration.

For a packaged release folder and ZIP:

```powershell
.\scripts\build-launcher.ps1 -Package
```

The package is created in `target\fixik-windows-x64` and contains the Fixik launcher, runtime, README, and license. No game files or proprietary SDKs are bundled.

To run the runtime with the Fixik preset:

```powershell
.\scripts\play-fixik.ps1 -Exe 'D:\Path\To\Your\Own\Game.exe'
```

The script uses experimental settings; modify or disable individual `VICTORY_*` environment switches via `-More` when troubleshooting. Do not run as administrator unless a specific documented requirement demands it.

## Configuration migration\n\nThe runtime accepts the new `FIXIK_CONFIG`, `FIXIK_GAME_DIR`, `FIXIK_CACHE_DIR`, `FIXIK_DATA_DIR`, and `FIXIK_TEST_TITLES` variables. Old `VICTORY_*` path variables still work as fallbacks. Existing `%LOCALAPPDATA%\\victory\\cache` and `data` folders are reused if the corresponding Fixik folders do not exist; no cache is forcibly deleted.\n\n## Verification

GitHub Actions runs on Windows and checks:
- Clippy for workspace targets.
- Release runtime build.
- Fixik launcher build.
- Clippy with all features enabled.
- Workspace tests.

CI passing is necessary, but it does not prove that the application runs correctly on every GPU. Hardware testing and reproducible performance logs are required.

## Experiments and reporting

Every change should explain its purpose, failure mode it addresses, and how it was verified. For performance work, report comparable frame-time data (not just average FPS), hardware, settings, scene, and test duration. Separate code correctness from visual and performance verification.

## Legal, upstream and notices

Fixik derives from the [VIctory](https://github.com/Marvisak/VIctory) project and incorporates work from the [FoxHound](https://github.com/readmet3xt-lab/foxhound) fork. The inherited source is distributed under **GPL-3.0-or-later**. Required copyright, license, and attribution notices are retained in the source and [LICENSE](LICENSE). Modifications and redistribution must comply with those terms.

Fixik is an independent project. It is not affiliated with or endorsed by the upstream authors, any game publisher, Microsoft/Xbox, NVIDIA, or AMD.

**No game files, copyrighted game assets, proprietary SDKs, or original game executables are distributed here.** Use only software and files you are legally entitled to use. Experimental builds are provided without warranty and used at your own risk.
