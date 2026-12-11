# Security policy

## Threat model

Compiler inputs and build orchestration are high-risk boundaries. Treat source files, plugins, compiler flags, build scripts, downloaded toolchains and generated artifacts as untrusted.

## Minimum controls

- isolate untrusted builds in ephemeral, least-privilege workers;
- do not expose signing keys or deployment credentials to build jobs;
- pin toolchains and dependencies; verify checksums/signatures where available;
- restrict network access for untrusted build steps;
- preserve logs and provenance without leaking source or secrets;
- fuzz parsers, file formats, compiler front ends and NRE protocol decoders;
- run sanitizers and static analysis on NRE-owned code;
- publish a security contact before production release.

Report vulnerabilities privately to the NRE Lab security maintainers. Do not put exploit details in public issues before coordinated disclosure.
