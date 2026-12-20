# The Front

## Author & Contributors

| Name | GitHub Profile | Support |
| :--- | :--- | :--- |
| gOOvER | https://github.com/gOOvER | [![Support](https://img.shields.io/badge/Support-donate.goover.dev-ff69b4?logo=ko-fi&logoColor=white)](https://donate.goover.dev) |

---

## About The Front

The Front is a survival open-world crafting shooter. You play the role of a resistance fighter sent back in time to stop the rise of a tyrannical empire.

### Docker Images
- `ghcr.io/parkervcp/steamcmd:debian`

---

## Download this Egg

| Panel | File |
| :--- | :--- |
| **Pelican** (`PLCN_v3`) | [`egg-the-front.yaml`](egg-the-front.yaml) |
| **Pterodactyl** (`PTDL_v2`) | [`pterodactyl-egg-the-front.json`](pterodactyl-egg-the-front.json) |
| **Calagopus** (`CALA_v1`) | [`calagopus-egg-the-front.json`](calagopus-egg-the-front.json) |

> **Tip for Pelican Admins:** Install my [Custom Egg Repositories](https://github.com/goover-dev/custom-egg-repos) plugin to browse, import, and update all eggs from this repository directly inside Pelican's official Egg Browser.
> *Pterodactyl & Calagopus JSON files are automatically generated from the Pelican YAML source via [goover-dev/egg-converter-action](https://github.com/goover-dev/egg-converter-action).*

---

## Server Ports

| Port | Default | Description |
| :--- | :--- | :--- |
| Game / Primary Port | `{{SERVER_PORT}}` (free to set) | Main server connection port |
| [SERVER] BeaconPort | `27016` | port+1 |
| [SERVER] QueryPort | `27017` | port+2 |
| [SERVER] ShutDownServicePort | `27017` | port +3 |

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
