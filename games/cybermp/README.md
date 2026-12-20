# CyberMP (Cyberpunk 2077)

## Author & Contributors

| Name   | GitHub Profile               | Buy me a Coffee                                       |
|--------|------------------------------|-------------------------------------------------------|
| gOOvER | https://github.com/gOOvER   | [![donate](https://img.shields.io/badge/Donate-Ko--fi-red)](https://donate.goover.dev) |

---

## About CyberMP

**[CyberMP](https://cyber.mp/)** is a multiplayer mod for **Cyberpunk 2077** with dedicated servers and a resource scripting API.

The egg downloads the Linux server build from [CyberMP-Server-Releases](https://github.com/Cyber-MP/CyberMP-Server-Releases/releases) and runs it on `ghcr.io/goover/debian:13-trixie`. Required shared libraries (`libssl1.1`, `nng`, `c-ares`, `libcurl-gnutls`) are bundled into `./libs` during installation.

- **Documentation:** [docs.cyber.mp](https://docs.cyber.mp)

---

## Download this Egg

| Panel | File |
| :--- | :--- |
| **Pelican** (`PLCN_v3`) | [`egg-cyber-m-p.yaml`](egg-cyber-m-p.yaml) |
| **Pterodactyl** (`PTDL_v2`) | [`pterodactyl-egg-cyber-m-p.json`](pterodactyl-egg-cyber-m-p.json) |
| **Calagopus** (`CALA_v1`) | [`calagopus-egg-cyber-m-p.json`](calagopus-egg-cyber-m-p.json) |

> **Tip for Pelican Admins:** Install my [Custom Egg Repositories](https://github.com/goover-dev/custom-egg-repos) plugin to browse, import, and update all eggs from this repository directly inside Pelican's official Egg Browser.
> *Pterodactyl & Calagopus JSON files are automatically generated from the Pelican YAML source via [goover-dev/egg-converter-action](https://github.com/goover-dev/egg-converter-action).*
---

## Server Ports

TCP and UDP use the same port.

| Port       | Default | Description               |
|------------|---------|---------------------------|
| Game Port  | 2077    | Main game connection port |

---

## Variables

| Variable | Default | Description |
| --- | --- | --- |
| `SERVER_VERSION` | `latest` | Release tag such as `v4.0.4-beta.1`, or `latest`. Reinstall to apply. |
| `PUBLIC_ADDRESS` | empty | Public IP/hostname clients connect to (`connection_host_addr`). Required for the server list. |
| `CYBERMP_MAX_PLAYERS` | `20` | Maximum player slots. |
| `CYBERMP_PRIVATE_TOKEN` | empty | Masterlist token. Leave empty for private servers. |
| `CYBERMP_DISABLE_VOICE` | `false` | Disable the built-in VoIP server. |
| `CYBERMP_EP2_DLC_ENABLED` | `false` | Enable Phantom Liberty content. |

Other settings, including the `resources` list, are configured in `server.toml`. It is kept across reinstalls.

---

## Support

Support is provided exclusively via Discord.

[![Discord](https://img.shields.io/discord/1158000498952126464?label=Discord&logo=discord&logoColor=white)](https://dsc.gg/goover)

---

## License

This Egg is licensed under the [AGPLv3](LICENCE.md) licence.
