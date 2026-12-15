# SixM server 0.2.38: release notes and assets

Suggested tag `v0.2.38`, title "SixM server 0.2.38". The release body is the 0.2.38 section of
[CHANGELOG.md](CHANGELOG.md) followed by the install lines below.

## Install

```sh
# Linux (Ubuntu 24.04+ or Debian 13, x64, systemd)
curl -fsSL https://downloads.sixm.win/server/install.sh | sudo bash
```

- Windows: extract `sixm-server-0.2.38-windows-x64.zip`, double-click `start.cmd`.
- Pterodactyl: import https://downloads.sixm.win/server/egg-sixm.json.
- Guides: https://github.com/PlaySixM/docs/blob/main/hosting/README.md

## Assets to attach

Attach exactly these files, byte for byte as published on `https://downloads.sixm.win/server/0.2.38/`
(the installer and the egg also at `https://downloads.sixm.win/server/`). None of them is committed
to this repository except `install.sh` and the egg, which are identical copies.

| File | Bytes | SHA-256 |
|---|---|---|
| `sixm-server-0.2.38-linux-x64.tar.gz` | 3876944 | `7b553d6ff096803325c515effe9bfe036cbd05242481b9d2001d47643074af41` |
| `sixm-server-0.2.38-linux-x64.tar.gz.sha256` | 102 | `f5381f15a61e01030716133990d1473d4c25dfe13aeb6f764981e6c4fb900a5a` |
| `sixm-server-0.2.38-windows-x64.zip` | 6832809 | `cfa3b1fa6d41ce353d74ea35c15a3073cc09726a7f7840d86172bf1c72908cbe` |
| `sixm-server-0.2.38-windows-x64.zip.sha256` | 101 | `aa0082a50e1785aac9e45bbea985cea35b19c68230a0e0b4db665431dd8cd880` |
| `SHA256SUMS` | 203 | `7b245fa534b9f13f52e0ef8659f85b22fb356fe394b1589781ee039533414575` |
| `install.sh` | 2942 | `e45322280962e94fafb3cc2f7fc79d9b282df6a54a2749c52f5125ada930e72d` |
| `egg-sixm.json` (this repository's `pterodactyl/egg-sixm.json`) | 6468 | `5750f93044343ddaae42b9fe1d1c0cb1cbe684aabbe8d737788d6e7fc47f00da` |

`SHA256SUMS` lists the two archives. Each archive also carries its own `SHA256SUMS` of every file
inside it, which the installer, the egg and the update check verify.

Not attached: the launcher's hosting kit (`SixM-Host-0.2.38-windows-x64.zip`, used by **Host a
Server** in the launcher), `artifacts.json`, `latest.txt` and `compose.yaml` (the Docker image is
not published).

## Check before publishing

```sh
sha256sum -c SHA256SUMS
sha256sum sixm-server-0.2.38-*.sha256 install.sh egg-sixm.json
```

The hashes must match the table. `node --test test/*.test.mjs` in this repository checks that
`install.sh` and the egg match it too.
