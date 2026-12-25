# SixM Server 0.2.47

A 0.2.46 server with auto-update on installs this version by itself. It keeps `gameplay.toml`, your own and edited
resources, characters, money, homes and the TLS identity. Back up the data directory before updating all the same.

## Add this after the update

Does your `gameplay.toml` have lines for these under `[grants]`? Then add one permission to each and restart:

| Line | Add |
| --- | --- |
| `online.races`, `online.street`, `online.jobs.taxi` | `"sixm.npcs"` |
| `online.missions` | `"sixm.interact"` |

Until then these four stay at their 0.2.46 version, and `online.city` waits for the taxi job. The log names each one.
[Upgrading](https://sixm.win/docs/upgrading) has the four lines to copy. A `gameplay.toml` that only says
`mode = "online"` needs nothing.

## New

- `mode = "heroes"`: players fly, super-jump, throw cars and use heat vision. Only on servers that choose it
  ([how to](https://sixm.win/docs/superhero-server)).
- `[hoverbike]`: a flying bike with rockets and flares. Only on servers that switch it on. The resource for it is in
  [PlaySixM/resources](https://github.com/PlaySixM/resources) ([how to](https://sixm.win/docs/hoverbike)).
- The game's own map has an Online tab, with an icon for every kind of place. `hide = ["online_map"]` under
  `[client.hud]` turns it off.
- Missions start with **E**. Races accept a car from the street.

## Changed

- Taxi: a dollar for every 8 m (24 m before). Taxi and courier stops count within 25 m (15 m before).
- Race prize money: at most $10,000 an hour and $50,000 a day for each account, less for the same small group again
  and again.
- People on the street buy only after the player chose "Sell to people", and about a third of them do.
- `script_time_per_call_ms` counts processor time. Waiting for a slow disk hardly counts, and a call ends after about
  5 seconds of waiting. Up to 0.2.46 a slow disk could stop a purchase halfway.
- A payment for a race, mission or game that is cut off is finished later, and never paid twice.
- At start the server names two common mistakes in `gameplay.toml` (`mode_warning`).

## Limitations

- [untested] The powers and the hoverbike with a second player, and the hoverbike with a controller. One player has
  used both in the game.
- Players need SixM 0.2.47 for the powers, the hoverbike and the Online tab. Older versions can still join.

## Downloads

| File | Bytes | SHA-256 |
| --- | ---: | --- |
| `sixm-server-0.2.47-linux-x64.tar.gz` | TO FILL | TO FILL |
| `sixm-server-0.2.47-linux-x64.tar.gz.sha256` | TO FILL | TO FILL |
| `sixm-server-0.2.47-windows-x64.zip` | TO FILL | TO FILL |
| `sixm-server-0.2.47-windows-x64.zip.sha256` | TO FILL | TO FILL |
| `install.sh` | TO FILL | TO FILL |
| `egg-sixm.json` | TO FILL | TO FILL |
| `SHA256SUMS` | TO FILL | TO FILL |
