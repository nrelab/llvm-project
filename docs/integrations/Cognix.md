# Cognix integration contract

Cognix should consume installed toolchain metadata and standard protocols:
- clangd over LSP for C/C++;
- LLDB through supported debugger interfaces;
- compile_commands.json for project configuration;
- diagnostics and artifact metadata through versioned NRE contracts.

Keep editor UI, workspace state and agent orchestration in Cognix. Do not move them into LLVM.

Status: planned; canonical repository and current APIs must be confirmed.
