# Independent review

Used by the other stages. The calling stage names the reviewers.

1. Skip this if the request contains `--quick`, and say in your report that it was skipped. If the work touches authentication, payments, personal data, migration or deletion, ask before skipping.
2. Start each named subagent, in parallel if there are two. Pass only facts it needs: file paths, slice ID, base branch, check command. Do not pass your reasoning or say that the work is good. If the subagent type is missing, tell the user to run install.sh again and offer to continue without review; do not play the role yourself.
3. Wait for every report before going on. Do not change project files meanwhile.
4. Check each finding against the files. Reviewers can be wrong.
   - Correct, and the fix is clear and in scope: fix it.
   - Needs a product, cost or scope decision: ask the user, with your recommendation.
   - Wrong or out of scope: leave it and give the reason in one line.
5. If you fixed a blocker or major, run the reviewer that found it once more, giving it only those findings and the changed files to check. Two rounds at most; then hand what remains to the user.
6. Add to your report, in under 12 lines: each reviewer's final verdict, what was fixed, what was rejected and why, what needs the user's decision. Never drop a blocker or major silently.

The reviewers advise. Only the user approves.
