# MariaDB

## Author & Contributors

| Name   | GitHub Profile             | Buy me a Coffee                                                                         |
|--------|----------------------------|-----------------------------------------------------------------------------------------|
| gOOvER | https://github.com/gOOvER  | [![donate](https://img.shields.io/badge/Donate-Ko--fi-red)](https://donate.goover.dev) |

---

## About MariaDB

**MariaDB** is one of the most popular open-source relational database servers, created by the original developers of MySQL. This Pelican Egg provides a production-ready MariaDB server with multi-version Docker image selection (`LTS`, `Latest`, `13`, `12`, `11`, `11.4`, `10`), automatic database & user provisioning, secure auto-generated passwords, memory-aware InnoDB tuning, and automatic `mariadb-upgrade` when switching versions.

### Key Features

- **Multi-Version Support**: Switch between `ghcr.io/goover/mariadb:lts`, `latest`, `13`, `12`, `11`, `11.4`, and `10` directly in Pelican (`amd64` & `arm64`).
- **Automatic First-Run Provisioning**: Initializes the database with the actual selected MariaDB version, creates your initial database & user, removes anonymous users & test database, and auto-generates secure 24-character passwords into `/home/container/.credentials` (`chmod 600`) if left blank.
- **Secure by Default**: Remote `root@%` login is disabled unless explicitly enabled (`ALLOW_REMOTE_ROOT=1`).
- **Auto-Upgrade**: Detects MariaDB version changes on startup and automatically runs `mariadb-upgrade`.
- **Memory-Aware InnoDB Tuning**: `INNODB_BUFFER_POOL_SIZE=auto` automatically allocates 50% of `SERVER_MEMORY` (minimum `64M`).
- **Clean Shutdowns**: Runs `mariadbd` directly in the foreground under `tini`, ensuring graceful InnoDB shutdown on Pelican Stop (`^C`).

---

## Download this Egg

| Panel | File |
| :--- | :--- |
| **Pelican** (`PLCN_v3`) | [`egg-mariadb.yaml`](egg-mariadb.yaml) |
| **Pterodactyl** (`PTDL_v2`) | [`pterodactyl-egg-mariadb.json`](pterodactyl-egg-mariadb.json) |
| **Calagopus** (`CALA_v1`) | [`calagopus-egg-mariadb.json`](calagopus-egg-mariadb.json) |

> **Tip for Pelican Admins:** Install my [Custom Egg Repositories](https://github.com/goover-dev/custom-egg-repos) plugin to browse, import, and update all eggs from this repository directly inside Pelican's official Egg Browser.
> *Pterodactyl & Calagopus JSON files are automatically generated from the Pelican YAML source via [goover-dev/egg-converter-action](https://github.com/goover-dev/egg-converter-action).*
---

## Server Ports

| Port         | Default     | Description                       |
|--------------|-------------|-----------------------------------|
| MariaDB Port | free to set | Primary database port (e.g. 3306) |

---

## Variables

| Variable                  | Default              | Description                                                      |
|---------------------------|----------------------|------------------------------------------------------------------|
| `MYSQL_DATABASE`          | `pelican_db`         | Initial database created on first startup                        |
| `MYSQL_USER`              | `dbuser`             | Initial user with full privileges on `MYSQL_DATABASE`            |
| `MYSQL_PASSWORD`          | *(auto-generated)*   | Password for `MYSQL_USER` (saved to `.credentials` if empty)     |
| `MYSQL_ROOT_PASSWORD`     | *(auto-generated)*   | Password for `root` (saved to `.credentials` if empty)           |
| `ALLOW_REMOTE_ROOT`       | `0`                  | Allow remote `root@%` login (`0` = disabled, `1` = enabled)      |
| `USER_HOST`               | `%`                  | Allowed host pattern for `MYSQL_USER`                            |
| `BIND_ADDRESS`            | `0.0.0.0`            | Bind address (`0.0.0.0` or `::`)                                 |
| `MAX_CONNECTIONS`         | `150`                | Maximum simultaneous connections                                 |
| `INNODB_BUFFER_POOL_SIZE` | `auto`               | `auto` (50% of `SERVER_MEMORY`, min `64M`) or explicit (`256M`)  |
| `MAX_ALLOWED_PACKET`      | `64M`                | Maximum packet size                                              |
| `CHARACTER_SET`           | `utf8mb4`            | Default server character set                                     |
| `COLLATION`               | `utf8mb4_unicode_ci` | Default server collation                                         |
| `SLOW_QUERY_LOG`          | `0`                  | Enable slow query logging to `log/mariadb/slow.log`              |
| `AUTO_UPGRADE`            | `1`                  | Automatically run `mariadb-upgrade` on version change            |
| `EXTRA_ARGS`              | *(empty)*            | Additional CLI arguments passed to `mariadbd`                    |

---

## Support

Support is provided exclusively via Discord.

[![Discord](https://img.shields.io/discord/1158000498952126464?label=Discord&logo=discord&logoColor=white)](https://dsc.gg/goover)

---

## Home Hosting

I cannot and will not provide support for servers hosted at home. 99 % of such issues are caused by incorrect network settings across many different configurations — I simply don't have the time to debug them individually.

---

## Tags

`database`, `mariadb`, `mysql`, `sql`, `self-hosted`

---

## License

This Egg is licensed under the [AGPLv3](LICENCE.md) licence.
