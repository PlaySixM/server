# Changelog

Server-facing changes in each SixM server release. Player-facing changes are in the
[launcher releases](https://github.com/PlaySixM/launcher/releases).

## 0.2.49 (30 December 2026)

- Nothing to add after the update. The new parts have not been seen in the game yet.
- A connection that sends nothing is closed after 30 seconds.
- `mode = "heroes"` shows a game at most 16 people and 16 cars of the street, and allows six new powers.
- Fixed: money that showed $0, a street that stood still when one game froze, and players who could not come back after a lost connection.
- Character names in every alphabet.
- New settings, off until you use them: `vehicle_keys`, `hide = ["status"]`, `[client.command_keys]`, `keep_out`, `drivers` and `[network] upnp`.
- For roleplay servers: `roleplay.work` and `roleplay.radio`. For scripts: weapons, handcuffs, radio channels, calls and cars with a driver.

[Checksums and upgrade instructions](RELEASE_NOTES_0.2.49.md)

## 0.2.48 (27 December 2026)

- Players have no mod menu unless the server gives it to them: add `mode = "everyone"` under `[menu]` in `gameplay.toml`.
- `[menu] own_car = true` gives players only their own car. The modes `freeroam` and `heroes` set it.
- `vehicles.freeroam`: a player goes straight to the driver's seat of an empty car and stays in. Set `target_slack_m = 60.0` in your own copy.
- People on the street are made where nobody looks, and a crowd no longer grows for hours.
- Much less work for the server with many people and cars on the street.
- The server adds the commands of `mode = "heroes"` to the list that setup wrote.
- In development: `mode = "arcade"`, a server with 30 minigames. Never played in the game yet. Off unless you choose it.

[Checksums and upgrade instructions](RELEASE_NOTES_0.2.48.md)

## 0.2.47 (25 December 2026)

- Add one permission to the grants of `online.races`, `online.street`, `online.jobs.taxi` and `online.missions` after the update.
- `mode = "heroes"`: a superhero server. Off unless you choose it.
- `[hoverbike]`: a flying bike with rockets. Off unless you switch it on.
- The map in the game has an Online tab with an icon for every kind of place.
- Races have a limit on prize money. A payment that is cut off is finished later, once.
- `script_time_per_call_ms` counts processor time, so a slow disk no longer stops a script.

[Checksums and upgrade instructions](RELEASE_NOTES_0.2.47.md)

## 0.2.46 (24 December 2026)

- SixM's own resources update themselves when nobody edited them.
- Press-E prompts (`msix.interact`), messages with replies, animations and shop people for Lua resources.
- Six new resources: businesses, a city page, a courier job, messages, texts and the street trade.
- Snow, with winter clothes for the people on the street.
- `mode = "roleplay"` starts a roleplay server.
- Add `"sixm.interact"` to the grants of `online.property`, `online.races` and `online.street` after the update.

[Checksums and upgrade instructions](RELEASE_NOTES_0.2.46.md)

## 0.2.44 (20 December 2026)

- Optional Roleplay resources in the server archive.

[Checksums and upgrade instructions](RELEASE_NOTES_0.2.44.md)

## 0.2.43.1 (19 December 2026)

- Use `--init-config --data <empty-folder>` for a private configuration and `--print-config --data <world-folder>` to inspect effective settings.
- The offline resource check now reports inactive resources, missing dependencies and page configuration errors.
- `resource watch on` detects renamed files and same-size edits with changed timestamps, even when a different file has a newer timestamp. It checks up to 2,000 files per resource.

[Checksums and upgrade instructions](RELEASE_NOTES_0.2.43.1.md)

## 0.2.43 (December 2026)

0.2.42 servers update to 0.2.43 by themselves. Players need the 0.2.43 launcher for the new
features; older clients still join. Parts marked Experimental pass their tests but have not been
played in game yet. Details: [Upgrading to 0.2.43](https://github.com/PlaySixM/docs/blob/main/developers/upgrading.md#from-0242-to-0243).

### Hosting

- **Community servers no longer refuse every login when the account service is unreachable.** They
  admit a login on its verified join token and log `login_unchecked`
  (`[auth] online_status_unavailable = "admit"`, the community default; `"refuse"` keeps the old
  behaviour). Players see why a login was refused (`SIXM-AUTH-1006`, `SIXM-AUTH-1007`).
- **The doctor checks the account service** from the server's machine and reads the running
  server's `sixm-data/state/account-status.json`; log line `account_check`.
- **Your data folder keeps its resources.** Copy `online.activities`, `online.chat`,
  `online.garage`, `online.homes`, `online.progression` and `online.races`, and the new
  `online.property`, `online.furniture`, `online.bank`, `online.street`, `online.jobs.taxi` and
  `online.robberies`, from `presets/freeroam/resources/` into `sixm-data/resources/`, and add
  their grants and player commands. A new install gets all of it.
- The installer and the egg are unchanged.

### Breaking changes

- **Races** are joined on purpose (`/race join`, F8 > Online > Races, or stopping 5 s in a start's
  circle), need two racers, each in their own car, and place everyone on a grid held until GO.
- **The game's pocket cash** is kept in step with SixM cash both ways in the online preset
  (`[economy] game_wallet = "sync"`; Experimental). `"off"` keeps the old behaviour.
- **PvP protection** is on wherever `[combat]` is: each player may switch it on in F8 > Online
  (`[combat] pvp_protection = false` removes it).
- **`online.activities` 1.4.0** needs the `store` grant.

### Server and resources

- **Homes, garages and money** (Experimental): homes for sale (`/homes`), a garage of several
  cars, furniture (`/furnish`), staff money (`/money-give`); on in the online preset, one block away
  in any other mode.
- **F8 menu policy:** `[menu]` decides who may open the menu and which features work; resources
  change it per player (`msix.menu.*`).
- **Street races and a taxi job** (Experimental), with bets and rides held in escrow by
  `online.activities`.
- **Shared world** (Experimental, off by default): `[population]` pedestrians, traffic and parked
  cars, `[population.police]`, `[[population.sites]]` and `msix.npcs`; weapon sync (`[weapons]`)
  and one paint per car for every 0.2.43 player; shared robberies (`online.robberies`, off).
- **`[world] open_places`**: every player's game opens the same places (on in the preset).
- **`[presence]`**: `enabled = false` keeps your server off players' Discord status.
- **Chat** in any language: long messages are cut by characters, never inside one.
- **Developers:** `msix.menu.get_policy` / `set_policy`, `msix.players.game_wallet`,
  `msix.combat.raise_wanted`, `msix.npcs.*`; events `sixm.menu.blocked`, `sixm.wallet.rise`. See
  the [SDK](https://github.com/PlaySixM/sdk) and the new
  [Frameworks](https://github.com/PlaySixM/docs/blob/main/developers/frameworks.md) guide.

## 0.2.42 (December 2026)

0.2.41 servers update to 0.2.42 by themselves. 0.2.42 also contains the 0.2.41 hotfixes (0.2.41.1
to 0.2.41.7) the official server received. Players need the 0.2.42 launcher for the new pool prompt,
race grid and loot; older clients still join.

### Hosting

- **Your data folder keeps its resources.** An update replaces the server program, not `sixm-data`.
  Copy `online.activities`, `online.homes`, `online.pool` and `online.races` from the new server's
  `presets/freeroam/resources/` into `sixm-data/resources/` (keep your own `config.toml` edits), add
  `"store"` to the `online.homes` grant in `gameplay.toml`, and set
  `[resource_config."online.races"] vehicles_enabled = true` for vehicle races. A new install gets
  all of it.
- **Hotfix numbers.** Server versions may now carry a fourth number (`0.2.42.1`). The installer,
  the start scripts and the new egg accept them; import the new egg on Pterodactyl.
- **`--fast-motion-mps <10-60>`** (default 60): a 0.2.42 player the game moves faster than 10 m/s
  (a car the server did not spawn, a long fall) is followed smoothly instead of jumping every 3 s.
- **`--join-wait-ms <1000-600000>`** (default 120000): a client that joined may stay silent this
  long before its first message, so a player whose game loads slowly is not dropped. Connections
  that never say hello still close after 5 s.
- **Operators (from the 0.2.41 hotfixes):** `restart notice <minutes> [reason]` and `restart
  reason`, a closing notice to every player when the server stops, `operator-commands.txt` for
  servers without a console, `sudo sixm announce`, `sudo sixm restart --in N`, `sudo sixm update
  --in N`, `min_client_version` / `--min-client-version`, `--snapshot-hz`, and the log lines
  `player_relocated`, `vehicle_relocated`, `vehicle_spawned`, `net_stats`.
- **Tested:** the Windows zip and the Linux tarball (fresh start, and auto-update from a test
  version and from the published 0.2.41), the Linux installer on Ubuntu 24.04 with systemd and ufw
  (and a 0.2.41 installer host updating itself), the new and the published egg in Pterodactyl's
  installer and runtime images.

### Server and resources

- **NPC loot (`[combat.loot]`).** Cash a player picks up from an NPC they killed becomes SixM cash,
  up to 2000 a pickup, 10000 an hour and 50000 a day by default, counted in the economy ledger. On
  wherever `[combat]` is on; `[combat.loot] enabled = false` turns it off. Log lines `npc_loot` and
  `npc_loot_reset`.
- **Pool.** A prompt at every known table, auto-start when two free players stand at the same table
  (`/pool no` declines), and doors into pool halls players could not walk into, surveyed in game
  with `/pool survey` (`online.pool` 1.1.0).
- **Apartments.** The insides are the current game build's own safehouses. The Y Hotel suite is
  measured, so Rico Huxley and Banner can be entered; the other insides wait for `/home survey`
  (kept in the store: `online.homes` 1.4.0 needs the `store` grant).
- **Races.** Six routes run with the flow of traffic, a start gate and a starting grid
  (`start_grid`), and vehicle races on in the `online` mode and the preset.
- **Vehicles (from the 0.2.41 hotfixes).** No speed refusals; a jump is a relocation, in races and
  missions too; spawned cars outlive their spawner; aircraft stream as aircraft (`metadata.air`).
- **Developers.** `online.activities` 1.3.0 export `activity_of`; events `online.pool.near`,
  `online.pool_door`, `online.race.grid`. See the
  [developer upgrade notes](https://github.com/PlaySixM/docs/blob/main/developers/upgrading.md).
- **Fixes.** The player count includes players who are dead or respawning.

## 0.2.40 (December 2026)

0.2.39 was never published for servers, so 0.2.40 contains everything since 0.2.38.

### Hosting

- **Listed in the launcher: registration on sixm.win.** The server itself sends sixm.win a
  heartbeat every 30 seconds; no agent, Python or management API is needed. Create a server on
  https://sixm.win/developers (Directory visibility: Public), then save its registration ID and key
  on the host: `sudo sixm register` (Linux installer), `./start.sh --register --configure` (archive),
  `register.cmd` (Windows), the egg's **Registration ID** and **Registration Key** (Pterodactyl), or
  `SIXM_REGISTRATION_ID` / `SIXM_REGISTRATION_KEY` (environment). A running server picks them up
  within seconds. The installer also takes `--registration srv_...` with the key in
  `SIXM_REGISTRATION_KEY`. Unregistered servers stay joinable by address, port and TLS key.
- **The doctor.** `sudo sixm doctor`, `./doctor.sh` or `doctor.cmd` checks the version, the
  settings, the TLS key, the host firewall, HTTPS to the account service and the clock, the
  registration and last heartbeat, the website's TCP check of the game port and whether the
  launcher lists the server, and ends with numbered next steps. The `registration` console command
  prints the registration state.
- **The SixM Online preset runs 15 resources.** `online.creator`, `online.garage`,
  `online.minigolf`, `online.missions`, `online.pool` and `online.social` are new since 0.2.38. Each
  has its grant in the preset's `gameplay.toml`.
- **Pterodactyl egg:** Registration ID and Registration Key variables (leave them empty if you do
  not list the server).
- **Tested:** the Windows zip and the Linux tarball (fresh start and auto-update from an earlier
  version), the Linux installer on Ubuntu 24.04 with systemd and ufw, and the egg in Pterodactyl's
  installer and runtime images.

### Server and resources

- **Server pages are shown in game.** A resource's `[client] ui` pages are sent to players and open
  over the game; their buttons call the resource's Lua methods. Every page needs an `api.json` that
  lists each method it calls, with `"permission": "app.call:<method>"` (no wildcard):
  `{"methods": {"acme.shop.buy": {"permission": "app.call:acme.shop.buy"}}}`. The page runs under
  `script-src 'self'`: an inline `<script>` or an `onclick="..."` attribute never runs, so put the
  code in a `.js` file. The server prints a `content_warning` line, and `--check-resources` a
  warning, for a page without `api.json`, a method with the wrong permission or inline code; the
  page is still sent. `sixm-server --new-resource <id> --ui` in 0.2.40 still writes a page without
  `api.json`: add one.
- **Outbound HTTP for resources (new).** `msix.http.request`, `result`, `poll`, `cancel` and
  `allowed` (permission `http.request`) call an outside backend over HTTPS without blocking the
  server; the response arrives as the `http.response` event. Deny by default: the owner lists every
  reachable URL prefix in `gameplay.toml` `[http] allow` (or per resource in
  `[http.resources."<id>"]`) and can add secret headers the script never sees. An official realm
  refuses every request unless `[http] allow_on_official_realm = true`. Tested offline and in the
  server's own tests, not yet on a public server. Guide:
  [Outbound HTTP](https://github.com/PlaySixM/docs/blob/main/developers/http.md).
- **Crime and combat (`gameplay.toml [combat]`).** On in the `freeroam`, `online` and `roleplay`
  modes: the server decides hits between players (damage on, nobody invincible), the shared wanted
  level is on, and after every teleport, respawn or join the player is healed and protected for 15
  seconds (`teleport_protection_s`). Resource events `sixm.combat.hit` and `sixm.wanted.changed`;
  `player.died` names the `killer`, `player.respawned` carries `protected_ms`.
- **Lua:** `msix.players.status` carries `voice` (`on`, `off`, `talking`) when the server runs
  proximity voice; `msix.looks.people` and `msix.looks.expect` (permission `sixm.looks`) for the
  character creator's looks.
- **`online.activities`:** `finish` takes a per-player `cash` and `rp` share (the instance caps
  still apply), the new `start(instance_id)` export starts a lobby that has enough players, and
  `create` takes `start_when_full = false` to keep a full lobby waiting for it.

### Upgrade notes

- Running servers update themselves: the Linux service within the hour while nobody is playing;
  Windows, the plain archive and Pterodactyl at the next start. Each update keeps the previous
  version and a backup of `sixm-data/state`.
- To get the egg's Registration fields, load the new egg over the old one (Admin > Nests > the
  SixM egg > Update Egg, then select the file). Servers keep working without it.

### Known limits

- The Docker image and the Windows hosting kit are not published yet: use the zip, the installer
  or the egg.
- ARM servers are not supported.

## 0.2.38 (December 2026)

The first release of the SixM server artifacts on downloads.sixm.win and in this repository's
releases.

### Hosting

- **One-line Linux install.** `curl -fsSL https://downloads.sixm.win/server/install.sh | sudo bash`
  installs the server, the `sixm` systemd service, the TLS identity, the firewall rule (ufw or
  firewalld) and hourly auto-update on Ubuntu 24.04+ or Debian 13. The `sixm` command manages it:
  `status`, `join`, `logs`, `cmd`, `console`, `set`, `restart`, `update`, `auto-update`, `uninstall`.
- **Auto-update.** The Linux service checks every hour and updates while nobody is playing.
  Windows, the plain archive and Pterodactyl update at every start. Each update checks every
  checksum, backs up `sixm-data/state` (the newest three backups are kept) and keeps the previous
  version; a failed download starts the current version. `SIXM_AUTO_UPDATE=0` and `SIXM_VERSION`
  control it.
- **Join block.** When the server is up it prints the address, port and TLS key players enter in
  the launcher, and saves them in `sixm-data/JOIN.txt`.
- **Windows: double-click `start.cmd`.** The first start writes `sixm-data`, creates the TLS
  identity, offers to install a missing Visual C++ runtime and to open the port in Windows
  Firewall. Running setup first is no longer needed on any platform.
- **Pterodactyl egg**, published at `https://downloads.sixm.win/server/egg-sixm.json`: an Auto
  Update variable (on by default), `SIXM_VERSION` defaults to `latest`, and the join block in the
  console.
- **Clear start errors** for a port in use (naming the program), the wrong CPU architecture, an
  old glibc, and missing OpenSSL 3 or Visual C++ runtime.
- **`status.sh` / `status.ps1`** print one line (`up: <name>, 3/16 players, ...` or `down: ...`)
  with exit code 0 or 1.
- **Start settings from the environment:** `SIXM_NAME`, `SIXM_DESCRIPTION`, `SIXM_MAX_PLAYERS`,
  `SIXM_PORT`, `SIXM_ADDRESS`, `SIXM_PUBLIC_ADDRESS`, `SIXM_DATA`; `--public-address` for a server
  behind NAT.
- **Docker:** a container image is prepared but **not published yet**.

### Server

- **Server modes.** `mode = "freeroam" | "online" | "roleplay"` at the top of `gameplay.toml` (or
  `SIXM_MODE`, or `--server-mode`) picks the resources, player commands, interface, spawn and world
  in one line. Custom modes go in `sixm-data/modes/<name>.toml`. `[resources] start` lists the
  resources to start, and `"name+"` / `"name-"` edit a mode's lists.
- **`[client]` options** (name tags, keybinds, F8 menu sections, native HUD parts, world features)
  are validated at start and sent to every player. The game does not apply them yet.
- **Hot reload.** `resource watch on` restarts a resource when its files change;
  `[development] watch_resources = true` turns it on at start. `resource info <id>` shows a
  resource's state, permissions and last error. An official realm refuses both while it runs.
- **Developer tools in the server program:** `--new-resource`, `--test-resource` and
  `--check-resources`. They need no game, account or database.
- **Lua API:** a key-value store per resource (`msix.store.*`), methods and events for a
  resource's own pages (`msix.ui.register_method`, `msix.ui.call`, `msix.ui.error`,
  `msix.ui.emit`), `msix.players.allowed` and custom roles in `server.toml [[roles]]`.
- **Server-sent pages.** A resource lists its page folders under `[client] ui` and the server sends
  them to players, verified by SHA-256. The in-game display arrives in a later game client; until
  then players join exactly as before.
- **Player commands in the chat:** players type allowed resource commands with a slash
  (`/job-start`). A name that is also an operator command stays the operator command.
- **Script time limit:** one script call gets 250 ms by default
  (`gameplay.toml [gameplay] script_time_per_call_ms`, 50 to 1000).
- **Resources:** `online.chat` 1.3.0 has `lobby_chat = false` to keep only the player list.

### Upgrade notes

- A Pterodactyl server installed with the earlier egg needs the new egg and one **Reinstall** to
  update itself. Its `sixm-data/` and TLS pin are kept.
- A server run from the archive's `start.sh` / `start.ps1` now checks for a newer server at every
  start and installs it. Pass `--no-update` / `-NoUpdate` or set `SIXM_AUTO_UPDATE=0` to keep the
  old behaviour.
- A `gameplay.toml` written before modes keeps working without a `mode` line: every installed
  resource starts, as before.

### Known limits

- The Docker image is not published.
- The roleplay mode also starts `gameplay.shops` and `gameplay.apartments`, which the 0.2.38
  server package does not include; the server reports them as `resource_failed` and runs the rest.
- `/tp`, `/bring` and `/freeze` still reply that they are not available yet.
- ARM servers are not supported.
