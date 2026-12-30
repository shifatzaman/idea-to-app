# Stage: go

Goal: move through the stages without the user typing each command. Stop only where a person is needed. This stage overrides the one-stage-per-session rule and nothing else.

Request form: `[idea or file] [number of slices]`. The number is how many slices to build before the next checkpoint: 3 by default, 8 at most. `--quick` is ignored here, because the independent review is the only check between slices. Say so if it was given.

## 1. Find the starting point

Read the files, not the conversation:

- No docs/SPEC.md, or it does not follow the structure in spec.md: start at `spec`.
- No docs/PLAN.md: start at `plan`.
- Slices left to build: go to section 3.
- All slices are `built` or `done`, and no docs/DEPLOY.md: go to section 4.

If a file was left from an earlier session and it is not clear that the user approved it, ask once before building on it.

## 2. Spec, plan and design: in this conversation

Follow the stage file in the same folder as this one. These stages need the user's answers, so do them here, not in a subagent. At the end of each, ask for approval as usual. When the user approves, commit the documents and start the next stage without asking for a command.

After `plan`, ask once whether to run `design` if the product has a user interface.

Before the first slice, state in at most 8 lines: which slices come next, the branch, which slices will stop for a decision, and that nothing will be pushed, merged or deployed. Wait for a yes.

## 3. Slices: one subagent each, one at a time

Never build two slices in parallel. Require a clean working tree. Work on one branch named `go/<date>-<first-slice-id>`, created from the current approved work.

For each slice:

1. Pick the first `todo` whose dependencies are `built` or `done`.
2. If it needs a person, stop first. That means: authentication, payments, personal data, data migration, deletion, a public interface, a paid service, a new account or credential, or anything that deploys or reaches a non-local environment. Show the intended approach in a few lines and ask. The user does deployments and enters credentials.
3. Start a general-purpose subagent. Give it the full path of next.md, review.md (both in this folder) and ../rules.md, the slice ID, the branch, any decision the user made about this slice, and these changes to next.md:
   - Stay on the given branch.
   - Do not wait for approval. If you need a decision, stop without guessing and return the question with your recommendation.
   - When the check command passes and no blocker or major is open, set the slice to `built` and commit it as a single commit that names the slice. Otherwise leave the slice as `review`, do not commit, and report why.
   - Never push, merge, deploy, install global tools, or change files outside the project.
   - Return at most 15 lines: result, check command and its real output summary, reviewer verdicts, rejected findings with reasons, deviations from the plan, open questions.
4. When it returns, verify it yourself: `git log -1 --stat`, a clean working tree, the slice status, and one run of the check command. Trust these over the summary.
5. Tell the user in one or two lines what was built, then continue with the next slice.

## Stop and hand over when

- The checkpoint number is reached.
- A slice needs a person, returns a question, or is not `built` after one attempt.
- Your own check fails, or the tree is not clean.
- Two slices in a row departed from the plan, or a finding means docs/SPEC.md or docs/ARCHITECTURE.md is wrong.

Do not work around a stop. When the user answers a question, resume that slice and carry on.

## Checkpoint report

Under 25 lines: a table with slice, commit and one-line result; how to try what was built; rejected findings and deviations; the 2 or 3 commits most worth reading; what comes next. Suggest reviewing with `git show <commit>`.

`built` means committed but not yet approved. When the user approves, set those slices to `done`, commit that change, and offer to continue or to open a pull request. If the user rejects one, fix it in a new commit before building anything that depends on it.

At a checkpoint suggest `/clear` followed by `/idea-to-app:go`. It resumes from the files.

## 4. Finish

Follow deploy.md in this conversation to write docs/DEPLOY.md. Do not deploy.
