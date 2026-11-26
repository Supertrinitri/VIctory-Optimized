# VIctory-Optimized v0.1.0-alpha

Maintained by Supertrinitri.

Experimental performance modifications for VIctory.

## Upstream

https://github.com/fxceless/victory-gta6

Base commit: 32b31f7

## Build instructions

Obtain the upstream source and required dependencies lawfully.
Check out commit 32b31f7 and apply the included patch:

    git apply VIctory-Optimized-v0.1.0-alpha.patch

Build using:

    cargo build --locked --profile diag -p victory --features diagnostics

Copy the resulting victory.exe next to the included launcher.

## Performance preset

- Xbox Series X
- 1280x720 resolution
- 48 performance settings
- Graphics root constant reuse
- GPU upload heaps when supported

Development testing achieved approximately 4 FPS in selected
gameplay scenes on an i5-10400F, RTX 5060 8 GB and 16 GB RAM.

Experimental software. Crashes and rendering issues may occur.

## License

GNU GPL v3 for the project code.
Original authors retain their respective copyrights.

This distribution does not include game files, compiled
executables or BCPack tables.
## Technologies and development tools

- **Rust:** Core runtime, GPU command processing and rendering optimizations.
- **Direct3D 12:** Graphics backend.
- **Batchfile:** Windows launcher and performance configuration.
- **PowerShell:** Development automation, benchmarking and diagnostics.
- **ChatGPT, Astra and Codex:** AI-assisted development, code analysis and optimization.
- **Supertrinitri:** Project maintainer, testing and development coordination.

## Source reference

The source directory contains the modified Rust files for reference.
It is not a standalone buildable project. Use the included patch
with the specified upstream commit to build the complete project.

Original source copyrights and GPL v3 licensing are retained.
Modifications by Supertrinitri, November 2026.
