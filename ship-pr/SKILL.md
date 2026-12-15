---
name: ship-pr
description: Use when the user asks to ship a PR. Take changes through implementation reviews, publication and CI until merge-ready.
---

# Ship PR

## Quality checks

After each substantial implementation milestone, and before
publishing the combined change:

1. Apply $no-war-in-basingse to the changes.
2. Run relevant checks and fix failures.
3. Run $sol-loop and resolve legitimate findings.

Review meaningful units of behavior. Skip redundant rounds when
the latest review already covers the current diff.

## Publish

Commit and push. Open a PR or update the existing one.
Keep the title and description concise.

## Monitor

Watch CI and automated reviews using T3's native PR tools.

Investigate failures. Independently validate review findings
against the current code. Push back on unnecessary complexity.

Fix legitimate issues, verify and push. Repeat until green.
Re-run quality checks when fixes materially change behavior.

## Finish

The PR is ready when checks pass and no actionable findings
remain. Escalate unresolved disagreements or blockers.

Merge only when explicitly requested.

Report the PR link, CI status and remaining concerns.
