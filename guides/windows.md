# Host on Windows: from zero to a listed server

For Windows 10, Windows 11 or Windows Server 2019+ on x64. The server runs in a window and needs
no game, GPU or launcher. You need a SixM account with a verified email address.

## 1. Create the registration on sixm.win

1. Sign in at https://sixm.win/developers and choose **Create a server**.
2. Hosting: **Host on my computer** (or **Host on my VPS** for a Windows VPS). Set **Directory
   visibility** to **Public**.
3. **Create registration**. Copy both values now, because the key is shown only once:
   - **Registration ID**: `srv_...`
   - **Registration key**: `sm1_...`

## 2. Download and start

1. Download `sixm-server-<version>-windows-x64.zip` from https://downloads.sixm.win/server/ (or the
   [releases](https://github.com/PlaySixM/server/releases)).
2. Right-click the zip, choose **Properties**, tick **Unblock** if it is there, then **Extract All**,
   for example to `C:\SixM\`.
3. Double-click `start.cmd`. The first start may ask two things:
   - to install the Microsoft Visual C++ runtime: answer **Y**;
   - to allow TCP 30122 through Windows Firewall: answer **Y**, then **Yes** in the
     administrator prompt.

Expected output in the window:

```
================================================================================
  SixM server "My SixM server" is up (version 0.2.39, up to 16 players)

  Players join in the SixM launcher: Servers > Add server
    Address   192.168.1.20
    Port      30122
    TLS key   sha256/...
  ...
  Not registered on sixm.win, so the launcher does not list it ...
```

Keep this window open: closing it stops the server.

## 3. Register

Double-click `register.cmd` in the same folder. Paste the **Registration ID**, then the
**Registration key** (the key is not shown while you paste it). The running server picks them up
within seconds, then `register.cmd` runs the doctor.

## 4. Let players in from the internet

At home:

1. Forward **TCP 30122** on your router to this PC's local address (the **Address** in the join
   block, for example 192.168.1.20).
2. If the router's WAN address differs from your public IP (https://ifconfig.me), your provider
   uses carrier-grade NAT, and forwarding cannot work. Ask the provider for a public IPv4 address,
   or use a VPS.

On a Windows VPS, also allow inbound TCP 30122 in the provider's firewall.

## 5. Check everything

Double-click `doctor.cmd`. Expected output:

```
  [ ok ] Server 0.2.39 is the newest
  [ ok ] Settings: "My SixM server", listens on all addresses, TCP port 30122
  [ ok ] Running: My SixM server, 0/16 players, version 0.2.39, TCP port 30122
  [ ok ] Windows Firewall allows TCP port 30122 (rule "SixM server (TCP 30122)")
  [ ok ] This computer reaches https://auth.sixm.win over HTTPS (clock within 1 s)
  [ ok ] Registered on sixm.win as srv_...
  [ ok ] Heartbeats: the website accepted the last one 8 s ago (status: online)
  [ ok ] The website connected to TCP port 30122 from the internet: players can reach it
  [ ok ] Listed in the launcher at 198.51.100.7:30122.

Nothing to fix.
```

For every `[FAIL]` the doctor prints numbered **Next steps**.

## 6. Become the owner

Join from the launcher: as the registration's owner you are the server's owner automatically.
Without a registration, type `operator set YourName owner` in the server window.

## Settings and updates

- Name, players and port:

  ```
  .\start.ps1 -Name "My server" -MaxPlayers 32 -Port 30130 -Configure
  ```

  Then start the server again. Everything else is in `sixm-data\server.toml` and `gameplay.toml`.
- Every start checks for a newer server and updates itself. Close the window and double-click
  `start.cmd` again to update.
- To start the server with Windows, run `start.cmd` from Task Scheduler with **Run whether the
  user is logged on or not**, or with a service wrapper such as NSSM.

Problems: [Troubleshooting: unverified, never connected, not listed](troubleshooting.md).
