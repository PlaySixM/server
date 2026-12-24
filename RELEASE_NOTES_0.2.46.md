# SixM Server 0.2.46

A 0.2.44 server with auto-update on installs this version by itself. It keeps `gameplay.toml`, your own and edited
resources, characters, money, homes and the TLS identity. Back up the data directory before updating all the same.
There was no 0.2.45 server package.

## Add this after the update

Add `"sixm.interact"` to the lists of `online.property`, `online.races` and `online.street` under `[grants]` in
`gameplay.toml`, then restart. Until then these three stay at their 0.2.44 version. The log names each one.

## New

- SixM's own resources update themselves when you have not edited them. `[resources] update_unedited = false` turns it
  off. Copies of the old ones are in `sixm-data/backups/resources/`.
- `msix.interact`: prompts at people and places (press E). `online.texts`: messages with replies. Animations.
- New resources: `online.business`, `online.city`, `online.jobs.courier`, `online.messages`, `online.texts` and
  `online.underworld`. A server with `mode = "online"` gets them at its first start (`online.city` once the
  `sixm.interact` lines are there). Without a `mode` the log names them once (`resources_new`).
- `mode = "roleplay"` at the top of `gameplay.toml` starts a roleplay server.
- Snow: add the snow weathers to `types` under `[world.dynamic_weather]`. Servers from before 0.2.46 also add them to
  `[world.capabilities] weathers`. While it snows, people on the street and drivers wear winter clothes. This uses
  SixM's own people instead of your `[population] models`. `enabled = false` under `[population.winter]` turns it off.
- `restart schedule` restarts the whole server process.
- The Pterodactyl egg accepts exact versions again. Import it over the old one.

[Upgrading](https://sixm.win/docs/upgrading) has every step.

## Limitations

- [untested] Movement and traffic with many players, supply runs, a full courier run, selling homes and sending money
  between players have passed their automated tests but have not been played with real players.
- A car the game parked itself cannot be seen by others when a player drives it.
- A script call that takes longer than 250 ms is stopped. On a slow disk, raise `script_time_per_call_ms`.

## Downloads

| File | Bytes | SHA-256 |
| --- | ---: | --- |
| `sixm-server-0.2.46-linux-x64.tar.gz` | 6014378 | `e8a1c56c29b1ebe094e8c38b56ad6408ab1bf041729d8c386630163b87a1184b` |
| `sixm-server-0.2.46-linux-x64.tar.gz.sha256` | 102 | `a828396912e0c1869ba6e394415f298093f8ab7f7250388faf51f54317fac4b9` |
| `sixm-server-0.2.46-windows-x64.zip` | 8805357 | `9e37fa43f7ae20bba05914e5cd3ac56d485830201bc29cffac2fd9338d9d0393` |
| `sixm-server-0.2.46-windows-x64.zip.sha256` | 101 | `7dea75efbb0afb2162d6f67dde9aaa6bf58cae0012086942157d0168ecd90b0f` |
| `install.sh` | 3360 | `2e314de9b2ecf3d95ada65ff8d5cbbfccb8163336797e66d9ab92fc60fedd7d5` |
| `egg-sixm.json` | 7604 | `d7053e22c9a4faa5866f5635e9b58821cfc202daf28eac4b85f70206b93bee2d` |
| `SHA256SUMS` | 203 | `c2dfcc0d03fa6f2a63e6b25f550afb1ae1916c74827ab6bb229c6047d39242f4` |
