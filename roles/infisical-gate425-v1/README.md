# Infisical secrets through Gate425

Run this role from an Ansible controller with Gate425 configured and the `gate425` CLI installed. The role asks Gate425 for named secrets on the controller. Gate425 handles Infisical authentication. The role only receives the requested values.

Set `infisical_gate425_identity` or the controller's `GATE425_INFISICAL_IDENTITY` environment variable to a Gate425 Infisical provider ID. Use `identity` on an individual entry when it needs another provider.

The role reads `infisical_global_g1`, `infisical_extend_g1` and `infisical_g1_role_override` in that order. When entries share an output `name`, only the last entry is requested. Each entry supplies the Infisical `secret_name`. The `identity`, `project_id`, `environment` and `secret_path` fields default to `infisical_gate425_identity`, `infisical_project_id`, `infisical_environment` (initially `prod`) and `infisical_secret_path` (initially `/`), respectively. The role checks that every requested output has a non-empty value.

```yaml
infisical_gate425_identity: app-project
infisical_project_id: 00000000-0000-4000-8000-000000000001
infisical_extend_g1:
  - name: app_token
    secret_name: APP_TOKEN
    secret_path: /app
  - name: metrics_token
    identity: monitoring-project
    project_id: 00000000-0000-4000-8000-000000000002
    environment: staging
    secret_name: METRICS_TOKEN
    secret_path: /collector
```

Include the role with `ansible.builtin.include_role` and `name: infisical-gate425-v1`. After all reads succeed, the role sets `infisical_dict_users_secret_g1` and `infisical_list_users_secret_g1`. Each inventory host uses its own request configuration. The role accepts the `always`, `infisical`, `infisical-check` and `vault` tags.

## Gate425 KV

`gate425_extend_g1` lists values read directly from Gate425: output `name`, `type`, `source`, `key` in that source. `type` selects the Gate425 command; the only one now is `kv` (`gate425 kv-env`), entries of another type are not read. Each source is read with one `gate425 kv-env` call. The role sets `gate425_dict_secret_g1` (output name to value). With an empty list (default) nothing is called and the variable is not set.

```yaml
gate425_extend_g1:
  - name: s3_access_key_id
    type: kv
    source: example-kv-source
    key: access_key_id
```
