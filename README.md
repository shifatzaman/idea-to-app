# idea-to-app

A [Claude Code](https://code.claude.com/docs) skill that takes a software project from idea to deployment plan in small, reviewable steps. It works with any language or stack.

The project's state lives in files, not in the chat. Each stage runs in a fresh session and reads only what it needs, which keeps token use low and gives you a clear point to review each step.

## Install

In your terminal:

```bash
claude plugin install idea-to-app --marketplace shifatzaman/idea-to-app
```

Or inside Claude Code:

```text
/plugin install idea-to-app --marketplace shifatzaman/idea-to-app
```

Start a new session, type `/idea-to-app:` and pick a command. This needs Claude Code 2.1.275 or later. On older versions, run `/plugin marketplace add shifatzaman/idea-to-app` and then `/plugin install idea-to-app@idea-to-app`.

| To | Run in your terminal |
|---|---|
| Update | `claude plugin marketplace update idea-to-app && claude plugin update idea-to-app@idea-to-app` |
| Uninstall | `claude plugin uninstall idea-to-app@idea-to-app` |
| Install for everyone in one repository | Add `--scope project` to the install command, then commit `.claude/settings.json`. Each person still installs it once |

To update automatically, open `/plugin`, go to **Marketplaces**, and turn on auto-update for `idea-to-app`.

### If you used the old install.sh

The commands changed from `/idea-to-app go` to `/idea-to-app:go`. So that you do not have both, delete the folder `~/.claude/skills/idea-to-app` and the files in `~/.claude/agents/` whose names start with `idea-to-app-`.

## Quick start

```bash
mkdir my-app && cd my-app && git init
claude
```

Then, inside Claude Code:

```text
/idea-to-app:spec a web app where small teams track shared expenses
    answer the questions, review docs/SPEC.md
/clear
/idea-to-app:plan
    choose a stack, review docs/ARCHITECTURE.md and docs/PLAN.md
/clear
/idea-to-app:design
    optional, for apps with a user interface
/clear
/idea-to-app:next
    review the diff, then say "approved, commit it"
/clear
/idea-to-app:next
    ...repeat until every slice is done
/clear
/idea-to-app:deploy
    review docs/DEPLOY.md
```

## Commands

| Command | What it does | Output |
|---|---|---|
| `/idea-to-app:go [idea] [slices]` | Runs the stages below in order and stops at checkpoints | All of the below |
| `/idea-to-app:spec <idea>` | Interviews you, then writes numbered, testable requirements | `docs/SPEC.md` |
| `/idea-to-app:spec <file>` | Imports a spec you already have and asks only about gaps | `docs/SPEC.md` |
| `/idea-to-app:plan` | Compares stacks, waits for your choice, designs the architecture and splits the work into slices | `docs/ARCHITECTURE.md`, `docs/PLAN.md`, `docs/CODE_STYLE.md`, `CLAUDE.md` |
| `/idea-to-app:design` | Optional, for apps with a user interface. Plans the look and main screens with Impeccable | `PRODUCT.md`, `docs/DESIGN_BRIEF.md` |
| `/idea-to-app:next [slice-id]` | Builds one slice, has it reviewed and tested, then stops before committing | A branch with changes to review |
| `/idea-to-app:deploy` | Writes the deployment runbook. It does not deploy | `docs/DEPLOY.md` |
| `/idea-to-app:status` | Shows what is done and what comes next | Nothing changes |

Claude never starts this skill by itself. It runs only when you type the command.

## Roles

After each stage, a separate subagent reviews the work. It starts with a clean context and does not see the author's reasoning.

| Stage | Role | What it looks for | Model |
|---|---|---|---|
| `spec` | Spec reviewer | Gaps, contradictions, requirements nobody can test | Same as your session |
| `plan` | Architecture reviewer | Where the design breaks, the first bottleneck at expected and 10x load, failures, security, over-engineering | Same as your session |
| `next` | Code reviewer | Bugs, security, mismatch with the spec, weak tests, unclear code | Same as your session |
| `next` | Tester | Runs the software, checks each acceptance criterion and tries to break it | Sonnet |
| `deploy` | Deployment reviewer | Steps that do not work, unsafe migrations, weak rollback, missing alerts | Same as your session |

How it works:

1. The reviewer reports up to 7 findings, each with a concrete failure and a fix.
2. The main session checks each one, fixes the valid ones, and explains any it rejects.
3. Serious fixes are checked once more, with two rounds at most.
4. You get a short summary and make the final decision.

The reviewers have no file-editing tools. The code reviewer, tester and deployment reviewer can run shell commands, and are instructed not to change your project.

Reviews use extra tokens. Add `--quick` to skip them for simple work, for example `/idea-to-app:next --quick`. You can also call a role directly: "use the idea-to-app:architecture-reviewer subagent to review docs/ARCHITECTURE.md".

To change a role's model or focus, see [Customise](#customise).

## UI design with Impeccable

For products with a user interface, the optional `design` stage uses [Impeccable](https://github.com/pbakaus/impeccable), a separate open-source design skill (Apache 2.0). It is not bundled here. Install it once in each project, from the project root:

```bash
npx impeccable install
```

Start a new Claude Code session, then run this after `plan`:

```text
/idea-to-app:design
```

| Step | What happens |
|---|---|
| `design` | Creates `PRODUCT.md` from your spec, plans the most important screen with you, and marks the UI slices in the plan. Writes no code |
| First UI slice | Builds that screen, records the visual system in `DESIGN.md`, and adds Impeccable's detector to `check` |
| Every UI slice | Built with Impeccable from the approved brief, including empty, loading and error states |
| Key screens | Also get Impeccable's `critique`, a scored design review |

Between slices you can use its commands directly, for example `/impeccable polish the settings page` or `/impeccable live` to try variants in the browser. Keep those changes in their own commit.

Good to know:

- The installer can add a hook that checks UI files as they are edited. Use `npx impeccable install --no-hooks` to leave it out.
- It may ask whether to share usage data. That choice is yours.
- Some detector rules are matters of taste, such as avoiding very common fonts. If your brand uses one, ignore that rule and note the reason.
- `critique` starts extra subagents and uses more tokens, so it runs only on key screens. `--quick` skips it.

Without Impeccable, `design` can still write a plain brief.

## Code style

The plan stage adds `docs/CODE_STYLE.md` to your project: small functions, short files, meaningful names, and comments that explain why rather than what. It is applied in three ways:

1. **Linter:** the first slice sets up hard limits, so `check` fails when they are broken. The defaults are 50 lines per function, 400 per file, complexity 10, nesting 3 and 4 parameters.
2. **Author:** Claude reads the document before writing each slice and cleans up its own diff.
3. **Code reviewer:** judges what a linter cannot, such as whether a name is clear or a split makes sense.

Edit `docs/CODE_STYLE.md` to change one project, or `workflow/templates/` to change the defaults for new ones. Existing style documents are kept.

## What to review at each stage

- **Spec:** Is anything missing? Are the non-goals right? Could you test every requirement? Mistakes here are the most expensive ones.
- **Plan:** Is this the simplest design that works? Does every slice deliver something you can see working?
- **Slice:** Read the tests first, then the code. Check that the report shows a real command and result.
- **Deployment plan:** Look for `UNVERIFIED` markers, then rehearse the release and the rollback in a non-production environment.

A slice moves from `todo` to `review` to `done` in `docs/PLAN.md`. It becomes `done` only when you approve it. In automatic mode, a finished slice is `built` until then.

## Automatic mode

To avoid typing each command, use `go`:

```text
/idea-to-app:go a web app where small teams track shared expenses
/idea-to-app:go ./spec.md
/idea-to-app:go          resume from wherever the project is
/idea-to-app:go 5        build up to 5 slices before the next checkpoint
```

| Part | How it runs |
|---|---|
| Spec, plan, design | In your conversation. You answer questions and approve each one, then the next starts by itself |
| Slices | One after another without you, each in its own subagent with a clean context, reviewed, tested and committed separately |
| Checkpoint | Every 3 slices by default (8 at most). You review the commits and say whether to continue |
| Deployment plan | Written at the end. Nothing is deployed |

It stops early and asks you when:

- a slice involves sign-in, payments, personal data, migrations, deletion, a public interface, credentials or any deployment
- it needs a decision, or finds that the spec or architecture is wrong
- the checks fail, or a serious review finding is still open

It works on its own branch and is instructed never to push, merge or deploy. To enforce that, accept the guardrails offered in the plan stage and keep Claude Code in a permission mode you are comfortable with.

Good to know:

- Mistakes build on each other between checkpoints, so start with the default of 3 and raise it once you trust the results.
- Your plan's usage limits still apply. The files keep the state, so run `go` again to resume.
- `--quick` is ignored, because the review is the only check between slices.
- Press `Esc` to stop at any time.

Use the separate commands when you want to review each slice before the next one starts.

## Already have a spec?

Point the spec stage at the file:

```text
/idea-to-app:spec ./spec.md
```

Claude then:

1. Keeps your decisions, scope and wording, and asks only about gaps and contradictions.
2. Writes `docs/SPEC.md` with numbered requirements and acceptance criteria, which the later stages depend on. Criteria it had to write itself are marked `(proposed)` for you to confirm.
3. Has the spec reviewer check the result.
4. Lists what it added and anything it left out.

Your original file is not changed. If the file is already at `docs/SPEC.md`, run `/idea-to-app:spec docs/SPEC.md`. It is restructured in place, and a copy is saved as `docs/SPEC.original.md` unless the current version is already committed.

If your spec already has numbered requirements with acceptance criteria, you can save it as `docs/SPEC.md` and go straight to `/idea-to-app:plan`. This skips the spec review.

## Existing projects

Run `/idea-to-app:spec <feature>` in the existing repository. The plan stage keeps the current stack and patterns unless the spec makes that impossible. If `docs/SPEC.md` already exists, new requirements are added to it.

For small fixes, skip this workflow and ask Claude directly.

## Keeping token use low

- Run `/clear` between stages and slices. Nothing is lost, because the state is in `docs/`.
- Use a stronger model for the spec, plan and risky slices, and a cheaper one for routine slices (`/model`).
- Lower `/effort` for simple slices.
- Keep `CLAUDE.md` short, because it loads in every session.
- Press `Esc` as soon as Claude goes the wrong way, and use `/rewind` to undo.
- Use `/usage` and `/context` to see where tokens go.

## Customise

Everything is plain Markdown:

```text
.claude-plugin/       plugin and marketplace details
agents/               one file per reviewer role
skills/               one short entry point per command
workflow/
├── rules.md          rules for every stage
├── stages/           instructions for each stage, plus review.md
└── templates/        code style and lint limits
```

To use your own version, fork the repository and install from your fork, or work from a local clone:

```bash
claude plugin uninstall idea-to-app@idea-to-app
claude plugin marketplace remove idea-to-app
git clone https://github.com/shifatzaman/idea-to-app.git
claude plugin install idea-to-app --marketplace ./idea-to-app
```

With a local clone, your edits take effect in the next session or after `/reload-plugins`.

Useful first changes are your preferred stack and cloud provider in `workflow/stages/plan.md`, and your testing or commit conventions in `workflow/stages/next.md`. After a change, run `claude plugin validate .` in the clone.

## Troubleshooting

- **A reviewer is not found:** open `/plugin` and check that `idea-to-app` is enabled, then start a new session.
- **The commands do not appear:** run `claude plugin list` to check that it is installed and enabled, then start a new session.
- **`next` stops because of uncommitted changes:** commit or stash them. It does this to keep each slice's diff clean.
- **A slice is too big:** ask Claude to split it in `docs/PLAN.md` before building it.
