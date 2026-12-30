# Stage: next

Goal: exactly one slice, implemented, reviewed, tested and open as a pull request for the user.

1. Look for an open pull request from a `slice/` or `fix/` branch (`gh pr list`). If there is one, give its link and ask whether the user has feedback or has merged it. Do not start another slice while it is open.
2. In docs/PLAN.md find the slice named in the request, otherwise the first `todo` whose dependencies are `done`. Older plans may use `review` or `built`: ask whether those slices were approved, then change them to `done` or `todo`. Read only that slice, the requirements it covers in docs/SPEC.md, the relevant part of docs/ARCHITECTURE.md, and docs/CODE_STYLE.md if it exists. If the slice has visible interface and docs/DESIGN_BRIEF.md is missing, stop and point to `/idea-to-app:design`.
3. State the approach in at most 8 lines: files to touch, tests to write, anything the plan got wrong. Wait for approval if the slice touches authentication, payments, personal data, data migration, deletion or a public interface, or if it departs from the plan. Otherwise continue.
4. Follow "Before writing code" in pull-request.md (in the same folder as this file). Name the branch `slice/<id>-<short-name>`.
5. Write the tests from the acceptance criteria first and confirm they fail for the right reason. Then write the least code that makes them pass. Tooling and configuration need a check that runs, not an invented unit test.
   For a slice marked `UI: yes`, also read docs/DESIGN_BRIEF.md. Take every color, font, size and spacing value from its tokens; never hard-code or invent one. Build every state the brief lists for this screen, and check the result in a browser at phone and desktop widths and in every theme. If the impeccable skill is available, use it for the interface work, with the slice as its scope and the brief as fixed: the slice's limits, docs/CODE_STYLE.md and the accepted requirements win over its suggestions.
6. While working run only the affected tests. At the end run the full `check` command once and try the behaviour for real (request, CLI call or browser).
7. If the same failure survives two attempts, stop and explain what you know. Never weaken, skip or delete a test to get a pass.
8. If the slice outgrows about 300 changed lines, stop at a working point, split the remainder into a new slice in docs/PLAN.md and say so.
9. Read your own diff as a newcomer would. Improve names until comments that say what the code does are unnecessary, and delete those comments. Remove dead code, debug output and anything outside the slice. Never raise a lint limit or disable a rule just to pass; tell the user about any exception.
10. Update the docs only where reality changed, and set the slice to `done` in docs/PLAN.md on this branch. It becomes true on the default branch only when the user merges.
11. Follow review.md (in the same folder as this file) with `idea-to-app:code-reviewer` and `idea-to-app:tester`. Give both the slice ID and the base branch, and the tester the check command. Add an automated test for every failure the tester finds. For `UI review: yes`, if the impeccable skill is available, also run its `critique` command on the new screen in the first round and handle its findings by the same rules instead of its closing offer. After fixing, run the full `check` command and the second review round.
12. Follow "Opening it" in pull-request.md.

Report in under 15 lines: the pull request link, what now works, how to try it, the check command with its real result, the review summary, and where to look first. Say that the next slice starts after the merge, with `/clear` and `/idea-to-app:next`.
