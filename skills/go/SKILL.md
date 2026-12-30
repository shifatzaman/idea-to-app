---
name: go
description: Run the whole workflow in order, stopping for approvals and at checkpoints.
argument-hint: "[idea or file] [number of slices]"
disable-model-invocation: true
allowed-tools: Read(~/.claude/plugins/**)
---
Request: $ARGUMENTS

Read these two files, then carry out the stage for the request above:

1. ${CLAUDE_PLUGIN_ROOT}/workflow/rules.md
2. ${CLAUDE_PLUGIN_ROOT}/workflow/stages/go.md
