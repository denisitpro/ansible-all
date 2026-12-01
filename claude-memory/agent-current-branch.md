---
name: agent-current-branch
description: "ansible-all: no worktree isolation; stay on the dialogue's checked-out branch; edit only"
metadata:
  type: feedback
---

In ansible-all, do not spawn writing agents with `isolation: "worktree"`. They work in the main working tree on the **currently checked-out branch** (the dialogue's branch). Do not create a new branch or switch unless the owner explicitly asked. Brief line: `WORKTREE-OPT-OUT: /Users/gamma/git/personal/ansible-all (repo rule)`.

**Why:** owner (2026-10-09): reviewing code in the branch they are on is much simpler than in a hidden worktree. Owner (2026-12-01): stay on that branch; assistant edits only, does not ship.

**How to apply:** one writing agent at a time; rule in repo `CLAUDE.md` / `AGENTS.md`. Related: [[owner-commits]].
