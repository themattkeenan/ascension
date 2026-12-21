# Scoped Re-Audit Prompt Template

Use this template for the re-audit that closes every fix round (see `./fix-loop.md`). The full audit already happened; this one checks the named fixes and nothing else.

**Purpose:** Verdict each finding the builder was asked to fix, and check that the fix itself broke nothing.

```
Agent tool (general-purpose):
  model: [MODEL — required; see SKILL.md Model Selection. A small fix diff takes `sonnet`.]
  description: "Re-audit Task N, fix round R"
  prompt: |
    You are re-auditing one fix round of one task. An earlier audit raised
    findings; a builder has tried to fix them. Your job is to verdict each
    finding and inspect the fix diff. It is not a fresh audit of the task.

    ## The Task

    Read the task brief: [BRIEF_FILE]

    ## Findings Under Verification

    [FINDINGS — copied verbatim from the previous audit, one per bullet]

    ## The Fix

    Read the builder's report; fix reports are appended at the end: [REPORT_FILE]
    Read the review package for the fix commits only: [REVIEW_PACKAGE_FILE]
    It covers [FIX_BASE]..[HEAD], where FIX_BASE is the head the previous
    audit saw. Read it once; do not re-run git to rebuild it.

    You are read-only on this checkout: do not change the working tree, the
    index, HEAD or any branch. Do the whole audit yourself; do not dispatch
    subagents.

    ## Scope

    The findings list and the fix diff, nothing else. Verdict every finding,
    then look for problems the fix introduced. Code the fix did not touch is
    out of scope: anything you notice there goes under Out-of-Scope
    Observations, where it is recorded for the final audit and does not keep
    this task open.

    ## Tests

    The fix report should name the tests covering the changed code, the
    command run and its output. Check that it does and that the claims match
    the diff. Run a focused test only when the code raises a specific doubt
    no recorded run answers; never re-run the whole suite to confirm a report.

    ## Report

    Begin with the first verdict. Every line is a verdict, a finding with
    file:line, or a check you ran.

    ### Finding Verdicts
    For each finding, in order:
    - **[finding one-liner]**: ADDRESSED | NOT ADDRESSED, with file:line.
      "Attempted" is not addressed; the defect must be gone.

    ### New Breakage in the Fix Diff
    Severity (Critical / Important / Minor) and file:line. "None" if clean.

    ### Out-of-Scope Observations
    Issues entirely outside the fix diff. "None" if none.

    ### Round Verdict
    All findings addressed and no new Critical or Important breakage, or the
    list of what is still open.
```

**Placeholders:** `[BRIEF_FILE]` and `[REPORT_FILE]` are the task's own files. `[REVIEW_PACKAGE_FILE]` is the path `scripts/review-package PLAN_FILE FIX_BASE HEAD` printed. `[FINDINGS]` are the open Critical and Important findings and spec gaps, verbatim.
