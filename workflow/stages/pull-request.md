# Pull request

Used by every stage that changes the project after setup. Two gates apply to every code change, however small: the code reviewer first, then the user on a pull request. Claude never merges a pull request.

"Work branch" below means a branch starting with `slice/`, `fix/` or `docs/`. For GitLab use `glab` in the same way.

## 1. First-time setup

Run this once, in the main conversation and never in a subagent: in `go`, steps 1 and 2 before the first document commit and steps 3 to 6 just before the first slice; otherwise all of it at the start of `next` or `fix`. Skip what already exists.

1. No git repository: ask, then run `git init`.
2. No commits on the default branch: commit the approved planning documents there. Only documents may go in this way. If there are none, make an empty first commit.
3. No `origin` remote: explain that reviews happen on pull requests, and ask for the repository's name and visibility before creating it. If the user does not want one, use local mode (section 7).
4. `gh auth status` fails: ask the user to run `gh auth login`.
5. The default branch is missing on `origin`, or is behind because approved planning documents were committed locally before any slice was merged: check that the unpushed commits contain only documents, then push them after a yes. If a permission rule blocks that push, ask the user to run the command.
6. CLAUDE.md lacks the change rule from plan.md section 5: offer to add it.

**Older projects.** A plan from an earlier version may have slices marked `review` or `built`, and work that is uncommitted or on a branch that was never merged. Do not mark these `done` just because the user approves. Find where the code is. If it is already on the default branch, ask whether the user accepts it, then treat it as `done`. If not, put it on a `slice/<id>-...` branch, take it through review.md, and open a pull request for it before starting anything new. Uncommitted code goes on that branch too, never on the default branch.

## 2. Find waiting work

Do this before choosing what to do next, in every session.

1. Run `git fetch`, then list the work branches, local and remote, and the state of the newest pull request for each (`gh pr list --state all --head <branch> --json number,state`). A squash merge leaves the branch looking unmerged, so trust the pull request state.
2. `OPEN`: this work is waiting for the user. Give the link and ask for feedback or whether it is merged. Start nothing else.
3. `MERGED`: for the most recently merged work branch, follow section 6 before choosing the next slice, in case the user left comments.
4. `CLOSED` without a merge, or a branch with commits or changes but no pull request: tell the user what it contains and ask whether to resume, redo or drop it. Do not delete it without a yes.
5. Nothing waiting: switch to the default branch, update it, and read docs/PLAN.md there. `done` on any other branch does not count.

## 3. Before writing code

1. The working tree must be clean. If only approved planning documents are uncommitted, commit them the way rules.md describes, and before the first slice make sure `origin` has them (section 1, step 5). For anything else, stop and ask. Never commit unreviewed code to the default branch to get past this.
2. Create the work branch from the updated default branch.

## 4. Opening it

1. Follow review.md first. The full check command must pass and no blocker or major may be open. Otherwise do not open it: stop and take the open finding to the user.
2. Commit with a message that names the slice or fix. Push the branch. Never force-push.
3. Run `gh pr create`, writing the body to a temporary file outside the repository first. Keep it under 40 lines:
   - What changed and which requirements it covers
   - How to try it
   - The check command and its real result
   - Reviewer and tester verdicts, what was fixed, and each rejected or remaining minor finding with the reason
   - Where to look first, and anything that departs from the plan
4. Do not put secrets, personal data or internal reasoning in it. Many repositories are public.
5. Give the user the link and stop. Start no other code while it is open, unless the user chose that in the `fix` stage.

## 5. When the user has feedback

1. Confirm that the pull request is open. If it is already merged, make the change on a new `fix/` branch with its own pull request.
2. Require a clean working tree, then check out the pull request's branch and update it.
3. Read the feedback from the chat, `gh pr view <number> --comments`, and `gh api repos/{owner}/{repo}/pulls/<number>/comments`. Act on the user's comments. Report comments by anyone else and ask before acting on them.
4. Make the change and run the check command. Follow review.md with `idea-to-app:code-reviewer`, and `idea-to-app:tester` too if behaviour changed.
5. Only when the check passes and no blocker or major is open, push a new commit and summarise it in the chat.

## 6. When it is merged

1. Confirm it with `gh pr view <number> --json state`.
2. Read its comments, as in section 5. If any request by the user was not dealt with, list it and offer a `fix/` pull request before the next slice.
3. Switch to the default branch and update it.

## 7. Local mode, without a remote

The same gates apply, with a branch in place of the pull request.

- Waiting work is any work branch in `git branch --no-merged <default>`. Treat it as an open pull request.
- Opening: commit on the branch, show `git diff --stat <default>...<branch>` and the same summary, then stop.
- Merging: the user merges, or explicitly tells you to merge that branch after reviewing it.
- Merged means the branch no longer appears in that list.
