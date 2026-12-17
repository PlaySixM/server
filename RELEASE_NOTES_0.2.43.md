# SixM server 0.2.43: release notes and assets

Tag `v0.2.43`, title "SixM server 0.2.43". The release body is the 0.2.43 section of
[CHANGELOG.md](CHANGELOG.md) followed by the install lines below.

> **Not published yet.** The asset table is filled in at release, from the final build, before the
> archives go to `https://downloads.sixm.win/server/0.2.43/` and `latest.txt` names 0.2.43.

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

Filled in at release: for each file its size in bytes and SHA-256, from the final build, as in
[the 0.2.42 notes](RELEASE_NOTES_0.2.42.md). `install.sh` and the egg are this repository's files,
byte for byte the 0.2.42 ones.

- `sixm-server-0.2.43-linux-x64.tar.gz` and its `.sha256`
- `sixm-server-0.2.43-windows-x64.zip` and its `.sha256`
- `SHA256SUMS` (the two archives; GitHub release only)
- `install.sh`, `egg-sixm.json`

## Check before publishing

```sh
sha256sum -c SHA256SUMS
sha256sum sixm-server-0.2.43-*.sha256 install.sh egg-sixm.json
```

Then point `test/release.test.mjs` at these notes and run `node --test test/*.test.mjs`.
