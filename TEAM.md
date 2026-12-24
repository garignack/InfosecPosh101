# Build an issue-driven agent team

A **role** describes who does the work. A **skill** describes a repeatable process. An **issue** records what success looks like and who has the next move. The parent Codex conversation coordinates the team. GitHub stores the handoffs. Opening an issue alone does not launch an agent.

## 1. Inspect a working example

Open this checkout as a trusted Codex project in a fresh session. Use GitHub access for live issues. For practice, paste the example below without connecting GitHub.

| Part | File | Decision it owns |
| --- | --- | --- |
| Project instructions | [AGENTS.md](AGENTS.md) | What every contribution must preserve |
| Author | [lesson_author.toml](.codex/agents/lesson_author.toml) | Which files to edit and how to demonstrate success |
| Reviewer | [course_reviewer.toml](.codex/agents/course_reviewer.toml) | How to challenge a change without modifying it |
| Coordinator procedure | [SKILL.md](.agents/skills/issue-team/SKILL.md) | When to dispatch, wait, verify and report |
| Issue template | [Course change](.github/ISSUE_TEMPLATE/lesson.md) | What the next person needs to reproduce the work |

The first sprint used [#1](https://github.com/garignack/InfosecPosh101/issues/1) for foundations, [#2](https://github.com/garignack/InfosecPosh101/issues/2) for analysis, [#3](https://github.com/garignack/InfosecPosh101/issues/3) for triage and [#4](https://github.com/garignack/InfosecPosh101/issues/4) for integration. Authors shared a checkout. Each owned a distinct range of folders. The coordinator handled GitHub writes. A second reader caught a trailing newline that looked like an integrity mismatch. Lesson 03 now tests that case.

## 2. Rehearse a collision

Paste this prompt into Codex.

> Use $issue-team in dry-run mode. A owns Course/02 for a Unicode example. B needs Course/02 and Course/03 for a comparison exercise. C owns Course/05 for a redaction test. Each must include a passing test and expected output. Show the dispatch table and draft issue comments. Make no writes.

Expect A and C to proceed independently if A already holds the claim. B waits. Remove the owner from A and ask again. The coordinator should resolve the conflict before sending both writers. Issue comments are advisory, so use one coordinator and recheck ownership after claiming.

## 3. Add your own specialist

Create `.codex/agents/learner.toml` in a practice branch. Give it one observable task and a bounded output.

```toml
name = "learner"
description = "Review a lesson from a beginner's perspective."
sandbox_mode = "read-only"
developer_instructions = """
Read the assigned README and fixture. Predict the first result before reading
Run.ps1. Report one confusing step with its line number and a suggested edit.
Do not modify files or post comments.
"""
```

Start a fresh session and request “Spawn learner on Course/01. Compare its prediction with the actual script output.” Check whether the reviewer noticed the difference between rows and events. See [Codex subagents](https://developers.openai.com/codex/subagents/).

## 4. Write a small skill

Create `.agents/skills/lesson-check/SKILL.md` with the following contents. The description helps Codex select a skill. The body gives it a procedure.

```markdown
---
name: lesson-check
description: Check the first example of a PowerShell lesson against its local fixture.
---

Read the lesson README. Predict its first output from the fixture.
Inspect Run.ps1 before running the local example. Compare actual values and types.
Report discrepancies with the smallest reproducible command. Leave files unchanged.
```

Try “Use $lesson-check on Course/01” and then “Summarize the project history.” Only the first request needs the skill. Change one expectation in a disposable copy and check whether the skill detects it.

## 5. Run a live sprint

Create a course issue using the template. Specify exact folders, a counterexample and an expected result. Substitute real issue numbers in this prompt.

> Use $issue-team for issues #N and #M. Claim the issues on GitHub and delegate independent lessons to lesson_author agents. Have a separate course_reviewer inspect each change. Post verification evidence and blockers to each thread. Keep code local until I request publication.

Use a handoff like “Ready for review · Course/03 · revision abc1234 · Test.ps1 passed on Windows PowerShell Core 7.7 · newline rejected · Linux pending.” If an author stops, check the diff and thread before releasing the claim. Record the new owner and remaining checks. Link the pull request with a separate Closes line per issue.

To reuse the framework copy AGENTS.md, .codex/agents, .agents/skills and the issue template. Replace the lesson paths, role duties and verification commands with the destination project's equivalents.
