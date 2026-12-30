---
name: plan
description: Choose the stack, design the architecture and split the work into slices.
argument-hint: "[preferences] [--quick]"
disable-model-invocation: true
allowed-tools: Read(~/.claude/plugins/**)
---
Request: $ARGUMENTS

Read these two files, then carry out the stage for the request above:

1. ${CLAUDE_PLUGIN_ROOT}/workflow/rules.md
2. ${CLAUDE_PLUGIN_ROOT}/workflow/stages/plan.md
