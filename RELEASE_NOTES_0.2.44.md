# SixM Server 0.2.44 Beta

Back up the data directory before updating. Keep your database, TLS keys and configuration. Extract the server archive for your platform. If you have edited scripts, merge changes from `presets/freeroam/resources/` into your resource folders. The launcher and the dedicated server are separate downloads.

## Roleplay

Keep the existing resources. With the server stopped, copy the five folders inside `optional/roleplay/` into `sixm-data/resources/`. Each one should contain a `resource.toml`. Replace or add the top-level `mode = "roleplay"` before `[gameplay]` in `sixm-data/gameplay.toml`. Leave `[listing]` alone. Check any `SIXM_MODE` or `--server-mode` overrides. On restart a stock Roleplay server should report eight active resources. See the [starter resources](https://github.com/PlaySixM/resources).

## Limitations

Full in-game verification is incomplete. Automated checks reported issues with voice range, custom pages, spawn confirmation and mission notifications. [untested] Multiplayer driving, passenger exits and gameplay on custom Roleplay servers need more in-game testing.

## Downloads

| File | Bytes | SHA-256 |
| --- | ---: | --- |
| `sixm-server-0.2.44-linux-x64.tar.gz` | 5701944 | `52b462e6427ca312ca0df52063845bed027b3f0f98f4f40c6fbca7da06d0d2e0` |
| `sixm-server-0.2.44-linux-x64.tar.gz.sha256` | 102 | `152c40916a8b25ee1c1c95d576ace5cd4af4abac5ef93a21f912782cd6ec428d` |
| `sixm-server-0.2.44-windows-x64.zip` | 8788174 | `9b74de5f9ea149e4d3c7b0d049ae7dbc48ce699f92944597925a00e99cd61309` |
| `sixm-server-0.2.44-windows-x64.zip.sha256` | 101 | `81494a574d1c1a3fe3b48349db17514817aa10a7e1ecbaef96250245ceb906c4` |
| `install.sh` | 3360 | `2e314de9b2ecf3d95ada65ff8d5cbbfccb8163336797e66d9ab92fc60fedd7d5` |
| `egg-sixm.json` | 7637 | `c3759942fd2d00a184778ef93eb74f2645e76c121ee8c3e68474ec7c3db007d0` |
| `SHA256SUMS` | 203 | `487e62c1a2655a3ea08a5edf6e77aef5463721ff68a49b7b5be23f1044d820f9` |
