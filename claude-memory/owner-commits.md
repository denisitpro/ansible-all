---
name: owner-commits
description: "ansible-all: assistant edits only; never commit/push/PR/merge unless owner said so in plain words"
metadata:
  node_type: memory
  type: feedback
  originSessionId: f5904946-fc48-4e25-9455-81b26a1a8da9
  modified: 2026-12-01T00:00:00.000Z
---

In ansible-all the model is an assistant, not an executor. Default: edit code on the current branch, report the diff, stop. Never `git commit`, `git push`, `gh pr create`, `gh pr merge`, or any ship step unless the owner explicitly and unambiguously asked in this task. Do not ask "Коммитить?" / "открыть PR?" / "влить?". Global `git.md` defaults for `~/git/personal/*` do not apply here.

**Why:** 2026-10-19, shared Postgres task: owner said up front "код пишешь не комитешь без моего указания"; reports still ended with "Коммитить?". 2026-12-01: owner forbade auto-opening and merging PRs in this repo; different behaviour only on explicit ask, no guessing.

**How to apply:** after edits, stop at the report. Hard rule in repo `CLAUDE.md` / `AGENTS.md`. Related: [[agent-current-branch]].
