# SixM server 0.2.43.1

[Download Windows x64](https://downloads.sixm.win/server/0.2.43.1/sixm-server-0.2.43.1-windows-x64.zip) · [Download Linux x64](https://downloads.sixm.win/server/0.2.43.1/sixm-server-0.2.43.1-linux-x64.tar.gz)

See [installation](README.md) and the [changelog](CHANGELOG.md). Windows and Pterodactyl hosts with automatic updates enabled upgrade on the next start. Linux installer hosts check hourly and update when empty. Pinned hosts stay on the selected version. Keep your existing 0.2.43 world and configuration. The launcher does not need updating.

For a community development server, use `resource watch on` in the console, save the file, and check the reload result. Use `resource ensure <id>` for manual reloads, including edits that keep both size and modification time. Disable automatic reloads with `resource watch off`. The official realm refuses watch mode.

Built from SixM `7be6b6f` and MSix `228217c`. The Linux installer and Pterodactyl egg are unchanged.

| File | Bytes | SHA-256 |
| --- | ---: | --- |
| `sixm-server-0.2.43.1-windows-x64.zip` | 8416155 | `1a979695412d3cfe29b4c8488122f97a21a451a1f9490d37d1db2fefdf34be41` |
| `sixm-server-0.2.43.1-linux-x64.tar.gz` | 5578970 | `bf3a131d9e6e8d78d6697b483c443a02536586a72ea966b8ccd57df105a259ea` |
| `sixm-server-0.2.43.1-windows-x64.zip.sha256` | 103 | `2d1d9e83648ac2212eed74b114f69c91efaaebb95d1c41ea17a03f89f0c0fb76` |
| `sixm-server-0.2.43.1-linux-x64.tar.gz.sha256` | 104 | `d77ac101a014a2b8de76a0dc526a1afb2d7df48228413144512df084447122f1` |
| `install.sh` | 3360 | `2e314de9b2ecf3d95ada65ff8d5cbbfccb8163336797e66d9ab92fc60fedd7d5` |
| `egg-sixm.json` | 7637 | `c3759942fd2d00a184778ef93eb74f2645e76c121ee8c3e68474ec7c3db007d0` |
| `SHA256SUMS` | 207 | `8da4b5a05da24470a82133bbc522af8f10588d90743cdcba9b4c47873b9264c0` |
