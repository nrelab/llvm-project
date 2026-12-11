---
name: implementation-validation
description: Validation and reporting rules for issue work — run relevant checks and report actual PASS/FAIL/BLOCKED/NOT RUN results. Use before claiming any implementation task is done.
---

# Implementation Validation

Run the relevant checks and report their actual results.

Examples:

- Unit tests
- Integration tests
- Full test suite
- Build and compilation
- Static analysis
- Linting and formatting
- Security checks
- Documentation validation
- Git diff validation

For every check, report one of:

- **PASS** — executed successfully.
- **FAIL** — executed but failed.
- **BLOCKED** — could not execute because of an external dependency or limitation.
- **NOT RUN** — not executed.

Never claim a test passed without executing it.

Report warnings and manual-acceptance advisories separately.
