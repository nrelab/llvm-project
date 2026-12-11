# Release process

1. Select and freeze the upstream LLVM commit.
2. Verify manifest pin is a 40-character SHA.
3. Review all downstream patches and their owners.
4. Build declared components on supported platforms.
5. Run upstream checks plus NRE contract, integration and packaging tests.
6. Generate SBOM, provenance and checksums.
7. Scan third-party dependencies and license notices.
8. Publish source revision, binary provenance, known limitations and security contact.
9. Tag `nre-llvm-vX.Y.Z` without moving upstream tags.
10. Publish upgrade notes and supported LLVM SHA.

A release is blocked if the upstream SHA is unpinned, SBOM/provenance is missing, or any supported integration contract test fails.
