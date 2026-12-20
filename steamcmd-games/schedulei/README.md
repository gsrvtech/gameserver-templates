# Schedule I

## Author & Contributors

| Name   | GitHub Profile               | Buy me a Coffee                                       |
|--------|------------------------------|-------------------------------------------------------|
| gOOvER | https://github.com/gOOvER   | [![donate](https://img.shields.io/badge/Donate-Ko--fi-red)](https://donate.goover.dev) |

---

## About Schedule I

**Schedule I** is an open-world drug dealer simulation game by TVGS. Start small, build your operation, manage supply chains, handle shady contacts, and expand your criminal empire — all while keeping a low profile. The game features a rich open world with detailed NPC routines and a progression system that rewards strategic thinking.

- **Steam**: [store.steampowered.com/app/3164500](https://store.steampowered.com/app/3164500/Schedule_I/)
- **SteamDB**: [steamdb.info/app/3164500](https://steamdb.info/app/3164500/)

---

## About this Egg

This repository contains **two variants** of the Schedule I dedicated server egg:

| Variant | File | Runtime |
|---------|------|---------|
| **Proton** | `egg-schedule-i-proton.yaml` | Proton (recommended) |
| **Wine**   | `egg-schedule-i-wine.yaml`   | Wine (fallback if Proton fails) |

The server is powered by the **S1DedicatedServerMod** (MelonLoader). You must use Proton or Wine because only the Windows binary is available.

> ⚠️ **Important:** A Steam account that **owns Schedule I** (App ID: 3164500) is required to download the game files.

---

## Download this Egg

| Panel | File |
| :--- | :--- |
| **Pelican** (`PLCN_v3`) | [`egg-schedule-i-proton.yaml`](egg-schedule-i-proton.yaml) |
| **Pelican** (`PLCN_v3`) | [`egg-schedule-i-wine.yaml`](egg-schedule-i-wine.yaml) |
| **Pterodactyl** (`PTDL_v2`) | [`pterodactyl-egg-schedule-i-proton.json`](pterodactyl-egg-schedule-i-proton.json) |
| **Pterodactyl** (`PTDL_v2`) | [`pterodactyl-egg-schedule-i-wine.json`](pterodactyl-egg-schedule-i-wine.json) |
| **Calagopus** (`CALA_v1`) | [`calagopus-egg-schedule-i-proton.json`](calagopus-egg-schedule-i-proton.json) |
| **Calagopus** (`CALA_v1`) | [`calagopus-egg-schedule-i-wine.json`](calagopus-egg-schedule-i-wine.json) |

> **Tip for Pelican Admins:** Install my [Custom Egg Repositories](https://github.com/goover-dev/custom-egg-repos) plugin to browse, import, and update all eggs from this repository directly inside Pelican's official Egg Browser.
> *Pterodactyl & Calagopus JSON files are automatically generated from the Pelican YAML source via [goover-dev/egg-converter-action](https://github.com/goover-dev/egg-converter-action).*
---

## Server Ports

| Port        | Default      | Description               |
|-------------|--------------|---------------------------|
| Game Port   | free to set  | Main game connection port |
| Query Port  | free to set  | Steam query port          |

---

## Support

Support is provided exclusively via Discord.

[![Discord](https://img.shields.io/discord/1158000498952126464?label=Discord&logo=discord&logoColor=white)](https://dsc.gg/goover)

---

## Home Hosting

I cannot and will not provide support for servers hosted at home. 99 % of such issues are caused by incorrect network settings across many different configurations — I simply don't have the time to debug them individually.

---

## Tags

`simulation`, `open-world`, `steam`, `multiplayer`, `crime`, `proton`, `wine`

---

## License

This Egg is licensed under the [AGPLv3](LICENCE.md) licence.
