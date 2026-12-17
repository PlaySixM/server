# Report a vulnerability

Report security problems privately through [GitHub's private vulnerability reporting](https://github.com/PlaySixM/server/security/advisories/new), or by email to sixmsupport@gmail.com. Do not open a public issue or discussion for them.

Include the affected server version (`sixm status` or the `VERSION` file), the platform (Linux installer, Windows, Pterodactyl, Docker or the plain archive), what you expected, what happened and a minimal redacted description. Do not attach credentials, account tokens, private keys, the contents of `sixm-data/state`, management API keys, raw network captures or crash dumps.

Each release lists SHA-256 checksums for its archives (`SHA256SUMS` and a `.sha256` file per archive). The installer checks them before it installs anything.
