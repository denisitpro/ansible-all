<!-- Claude Code per-repo memory index (claude-memory/). Empty so far — entries are added automatically as memories are saved. -->
- [No unrequested guards](no-unrequested-guards.md) — no asserts/safety checks in roles unless asked; mirror sibling role
- [Agents on current branch](agent-current-branch.md) — ansible-all: no worktree isolation; stay on dialogue branch; edit only
- [Roles work on defaults](roles-work-on-defaults.md) — vault vars always | default('changeme'); no risk lectures in reports
- [Env only overrides](env-only-overrides.md) — role sets only env that differs from app code defaults; compose templated once
- [Owner commits](owner-commits.md) — ansible-all: assistant edits only; no commit/push/PR/merge unless explicitly asked
- [No interpreter workarounds](no-interpreter-workarounds.md) — no localhost python pin; fail loudly, rewrite role to raw+curl
- [No GitHub issues](no-github-issues.md) — never `gh issue create` here unless the owner ordered an issue in this task
