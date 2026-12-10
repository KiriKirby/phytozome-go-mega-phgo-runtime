# MEGA PHgo runtime

This repository contains the PHgo-maintained command-line runtime based on MEGA 12.1. The runtime performs sequence alignment, evolutionary distance calculation, tree inference, bootstrap and Newick export for the `phytozome GO` desktop application.

## Ownership and relationship

- Main application: [KiriKirby/phytozome-go](https://github.com/KiriKirby/phytozome-go).
- Runtime integration contract: [phylogenetic tree runtime pipeline](https://github.com/KiriKirby/phytozome-go/blob/master/doc2/phylogenetic-tree/phgo-runtime-pipeline.md).
- Runtime source: `MEGA12.1-source/PHgoRuntime/` plus the MEGA 12.1 units it calls.
- The Windows release currently reuses the already-built PHgo runtime and its MEGA-distributed MUSCLE binary from the main app bundle. Each release records hashes for both files.
- Linux builds use Lazarus/FPC on Linux. The Linux runtime and its MUSCLE executable are packaged together as `mega-phgo-runtime_linux_amd64.zip`.

## Build on Linux

Install Free Pascal and Lazarus with the LCL no-GUI interface. Then run:

```sh
./build-runtime.sh linux-amd64
```

The executable is written to `dist/linux-amd64/mega-phgo-runtime`. Run it with `--phgo-runtime-probe` to confirm the PHgo runtime build. Release packaging must also place the runtime-owned MUSCLE binary beside it as `muscleUnix64.exe` and verify both files before creating the archive.

The PHgo runtime is a GPLv3 derivative of MEGA. `LICENSE-MEGA.txt` contains the MEGA license; preserve its notices and include the corresponding source when distributing binaries. PHgo-specific modifications remain attributable in the source history and patch records.

## Releases

Releases are immutable component versions consumed by the main application's pinned component manifest. Each release must contain platform archives and `SHA256SUMS.txt`; the main application must verify hashes before staging an archive. Component-specific changes and build notes belong in this repository. The project-wide component map is [here](https://github.com/KiriKirby/phytozome-go/blob/master/docs/components/README.md).
