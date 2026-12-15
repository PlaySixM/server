# Host on Pterodactyl: from zero to a listed server

For a Pterodactyl panel (or Pelican) with a Wings node on x64 Linux. You need panel admin access to
import the egg once, and a SixM account with a verified email address.

## 1. Create the registration on sixm.win

1. Sign in at https://sixm.win/developers and choose **Create a server**.
2. Hosting: **Host on my VPS**. Set **Directory visibility** to **Public**.
3. **Create registration**. Copy both values now, because the key is shown only once:
   **Registration ID** (`srv_...`) and **Registration key** (`sm1_...`).

## 2. Import the egg (admin, once)

1. Download https://downloads.sixm.win/server/egg-sixm.json. Use the newest one: older eggs have
   no Registration variables.
2. Admin area: **Nests**. Create a nest (for example "SixM"), then **Import Egg**, then select the
   file. If the egg already exists, import it over the old one (**Update**).

## 3. Create the server

Admin area: **Servers > Create New**.

| Field | Value |
|---|---|
| Nest / Egg | SixM / SixM Freeroam |
| Docker image | Ubuntu 24.04 |
| Allocation | one port, for example **30122**, on the node's **public** IP |
| Memory / Disk | 1024 MB / 1024 MB or more |
| Registration ID | `srv_...` from step 1 |
| Registration Key | `sm1_...` from step 1 |

Wait until the install has finished, then **Start**.

## 4. Read the console

Expected output, after a few seconds:

```
================================================================================
  SixM server "My SixM server" is up (version 0.2.39, up to 16 players)

  Players join in the SixM launcher: Servers > Add server
    Address   203.0.113.10
    Port      30122
    TLS key   sha256/...
  ...
  sixm.win: registered as srv_..., heartbeats arrive.
  Listed in the launcher at 203.0.113.10:30122.
```

Type `registration` in the console at any time for the current state.

## 5. If it says something else

| Console says | Do this |
|---|---|
| `Not registered on sixm.win` | Fill **Registration ID** and **Registration Key** in the **Startup** tab, then **Restart** |
| `does not accept this registration key` | Copy the key again, or **Rotate key** on sixm.win, then update the Startup variable and **Restart** |
| `could not connect to <ip>:<port>` | The node's firewall or the host's security group blocks the allocation's port: allow it for TCP |
| `heartbeats do not come from a public IPv4 address` | The node reaches the internet without a public IPv4 address (NAT). Use a node with a public IPv4 address |
| No `sixm.win` line at all | The server is older than 0.2.39. Keep **Auto Update** on and **Restart**. On an egg from 0.2.37 or older, import the new egg and **Reinstall** once |

## 6. Become the owner

Join from the launcher: as the registration's owner you are the server's owner automatically.

## Updates

With **Auto Update** on (the default), every **Restart** installs the newest server. The world in
`sixm-data/` and its TLS key stay.

Problems: [Troubleshooting: unverified, never connected, not listed](troubleshooting.md).
