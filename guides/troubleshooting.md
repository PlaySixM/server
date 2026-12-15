# Troubleshooting: "Unverified", "Never connected", not listed

First run the doctor. It checks everything below and prints numbered next steps.

| Install | Doctor |
|---|---|
| Linux installer | `sudo sixm doctor` |
| Archive on Linux | `./doctor.sh` |
| Windows | double-click `doctor.cmd` |
| Pterodactyl | type `registration` in the console; the console also prints the state after each start |

## How a server gets listed

1. You create a registration on https://sixm.win/developers and get an ID (`srv_...`) and a key
   (`sm1_...`).
2. You save both on the server (`sudo sixm register`, `register.cmd`, or the panel's Registration
   variables).
3. Every 30 seconds the server sends `auth.sixm.win` a heartbeat, and the website shows it
   **Online**.
4. The website checks that it can reach the game port from the internet.
5. If the server is **Public**, the launcher lists it, with the address, port and TLS key. Players
   join with one click.

This needs server **0.2.39 or newer**. Older servers never send heartbeats, whatever you
configure.

## "Unverified" / "Never connected / no heartbeat yet"

The website has never received a heartbeat for this registration. In order:

1. **Server version.** `sixm status` or the start banner shows the version. Below 0.2.39, update:
   `sudo sixm update`. On Windows, start it again. On Pterodactyl, **Restart** with Auto Update on.
2. **Registration saved on the server?** The start prints `Not registered on sixm.win` when it is
   not. Save it (step 2 above).
3. **Right key?** The log says `does not accept this registration key` (HTTP 401) when the ID and
   key do not match, or the key was rotated or revoked. The key is shown once on the website. If you
   lost it, open the server's page and choose **Security > Rotate key**, then register again. A
   running server takes the new key within seconds.
4. **Listening on 127.0.0.1?** Such a server sends no heartbeat. Fix it with
   `sudo sixm set address 0.0.0.0` (Linux installer), `--address 0.0.0.0` (`start.sh`) or
   `-Address 0.0.0.0` (`start.ps1`).
5. **Outgoing HTTPS blocked?** The log says `cannot reach https://auth.sixm.win`. Allow outgoing
   TCP 443 and check DNS: `curl -I https://auth.sixm.win/.well-known/sixm-accounts` must answer
   `200`.
6. **Clock wrong?** Heartbeats more than a minute off are refused. Turn on time sync:
   `sudo timedatectl set-ntp true`. On Windows: **Set time automatically**.
7. **One key on two servers?** The log says `newer heartbeat with this key` (HTTP 409). Each server
   needs its own registration.

## "Online" but not in the launcher

The server's page on sixm.win and the doctor name the reason:

| Reason | Fix |
|---|---|
| `Online, private` | On the server's page, set **Directory visibility: Public** |
| `could not connect to <address>:<port>` | The game port is closed from the internet. Open **TCP** (not UDP) in all of these: the provider's firewall or security group, the machine's firewall (`sudo ufw allow 30122/tcp`, Windows Firewall) and, at home, the router's port forward. The website checks again within 10 minutes |
| `heartbeats do not come from a public IPv4 address` | The machine has no public IPv4 address (IPv6-only VPS, or carrier-grade NAT at home). Use a host with a public IPv4 address |
| `update the server to 0.2.39 or newer` | Update the server |

## Players cannot join

| Symptom | Fix |
|---|---|
| Time-out | A firewall or port forward blocks TCP 30122 (see above) |
| Pin mismatch | The player saved an old TLS key. Give them the key from `sixm join` or `JOIN.txt`, or let them use the launcher list |
| "Version" or "update" refusal | Server and launcher versions differ. Update the server (`sudo sixm update`); players update the launcher |

Still stuck? Open an issue in this repository. Include the doctor output, the version and the
platform. Never post the registration key, `sixm-data/state` or a full `server.toml`.
