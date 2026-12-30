---
name: spec
description: Turn an idea or an existing spec file into a clear, testable docs/SPEC.md.
argument-hint: "<idea or file> [--quick]"
disable-model-invocation: true
allowed-tools: Read(~/.claude/plugins/**)
---
Request: $ARGUMENTS

Read these two files, then carry out the stage for the request above:

1. ${CLAUDE_PLUGIN_ROOT}/workflow/rules.md
2. ${CLAUDE_PLUGIN_ROOT}/workflow/stages/spec.md
