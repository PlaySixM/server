# SixM server 0.2.42: release notes and assets

Tag `v0.2.42`, title "SixM server 0.2.42". The release body is the 0.2.42 section of
[CHANGELOG.md](CHANGELOG.md) followed by the install lines below.

## Install

```sh
# Linux (Ubuntu 24.04+ or Debian 13, x64, systemd)
curl -fsSL https://downloads.sixm.win/server/install.sh | sudo bash
```

- Windows: extract `sixm-server-0.2.42-windows-x64.zip`, double-click `start.cmd`.
- Pterodactyl: import https://downloads.sixm.win/server/egg-sixm.json.
- Already on 0.2.41: nothing to do, the server updates itself (Linux within the hour while nobody
  plays, Windows and Pterodactyl at the next start). Then copy the new SixM Online resources into
  the data folder: [Upgrading to 0.2.42](https://github.com/PlaySixM/docs/blob/main/developers/upgrading.md#from-0241-to-0242).
- Listed in the launcher: register the server on https://sixm.win/developers, then
  `sudo sixm register` (Linux), `register.cmd` (Windows) or the egg's Registration variables.
- Guides: https://github.com/PlaySixM/docs/blob/main/hosting/README.md

## Assets to attach

Attach exactly these files (built from SixM `a0e7c83`, MSix `02c253a`). The archives, their `.sha256` files, the installer and the egg are
byte for byte as published on `https://downloads.sixm.win/server/0.2.42/` (the installer and the
egg at `https://downloads.sixm.win/server/`). `SHA256SUMS` is attached to the GitHub release only;
it is not on downloads.sixm.win. None of them is committed to this repository except `install.sh`
and the egg, which are identical copies.

| File | Bytes | SHA-256 |
|---|---|---|
| `sixm-server-0.2.42-linux-x64.tar.gz` | 4549982 | `fc282d11bf263ab7f0b7f9b126d13d71104c2e367dc1849eabea9d2893e02420` |
| `sixm-server-0.2.42-linux-x64.tar.gz.sha256` | 102 | `f94f5fd3fcf8b169c13b74117297722a718994b9baf636f2c97cb3561a884dd6` |
| `sixm-server-0.2.42-windows-x64.zip` | 7436016 | `3cec6c792370e50217087e99949ce5863a2710acbba6d93283a49dbc8064e0f4` |
| `sixm-server-0.2.42-windows-x64.zip.sha256` | 101 | `a5b7183851256e9b61c68db2378b291791e7312f61dea04f58733fa11233aa1d` |
| `SHA256SUMS` | 203 | `9eb8a576d332c33cecec8ff9a83e3c1d5ccaa409baed47c289db7b10c53ec907` |
| `install.sh` | 4269 | `2e0df6382953b5c73e8222e7ff3f6ae05f2dc0069ebd76260dcc2b4b07482495` |
| `egg-sixm.json` (this repository's `pterodactyl/egg-sixm.json`) | 8617 | `4269826ea2ad0f6119932586c07c17c4c1f4620a3fed8f019bd544c744f6e486` |

`SHA256SUMS` lists the two archives. Each archive also carries its own `SHA256SUMS` of every file
inside it, which the installer, the egg and the update check verify.

Not attached: the launcher's hosting kit (`SixM-Host-0.2.42-windows-x64.zip`, not published yet),
`artifacts.json`, `latest.txt` and `compose.yaml` (the Docker image is not published).

## Check before publishing

```sh
sha256sum -c SHA256SUMS
sha256sum sixm-server-0.2.42-*.sha256 install.sh egg-sixm.json
```

The hashes must match the table. `node --test test/*.test.mjs` in this repository checks that
`install.sh` and the egg match it too.
