# idea-to-app

A [Claude Code](https://code.claude.com/docs) plugin that takes a software project from idea to deployment plan in small, reviewable steps. It works with any language or stack.

The project's state lives in files, not in the chat. Each stage runs in a fresh session and reads only what it needs, which keeps token use low and gives you a clear point to review each step.

Every code change passes two gates: an independent reviewer first, then you, on a pull request. Claude is told never to merge.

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

### Updating a project started with an earlier version

Run `/idea-to-app:go` or `/idea-to-app:next` as usual. It first takes any finished but unmerged slices through a review and a pull request, offers to add the pull request rule to `CLAUDE.md`, and points you to `design` if the look was never agreed.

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
    for apps with a user interface: choose colors, themes and type from previews
/clear
/idea-to-app:next
    review and merge the pull request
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
| `/idea-to-app:go [idea]` | Runs the stages below in order and waits for you at every approval and pull request | All of the below |
| `/idea-to-app:spec <idea>` | Interviews you, then writes numbered, testable requirements | `docs/SPEC.md` |
| `/idea-to-app:spec <file>` | Imports a spec you already have and asks only about gaps | `docs/SPEC.md` |
| `/idea-to-app:plan` | Compares stacks, waits for your choice, designs the architecture and splits the work into slices | `docs/ARCHITECTURE.md`, `docs/PLAN.md`, `docs/CODE_STYLE.md`, `CLAUDE.md` |
| `/idea-to-app:design` | For apps with a user interface. Agrees colors, themes, type and key screens with you, using previews | `docs/DESIGN_BRIEF.md`, `docs/design/options.html` |
| `/idea-to-app:next [slice-id]` | Builds one slice, has it reviewed and tested, then opens a pull request | A pull request |
| `/idea-to-app:fix <change>` | Makes one small change, or handles your pull request feedback, with the same review | A pull request |
| `/idea-to-app:deploy` | Writes the deployment runbook. It does not deploy | `docs/DEPLOY.md` |
| `/idea-to-app:status` | Shows what is done and what comes next | Nothing changes |

Claude never starts these commands by itself. They run only when you type them.

## Roles

After each stage, a separate subagent reviews the work. It starts with a clean context and does not see the author's reasoning.

| Stage | Role | What it looks for | Model |
|---|---|---|---|
| `spec` | Spec reviewer | Gaps, contradictions, requirements nobody can test | Same as your session |
| `plan` | Architecture reviewer | Where the design breaks, the first bottleneck at expected and 10x load, failures, security, over-engineering | Same as your session |
| `next`, `fix` | Code reviewer | Bugs, security, mismatch with the spec or design, weak tests, unclear code | Same as your session |
| `next`, `fix` | Tester | Runs the software, checks each acceptance criterion and tries to break it | Sonnet |
| `deploy` | Deployment reviewer | Steps that do not work, unsafe migrations, weak rollback, missing alerts | Same as your session |

How it works:

1. The reviewer reports up to 7 findings, each with a concrete failure and a fix.
2. The main session checks each one, fixes the valid ones, and explains any it rejects.
3. The fixes are reviewed too, with two rounds at most. For code, anything found after that is listed in the pull request instead of being changed unreviewed.
4. You get a short summary and make the final decision.

The reviewers have no file-editing tools. The code reviewer, tester and deployment reviewer can run shell commands, and are instructed not to change your project.

Reviews use extra tokens. Add `--quick` to `spec`, `plan` or `deploy` to skip the review of that document. Code is always reviewed. You can also call a role directly: "use the idea-to-app:architecture-reviewer subagent to review docs/ARCHITECTURE.md".

To change a role's model or focus, see [Customise](#customise).

## UI design

If people will see an interface, the look is agreed before any of it is built:

1. **`spec`** asks about the feel you want, brand colors, light and dark themes, devices, products you like the look of, and accessibility.
2. **`design`** goes into detail, then shows 2 or 3 directions side by side in `docs/design/options.html`. Open it in a browser and pick, mix or reject.
3. **`docs/DESIGN_BRIEF.md`** records your choice: exact colors for each theme, fonts, spacing, shared components and the key screens.
4. **`next`** takes every value from that file, and the code reviewer checks that it did. `next` will not build an interface before the brief exists.

To change the look later, for example `/idea-to-app:fix make the primary color teal`, the shared value and the brief are updated together.

### Better results with Impeccable

[Impeccable](https://github.com/pbakaus/impeccable) is a separate, optional open-source design skill (Apache 2.0). If it is installed, this workflow uses it for design guidance, building screens, a scored review of key screens, and an automatic check for common design problems. Install it from your project root, then start a new session:

```bash
npx impeccable install
```

- The installer can add a hook that checks UI files as they are edited. Use `--no-hooks` to leave it out.
- It may ask whether to share usage data. That choice is yours.
- Some of its rules are matters of taste, such as avoiding very common fonts. If your brand uses one, ignore that rule and note the reason.

## Reviews and pull requests

Every code change follows the same path, including small fixes and changes made after your feedback:

1. Claude works on a new branch and runs the checks.
2. The code reviewer reviews it. The tester tests it when behaviour changes.
3. Claude opens a pull request with what changed, how to try it, the real check result and the review verdicts.
4. You review it on GitHub. Comment there or in the chat, then run `/idea-to-app:fix address the feedback on PR 12`, or simply say so during `go`.
5. You merge. Only then does the next slice start.

The first time, Claude helps you set up the repository and asks before creating or pushing anything. This needs a GitHub account and the [GitHub CLI](https://cli.github.com), signed in with `gh auth login`. Without a remote, you get the same review on a local branch instead.

The plan stage adds this rule to your project's `CLAUDE.md`, so it also covers changes you ask for without using a command. That is an instruction, not a lock. For a firm guarantee, turn on branch protection for your main branch on GitHub and require a pull request.

## Code style

The plan stage adds `docs/CODE_STYLE.md` to your project: small functions, short files, meaningful names, and comments that explain why rather than what. It is applied in three ways:

1. **Linter:** the first slice sets up hard limits, so `check` fails when they are broken. The defaults are 50 lines per function, 400 per file, complexity 10, nesting 3 and 4 parameters.
2. **Author:** Claude reads the document before writing each slice and cleans up its own diff.
3. **Code reviewer:** judges what a linter cannot, such as whether a name is clear or a split makes sense.

Edit `docs/CODE_STYLE.md` to change one project, or `workflow/templates/` to change the defaults for new ones. Existing style documents are kept.

## What to review at each stage

- **Spec:** Is anything missing? Are the non-goals right? Could you test every requirement? Mistakes here are the most expensive ones.
- **Plan:** Is this the simplest design that works? Does every slice deliver something you can see working?
- **Design:** Open `docs/design/options.html`. Could you use it every day? Does it work in each theme and on a phone?
- **Pull request:** Read the tests first, then the code. Check that the description shows a real command and result, and read the findings that were rejected.
- **Deployment plan:** Look for `UNVERIFIED` markers, then rehearse the release and the rollback in a non-production environment.

A slice is `todo` or `done` in `docs/PLAN.md`. The pull request that delivers it makes that change, so a slice becomes `done` on your main branch only when you merge.

## Automatic mode

To avoid typing each command, use `go`:

```text
/idea-to-app:go a web app where small teams track shared expenses
/idea-to-app:go ./spec.md
/idea-to-app:go          resume from wherever the project is
```

| Part | How it runs |
|---|---|
| Spec, plan, design | In your conversation. You answer questions and approve each one, then the next starts by itself |
| Slices | One at a time, each in its own subagent with a clean context, then reviewed, tested and opened as a pull request |
| Your review | It stops at every pull request. Say "merged" to continue, or give feedback |
| Deployment plan | Written at the end. Nothing is deployed |

It also stops to ask before building anything that involves sign-in, payments, personal data, migrations, deletion, a public interface, credentials or a deployment, and when checks fail or a serious finding is still open.

It pushes branches and opens pull requests, and is instructed never to merge or deploy. Press `Esc` to stop at any time, and run `go` again to resume.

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

For small changes, use `/idea-to-app:fix`. It skips the planning, but not the review or the pull request.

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
- **`next` stops because of uncommitted changes:** move them to their own branch or stash them. Do not commit them to your main branch, because they would skip the review.
- **`next` says a pull request is open:** merge it or give feedback first. Slices are built one at a time so that nothing depends on unapproved code.
- **A slice is too big:** ask Claude to split it in `docs/PLAN.md` before building it.
