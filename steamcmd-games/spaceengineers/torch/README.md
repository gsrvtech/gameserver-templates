# Space Engineers - Torch Server

## Author & Contributors

| Name | GitHub Profile | Support |
| :--- | :--- | :--- |
| gOOvER | https://github.com/gOOvER | [![Support](https://img.shields.io/badge/Support-donate.goover.dev-ff69b4?logo=ko-fi&logoColor=white)](https://donate.goover.dev) |

---

## About Space Engineers - Torch Server

Torch is the successor to SE Server Extender and gives server admins the tools they need to keep
their Space Engineers servers running smoothly. It features a user interface with live management
tools and a plugin system so you can run your server exactly how you'd like. Torch is still in early
development so there may be bugs and incomplete features.

!!!!! DO NOT CANCEL THE FIRST START, OR YOU NEED TO DELETE THE SERVER AND CREATE FROM SCRATCH !!!!

### Docker Images
- `ghcr.io/goover/wine:staging`

---

## Download this Egg

| Panel | File |
| :--- | :--- |
| **Pelican** (`PLCN_v3`) | [`egg-space-engineers--torch-server.yaml`](egg-space-engineers--torch-server.yaml) |
| **Pterodactyl** (`PTDL_v2`) | [`pterodactyl-egg-space-engineers--torch-server.json`](pterodactyl-egg-space-engineers--torch-server.json) |
| **Calagopus** (`CALA_v1`) | [`calagopus-egg-space-engineers--torch-server.json`](calagopus-egg-space-engineers--torch-server.json) |

> **Tip for Pelican Admins:** Install my [Custom Egg Repositories](https://github.com/goover-dev/custom-egg-repos) plugin to browse, import, and update all eggs from this repository directly inside Pelican's official Egg Browser.
> *Pterodactyl & Calagopus JSON files are automatically generated from the Pelican YAML source via [goover-dev/egg-converter-action](https://github.com/goover-dev/egg-converter-action).*

---

## Server Ports

| Port | Default | Description |
| :--- | :--- | :--- |
| Game / Primary Port | `{{SERVER_PORT}}` (free to set) | Main server connection port |
| Remote API Port | free to set | Remote API Port |
| Steam Port | free to set | Steam Port |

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
