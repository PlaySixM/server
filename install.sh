#!/usr/bin/env bash
# SixM server installer for Linux with systemd (Ubuntu 24.04+, Debian 13, x64):
#
#   curl -fsSL https://downloads.sixm.win/server/install.sh | sudo bash
#
# With settings (all optional):
#
#   curl -fsSL https://downloads.sixm.win/server/install.sh | sudo bash -s -- \
#       --name "My server" --description "..." --max-players 32 --port 30122 \
#       [--public-address 203.0.113.10] [--no-firewall] [--no-auto-update]
#
# Listed in the launcher: create a registration at https://sixm.win/developers, then either
# pass it here (the key through the environment, never the command line):
#
#   curl -fsSL https://downloads.sixm.win/server/install.sh | sudo SIXM_REGISTRATION_KEY=sm1_... bash -s -- --registration srv_...
#
# or, after the install, run: sudo sixm register (it asks for the key). sudo sixm doctor checks it all.
#
# It downloads the newest Linux server artifact, checks its SHA-256 and every file's checksum, then
# hands over to the sixm command inside it, which installs /srv/sixm, a systemd service, the TLS
# identity, the firewall rule and hourly auto-update, and prints what players enter in the launcher.
# Running it again updates the server and keeps the world. SIXM_VERSION=0.2.38 installs one version.
set -euo pipefail
BASE=${SIXM_DOWNLOADS:-https://downloads.sixm.win/server}
die() { echo "SixM installer: $*" >&2; exit 1; }
[ "$(id -u)" = 0 ] || die "run it as root: curl -fsSL $BASE/install.sh | sudo bash"
case "$(uname -m)" in x86_64|amd64) ;; *) die "the SixM server needs an x64 (x86_64) machine; this one is $(uname -m)." ;; esac
[ -d /run/systemd/system ] || die "this installer needs systemd. Without it, run the server from the archive (start.sh) or with Docker."
missing=""
for tool in curl tar gzip sha256sum; do command -v "$tool" > /dev/null || missing="$missing $tool"; done
if [ -n "$missing" ]; then
    if command -v apt-get > /dev/null; then apt-get update -qq && apt-get install -y -qq curl ca-certificates tar gzip coreutils > /dev/null
    elif command -v dnf > /dev/null; then dnf install -y -q curl ca-certificates tar gzip coreutils
    else die "install$missing first"; fi
fi
fetch() { curl -fsSL --proto '=https,file' --retry 2 --connect-timeout 10 "$@"; }
VERSION=${SIXM_VERSION:-latest}
if [ "$VERSION" = latest ]; then VERSION=$(fetch "$BASE/latest.txt" | tr -d '[:space:]') || die "could not reach $BASE"; fi
[[ "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+(\.[0-9]+)?(-[0-9A-Za-z.]+)?$ ]] || die "no valid version at $BASE/latest.txt"
NAME=sixm-server-$VERSION-linux-x64
TMP=$(mktemp -d /tmp/sixm-install-XXXXXX)
trap 'rm -rf "$TMP"' EXIT
echo "Downloading SixM server $VERSION ..."
fetch -o "$TMP/$NAME.tar.gz" "$BASE/$VERSION/$NAME.tar.gz"
fetch -o "$TMP/$NAME.tar.gz.sha256" "$BASE/$VERSION/$NAME.tar.gz.sha256"
[ "$(cut -d' ' -f1 "$TMP/$NAME.tar.gz.sha256")" = "$(sha256sum "$TMP/$NAME.tar.gz" | cut -d' ' -f1)" ] || die "checksum mismatch: the download is damaged, try again"
tar -xzf "$TMP/$NAME.tar.gz" -C "$TMP"
(cd "$TMP/$NAME" && sha256sum --quiet -c SHA256SUMS) || die "file checksums do not match: the download is damaged, try again"
[ -f "$TMP/$NAME/linux/sixm" ] || die "SixM server $VERSION predates this installer. Install it from the archive instead (docs/hosting/HOSTING_LINUX.md)."
SIXM_DOWNLOADS=$BASE bash "$TMP/$NAME/linux/sixm" install --from "$TMP/$NAME" "$@"
