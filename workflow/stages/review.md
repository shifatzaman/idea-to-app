# Independent review

Used by the other stages. The calling stage names the reviewers.

1. Code is always reviewed. For a document only, skip this if the request contains `--quick`, and say in your report that it was skipped.
2. Start each named subagent, in parallel if there are two. Pass only facts it needs: file paths, slice ID, base branch, check command. Do not pass your reasoning or say that the work is good. If the subagent type is missing, tell the user to check `/plugin` and stop if the work is code, or offer to continue without review if it is a document. Do not play the role yourself.
3. Wait for every report before going on. Do not change project files meanwhile.
4. Check each finding against the files. Reviewers can be wrong.
   - Correct, and the fix is clear and in scope: fix it.
   - Needs a product, cost or scope decision: ask the user, with your recommendation.
   - Wrong or out of scope: leave it and give the reason in one line.
5. Second round, two at most:
   - Document: if you fixed a blocker or major, run the reviewer once more on those findings.
   - Code: if anything changed since the first round, even something small, run `idea-to-app:code-reviewer` on everything that changed since then. Run the tester again too if it had found a failure. Fix all that you intend to fix before this round, because nothing may change after it without another review.
   - After the second round, minor findings are left as they are and listed for the user. If a blocker or major is still open, stop and show it to the user with your recommendation. If they choose a fix, that starts a new review from round one on the same branch.
6. Add to your report, in under 12 lines: each reviewer's final verdict, what was fixed, what was rejected and why, what needs the user's decision. Never drop a blocker or major silently.

The reviewers advise. Only the user approves.
