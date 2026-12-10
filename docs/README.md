# MEGA PHgo runtime documentation

This component repository owns the MEGA 12.1 source fork, PHgo runtime, build
scripts, runtime packages, and source-backed audits of MEGA alignment and tree
behavior.

- [System-tree reference index](phylogenetic-tree-reference/README.md): source
  map, alignment and tree parameter surfaces, runtime behavior, and audit/test
  records.
- [Linux build instructions](../README.md#build-on-linux): reproducible runtime
  and paired MUSCLE build steps.
- [Application integration contract](https://github.com/KiriKirby/phytozome-go/blob/master/doc2/phylogenetic-tree/phgo-runtime-pipeline.md):
  request/response files, platform paths, validation, and Canvas handoff.
- [Project component registry](https://github.com/KiriKirby/phytozome-go/blob/master/doc2/components/README.md):
  pinned tags, checksums, and release consumers.

References to `internal/`, `doc2/`, or `scripts/` in the audit library identify
integration code in the main `phytozome-go` repository. MEGA source paths refer
to this repository's `MEGA12.1-source/` tree. Private local screenshots and test
fixtures are not included in these docs.
