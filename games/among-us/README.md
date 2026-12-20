# Among Us - Impostor Server

## Author & Contributors

| Name | GitHub Profile | Support |
| :--- | :--- | :--- |
| gOOvER | https://github.com/gOOvER | [![Support](https://img.shields.io/badge/Support-donate.goover.dev-ff69b4?logo=ko-fi&logoColor=white)](https://donate.goover.dev) |

---

## About Among Us - Impostor Server

Impostor is one of the first Among Us private servers, written in C#.

There are no special features at this moment, the goal is aiming to be as close as possible to the real server, for now. In a later stage, making modifications to game logic by modifying GameData packets can be looked at.

### Docker Images
- `ghcr.io/parkervcp/yolks:dotnet_8`
- `ghcr.io/parkervcp/yolks:dotnet_7`
- `ghcr.io/parkervcp/yolks:dotnet_6`

---

## Download this Egg

| Panel | File |
| :--- | :--- |
| **Pelican** (`PLCN_v3`) | [`egg-among-us--impostor-server.yaml`](egg-among-us--impostor-server.yaml) |
| **Pterodactyl** (`PTDL_v2`) | [`pterodactyl-egg-among-us--impostor-server.json`](pterodactyl-egg-among-us--impostor-server.json) |
| **Calagopus** (`CALA_v1`) | [`calagopus-egg-among-us--impostor-server.json`](calagopus-egg-among-us--impostor-server.json) |

> **Tip for Pelican Admins:** Install my [Custom Egg Repositories](https://github.com/goover-dev/custom-egg-repos) plugin to browse, import, and update all eggs from this repository directly inside Pelican's official Egg Browser.
> *Pterodactyl & Calagopus JSON files are automatically generated from the Pelican YAML source via [goover-dev/egg-converter-action](https://github.com/goover-dev/egg-converter-action).*

---

## Server Ports

| Port | Default | Description |
| :--- | :--- | :--- |
| Game / Primary Port | `{{SERVER_PORT}}` (free to set) | Main server connection port |

---

## Support

Support is provided via my Discord server:

[![Discord](https://img.shields.io/discord/1158000498952126464?label=Discord&logo=discord&logoColor=white)](https://dsc.gg/goover)

---

## Home Hosting

I cannot provide support for servers hosted at home. Most home-hosting issues are caused by local router/NAT/firewall configurations that I cannot debug individually.

---

## License

This Egg is licensed under the AGPLv3 / repository license.
