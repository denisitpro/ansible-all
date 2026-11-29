# DNS: 0010-common-v5

## Check

```sh
resolvectl status
ls -l /etc/resolv.conf; grep nameserver /etc/resolv.conf
sudo resolvectl log-level debug; sudo resolvectl flush-caches; getent ahosts github.com >/dev/null; sudo journalctl -u systemd-resolved --since -1min -o cat | grep Firing; sudo resolvectl log-level info
```

OK when:
- `Global`: `+DNSOverTLS`, `DNS Servers` = `dns_over_tls_servers`, `DNS Domain` ends with `~.`.
- `/etc/resolv.conf -> /run/systemd/resolve/stub-resolv.conf`, `nameserver 127.0.0.53`.
- every `Firing` line has `scope dns on */*`. Any `scope dns on <link>/*` = the provider DNS of that link is queried = broken.

`-- link: eth0` in `resolvectl query` output is not the server that answered; ignore it.

## For agents

`dns_management` (inventory) picks the mode; undefined = the role does not touch DNS.

- `apply` → `tasks/50-config-systemd-resolved.yml`, `templates/systemd_resolved_resolv.conf.j2` → `/etc/systemd/resolved.conf`, resolved restarted on every run.
- `resolv.conf` → `tasks/55-resolv-conf.yml`: static `/etc/resolv.conf` from `dns_nameservers`, `chattr +i`. DoT is impossible there (glibc speaks plain DNS only); `dns_over_tls_enabled` is ignored.

`apply` + `dns_over_tls_enabled: true` (default):
- `DNS=` = `dns_over_tls_servers`, `address#name`; resolved checks the server certificate against `name`. `DNSOverTLS=` = `dns_over_tls_mode`, default `yes`: strict, no plain fallback.
- `DNSStubListener=yes`, `/etc/resolv.conf` → `stub-resolv.conf`: glibc → 127.0.0.53 → resolved → DoT.
- Default servers are IPv6 only: a host without an IPv6 route has no DNS. Such a host overrides `dns_over_tls_servers` or sets `dns_over_tls_enabled: false`.

`apply` + `dns_over_tls_enabled: false`: `DNS=` = `dns_nameservers`, plain; `DNSStubListener=no`; `/etc/resolv.conf` is not touched.

`Domains=<dns_resolved_domains> ~.` is rendered in both cases:
- `~.` is a route-only domain matching every name, so every query goes to the global `DNS=` only. A link with its own DNS servers (netplan / cloud-init `nameservers`, DHCP, RA: the cloud provider resolvers) gets only names under a domain configured on that link; a cloud-init link has none, so it gets nothing.
- Without `~.` resolved sends each query to the global servers and, in parallel, to every link with `Default Route: yes`. Verified 2026-11-19 on Ubuntu 26.04 / systemd 259 by the resolved debug log, with and without `~.`.
- Do not remove provider DNS with networkd drop-ins per `.network` unit name (names are provider-specific) or with `resolvectl default-route <link> false` / `resolvectl dns` (runtime only, lost on reboot or networkd reconfigure).
- Split DNS for one zone (VPN, consul) goes on that link as `~zone`; the longer match wins over `~.`.

Verifying:
- Proof is the resolved debug log (`Firing ... scope dns on */*` vs `<link>/*`) or `tcpdump` on ports 53/853. `-- link: <ifname>` in `resolvectl query` output is the interface the answer arrived through, global servers included. `Data was acquired via local or encrypted transport: yes` does not tell DoT from a local server.
- Before crediting `~.`, check `resolvectl status <link>` shows `Default Route: yes`: a manual `resolvectl default-route <link> false` gives the same `*/*`-only log.

Not covered by this role:
- Docker containers cannot reach the 127.0.0.53 stub; Docker gives them the upstreams from `/run/systemd/resolve/resolv.conf`, so they query the `DNS=` servers directly in plain DNS (not verified on a host).
- Kubernetes kubelet / pod upstream DNS comes from `shared/templates/kubelet/kubelet.resolv.conf.j2` with the `dns_nameservers` of the k8s roles, plain DNS.
