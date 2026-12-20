# The Riftbreaker

## Author & Contributors

| Name   | GitHub Profile             | Buy me a Coffee                                                                     |
|--------|----------------------------|-------------------------------------------------------------------------------------|
| gOOvER | https://github.com/gOOvER  | [![donate](https://img.shields.io/badge/Donate-Ko--fi-red)](https://donate.goover.dev) |

*Based on [pelican-eggs/games-steamcmd#328](https://github.com/pelican-eggs/games-steamcmd/pull/328) and [pelican-eggs/yolks#387](https://github.com/pelican-eggs/yolks/pull/387), adapted for `ghcr.io/goover/games:riftbreaker` (standalone `debian:trixie-slim` + WineHQ Staging).*

---

## About The Riftbreaker

**The Riftbreaker** is a base-building, survival game with Action-RPG elements. This Pelican egg installs EXOR Studios' Windows dedicated co-op server (Steam App ID `4114030`) via SteamCMD and runs it headless under Wine Staging on Linux `amd64`.

---

## Download this Egg

| Panel | File |
| :--- | :--- |
| **Pelican** (`PLCN_v3`) | [`egg-the-riftbreaker.yaml`](egg-the-riftbreaker.yaml) |
| **Pterodactyl** (`PTDL_v2`) | [`pterodactyl-egg-the-riftbreaker.json`](pterodactyl-egg-the-riftbreaker.json) |
| **Calagopus** (`CALA_v1`) | [`calagopus-egg-the-riftbreaker.json`](calagopus-egg-the-riftbreaker.json) |

> **Tip for Pelican Admins:** Install my [Custom Egg Repositories](https://github.com/goover-dev/custom-egg-repos) plugin to browse, import, and update all eggs from this repository directly inside Pelican's official Egg Browser.
> *Pterodactyl & Calagopus JSON files are automatically generated from the Pelican YAML source via [goover-dev/egg-converter-action](https://github.com/goover-dev/egg-converter-action).*
---

## Docker Image

- `ghcr.io/goover/games:riftbreaker` (Linux `amd64`, standalone `debian:trixie-slim` + WineHQ Staging + Python 3 + Xvfb)

The image ships a pre-built 64-bit Wine prefix template (`vcrun2022` + `d3dcompiler_47`) that is synced into `/home/container/.wine` on first start. Subsequent starts reuse the persistent prefix.

---

## Server Ports & Networking

| Mode | Port / Identity | Description |
|------|-----------------|-------------|
| **Direct IP** (`RB_NETWORK=direct`) | UDP `6321` (primary allocation) | Connect via `connect "ip:<IP>:6321"` in the in-game console |
| **Steam** (`RB_NETWORK=steam`) | Dynamic `steamid:` (logged on start) | Connect via `connect "steamid:<SERVER_ID>"` or enable `RB_BROADCAST=1` |

---

## Passwords (Optional)

In `panel` mode, create `server/riftbreaker-secrets.json` to configure optional join or RCON passwords without storing them in Panel environment variables:

```json
{
  "join_password": "your-join-password",
  "rcon_password": "your-rcon-password"
}
```

---

## Support

Support is provided exclusively via Discord.

[![Join my Discord server!](https://invidget.switchblade.xyz/raurR4vshX)](https://dsc.gg/goover)

---

## Home Hosting

I cannot and will not provide support for servers hosted at home. 99 % of such issues are caused by incorrect network settings across many different configurations — I simply don't have the time to debug them individually.

---

## Tags

`steamcmd`, `wine`, `coop`, `survival`, `base-building`, `action-rpg`

---

## License

This Egg is licensed under the AGPLv3 licence.
