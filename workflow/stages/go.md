# Stage: go

Goal: move through the stages without the user typing each command. It waits for the user at every approval and every pull request. This stage overrides the one-stage-per-session rule and nothing else.

Request form: `[idea or file]`. `--quick` is ignored here; say so if it was given.

## 1. Find the starting point

Read the files and the open pull requests, not the conversation:

- No docs/SPEC.md, or it does not follow the structure in spec.md: start at `spec`.
- No docs/PLAN.md: start at `plan`.
- The product has a user interface and docs/DESIGN_BRIEF.md is missing: start at `design`.
- An open pull request from a `slice/` or `fix/` branch: go to step 4 of section 3.
- Slices with status `todo`: go to section 3.
- All slices `done` and no docs/DEPLOY.md: go to section 4.

If a file was left from an earlier session and it is not clear that the user approved it, ask once before building on it.

## 2. Spec, plan and design: in this conversation

Follow the stage file in the same folder as this one. These stages need the user's answers, so do them here, not in a subagent. At the end of each, ask for approval as usual. When the user approves, commit the documents and start the next stage without asking for a command.

Before the first slice, say in a few lines how it works: one slice, one pull request, and nothing further until the user merges it. Say that you will push branches and open pull requests, but never merge or deploy. Wait for a yes.

## 3. Slices: one at a time, one pull request each

1. Pick the first `todo` whose dependencies are `done`. If the slice needs approval under step 3 of next.md, or needs a deployment, paid service, account or credential, show the approach and ask first. The user does deployments and enters credentials.
2. Start a general-purpose subagent. Give it the full paths of next.md, pull-request.md, review.md (all in this folder) and ../rules.md, the slice ID, and any decision the user made about it. Tell it to follow next.md through to the open pull request, with one change: if it needs a decision, it stops without guessing and returns the question with its recommendation. It returns at most 15 lines: pull request link, check result, reviewer and tester verdicts, rejected findings with reasons, deviations, open questions.
3. When it returns, verify it yourself: the pull request exists and its latest commit is the local one, the working tree is clean, and the check command passes. Trust these over the summary.
4. Give the user the link, what to look at first and any open question. Then stop and wait. Do not build the next slice, even if it does not depend on this one.
5. When the user gives feedback, follow "When the user has feedback" in pull-request.md. When they say it is merged, confirm that, then continue with the next slice.

Stop and explain if the subagent fails, your own check fails, two slices in a row departed from the plan, or a finding means docs/SPEC.md or docs/ARCHITECTURE.md is wrong.

After about three slices, suggest `/clear` followed by `/idea-to-app:go`. It resumes from the files and the open pull request.

## 4. Finish

Follow deploy.md in this conversation to write docs/DEPLOY.md. Do not deploy.
