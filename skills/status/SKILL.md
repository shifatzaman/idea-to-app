---
name: status
description: Show which slices are done and what to run next.
disable-model-invocation: true
allowed-tools: Read(~/.claude/plugins/**)
---
Read only the slice table in docs/PLAN.md, and list open pull requests with `gh pr list` if `gh` works. If it does not exist, check which of docs/SPEC.md and docs/ARCHITECTURE.md do.

Report in under 10 lines: slices that are done, the pull request waiting for the user, the next slice, and the command to run now. The commands are `/idea-to-app:spec`, `:plan`, `:design`, `:next`, `:fix`, `:go` and `:deploy`. Change nothing.
