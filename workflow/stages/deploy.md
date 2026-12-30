# Stage: deploy

Goal: docs/DEPLOY.md, a runbook that someone new to the project could follow. This stage writes the plan; it does not deploy.

Read docs/ARCHITECTURE.md, the CI and infrastructure files, .env.example and the migrations. Derive commands from what is in the repo. Mark anything you could not verify as `UNVERIFIED`.

Cover, at a length that suits the project:

1. Environments: purpose, URL, who can deploy, how each differs from production.
2. Prerequisites: accounts, access, DNS, certificates, estimated running cost with its source and date.
3. Configuration: a table of variable names, purpose and where the value is stored. Never the values.
4. First-time setup, as ordered commands.
5. Release steps: build once, promote the same artifact, database migration order (backward-compatible change first, removal in a later release).
6. Pre-release checklist: checks green, must requirements covered, backup taken, dependency and secret scan clean.
7. Verification: smoke tests with expected results, and how long to watch.
8. Rollback: what triggers it, exact steps, what cannot be rolled back (especially data) and what to do then.
9. Operations: logs, metrics, alerts, backup schedule and a restore test.
10. Security: least-privilege access, secret rotation, public exposure.

Check every command and path against the repo. Then list the gaps between this runbook and what exists (for example, no health endpoint) and offer to add them to docs/PLAN.md as slices.

Follow review.md (in the same folder as this file) with `idea-to-app:deploy-reviewer`.

If code already exists on the default branch, deliver this document on a `docs/` branch through pull-request.md. A document-only change needs no code review.

Finish by recommending a rehearsal, including the rollback, in a non-production environment. Deploy only on a separate, explicit request that names the environment.
