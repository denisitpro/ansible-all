# ansible-all

A set of playbooks and roles focused on solving immediately applied problems.

## YAML files are Ansible files

In this repo every `*.yml` / `*.yaml` file is Ansible — playbooks, role tasks/vars/handlers,
templates and inventory vars. Agents and tooling must treat them as Ansible, not as generic
YAML: keep Ansible style and validate with `ansible-lint` (`.ansible-lint.yml`).

Editor wiring is set per repo (not globally):

- Trae / VS Code — `.vscode/settings.json`: `*.yml` / `*.yaml` → `ansible` language,
  Red Hat Ansible extension (`redhat.ansible`) with lint enabled.
- Zed — `.zed/settings.json`: `file_types.Ansible = ["yml", "yaml"]`.

## Tooling

- `ansible.cfg` — inventory, SSH multiplexing, callback settings.
- `.ansible-lint.yml` — lint rule overrides.
