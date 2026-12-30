# Stage: plan

Goal: docs/ARCHITECTURE.md, docs/PLAN.md, docs/CODE_STYLE.md and a short CLAUDE.md. Write no application code.

Read docs/SPEC.md. If it is missing, stop and point to the `spec` stage. If it has no requirement IDs or acceptance criteria, stop and suggest `/idea-to-app spec docs/SPEC.md`, because slices and tests depend on them. If an open question affects the architecture, ask it first.

## 1. Choose the architecture and stack

- Existing code: keep its stack and patterns unless the spec makes that impossible.
- New project: offer 2 or 3 realistic options in a short table comparing fit to the spec, the user's experience, running cost, operating effort and main risk. Recommend one and wait for the user's choice.
- Prefer the simplest design that meets the spec: one deployable and one database until a requirement proves otherwise.
- Pick the hosting target now, because it constrains the stack.
- Check current stable versions from the package registry or official docs, not from memory.

## 2. Write docs/ARCHITECTURE.md (at most about 120 lines)

Components and their responsibilities, one Mermaid diagram, data model, main interfaces, security approach, test strategy, hosting target, and a decision log. Each decision: choice, reason, rejected alternative, what would make us revisit it.

## 3. Write docs/PLAN.md

    | ID | Slice | Covers | Depends on | Status |
    |----|-------|--------|------------|--------|
    | S1 | Walking skeleton | - | - | todo |

    ### S1 Walking skeleton
    Outcome: <what the user can see working>
    Scope: <files or modules expected>
    Tests: <specific cases, including failures>
    Done when: <command and expected result>
    Out of scope: <what waits>

Status is one of: todo, review, built (committed by `auto`, not yet approved), done.

Slicing rules:
- S1 is always a walking skeleton: the thinnest end-to-end path, with a formatter, a linter that enforces the limits in docs/CODE_STYLE.md, tests, and one `check` command that runs them all, CI, and a deployable build.
- S2 deploys that skeleton to a non-production environment, unless nothing is hosted.
- Every later slice is vertical: it delivers behaviour that can be demonstrated, not a layer.
- Aim for under about 300 changed lines, excluding lockfiles and generated files. Split anything that needs "and" to describe it.
- Put the riskiest unknowns first.
- Every must requirement appears in Covers at least once. Check this before finishing and report any gap.

## 4. Write docs/CODE_STYLE.md

Copy `../templates/CODE_STYLE.md` (relative to this file), then fill in Project conventions for the chosen stack in at most 15 lines. Use `../templates/lint-limits.md` to name the lint rules S1 must set up. In an existing project, keep its conventions where they differ and adjust the document to match. Skip this if the project already has a style document; point to that instead.

## 5. Write CLAUDE.md (under 60 lines)

Only what cannot be worked out quickly from the code: commands to install, run, check and test one file; decisions that surprise; gotchas. Include one line telling Claude to read docs/CODE_STYLE.md before writing code. Point to the docs by plain path, without @ imports, so they load only when needed. If a CLAUDE.md exists, add to it instead of replacing it.

## 6. Offer project guardrails

Show this for .claude/settings.json and add it only if the user agrees, merging with any existing file:

    {
      "permissions": {
        "ask": ["Bash(git push *)"],
        "deny": ["Read(./.env)", "Read(./.env.local)", "Read(./secrets/**)"]
      }
    }

## 7. Independent review

Follow review.md (in the same folder as this file) with `idea-to-app-architecture-reviewer`. If a finding would change the chosen stack or hosting, ask the user before changing it. Record accepted trade-offs and scaling limits in the decision log, each with the signal that says it is time to act.

Stop and ask the user to review the plan. If the product has a user interface, give `/idea-to-app design` as the next command, and say that it is optional and can also run after S1 and S2.
