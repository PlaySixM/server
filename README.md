# SixM server

The SixM server is the dedicated server for [SixM](https://sixm.win) worlds. It hosts a community
freeroam world like the official SixM Online server: the same resources, grants, vehicles, world
and interface, as its own community realm with its own database. Players join it from the SixM
launcher. The server needs no game, GPU or launcher, and runs on x64 Linux and Windows.

This repository is for server hosts. It holds the Linux installer, the Pterodactyl egg and the
release notes, and each [release](https://github.com/PlaySixM/server/releases) carries the server
archives. The source code of the server is in
[PlaySixM/SixM](https://github.com/PlaySixM/SixM). The current version is **0.2.49**
([changelog](CHANGELOG.md), [release notes](RELEASE_NOTES_0.2.49.md)).

## Install

### Linux, in one line

On a VPS or home server with x64 Ubuntu 24.04 or newer (or Debian 13) and systemd:

```sh
curl -fsSL https://downloads.sixm.win/server/install.sh | sudo bash
```

[`install.sh`](install.sh) in this repository is the same file. It downloads the newest Linux
server, checks its SHA-256 and every file in it, installs OpenSSL 3 if needed, creates the `sixm`
user, `/srv/sixm/server` and the world in `/srv/sixm/sixm-data`, creates the TLS identity, installs
and starts the `sixm` systemd service, opens the port in ufw or firewalld when one is active, turns
on hourly auto-update and prints the join block. Options, all optional:

```sh
curl -fsSL https://downloads.sixm.win/server/install.sh | sudo bash -s -- \
    --name "Marina Friends" --max-players 32 --port 30122
```

`--description`, `--address`, `--public-address` (behind NAT), `--no-firewall` and
`--no-auto-update` are the others. `SIXM_VERSION=0.2.49` before `bash` installs one exact version.
Afterwards the `sixm` command manages the server: `sixm status`, `sixm join`, `sixm logs -f`,
`sudo sixm cmd players`, `sudo sixm set name "..."`, `sudo sixm update`.
[Linux guide](https://github.com/PlaySixM/docs/blob/main/hosting/linux.md).

### Windows

1. Download `sixm-server-0.2.49-windows-x64.zip` from the
   [releases](https://github.com/PlaySixM/server/releases) or
   https://downloads.sixm.win/server/ and check it against its `.sha256` file.
2. Extract it, for example to `C:\SixM\`.
3. Double-click `start.cmd`.

The first start offers to install the Microsoft Visual C++ runtime when it is missing, writes the
world to `sixm-data`, creates the TLS identity, offers once to open the port in Windows Firewall
and prints the join block. [Windows guide](https://github.com/PlaySixM/docs/blob/main/hosting/windows.md).

### Pterodactyl

1. Download the egg: https://downloads.sixm.win/server/egg-sixm.json (the same egg is
   [`pterodactyl/egg-sixm.json`](pterodactyl/egg-sixm.json) here).
2. Admin area: **Nests** > create a nest > **Import Egg** > select the file.
3. Create a server with the "SixM Freeroam" egg: one port allocation (for example 30122), 1024 MB
   memory, 1024 MB disk, the Ubuntu 24.04 image. Start it when the install has finished.

[Pterodactyl guide](https://github.com/PlaySixM/docs/blob/main/hosting/pterodactyl.md).

### Other ways

- **The archive, without the installer:** extract `sixm-server-<version>-linux-x64.tar.gz` and run
  `./start.sh` (no root, no systemd, for example in `tmux`).
- **The PC you play on:** the launcher's **Host a Server**, template "SixM Online freeroam".
- **Docker:** the image `ghcr.io/playsixm/sixm-server` is not published yet.

## Let players in: the join block

When the server is up it prints what players enter in the launcher under **Servers > Add server**:

```
  Players join in the SixM launcher: Servers > Add server
    Address   203.0.113.10
    Port      30122
    TLS key   sha256/...
```

The same is saved in `sixm-data/JOIN.txt` (`sixm join` on a Linux install). The **TLS key** (the
pin) is the fingerprint of the server's TLS identity in `sixm-data/state/tls`. The launcher checks
it on every connection, and SixM join tokens are bound to it, so nobody can stand in for your
server. Keep `sixm-data/state/tls` private and in your backups: a new identity means a new key,
and every player must update the one they saved.

Then join your server and make yourself the owner: type `operator set YourName owner` in the
server console (`sudo sixm cmd operator set YourName owner` on a Linux install).
[Operators](https://github.com/PlaySixM/docs/blob/main/hosting/operators.md) explains the roles.

## Listed in the launcher

Players can always add a server with its join block. To appear in the launcher's server list,
register the server on https://sixm.win/developers (**Create a server**, Directory visibility:
Public) and save the registration ID and key on the host. From 0.2.40 the server sends sixm.win a
heartbeat itself; nothing else needs to be installed.

| Install | Save the registration | Check every step |
|---|---|---|
| Linux installer | `sudo sixm register` | `sudo sixm doctor` |
| Archive on Linux | `./start.sh --register --configure` | `./doctor.sh` |
| Windows | double-click `register.cmd` | double-click `doctor.cmd` |
| Pterodactyl | the egg's **Registration ID** and **Registration Key**, then Restart | the console after each start |

The installer can do it in one go, with the key in the environment (never on the command line):

```sh
curl -fsSL https://downloads.sixm.win/server/install.sh | sudo SIXM_REGISTRATION_KEY=sm1_... bash -s -- --registration srv_...
```

The doctor ends with numbered next steps.
[Registration](https://github.com/PlaySixM/docs/blob/main/hosting/registration.md) explains
"unverified" and "not listed".

## Ports and firewall

| Port | Protocol | Who needs it |
|---|---|---|
| 30122 (default; `--port`) | TCP | Players. Proximity voice uses the same connection |

That is the only port to open. The Linux installer opens it in ufw or firewalld; the Windows start
offers to open it in Windows Firewall. A cloud provider's own firewall (a security group) and a
home router's port forward are yours to set. Players are protected by SixM account sign-in and
the TLS pin, so the port stays open to everyone. The management API for panels is off by default;
keep it on `127.0.0.1` or behind a TLS reverse proxy.

## Configuration

The world lives in `sixm-data/`: `server.toml` (name, player limit, network, access; each setting
has a comment), `gameplay.toml` (mode, resources, grants, player commands, world) and `resources/`.
The [configuration reference](https://github.com/PlaySixM/docs/blob/main/hosting/configuration.md)
explains every setting, start option, environment variable and console command.
[Server modes](https://github.com/PlaySixM/docs/blob/main/developers/server-modes.md) pick the
kind of server in one line (`mode = "roleplay"`), and the
[developer guides](https://github.com/PlaySixM/docs/blob/main/developers/README.md) cover your own
resources. Example resources are in [PlaySixM/resources](https://github.com/PlaySixM/resources).

## Updates

| Install | Updates |
|---|---|
| Linux installer | `sixm-update.timer` checks every hour and updates while nobody is playing. `sudo sixm update` updates now; `sudo sixm auto-update off` turns it off |
| Windows, the plain archive | Every start checks for a newer server. `-NoUpdate` / `--no-update` or `SIXM_AUTO_UPDATE=0` turns it off |
| Pterodactyl | Every start, with the egg's Auto Update variable on (the default). A **Restart** is an update |

Every update checks the SHA-256 of the archive and of every file in it, backs up `sixm-data/state`
to `sixm-data/backups` (the newest three are kept) and keeps the previous version. If the download
fails, the current version starts. `SIXM_VERSION=<version>` stays on one version. A Pterodactyl
server installed with an older egg (SixM 0.2.37 and older) needs the new egg and one
**Reinstall** to update itself.

A 0.2.48 server updates to 0.2.49 by itself, with nothing to add ([release notes](RELEASE_NOTES_0.2.49.md)).

A 0.2.47 server updates to 0.2.48 by itself. **Players then have no mod menu** (spawning cars, teleports, weapons).
To give it back, add this to `gameplay.toml` and restart ([release notes](RELEASE_NOTES_0.2.48.md),
[Upgrading](https://sixm.win/docs/upgrading)):

```toml
[menu]
mode = "everyone"
```

A 0.2.46 server also updates by itself. Besides the menu, add `"sixm.npcs"` to the grants of `online.races`,
`online.street` and `online.jobs.taxi`, and `"sixm.interact"` to `online.missions`, in `gameplay.toml` and restart
([0.2.47 release notes](RELEASE_NOTES_0.2.47.md), [Upgrading to 0.2.47](https://sixm.win/docs/upgrading-0247)).

A 0.2.44 server also updates by itself. It needs `"sixm.interact"` for `online.property`, `online.races` and
`online.street` too ([0.2.46 release notes](RELEASE_NOTES_0.2.46.md)).

Back up your world folder before upgrading. Keep your database and TLS identity. Compare the updated resources in the archive with your custom copies before merging them. See the [Roleplay setup and checksums](RELEASE_NOTES_0.2.44.md).
See [the developer guide](https://github.com/PlaySixM/docs/blob/main/developers/first-resource.md) for setup and reload commands.

If you are upgrading from 0.2.42 or earlier, the following 0.2.43 changes also apply. 0.2.43 has breaking changes (races are joined on
purpose with at least two racers, the online preset keeps the game's pocket cash in step with SixM
cash, PvP protection is a player's switch) and new resources (homes for sale, garages, furniture,
staff money, street races, a taxi job, shared robberies): copy them from the new server's
`presets/freeroam/resources/` into `sixm-data/resources/` and read
[Upgrading to 0.2.43](https://github.com/PlaySixM/docs/blob/main/developers/upgrading.md#from-0242-to-0243).

A 0.2.41 server updates to 0.2.42 by itself. An update replaces the server program, not
`sixm-data`: copy the new SixM Online resources from the new server's `presets/freeroam/resources/`
into `sixm-data/resources/` to get their 0.2.42 features
([Upgrading to 0.2.42](https://github.com/PlaySixM/docs/blob/main/developers/upgrading.md#from-0241-to-0242)).
Hotfix versions after 0.2.42 may carry a fourth number (`0.2.42.1`): import the egg of this release
over the old one on Pterodactyl, since older eggs refuse such a version on an install or Reinstall.

## Verify a download

Each release lists the SHA-256 of every file ([0.2.49](RELEASE_NOTES_0.2.49.md), [0.2.48](RELEASE_NOTES_0.2.48.md), [0.2.47](RELEASE_NOTES_0.2.47.md), [0.2.46](RELEASE_NOTES_0.2.46.md), [0.2.44](RELEASE_NOTES_0.2.44.md), [0.2.43.1](RELEASE_NOTES_0.2.43.1.md), [0.2.43](RELEASE_NOTES_0.2.43.md), [0.2.42](RELEASE_NOTES_0.2.42.md),
[0.2.40](RELEASE_NOTES_0.2.40.md), [0.2.38](RELEASE_NOTES_0.2.38.md)). Every archive
also carries `SHA256SUMS`, a checksum of each file in it.

```sh
sha256sum -c sixm-server-0.2.49-linux-x64.tar.gz.sha256
```

```powershell
(Get-FileHash .\sixm-server-0.2.49-windows-x64.zip -Algorithm SHA256).Hash
```

## Support

- Guides: [PlaySixM/docs](https://github.com/PlaySixM/docs/blob/main/hosting/README.md), also at
  [sixm.win/docs](https://sixm.win/docs/).
- Problems with the server, the installer or the egg: open an issue in this repository with the
  version, platform and the redacted output. Never post `sixm-data/state`, keys, account tokens or
  a full `server.toml`.
- Security issues: see [SECURITY.md](SECURITY.md).

## Licence

The files in this repository are published under the [Mozilla Public License 2.0](LICENSE), like the server's [source code](https://github.com/PlaySixM/SixM). The notices of
other projects are in each download's `notices/` folder. The SixM name and logo are for the official project ([TRADEMARK.md](TRADEMARK.md)); contributions follow [CONTRIBUTING.md](CONTRIBUTING.md).
