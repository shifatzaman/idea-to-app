# Rules for every stage

- State lives in files, not in the conversation: docs/SPEC.md (what), docs/ARCHITECTURE.md (how and why), docs/DESIGN_BRIEF.md and DESIGN.md (interface, if any), docs/PLAN.md (slices and status), docs/DEPLOY.md (release). Each stage must work in a fresh session.
- One stage per session, except in `go`. Finish by naming the files to review, then the next command, preceded by `/clear`.
- Do not start the next stage or slice unasked, except in `go`.
- Every code change, however small, passes two gates: the code reviewer, then the user on a pull request (pull-request.md in the stages folder, which also covers projects without a remote). Never commit code to the default branch and never merge a pull request.
- Planning documents are committed to the default branch when the user approves them. Once the project has code on that branch, changes to them go on a `docs/` branch and through a pull request too, without a code review.
- `--quick` in the request skips the independent review of a document in `spec`, `plan` or `deploy`. It never skips the review of code.
- Reviewer subagents belong to this plugin, so their full names start with `idea-to-app:`, for example `idea-to-app:tester`.
- Be economical: search before reading, read only the relevant parts of files, and do not paste file contents back to the user.
- Never invent a requirement. Record a sensible default as an assumption; ask when a wrong guess would be costly to undo.
- Never put secrets in code, docs or commits. Use environment variables and list their names in .env.example.
