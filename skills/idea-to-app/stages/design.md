# Stage: design

Goal: PRODUCT.md, docs/DESIGN_BRIEF.md and UI slices marked in docs/PLAN.md. Write no interface code. This stage uses Impeccable, a separate open-source design skill.

1. Read docs/SPEC.md, and the stack and slices from docs/ARCHITECTURE.md and docs/PLAN.md. If the plan is missing, stop and point to the `plan` stage. If the product has no user interface, say so and stop.
2. Check that the `impeccable` skill is available. If not, do not install it yourself. Tell the user to run `npx impeccable install` in the project root and start a new session, or offer to write a plain brief without it.
3. Create PRODUCT.md with the impeccable skill's `init` command. Give it docs/SPEC.md as the confirmed source for users, purpose and constraints, and docs/ARCHITECTURE.md for the stack, so that it asks only what those files do not answer.
4. Name the 1 to 3 screens that matter most. Run the skill's `shape` command for the most important one, plus the navigation around it. Offer to shape the others now or when their slice comes up.
5. Save the brief the user confirms to docs/DESIGN_BRIEF.md: audience and main task per screen, chosen direction, states (first use, empty, loading, error, success, no permission), realistic content ranges, screen sizes, accessibility target, and what to avoid.
6. Update docs/PLAN.md:
   - Add `UI: yes` to every slice with visible interface.
   - Make the first of these build the most important screen. It also creates DESIGN.md, installs Impeccable as a pinned dev dependency and adds `impeccable detect <ui source folder>` to `check`.
   - Add `UI review: yes` to that slice and to any slice that introduces another key screen.
   - Split a slice if the design makes it too big to review.
7. If the design needs behaviour the spec does not have, list it for the user to decide. Do not add it to the spec yourself.

Existing interface: use the skill's `document` command to record the current look in DESIGN.md before shaping anything, and keep that look unless the user asks for a redesign.

Stop and ask the user to review the brief. The next command is `/idea-to-app next`, or `/idea-to-app auto` to build several slices in a row.
