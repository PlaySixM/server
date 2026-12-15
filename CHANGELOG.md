# Changelog

Server-facing changes in each SixM server release. Player-facing changes are in the
[launcher releases](https://github.com/PlaySixM/launcher/releases).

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
