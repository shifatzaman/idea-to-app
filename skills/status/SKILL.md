---
name: status
description: Show which slices are done and what to run next.
disable-model-invocation: true
allowed-tools: Read(~/.claude/plugins/**)
---
Read only the slice table in docs/PLAN.md. If it does not exist, check which of docs/SPEC.md and docs/ARCHITECTURE.md do.

Report in under 10 lines: slices that are done, built (awaiting approval), in review and next, and the command to run now. The commands are `/idea-to-app:spec`, `:plan`, `:design`, `:next`, `:go` and `:deploy`. Change nothing.
