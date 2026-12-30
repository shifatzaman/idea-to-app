# Stage: next

Goal: exactly one slice, implemented, tested and ready for review.

1. Check `git status`. If only the planning files are uncommitted (docs/, CLAUDE.md, .claude/settings.json), offer to commit them first. For any other uncommitted change, stop and ask. If the folder is not a git repository, ask before running `git init`.
2. In docs/PLAN.md find the slice named in the request, otherwise the first `todo` whose dependencies are `done`. If a slice is in `review` or `built`, ask about that one first. Read only that slice, the requirements it covers in docs/SPEC.md, the relevant part of docs/ARCHITECTURE.md, and docs/CODE_STYLE.md if it exists.
3. State the approach in at most 8 lines: files to touch, tests to write, anything the plan got wrong. Wait for approval if the slice touches authentication, payments, data migration, deletion or a public interface, or if it departs from the plan. Otherwise continue.
4. Work on a branch named `slice/<id>-<short-name>`, created from the default branch once earlier slices are merged.
5. Write the tests from the acceptance criteria first and confirm they fail for the right reason. Then write the least code that makes them pass. Tooling and configuration need a check that runs, not an invented unit test.
   For a slice marked `UI: yes`, also read the relevant part of docs/DESIGN_BRIEF.md, and use the impeccable skill for the interface work. Give it the slice as its scope: the slice's limits, docs/CODE_STYLE.md and the accepted requirements win over its suggestions. Build every state the brief lists for this screen, and check the result in a browser at phone and desktop widths. If the skill is missing, say so and continue from the brief.
6. While working run only the affected tests. At the end run the full `check` command once and try the behaviour for real (request, CLI call or browser).
7. If the same failure survives two attempts, stop and explain what you know. Never weaken, skip or delete a test to get a pass.
8. If the slice outgrows about 300 changed lines, stop at a working point, split the remainder into a new slice in docs/PLAN.md and say so.
9. Read your own diff as a newcomer would. Improve names until comments that say what the code does are unnecessary, and delete those comments. Remove dead code, debug output and anything outside the slice. Never raise a lint limit or disable a rule just to pass; tell the user about any exception.
10. Set the slice to `review` and update the docs only where reality changed. Do not commit.
11. Follow review.md (in the same folder as this file) with `idea-to-app-code-reviewer` and `idea-to-app-tester`. Give both the slice ID and the base branch, and the tester the check command. Add an automated test for every failure the tester finds, then run the full `check` command again if anything changed. If the slice is marked `UI review: yes`, also run the impeccable skill's `critique` command on the new screen once the other fixes are in, and handle its findings by the same rules instead of its closing offer. `--quick` skips this too.

Report in under 20 lines, plus the review summary: what now works, how to try it, the check command with its real result, files worth a careful look, and any deviations or risks.

When the user approves: set the status to `done`, commit with a message that names the slice, and offer to open a pull request. Do not push without being asked. Then suggest `/clear` and `/idea-to-app next`.
