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

Attach exactly these files. The archives, their `.sha256` files, the installer and the egg are
byte for byte as published on `https://downloads.sixm.win/server/0.2.42/` (the installer and the
egg at `https://downloads.sixm.win/server/`). `SHA256SUMS` is attached to the GitHub release only;
it is not on downloads.sixm.win. None of them is committed to this repository except `install.sh`
and the egg, which are identical copies.

| File | Bytes | SHA-256 |
|---|---|---|
| `sixm-server-0.2.42-linux-x64.tar.gz` | 4549042 | `d4390d9606c8559e5aea5613fd8a4d491ab01ffe05a4e262c7a535490f59e5c4` |
| `sixm-server-0.2.42-linux-x64.tar.gz.sha256` | 102 | `3780dcffbd7eec6fec0db01853aa2dcc3c42ceb936e1bbe4642e4794d69229e5` |
| `sixm-server-0.2.42-windows-x64.zip` | 7435401 | `1d7abae66a15edde1d3cb5affb6f9ca9dbd5bb17a8373122dbb6c3e03d7d6357` |
| `sixm-server-0.2.42-windows-x64.zip.sha256` | 101 | `314e774fc3fb377ee045e12ee034f2b7e9837449a1b165fc7211c4e1f9085d75` |
| `SHA256SUMS` | 203 | `8d97069f508ece453e2b8849a6ec62d7f487513ef424db4521cbae9febd6709d` |
| `install.sh` | 3360 | `2e314de9b2ecf3d95ada65ff8d5cbbfccb8163336797e66d9ab92fc60fedd7d5` |
| `egg-sixm.json` (this repository's `pterodactyl/egg-sixm.json`) | 7637 | `c3759942fd2d00a184778ef93eb74f2645e76c121ee8c3e68474ec7c3db007d0` |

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
