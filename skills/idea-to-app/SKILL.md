---
name: idea-to-app
description: Take a software project from idea to deployment in stages - spec, plan, one reviewable slice at a time, deployment plan. Use for new projects or sizeable features.
argument-hint: "auto [idea or file] [slices] | spec <idea or file> | plan | design | next [slice-id] | deploy | status   (add --quick to skip review)"
disable-model-invocation: true
allowed-tools: Read(~/.claude/skills/idea-to-app/**)
---
# Idea to app

Request: $ARGUMENTS

The first word of the request is the stage. Read only that stage's file, then follow it:

- `auto`: ${CLAUDE_SKILL_DIR}/stages/auto.md (runs the stages below in order, stopping at checkpoints)
- `spec`: ${CLAUDE_SKILL_DIR}/stages/spec.md
- `plan`: ${CLAUDE_SKILL_DIR}/stages/plan.md
- `design`: ${CLAUDE_SKILL_DIR}/stages/design.md (optional, for products with a user interface)
- `next`: ${CLAUDE_SKILL_DIR}/stages/next.md
- `deploy`: ${CLAUDE_SKILL_DIR}/stages/deploy.md
- `status` or empty: read only the slice table in docs/PLAN.md if it exists. Report done, built (awaiting approval), in review and next slices, and which command to run, in under 10 lines. Change nothing.

If the first word is none of these, treat the whole request as an idea and use `spec`.

An added `--quick` skips the independent review in that stage.

## Rules for every stage

- State lives in files, not in the conversation: docs/SPEC.md (what), docs/ARCHITECTURE.md (how and why), docs/DESIGN_BRIEF.md and DESIGN.md (interface, if any), docs/PLAN.md (slices and status), docs/DEPLOY.md (release). Each stage must work in a fresh session.
- One stage per session, except in `auto`. Finish by naming the files to review, then the next command, preceded by `/clear`.
- Do not start the next stage or slice unasked, except in `auto`.
- Be economical: search before reading, read only the relevant parts of files, and do not paste file contents back to the user.
- Never invent a requirement. Record a sensible default as an assumption; ask when a wrong guess would be costly to undo.
- Never put secrets in code, docs or commits. Use environment variables and list their names in .env.example.
