# ARK: Survival Ascended

## Author & Contributors

| Name | GitHub Profile | Support |
| :--- | :--- | :--- |
| gOOvER | https://github.com/gOOvER | [![Support](https://img.shields.io/badge/Support-donate.goover.dev-ff69b4?logo=ko-fi&logoColor=white)](https://donate.goover.dev) |

---

## About ARK: Survival Ascended

ARK is reimagined from the ground-up into the next-generation of video game technology with Unreal
Engine 5! Form a tribe, tame & breed hundreds of unique dinosaurs and primeval creatures, explore,
craft, build, and fight your way to the top of the food-chain. Your new world awaits!
Runs via gOOvER's Proton-GE image.

### Docker Images
- `ghcr.io/goover/steam:proton`

---

## Download this Egg

| Panel | File |
| :--- | :--- |
| **Pelican** (`PLCN_v3`) | [`pelican-egg-arksa.yaml`](pelican-egg-arksa.yaml) |
| **Pterodactyl** (`PTDL_v2`) | [`pterodactyl-egg-arksa.json`](pterodactyl-egg-arksa.json) |
| **Calagopus** (`CALA_v1`) | [`calagopus-egg-arksa.json`](calagopus-egg-arksa.json) |

> **Tip for Pelican Admins:** Install my [Custom Egg Repositories](https://github.com/goover-dev/custom-egg-repos) plugin to browse, import, and update all eggs from this repository directly inside Pelican's official Egg Browser.
> *Pterodactyl & Calagopus JSON files are automatically generated from the Pelican YAML source via [goover-dev/egg-converter-action](https://github.com/goover-dev/egg-converter-action).*

---

## Server Ports

| Port | Default | Description |
| :--- | :--- | :--- |
| Game / Primary Port | `{{SERVER_PORT}}` (free to set) | Main server connection port |
| [SERVER] RCON Port | `37015` | RCON port for remote console access. Does not need to be publicly exposed. |

---

## Support

Support is provided via my Discord server:

[![Discord](https://img.shields.io/discord/1158000498952126464?label=Discord&logo=discord&logoColor=white)](https://dsc.gg/goover)

---

## Home Hosting

I cannot provide support for servers hosted at home. Most home-hosting issues are caused by local router/NAT/firewall configurations that I cannot debug individually.

---

## License

This Egg is licensed under the [AGPLv3](LICENCE.md) license.
