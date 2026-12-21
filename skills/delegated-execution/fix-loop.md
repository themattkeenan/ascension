# The Fix Loop

Part of `ascension:delegated-execution`. Read this file before every fix round: an auditor returned a spec gap or a Critical or Important finding.

Two kinds of finding never enter the loop:

- **Minor findings** go to the ledger as `Task N: minor (deferred): <one-liner>`, and the final whole-implementation audit is pointed at that list.
- **A finding that conflicts with what the plan mandates** is your human partner's decision (see SKILL.md, Constructing Auditor Prompts). Do not dispatch a fix for it until they rule.

Everything else is fixed in rounds. **A round is one fix dispatch followed by one scoped re-audit. At most five rounds per task.**

## Rounds 1 to 3: the same builder

Send the builder that did the task the open findings, verbatim. Its context still holds the task and its own choices. If the harness cannot message a finished subagent, dispatch a fresh builder on the same model with the brief path, the report-file path and the findings; the report file is the memory either way.

## Rounds 4 and 5: one model up

Dispatch a fresh builder one tier up (`haiku` → `sonnet` → `opus`), with the brief path, the report-file path, the open findings, and this framing: "An earlier builder attempted this task N times; you own it now. The report file says what was tried." A loop that survives three rounds usually means the builder cannot see its own problem; fresh eyes and more capability fix both.

## Every round

1. The builder fixes, re-runs the tests that cover the changed code, appends a fix report (tests, command, output) to the same report file, and returns the short contract. Name the covering test files in the fix message.
2. Confirm the fix report holds the tests, the command and the output before going on.
3. Record FIX_BASE, the head the previous audit saw. Run `scripts/review-package PLAN_FILE FIX_BASE HEAD` and dispatch `./re-review-prompt.md` with the findings, the brief, the report file and the printed path.
4. The re-auditor verdicts each finding and checks only the fix diff. New Critical or Important breakage in the fix diff joins the open findings. Out-of-scope observations go to the ledger as deferred minors; they never extend the loop.
5. Append to the ledger: `Task N: fix round R/5 (X addressed, Y open: <one-liners>; commits <a7>..<b7>)`.

Never fix a finding yourself in the controller session: a controller fix skips audit and fills your context.

## At the cap

When round 5's re-audit still leaves findings open, stop dispatching and rule on each one yourself. You hold the plan and the cross-task context the auditor lacks.

- **The auditor is wrong, or the point is contestable:** `Task N: ruling: <finding>: stands, because <why>`.
- **Real, but nothing later builds on it:** `Task N: ruling: <finding>: real, deferred to the final audit`.
- **Real, and a later task builds on it, or it shows the plan is wrong:** bring your human partner one question: the finding, what it blocks, and your recommended change. Ledger their answer as the ruling before the next task starts.

Rule only at the cap; ruling earlier to end a loop is pre-judging the audit. Every ruling is a ledger line: nothing is dropped silently.
