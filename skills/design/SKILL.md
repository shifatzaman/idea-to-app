---
name: design
description: Plan the user interface with Impeccable. Optional.
argument-hint: "[screen]"
disable-model-invocation: true
allowed-tools: Read(~/.claude/plugins/**)
---
Request: $ARGUMENTS

Read these two files, then carry out the stage for the request above:

1. ${CLAUDE_PLUGIN_ROOT}/workflow/rules.md
2. ${CLAUDE_PLUGIN_ROOT}/workflow/stages/design.md
