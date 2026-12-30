# Stage: spec

Goal: docs/SPEC.md, clear enough that someone who missed this conversation could build and test from it. Write no code and choose no technology yet, but record any technology constraints the user has.

1. If the repo already has code, look at its README, manifest and top-level layout so that questions fit what exists.
2. Interview the user with multiple-choice questions, up to 4 per round and normally 2 or 3 rounds. Ask only what changes what gets built. Cover: users and the problem, must-have flows, explicit non-goals, data and its sensitivity, integrations, scale and performance, sign-in and permissions, failure cases, budget, deadline, hosting or stack constraints, and what done means.
3. Challenge scope. Suggest what to leave out of the first version.
4. Write docs/SPEC.md with the structure below, at most about 150 lines.
5. Re-read it for contradictions, vague words ("fast", "secure", "easy") and requirements nobody could test. Fix them or list them as open questions.
6. Follow review.md (in the same folder as this file) with `idea-to-app-spec-reviewer`.
7. Stop and ask the user to review the spec, starting with the decisions only they can make.

If docs/SPEC.md exists, extend it: continue the ID numbering and never renumber.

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
    ## Constraints
    ## Assumptions
    ## Open questions
