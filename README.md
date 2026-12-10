# MEGA PHgo runtime

This repository contains the PHgo-maintained command-line runtime based on MEGA 12.1. The runtime performs sequence alignment, evolutionary distance calculation, tree inference, bootstrap and Newick export for the `phytozome GO` desktop application.

## Ownership and relationship

- Main application: [KiriKirby/phytozome-go](https://github.com/KiriKirby/phytozome-go).
- Runtime integration contract: [phylogenetic tree runtime pipeline](https://github.com/KiriKirby/phytozome-go/blob/master/doc2/phylogenetic-tree/phgo-runtime-pipeline.md).
- MEGA source and runtime audit library: [component documentation](docs/README.md).
- Runtime source: `MEGA12.1-source/PHgoRuntime/` plus the MEGA 12.1 units it calls.
- The Windows release currently reuses the already-built PHgo runtime and its MEGA-distributed MUSCLE binary from the main app bundle. Each release records hashes for both files.
- Linux builds use Lazarus/FPC on Linux. The Linux runtime and its MUSCLE executable are packaged together as `phytozome-go_mega-phgo-runtime_linux_amd64.tar.gz`.

## Build on Linux

Install Free Pascal and Lazarus with the LCL no-GUI interface, plus `git`, `curl`, `g++`, `make`, and Python 3. Then run:

```sh
./build-runtime.sh linux-amd64
./build-muscle-linux.sh
./package-runtime.sh linux-amd64
```

The runtime executable is written to `dist/linux-amd64/mega-phgo-runtime`; the pinned MUSCLE 5.3 build is written beside it as `muscleUnix64.exe`. The build uses a generic x86-64 target so it can run on Linux amd64 systems with older CPUs than the build host. Packaging runs the PHgo runtime probe, checks the MUSCLE version, writes `mega-phgo-runtime_linux_amd64.tar.gz`, and records its SHA-256 in `SHA256SUMS.txt`.

The PHgo runtime is a GPLv3 derivative of MEGA. `LICENSE-MEGA.txt` contains the MEGA license; preserve its notices and include the corresponding source when distributing binaries. PHgo-specific modifications remain attributable in the source history and patch records.

## Releases

Releases are immutable component versions consumed by the main application's pinned component manifest. Linux MUSCLE source is pinned at `rcedgar/muscle` commit `29aa0671d0e46c862457749c7f2d87f29007b8eb`; the build generator is pinned at `rcedgar/vcxproj_make` commit `806d016`. Each release must contain platform archives and `SHA256SUMS.txt`; the main application must verify hashes before staging an archive. Component-specific changes and build notes belong in this repository. The project-wide component map is [here](https://github.com/KiriKirby/phytozome-go/blob/master/doc2/components/README.md).
