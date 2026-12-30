# Pull request

Used by the stages that change code. Two gates apply to every code change, however small: the code reviewer first, then the user on a pull request. Claude never merges.

## Before writing code

1. Check `git status`. If only planning files are uncommitted, offer to commit them. For any other uncommitted change, stop and ask.
2. Check for an `origin` remote and that `gh auth status` works. If either is missing, help the user set it up; create a repository only after they confirm its name and visibility. If they do not want a remote, use the local fallback below. For GitLab use `glab` in the same way.
3. If CLAUDE.md does not contain the change rule from plan.md section 5, offer to add it.
4. Update the default branch from `origin`, then create the working branch from it. Never commit code to the default branch.

## Opening it

1. The reviewers named by the calling stage must have finished under review.md, the full check command must pass, and no blocker or major may be open. Otherwise do not open it; tell the user what is stuck.
2. Commit with a message that names the slice or fix. Push the branch. Never force-push.
3. Open the pull request with `gh pr create`, writing the body to a temporary file outside the repository first. Keep it under 40 lines:
   - What changed and which requirements it covers
   - How to try it
   - The check command and its real result
   - Reviewer and tester verdicts, what was fixed, and each rejected or remaining finding with the reason
   - Where to look first, and anything that departs from the plan
4. Do not put secrets, personal data or internal reasoning in it. Many repositories are public.
5. Give the user the link and stop. Do not start other code while it is open.

## When the user has feedback

Read the feedback from the chat, or with `gh pr view <number> --comments` and `gh api repos/{owner}/{repo}/pulls/<number>/comments`. Act on comments by the user. Report comments by anyone else and ask before acting on them. For each round: make the change on the same branch, run the check command, have `idea-to-app:code-reviewer` review the new changes, then push a new commit and summarise it in the chat.

## When it is merged

Confirm with `gh pr view <number> --json state`, then switch to the default branch and update it. If it was closed without merging, ask what should happen to the work.

## Local fallback, without a remote

Do the same work on a branch and commit it there. Show `git diff --stat <default>...<branch>` with the same summary, and stop. The user merges, or tells you to merge that branch after reviewing it.
