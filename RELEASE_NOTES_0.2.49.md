# SixM Server 0.2.49

A 0.2.48 server with auto-update on installs this version by itself. There is nothing to add. It keeps `gameplay.toml`, your own
and edited resources, characters, money, homes and the TLS identity. Back up the data directory before updating all the same.

The new parts are tested on real servers with stand-in players. They have not been seen in the game yet.

Coming from 0.2.47 or older? [Your players have no mod menu](RELEASE_NOTES_0.2.48.md) until you give it to them.

## Changed

- A connection that sends nothing is closed after 30 seconds. Players who are signing in or playing are not affected.
- `mode = "heroes"`: one game shows at most 16 people and 16 cars of the street, not 32 and 32. That is much lighter. Six new powers
  are allowed, and the new hero Dr Doom has them. `[powers] allow` leaves them out.
- A player whose connection was lost gets back in while the server still holds the old one.
- Money that showed $0, a street that stood still for everybody when one game froze, and players sent away without a reason:
  fixed.
- Characters can have names in every alphabet, one alphabet at a time. `character_names = "latin"` under `[gameplay]` keeps it as
  it was.
- `[combat]` loot, page keys, areas on the map and the window on Windows (other alphabets) are better. An unknown line under
  `[network]` in `gameplay.toml` is named in the log.

## New, and off until you use it

- `[client.world] vehicle_keys = false`: street cars open and start without a key.
- `[client.hud] hide = ["status"]`: no SixM panel at the bottom left.
- `[client.command_keys]`: a key runs one of your player commands.
- `[population] keep_out`: places without people and cars. `[population] drivers`: cars with a driver for your scripts.
- `[network] upnp = true`: the server asks your home router to open its port.
- `roleplay.work` and `roleplay.radio`: work for the police, paramedics, mechanics and taxi drivers, and a radio for every job.
  They come with the server: [one line starts them](https://github.com/PlaySixM/docs/blob/main/developers/roleplay.md#work-for-the-jobs-0249).
- For scripts: `msix.weapons`, `msix.voice`, `msix.players.control`, `msix.npcs.drive` and more.

How each one works: [Upgrading](https://sixm.win/docs/upgrading).

## Known issues

- With `on_death = "downed"` (roleplay) the game's own Wasted screen still shows after a fall.
- A car the game parked itself can't be seen by other players when someone drives it.
- Players with an older SixM can still join. They do not have the new parts. `min_client_version = "0.2.49"` lets in only players who
  have them. Do not write `"0.2.48"` on a 0.2.48 server: that version then refuses everybody.

## Going back

Set `SIXM_VERSION=0.2.48`. Take the new settings above out first: 0.2.48 does not know them and may not start with them.

## Downloads

| File | Bytes | SHA-256 |
| --- | ---: | --- |
| `sixm-server-0.2.49-linux-x64.tar.gz` | 7127461 | `3ef2f621965f8dea7aafd535312749158a0079a1dc8832925cc00b78a4967acf` |
| `sixm-server-0.2.49-linux-x64.tar.gz.sha256` | 102 | `ea78337ed960ce21a0916147c0db2643913f4c0ddd651a75cf2b39c4968d6661` |
| `sixm-server-0.2.49-windows-x64.zip` | 9803830 | `0daa183afa4f5da342b63f89b7402ec4a152c82c75ec40b6f11ad9a532d58bf7` |
| `sixm-server-0.2.49-windows-x64.zip.sha256` | 101 | `f1d8a5ee624ac55601f29f8d9337c45afcadaac5e1f9f2daf9e3984fd048f1b2` |
| `install.sh` | 3360 | `2e314de9b2ecf3d95ada65ff8d5cbbfccb8163336797e66d9ab92fc60fedd7d5` |
| `egg-sixm.json` | 7604 | `d7053e22c9a4faa5866f5635e9b58821cfc202daf28eac4b85f70206b93bee2d` |
| `SHA256SUMS` | 203 | `633b5813ca289827b1a66d9885598b886b266a817b7c9ddc1ecce42f0ea700be` |
