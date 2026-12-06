---
name: no-github-issues
description: "ansible-all: never open GitHub issues unless the owner ordered one in this task"
---

Do not run `gh issue create` in denisitpro/ansible-all. Do not open an issue for a finding, a PR prerequisite, or habit from other personal repos. An issue exists only when the owner explicitly asked for one in the same task. PR branches use `<short-kebab-desc>` with no issue-number prefix. Source of truth: repo `AGENTS.md` / `CLAUDE.md` section "No GitHub issues".
