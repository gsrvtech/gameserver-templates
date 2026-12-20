# AthenaBot

## Author & Contributors

| Name   | GitHub Profile               | Buy me a Coffee                                       |
|--------|------------------------------|-------------------------------------------------------|
| gOOvER | https://github.com/gOOvER   | [![donate](https://img.shields.io/badge/Donate-Ko--fi-red)](https://donate.goover.dev) |

---

## About AthenaBot

**AthenaBot** (Lynx Athena Bot) is a feature-rich Discord bot built with Discord.js and Node.js. It runs with a bundled MongoDB instance inside the container, making self-hosting straightforward with no external database required.

---

## Download this Egg

| Panel | File |
| :--- | :--- |
| **Pelican** (`PLCN_v3`) | [`egg-athena-bot.yaml`](egg-athena-bot.yaml) |
| **Pterodactyl** (`PTDL_v2`) | [`pterodactyl-egg-athena-bot.json`](pterodactyl-egg-athena-bot.json) |
| **Calagopus** (`CALA_v1`) | [`calagopus-egg-athena-bot.json`](calagopus-egg-athena-bot.json) |

> **Tip for Pelican Admins:** Install my [Custom Egg Repositories](https://github.com/goover-dev/custom-egg-repos) plugin to browse, import, and update all eggs from this repository directly inside Pelican's official Egg Browser.
> *Pterodactyl & Calagopus JSON files are automatically generated from the Pelican YAML source via [goover-dev/egg-converter-action](https://github.com/goover-dev/egg-converter-action).*
---

## MongoDB

MongoDB runs inside the container. The connection URL is automatically derived from the following egg variables:

| Variable      | Default | Description                                                                                  |
|---------------|---------|----------------------------------------------------------------------------------------------|
| `MONGO_PORT`  | `27017` | Port MongoDB listens on. Change per server instance to run multiple bots on the same node.   |
| `MONGO_DB`    | `botdb` | MongoDB database name.                                                                       |

The resulting URL `mongodb://127.0.0.1:<MONGO_PORT>/<MONGO_DB>` is written to `/home/container/.mongo_url` on every start.

---

## Server Ports

No network port is required for this bot.

---

## Support

Support is provided exclusively via Discord.

[![Discord](https://img.shields.io/discord/1158000498952126464?label=Discord&logo=discord&logoColor=white)](https://dsc.gg/goover)

---

## Home Hosting

I cannot and will not provide support for servers hosted at home. 99 % of such issues are caused by incorrect network settings across many different configurations — I simply don't have the time to debug them individually.

---

## Tags

`discord-bot`, `nodejs`, `javascript`, `mongodb`, `discord.js`

---

## License

This Egg is licensed under the [AGPLv3](LICENCE.md) licence.
