# SIL integration contract

SIL remains the owner of semantic-integrity, normalization, confusable-character, risk scoring and policy decisions. LLVM/Clang may provide compiler front-end facts, diagnostics or optional instrumentation; it must not become the policy authority.

Initial adapter contract:
- input: source location, compiler identity, diagnostic facts and optional compilation database entry;
- output: versioned analysis evidence with stable file/line/column references;
- no source upload or network transfer unless explicitly configured;
- no silent source rewriting;
- preserve SIL's independent operation when NRE LLVM is absent.

Status: investigating. Confirm current SIL interfaces and tests before implementation.
