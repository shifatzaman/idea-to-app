# Stage: design

Goal: an agreed look and feel, recorded in docs/DESIGN_BRIEF.md, and UI slices marked in docs/PLAN.md. The user must see and choose the colors, themes and type before any interface is built. Write no application code.

1. Read docs/SPEC.md, and the stack and slices from docs/ARCHITECTURE.md and docs/PLAN.md. If the plan is missing, stop and point to the `plan` stage. If the product has no user interface, say so and stop. A command-line tool has no visual design, but agree its output style: color use, tables, errors and `NO_COLOR` support.
2. Existing interface: record its current colors, type, spacing and components first, and keep them unless the user asks for a redesign. Then ask only about what is missing.
3. **Talk about the look.** Use multiple-choice questions, up to 4 per round, normally 2 rounds. Skip what docs/SPEC.md already answers. Cover:
   - Feel: 2 or 3 words, such as calm, playful, precise or bold
   - Brand: existing logo, colors or fonts that must be used
   - Color: preferred or disliked colors, neutral or colorful
   - Themes: light, dark or both, which is the default, and whether it follows the system setting
   - Type: plain or characterful, and any required font
   - Density: roomy or compact, and corner and border style
   - References: products they like the look of and what they like about them, and looks to avoid
   - Devices, languages and accessibility needs
4. **Show, do not only describe.** Write docs/design/options.html: one self-contained page with 2 or 3 clearly different directions. Each shows the same key screen with realistic content from the spec: palette, type, buttons, a form field with an error, a list or card, and an empty state, in every agreed theme. No external scripts. Check that text contrast is at least 4.5:1, or 3:1 for large text, by calculating it. Give each direction a name, one line on its idea and its main trade-off, and recommend one. This page is a throwaway preview, not application code. Tell the user how to open it.
5. Let the user pick, mix or reject. Update the page until they choose. Do not choose for them.
6. Name the 1 to 3 screens that matter most. Agree for each: main task, layout, navigation, states (first use, empty, loading, error, success, no permission) and how it changes on a phone.
7. Write docs/DESIGN_BRIEF.md with:
   - The chosen direction, and why
   - Design tokens for each theme: background, surface, text, muted text, border, primary, success, warning and danger colors with exact values; fonts and type scale; spacing; corner radius; shadows; motion
   - Buttons, fields and other shared components with their hover, focus, disabled and error states
   - The key screens from step 6, accessibility target, and what to avoid
   Keep only the chosen direction in docs/design/options.html.
8. Update docs/PLAN.md:
   - Add `UI: yes` to every slice with visible interface.
   - The first of these sets up the tokens as the single source of colors, type and spacing, the theme switch if there is one, and the most important screen. No later slice hard-codes these values.
   - Add `UI review: yes` to that slice and to any slice that introduces another key screen.
   - Split a slice if the design makes it too big to review.
9. If the design needs behaviour the spec does not have, list it for the user to decide. Do not add it to the spec yourself.

## With Impeccable

Impeccable is a separate open-source design skill that raises the quality of the built interface. It is optional: every step above works without it. Check whether the `impeccable` skill is available. If not, mention `npx impeccable install` once and carry on; do not install it yourself.

If it is available, use its design guidance for steps 4 and 6, and its `init` command to create PRODUCT.md from docs/SPEC.md. The look the user chose here is settled: give it to the skill as a fixed brief so that it does not start a new choice of direction. Have the first UI slice add it as a pinned dev dependency, record the look in DESIGN.md, and add `impeccable detect <ui source folder>` to `check`.

Stop and ask the user to review the brief. The next command is `/idea-to-app:next` or `/idea-to-app:go`.
