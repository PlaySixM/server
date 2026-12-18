# SixM server 0.2.43: release notes and assets

Tag `v0.2.43`, title "SixM server 0.2.43". The release body is the 0.2.43 section of
[CHANGELOG.md](CHANGELOG.md) followed by the install lines below.

Published 2026-12-18: the archives are at `https://downloads.sixm.win/server/0.2.43/` and
`latest.txt` names 0.2.43. Built from SixM `9e464b2` (the server running SixM Online), packaging
`6e7fe51`, MSix `228217c`.

## Install

```sh
# Linux (Ubuntu 24.04+ or Debian 13, x64, systemd)
curl -fsSL https://downloads.sixm.win/server/install.sh | sudo bash
```

- Windows: extract `sixm-server-0.2.43-windows-x64.zip`, double-click `start.cmd`.
- Pterodactyl: import https://downloads.sixm.win/server/egg-sixm.json (the 0.2.42 egg is unchanged).
- Already on 0.2.42: the server updates itself (Linux within the hour while nobody plays, Windows
  and Pterodactyl at the next start). Then copy the new and changed SixM Online resources into the
  data folder and read the breaking changes:
  [Upgrading to 0.2.43](https://github.com/PlaySixM/docs/blob/main/developers/upgrading.md#from-0242-to-0243).
- Listed in the launcher: register the server on https://sixm.win/developers, then
  `sudo sixm register` (Linux), `register.cmd` (Windows) or the egg's Registration variables.
- Guides: https://github.com/PlaySixM/docs/blob/main/hosting/README.md

## Downloads

| File | Address |
|---|---|
| Linux archive | https://downloads.sixm.win/server/0.2.43/sixm-server-0.2.43-linux-x64.tar.gz (`.sha256` beside it) |
| Windows archive | https://downloads.sixm.win/server/0.2.43/sixm-server-0.2.43-windows-x64.zip (`.sha256` beside it) |
| Installer | https://downloads.sixm.win/server/install.sh (unchanged since 0.2.42) |
| Pterodactyl egg | https://downloads.sixm.win/server/egg-sixm.json (unchanged since 0.2.42) |

## Assets to attach

| File | Bytes | SHA-256 |
|---|---|---|
| `sixm-server-0.2.43-linux-x64.tar.gz` | 5529440 | `db1119000dabd3ae968d26fc1b97a64f2e631f0b44d32b811f569f8bf26a41d3` |
| `sixm-server-0.2.43-linux-x64.tar.gz.sha256` | 102 | `a4739788d3229360abc08c3907a79e19962aa15b458c51fd6cccc0dbf6835340` |
| `sixm-server-0.2.43-windows-x64.zip` | 8361481 | `2a2861af705acd9f79ba7bbe2bbaf004a7e3f3e00c205250b714cd0901cb9ffa` |
| `sixm-server-0.2.43-windows-x64.zip.sha256` | 101 | `89bfe9b027b7e6c44b7065a9c5ca336f25d0763c26c2cbb91ad600aef9a68af5` |
| `SHA256SUMS` | 203 | `b5251fb185822950768b9f35c6d1efab53596de2f17cdd64e575fbb37b7bd587` |
| `install.sh` | 3360 | `2e314de9b2ecf3d95ada65ff8d5cbbfccb8163336797e66d9ab92fc60fedd7d5` |
| `egg-sixm.json` (this repository's `pterodactyl/egg-sixm.json`) | 7637 | `c3759942fd2d00a184778ef93eb74f2645e76c121ee8c3e68474ec7c3db007d0` |

`SHA256SUMS` lists the two archives. Each archive also carries its own `SHA256SUMS` of every file
inside it, which the installer, the egg and the update check verify. `install.sh` and the egg are
byte for byte the 0.2.42 ones.

Not attached: the launcher's hosting kit, `artifacts.json`, `latest.txt` and `compose.yaml` (the
Docker image is not published).

## Check before publishing

```sh
sha256sum -c SHA256SUMS
sha256sum sixm-server-0.2.43-*.sha256 install.sh egg-sixm.json
```

The hashes must match the table. `node --test test/*.test.mjs` in this repository checks that
`install.sh` and the egg match it too.
