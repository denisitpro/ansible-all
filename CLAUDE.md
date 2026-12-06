# ansible-all

## Assistant, not executor (overrides global git.md PR/merge defaults for this repo)

Default posture in this repo: **edit code only**. The model is a helper in the owner's working tree, not a release pipeline.

- Work on the **currently checked-out branch** (the branch of this dialogue). Do not create a new branch, switch branches, or leave the tree unless the owner explicitly and unambiguously asked for that.
- Edit files. Report what changed. Stop.
- **Forbidden unless the owner said so in this task, in plain words, with no room to invent intent:** `git commit`, `git push`, `gh pr create`, `gh pr merge`, opening or merging a PR, tagging, applying playbooks, touching live hosts, or any other "ship it" step.
- Silence, "looks done", "ready for review", habit from other personal repos, or global `git.md` rows for `~/git/personal/*` are **not** permission. Guessing is forbidden. When unsure, leave the change uncommitted and name the ready command in the report.
- Do not ask "коммитить?" / "открыть PR?" / "влить?". The owner reviews the tree and decides.

## No GitHub issues (overrides personal-repo issue-first)

- **Do not create GitHub issues** in this repo (`gh issue create`, finding-as-issue, issue-first branch naming).
- An issue is allowed only when the owner **explicitly ordered one in this task**, in plain words.
- When a PR is ordered without an issue: branch `<short-kebab-desc>` (no issue number prefix), PR body has no `Closes #NN`.
- Global `git.md` / `CLAUDE.md` 3 issue-first for `~/git/personal/*` does **not** apply here.

## Agent workflow (overrides the global worktree-isolation rule for this repo)

- Agents work in the main working tree (`/Users/gamma/git/personal/ansible-all`) on the branch currently checked out — no `isolation: "worktree"`. The owner reviews changes in place.
- Agent briefs carry the line `WORKTREE-OPT-OUT: /Users/gamma/git/personal/ansible-all (repo rule)` so the PreToolUse hook allows the non-isolated agent.
- One writing agent at a time in this tree.
