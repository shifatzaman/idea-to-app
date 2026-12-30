# idea-to-app

A [Claude Code](https://code.claude.com/docs) skill that takes a software project from idea to deployment plan in small, reviewable steps. It works with any language or stack.

The project's state lives in files, not in the chat. Each stage runs in a fresh session and reads only what it needs, which keeps token use low and gives you a clear point to review each step.

## Install

You need Claude Code and git.

```bash
git clone https://github.com/shifatzaman/idea-to-app.git
cd idea-to-app
./install.sh
```

This copies the skill to `~/.claude/skills/idea-to-app`, so it is available in all your projects. To update, run `git pull && ./install.sh`. If your installed copy has local changes, the script backs it up first.

To share it with a team through one repository instead, copy `skills/idea-to-app` into that repository's `.claude/skills/` folder and commit it.

To uninstall, delete `~/.claude/skills/idea-to-app`.

## Quick start

```bash
mkdir my-app && cd my-app && git init
claude
```

Then, inside Claude Code:

```text
/idea-to-app spec a web app where small teams track shared expenses
    answer the questions, review docs/SPEC.md
/clear
/idea-to-app plan
    choose a stack, review docs/ARCHITECTURE.md and docs/PLAN.md
/clear
/idea-to-app next
    review the diff, then say "approved, commit it"
/clear
/idea-to-app next
    ...repeat until every slice is done
/clear
/idea-to-app deploy
    review docs/DEPLOY.md
```

## Commands

| Command | What it does | Output |
|---|---|---|
| `/idea-to-app spec <idea>` | Interviews you, then writes numbered, testable requirements | `docs/SPEC.md` |
| `/idea-to-app plan` | Compares stacks, waits for your choice, designs the architecture and splits the work into slices | `docs/ARCHITECTURE.md`, `docs/PLAN.md`, `CLAUDE.md` |
| `/idea-to-app next [slice-id]` | Builds and tests one slice, then stops before committing | A branch with changes to review |
| `/idea-to-app deploy` | Writes the deployment runbook. It does not deploy | `docs/DEPLOY.md` |
| `/idea-to-app status` | Shows what is done and what comes next | Nothing changes |

Claude never starts this skill by itself. It runs only when you type the command.

## What to review at each stage

- **Spec:** Is anything missing? Are the non-goals right? Could you test every requirement? Mistakes here are the most expensive ones.
- **Plan:** Is this the simplest design that works? Does every slice deliver something you can see working?
- **Slice:** Read the tests first, then the code. Check that the report shows a real command and result. For risky slices, also run `/code-review`.
- **Deployment plan:** Look for `UNVERIFIED` markers, then rehearse the release and the rollback in a non-production environment.

A slice moves from `todo` to `review` to `done` in `docs/PLAN.md`. It becomes `done` only when you approve it.

## Existing projects

Run `/idea-to-app spec <feature>` in the existing repository. The plan stage keeps the current stack and patterns unless the spec makes that impossible. If `docs/SPEC.md` already exists, new requirements are added to it.

For small fixes, skip this workflow and ask Claude directly.

## Keeping token use low

- Run `/clear` between stages and slices. Nothing is lost, because the state is in `docs/`.
- Use a stronger model for the spec, plan and risky slices, and a cheaper one for routine slices (`/model`).
- Lower `/effort` for simple slices.
- Keep `CLAUDE.md` short, because it loads in every session.
- Press `Esc` as soon as Claude goes the wrong way, and use `/rewind` to undo.
- Use `/usage` and `/context` to see where tokens go.

## Customise

The skill is plain Markdown:

```text
skills/idea-to-app/
├── SKILL.md          command routing and rules for every stage
└── stages/
    ├── spec.md       interview topics and spec structure
    ├── plan.md       stack choice, slicing rules, guardrails
    ├── next.md       build, test and review loop
    └── deploy.md     runbook contents
```

Useful first changes are your preferred stack and cloud provider in `plan.md`, and your testing or commit conventions in `next.md`. Edit the files here and run `./install.sh` again.

## Troubleshooting

- **The command does not appear:** check that `~/.claude/skills/idea-to-app/SKILL.md` exists, then start a new session.
- **`next` stops because of uncommitted changes:** commit or stash them. It does this to keep each slice's diff clean.
- **A slice is too big:** ask Claude to split it in `docs/PLAN.md` before building it.
