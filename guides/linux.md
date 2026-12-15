# Host on a Linux VPS: from zero to a listed server

For an x64 VPS or home server with Ubuntu 24.04 or newer (or Debian 13) and systemd. About ten
minutes. You need a SixM account with a verified email address.

## 1. Create the registration on sixm.win

1. Sign in at https://sixm.win/developers and choose **Create a server**.
2. Hosting: **Host on my VPS**. Give it a name. Set **Directory visibility** to **Public**.
3. **Create registration**. The page shows two values. **Copy both now**, because the key is shown
   only once:
   - **Registration ID**: `srv_` followed by 24 characters
   - **Registration key**: `sm1_` followed by 43 characters

On the website the server is now **Unverified**, which is expected: it has never sent a heartbeat.

## 2. Open the game port at your provider

In your provider's control panel (Hetzner, OVH, AWS, Oracle and so on), allow **inbound TCP 30122**
in the cloud firewall or security group. The installer opens the port on the machine itself, but
not at your provider. At home, forward **TCP 30122** on your router to this machine instead.

## 3. Install

On the server, as a user with sudo, replace the two values:

```sh
curl -fsSL https://downloads.sixm.win/server/install.sh | sudo SIXM_REGISTRATION_KEY=sm1_YOURKEY bash -s -- --registration srv_YOURID --name "My server"
```

You can also install without them and register afterwards with `sudo sixm register` (step 5).

Expected output, at the end:

```
================================================================================
  SixM server 0.2.39 is installed and running.

  Server   My server
  Address  203.0.113.10
  Port     30122
  TLS key  sha256/...

  Players add it in the SixM launcher: Servers > Add server.
  Your provider's firewall (cloud security group) must allow TCP port 30122 too.

  sixm.win: registered as srv_..., heartbeats arrive.
  Listed in the launcher at 203.0.113.10:30122.
```

Right after the install, the last line may say *"has not checked the game port yet"*. The
website checks the port within a minute.

## 4. Check everything

```sh
sudo sixm doctor
```

Expected output:

```
  [ ok ] Server 0.2.39 is the newest
  [ ok ] Settings: "My server", listens on all addresses, TCP port 30122
  [ ok ] TLS key sha256/...
  [ ok ] Running: My server, 0/16 players, version 0.2.39, TCP port 30122
  [ ok ] Firewall (ufw): TCP port 30122 is allowed
  [ ok ] This machine reaches https://auth.sixm.win (clock within 0 s)
  [ ok ] Registered on sixm.win as srv_...
  [ ok ] Heartbeats: the website accepted the last one 12 s ago (status: online)
  [ ok ] The website connected to TCP port 30122 from the internet: players can reach it
  [ ok ] Listed in the launcher at 203.0.113.10:30122.

Nothing to fix.
```

Any `[FAIL]` line comes with numbered **Next steps**. Do them in order, then run the doctor again.
The website shows the server **Online**, and the launcher lists it under **Servers**.

## 5. Register later, or with a new key

```sh
sudo sixm register            # asks for the ID and the key
sudo sixm register srv_YOURID # asks only for the key
```

The running server picks it up within seconds, with no restart. If you lost the key, open the
server's page on sixm.win, choose **Security > Rotate key**, and register again with the new key.

## 6. Become the owner

Join your server from the launcher. You are its **owner** automatically: the registration's
website team is applied in game. Team members you add on the website get their roles too. On a
server without a registration, use `sudo sixm cmd operator set YourName owner`.

## Everyday commands

| Command | What it does |
|---|---|
| `sixm status` | Running? Players? Registration state |
| `sixm join` | Address, port and TLS key for **Add server** |
| `sixm logs -f` | Follow the log (`sixm logs \| grep registration` for heartbeat problems) |
| `sudo sixm set name "..."` | Name, description, max-players, port or address; restarts the server |
| `sudo sixm update` | Update now. Updates are automatic while nobody is playing |
| `sudo sixm doctor` | The full check above |

Problems: [Troubleshooting: unverified, never connected, not listed](troubleshooting.md).
