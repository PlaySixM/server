# SixM server 0.2.40: release notes and assets

Tag `v0.2.40`, title "SixM server 0.2.40". The release body is the 0.2.40 section of
[CHANGELOG.md](CHANGELOG.md) followed by the install lines below.

## Install

```sh
# Linux (Ubuntu 24.04+ or Debian 13, x64, systemd)
curl -fsSL https://downloads.sixm.win/server/install.sh | sudo bash
```

- Windows: extract `sixm-server-0.2.40-windows-x64.zip`, double-click `start.cmd`.
- Pterodactyl: import https://downloads.sixm.win/server/egg-sixm.json.
- Listed in the launcher: register the server on https://sixm.win/developers, then
  `sudo sixm register` (Linux), `register.cmd` (Windows) or the egg's Registration variables.
- Guides: https://github.com/PlaySixM/docs/blob/main/hosting/README.md

## Assets to attach

Attach exactly these files. The archives, their `.sha256` files, the installer and the egg are
byte for byte as published on `https://downloads.sixm.win/server/0.2.40/` (the installer and the
egg at `https://downloads.sixm.win/server/`). `SHA256SUMS` is attached to the GitHub release only;
it is not on downloads.sixm.win. None of them is committed to this repository except `install.sh`
and the egg, which are identical copies.

| File | Bytes | SHA-256 |
|---|---|---|
| `sixm-server-0.2.40-linux-x64.tar.gz` | 4310376 | `067fb1b51cca3838e6fe2461bf43b697c4ef412ff0b44008f2e681f85ce236eb` |
| `sixm-server-0.2.40-linux-x64.tar.gz.sha256` | 102 | `af343a8bcb83d96caf177c4891bb510b0efffd3c9b34741bd186e920b1f313b5` |
| `sixm-server-0.2.40-windows-x64.zip` | 7201630 | `2a43337c12c35a7384e0b72f421d502464f24cd6b2688704deedc12d5e1de0d8` |
| `sixm-server-0.2.40-windows-x64.zip.sha256` | 101 | `0f7821f37d9c9f6d84858c0651d0d864508ace15efb4dbc20069e2fd6e78f985` |
| `SHA256SUMS` | 203 | `4e8d0543d6e4985ee917d3be95102c04bc3f09a79cb2411cefa8ffd744f47eec` |
| `install.sh` | 3349 | `8d1138499cb08b8ba29d359d124061eb472e270816c139c03acf86297c82f143` |
| `egg-sixm.json` (this repository's `pterodactyl/egg-sixm.json`) | 7603 | `fa3beb66313c8f88422bbcb91fb72e95c2cb2344cb4cf26e4c47ac28d19d9f76` |

`SHA256SUMS` lists the two archives. Each archive also carries its own `SHA256SUMS` of every file
inside it, which the installer, the egg and the update check verify.

Not attached: the launcher's hosting kit (`SixM-Host-0.2.40-windows-x64.zip`, not published yet),
`artifacts.json`, `latest.txt` and `compose.yaml` (the Docker image is not published).

## Check before publishing

```sh
sha256sum -c SHA256SUMS
sha256sum sixm-server-0.2.40-*.sha256 install.sh egg-sixm.json
```

The hashes must match the table. `node --test test/*.test.mjs` in this repository checks that
`install.sh` and the egg match it too.
