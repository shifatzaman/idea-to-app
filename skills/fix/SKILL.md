---
name: fix
description: Make one small change or handle pull request feedback, with the same review and pull request.
argument-hint: "<change, issue or feedback>"
disable-model-invocation: true
allowed-tools: Read(~/.claude/plugins/**)
---
Request: $ARGUMENTS

Read these two files, then carry out the stage for the request above:

1. ${CLAUDE_PLUGIN_ROOT}/workflow/rules.md
2. ${CLAUDE_PLUGIN_ROOT}/workflow/stages/fix.md
