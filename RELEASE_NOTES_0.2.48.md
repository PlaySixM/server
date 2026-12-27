# SixM Server 0.2.48

A 0.2.47 server with auto-update on installs this version by itself. It keeps `gameplay.toml`, your own and edited
resources, characters, money, homes and the TLS identity. Back up the data directory before updating all the same.

## Players lose the mod menu

The mod menu is the part of **F8** that spawns cars, teleports, heals and gives weapons. Up to 0.2.47 every player had it.
Now only staff have it (`admin`, `moderator`, `owner`), unless your `gameplay.toml` says something else. To give it to
everyone, add this and restart:

```toml
[menu]
mode = "everyone"
```

- You already have a `[menu]` table? Put the line into it. If it already has a `mode`, nothing changes.
- `own_car = true` instead of the `mode` line gives players only their own car. With `mode = "freeroam"` or
  `mode = "heroes"` at the top of the file they have that already.
- F8 still opens the Online page for everyone: character, homes, races, voice and the player list.

At start the log says what your players get, in a line with `menu_default`. Every case is in
[Upgrading](https://sixm.win/docs/upgrading).

## Your own copy of `vehicles.freeroam`

Did you edit this resource? Set `target_slack_m = 60.0` in its `config.toml` and type
`resource update vehicles.freeroam` in the console. A copy you never edited updates itself.

## Changed

- Empty cars: a player goes straight to the driver's seat and stays in [untested in the game].
- People on the street are made where nobody looks. The server also takes away people nobody sees any more, so a crowd no
  longer grows for hours [untested in the game].
- People and cars on the street look only at what is near them. A busy server has much less to do.
- `mode = "heroes"`: the server adds `hero` and `heroes` to the list of commands that setup wrote. `"allowed-" = ["hero"]`
  leaves one out.
- The hoverbike has a model of our own without wheels. Players need SixM 0.2.48 to see it [untested in the game].

## In development

- `mode = "arcade"`: SixM Arcade, a lobby with 30 minigames for up to 12 players each, with AI players in the free places
  ([how to](https://sixm.win/docs/arcade)). [untested]: nobody has played it in the game yet.
- A server without a server mode in `gameplay.toml` names `arcade.core` once in the log (`resources_new`). You do not have to
  do anything.
- `msix.arena` lets a resource make minigames of its own. Off unless `[arena] enabled = true`.

## Known issues

- With `on_death = "downed"` (roleplay) the game's own Wasted screen still shows after a fall.
- A car the game parked itself can't be seen by other players when someone drives it.
- Players with an older SixM can still join. They do not have the new way into empty cars.

## Going back

Set `SIXM_VERSION=0.2.47`. Take `own_car` out of `gameplay.toml` first: 0.2.47 does not know that line and does not start
with it.

## Downloads

| File | Bytes | SHA-256 |
| --- | ---: | --- |
| `sixm-server-0.2.48-linux-x64.tar.gz` | TO FILL | TO FILL |
| `sixm-server-0.2.48-linux-x64.tar.gz.sha256` | TO FILL | TO FILL |
| `sixm-server-0.2.48-windows-x64.zip` | TO FILL | TO FILL |
| `sixm-server-0.2.48-windows-x64.zip.sha256` | TO FILL | TO FILL |
| `install.sh` | TO FILL | TO FILL |
| `egg-sixm.json` | TO FILL | TO FILL |
| `SHA256SUMS` | TO FILL | TO FILL |
