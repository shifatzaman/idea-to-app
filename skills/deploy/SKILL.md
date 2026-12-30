---
name: deploy
description: Write the deployment runbook. Does not deploy.
argument-hint: "[--quick]"
disable-model-invocation: true
allowed-tools: Read(~/.claude/plugins/**)
---
Request: $ARGUMENTS

Read these two files, then carry out the stage for the request above:

1. ${CLAUDE_PLUGIN_ROOT}/workflow/rules.md
2. ${CLAUDE_PLUGIN_ROOT}/workflow/stages/deploy.md
