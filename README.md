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