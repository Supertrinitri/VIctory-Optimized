# VIctory-Optimized

Experimental VIctory performance optimizations for Windows.

Maintained by **Supertrinitri**.

## Latest version: v0.1.1-alpha

This update introduces an automatic installer.
No manual patching or Git checkout is required.

## Requirements

- Windows 11 64-bit.
- Git for Windows.
- Rust and Cargo with the MSVC toolchain.
- Visual Studio Build Tools with Desktop development with C++.
- DirectX 12 compatible GPU.
- A legally obtained, compatible Xbox Series X game dump.

Download the required tools:

- Git: https://git-scm.com/download/win
- Rust: https://rustup.rs/
- Visual Studio Build Tools: https://visualstudio.microsoft.com/downloads/

## Automatic installation

1. Download the latest release ZIP.
2. Extract all files into a folder.
3. Run Install-VIctory-Optimized.bat.
4. Wait until compilation finishes successfully.
5. Run Play-VIctory-Optimized.bat.
6. Enter the full path to your game executable.

The installer automatically downloads the upstream source,
checks out the compatible commit, validates and applies the
optimization patch, and compiles victory.exe.

Do not apply the patch to an arbitrary upstream version.

## Performance optimizations

- Graphics root constant reuse.
- Reduced temporary allocations.
- GPU upload heaps when supported.
- Memory transfer optimizations.
- Experimental 720p performance preset.
- Independent cache and save directories.

## Tested hardware

- Intel Core i5-10400F.
- NVIDIA GeForce RTX 5060 8GB.
- 16GB DDR4 RAM.
- Windows 11.
- Resizable BAR enabled.

Approximately 4 FPS in selected gameplay scenes.
Performance varies depending on hardware and scene complexity.

## Installation validation

The automatic installer was successfully tested using
a fresh upstream clone on November 26, 2026.

The clean build completed in 1 minute and 28 seconds.

## Manual installation

git clone https://github.com/fxceless/victory-gta6.git
cd victory-gta6
git checkout --detach 32b31f7

Apply VIctory-Optimized-v0.1.0-alpha.patch from this repository.

cargo build --locked --profile diag -p victory --features diagnostics

Copy target/diag/victory.exe next to the launcher.

## Technologies and development

- Rust
- Direct3D 12
- Windows Batch
- PowerShell
- ChatGPT
- Astra
- Codex

Development and testing coordinated by Supertrinitri.

## Limitations

This is experimental software.
Crashes, graphical issues and high memory usage may occur.

The automatic installer has been build-tested.
The newly generated executable has not been separately gameplay-tested.

The source directory contains modified Rust source references.
Use the installer or patch to build the complete project.

## Credits and license

Upstream project:
https://github.com/fxceless/victory-gta6

Compatible upstream commit: 32b31f7.

Original authors retain their respective copyrights.
Distributed modifications are licensed under GPLv3.

No game files, saves, proprietary tables or compiled game
executables are distributed in this repository.
