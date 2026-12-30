# Stage: spec

Goal: docs/SPEC.md, clear enough that someone who missed this conversation could build and test from it. Write no code and choose no technology yet, but record any technology constraints the user has.

If the request names an existing file, or docs/SPEC.md exists but does not follow the structure below, follow "Importing an existing spec" first.

1. If the repo already has code, look at its README, manifest and top-level layout so that questions fit what exists.
2. Interview the user with multiple-choice questions, up to 4 per round and normally 2 or 3 rounds. Ask only what changes what gets built. Cover: users and the problem, must-have flows, explicit non-goals, data and its sensitivity, integrations, scale and performance, sign-in and permissions, failure cases, budget, deadline, hosting or stack constraints, and what done means. If people will see an interface, also ask in one round of its own: which kind (web, mobile, desktop or command line) and which devices, existing brand colors, logo or fonts, light or dark theme or both, the feel they want, products whose look they like or dislike, and accessibility needs. Record the answers under Look and feel. The `design` stage works out the details, so do not settle exact colors here.
3. Challenge scope. Suggest what to leave out of the first version.
4. Write docs/SPEC.md with the structure below, at most about 150 lines.
5. Re-read it for contradictions, vague words ("fast", "secure", "easy") and requirements nobody could test. Fix them or list them as open questions.
6. Follow review.md (in the same folder as this file) with `idea-to-app:spec-reviewer`.
7. Stop and ask the user to review the spec, starting with the decisions only they can make.

If docs/SPEC.md already follows the structure and the request adds something new, extend it: continue the ID numbering and never renumber. If the request adds nothing new, go straight to steps 5 to 7.

## Importing an existing spec

The source may be any readable file, such as Markdown, text or PDF. If the named file does not exist, stop and say so; do not treat its path as an idea.

- Read all of the source. It is the user's decision record: keep its meaning, scope, numbers and terms. Never drop, weaken or add a requirement silently.
- If docs/SPEC.md exists and the source is a different file, ask whether to merge or replace before writing. If the source is docs/SPEC.md itself and has uncommitted changes, or the folder is not a git repository, copy it to docs/SPEC.original.md first.
- Otherwise leave the source file unchanged.
- In step 2, ask only about gaps, contradictions and vague points that affect what gets built. Do not ask what the source already answers. If nothing is missing, ask nothing.
- In step 4, keep requirement IDs the source already has; otherwise number them R1, R2 and so on. Write acceptance criteria where they are missing, and mark each one you wrote with `(proposed)` for the user to confirm. The 150-line limit does not justify dropping content.
- Move technology choices to Constraints if the user requires them, or to Open questions if they look like suggestions. Keep detailed design in the source file and link to it.
- Before step 5, go through the source section by section and confirm that everything is covered.
- In the final report, list what was added, what is `(proposed)`, and anything left out with the reason. Remove the `(proposed)` marks once the user approves.

## Structure

    # <Project>
    ## Problem and users
    ## Goals (measurable)
    ## Non-goals
    ## Requirements
    ### R1 <name> (must | should | could)
    <one or two sentences>
    Accept: Given ..., when ..., then ...
    Edge cases: ...
    ## Quality requirements
    Q1 <performance, security, availability, accessibility: with a number or a pass/fail test>
    ## Look and feel (only if there is an interface)
    ## Constraints
    ## Assumptions
    ## Open questions
