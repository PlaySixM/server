# SixM Server 0.2.47

A 0.2.46 server with auto-update on installs this version by itself. It keeps `gameplay.toml`, your own and edited
resources, characters, money, homes and the TLS identity. Back up the data directory before updating all the same.

## Add this after the update

Does your `gameplay.toml` have lines for these under `[grants]`? Then add one permission to each and restart:

- `"sixm.npcs"` to `online.races`, `online.street` and `online.jobs.taxi`
- `"sixm.interact"` to `online.missions`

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
| `sixm-server-0.2.47-linux-x64.tar.gz` | 6316257 | `24ac01907119dfa75ffaf677638ac4a1f94fd6553c0ec9ee6ed6155397ca7e42` |
| `sixm-server-0.2.47-linux-x64.tar.gz.sha256` | 102 | `d40b30d5ed4d65bfa9adc5bb4ed248fea1fed953f94076160e7cbdc2ca8ef667` |
| `sixm-server-0.2.47-windows-x64.zip` | 9092966 | `1a5e7b281832932c3296c2862dac9b1efb0262447b89bbd315b0d025ddfcef08` |
| `sixm-server-0.2.47-windows-x64.zip.sha256` | 101 | `e5ec61de4339b0faeea9c37e1cf91a51339b3ed910ebc815715ef3000fd6a069` |
| `install.sh` | 3360 | `2e314de9b2ecf3d95ada65ff8d5cbbfccb8163336797e66d9ab92fc60fedd7d5` |
| `egg-sixm.json` | 7604 | `d7053e22c9a4faa5866f5635e9b58821cfc202daf28eac4b85f70206b93bee2d` |
| `SHA256SUMS` | 203 | `5b8a8d1e844bcdb17963d4467959c28c52d9b7c0c040819477add3c42fc8022f` |
