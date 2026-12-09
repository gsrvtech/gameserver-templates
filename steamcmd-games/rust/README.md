# Rust

## Author & Contributors

| Name   | GitHub Profile             | Buy me a Coffee                                                                     |
|--------|----------------------------|-------------------------------------------------------------------------------------|
| gOOvER | https://github.com/gOOvER  | [![donate](https://img.shields.io/badge/Donate-Ko--fi-red)](https://donate.goover.dev) |

---

## About Rust

The only aim in **Rust** is to survive. This Pelican egg installs Facepunch's Rust Dedicated Server (Steam App ID `258550`) via SteamCMD and runs it on **Debian 13 (Trixie)** with full **.NET 11 / RustEngine** compatibility, Steam beta branch selection (e.g. `new-engine`, `staging`), and optional modding framework support (`vanilla`, `oxide`, `oxide-staging`, `carbon`).

---

## Download this Egg

This is a **Pelican** YAML egg (`egg-rust.yaml`).

> **Pterodactyl users:** You can get a Pterodactyl-compatible version in two ways:
> - 🔀 Convert it yourself with **[Scramble Egg Converter](https://redthirten.github.io/scramble-egg-converter/)**
> - 💬 Download a pre-built version via `/egg download` in our **[Discord server](http://discord.gg/raurR4vshX)**

---

## Docker Image

- `ghcr.io/goover/games:rust` (Linux `amd64`, based on `node:24-trixie-slim` / Debian 13 Trixie)

Includes all required .NET 11 / SteamCMD / Rust runtime libraries (`libicu76`, `libssl3t64`, `libkrb5-3`, `zlib1g`, `libgdiplus`, `lib32gcc-s1`, `lib32stdc++6`, `libsdl2-2.0-0:i386`) and a modernized Node.js 24 WebRCON wrapper.

---

## New Rust Engine (`new-engine` Branch)

To test Facepunch's custom .NET 11 Rust Engine before the public switch:

1. Set **`Steam Branch` (`SRCDS_BETAID`)** to `new-engine`.
2. Set **`Modding Framework` (`FRAMEWORK`)** to `vanilla` (until Oxide/Carbon release compatible builds).
3. Reinstall or restart the server with `AUTO_UPDATE=1`.

---

## Server Ports

| Port | Default | Protocol | Description |
|------|---------|----------|-------------|
| Game | `28015` | UDP | Primary game port |
| Query | `27017` | UDP | Steam server browser query port |
| RCON | `28016` | TCP | WebRCON port (used by `wrapper.js` & RCON tools) |
| Rust+ App | `28082` | TCP | Companion app port (`-1` to disable) |

---

## Minimum RAM Warning

The server requires at least **4096 MB** of RAM to start and generate a map (larger worlds require more).

---

## Support

Support is provided exclusively via Discord.

[![Join our Discord server!](https://invidget.switchblade.xyz/raurR4vshX)](http://discord.gg/raurR4vshX)

---

## Home Hosting

I cannot and will not provide support for servers hosted at home. 99 % of such issues are caused by incorrect network settings across many different configurations — I simply don't have the time to debug them individually.

---

## Tags

`steamcmd`, `survival`, `pvp`, `rust`

---

## License

This Egg is licensed under the AGPLv3 licence.
