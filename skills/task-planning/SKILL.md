---
name: task-planning
description: Use when you have a spec or requirements for a multi-step task, before touching code
---

# Task Planning

## Overview

Write implementation plans for a builder who has not seen this codebase or this spec. Assume they write idiomatic code in the project's language once they know the exact interface and the exact test, and make a reasonable choice wherever the plan leaves one open. What they cannot know is what you decided: which files, which names and signatures, which values from the spec, which tests prove each task. The plan records those decisions; it does not write the code. Deliver it as granular, self-contained tasks. DRY. YAGNI. TDD. Frequent commits.

**Announce at start:** "I'm applying the task-planning skill to build the implementation plan."

**Context:** This should run in a dedicated worktree (created during the intent-discovery phase).

**Save plans to:** `docs/plans/YYYY-MM-DD-<feature-name>.md`

## When to Use

**Required:**
- Multi-step features (touching more than one file or behavior)
- Bug fixes spanning multiple components
- Refactoring across module boundaries
- Any task requiring coordinated test + code + commit across files
- When an intent-discovery session produces a spec or design

**Not required:**
- Single-line fixes with obvious scope (typo, config value)
- Adding a single test for existing code
- Documentation-only changes
- Renaming a variable in one file

The bound is the file count: if it touches more than one file, write the plan.

## The Entry Protocol

Before writing a plan, confirm ALL of these:

1. **Design is approved** - An intent-discovery session or human partner has confirmed the approach
2. **Scope is defined** - You can enumerate every component that will change
3. **Requirements are concrete** - You know what "done" looks like (acceptance criteria, not feelings)
4. **Tech stack is identified** - You know the languages, frameworks, and libraries involved
5. **Test strategy is defined** - You know how each piece will be verified
6. **Worktree is active** - You are working in an isolated branch, not main; if not, call the Skill tool with "ascension:workspace-isolation"

Done when all six are confirmed. An unclear item goes back to your human partner, or to the Skill tool with "ascension:intent-discovery", before any plan is written; a gap in the plan becomes a defect in the code.

## Guardrails

- Every step names exact file paths.
- Every step records a decision the builder cannot make alone (see **What a Step Contains**). No full implementations; no steps that decide nothing ("add validation" is not a step).
- Every verification step gives the exact shell command and its expected output.
- Every task lists each file created, modified, or deleted, and ends with a commit step carrying the precise commit message.
- Reference relevant skills by name (e.g., `ascension:test-first`).
- DRY, YAGNI, TDD, frequent commits.
- A spec says what; the plan says how, step by step, with file paths and commands. Write the plan even when the spec is detailed.
- Implementation begins only after the plan is saved and reviewed.

## Task Granularity

**Each step is one action with a checkable result:**
- "Write the failing test" -- step
- "Run it to confirm it fails" -- step
- "Implement the minimal code to pass" -- step
- "Run the tests to confirm they pass" -- step
- "Commit" -- step

## Plan Document Header

**Every plan opens with this header:**

```markdown
# [Feature Name] Implementation Plan

> **For Claude:** REQUIRED SUB-SKILL: Use ascension:task-runner to implement this plan task-by-task.

**Goal:** [One sentence describing what this builds]

**Architecture:** [2-3 sentences about the approach]

**Tech Stack:** [Key technologies/libraries]

**Spec:** [path to the spec or design this plan implements]

## Global Constraints

[The spec's project-wide requirements, one line each, exact values copied verbatim. Every task implicitly includes them.]

---
```

## Task Template

````markdown
### Task N: [Component Name]

**Files:**
- Create: `exact/path/to/file.py`
- Modify: `exact/path/to/existing.py`
- Test: `tests/exact/path/to/test.py`

**Interfaces:**
- Consumes: [exact signatures this task uses from earlier tasks]
- Produces: [exact names, parameters and return types later tasks rely on]

**Step 1: Write the failing test**

```python
def test_specific_behavior():
    result = function(input)
    assert result == expected
```

**Step 2: Run test to verify failure**

Run: `pytest tests/path/test.py::test_name -v`
Expected: FAIL with "function not defined"

**Step 3: Implement `function(input: InputType) -> ResultType` in `exact/path/to/file.py`**

One line on the approach when the signature and the test leave a choice (which library call, which data structure). A code block only for an algorithm they do not determine.

**Step 4: Run test to verify it passes**

Run: `pytest tests/path/test.py::test_name -v`
Expected: PASS

**Step 5: Commit**

```bash
git add tests/path/test.py src/path/file.py
git commit -m "Add specific feature"
```
````

## What a Step Contains

A step is done when the builder can write exactly one reasonable thing from it: unambiguous, not complete.

- **Test step:** the test's name and its assertions, as code, with the spec's exact values in them.
- **Code step:** the exact signature, the file it lives in, and the values the spec pins. The builder writes the body. A body appears only for an algorithm the signature and tests do not determine, or for exact copy the spec fixes.
- **Verification step:** the command and the output that means it passed.
- **Reference to another task:** point at that task's Interfaces block; do not repeat its code.

Files are named by path alone: line numbers go stale as earlier tasks edit the file.

A plan longer than the code it describes has written the code instead. Lines that decide nothing ("TBD", "handle edge cases", "write tests for the above", a type no task defines) are the opposite failure.

## Self-Review

Before saving, check the plan against the spec yourself:

1. **Coverage:** every spec requirement points to a task.
2. **Steps:** each lets the builder write one reasonable thing; no line that decides nothing, no body the signature and test already determine.
3. **Names:** signatures and names used in later tasks match the Interfaces blocks that define them.
4. **Proportion:** a plan several times longer than its spec, or mostly code blocks, is a transcript. Replace bodies with signatures and assertions.

The plan is complete when every task follows this template, the self-review finds nothing, and it is saved under `docs/plans/`.

## Too big for one session?

A plan whose tasks will not each fit in a fresh context window is not a plan yet — it is a map. Call the Skill tool with "ascension:work-tickets" to slice it into tracer bullets with explicit blocking edges, each sized to one context window and verifiable on its own.

The tell: a task whose description needs the previous task's conversation to make sense. That is a ticket boundary in the wrong place.

## Execution Handoff

Plan → execution is a phase boundary. Call the Skill tool with "ascension:context-economy" and let its answer decide which option below you recommend.

After saving the plan, offer the user a choice:

**"Plan complete and saved to `docs/plans/<filename>.md`. Two execution options:**

**1. Delegated Execution (this session)** - I dispatch a fresh subagent per task, review between tasks, fast iteration

**2. Separate Session** - Open a new session with task-runner, batch execution with checkpoints

**Which approach?"**

**If Delegated Execution chosen:**
- Call the Skill tool with "ascension:delegated-execution"
- Stay in this session
- Fresh subagent per task + code review

**If Separate Session chosen:**
- Guide them to open a new session in the worktree
- The new session calls the Skill tool with "ascension:task-runner"

## Related

Fed by `ascension:intent-discovery`, which produces the spec or design this skill plans from. Executed by `ascension:task-runner` or `ascension:delegated-execution`; `ascension:merge-protocol` lands the result.
