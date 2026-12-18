# Pelican & Pterodactyl Egg Install Script Templates

Standardized, Pelican Wings–tested install script templates organized by workload category.

All templates strictly enforce:
- `set -euo pipefail` with safe `tput`/`clear` fallbacks (zero TTY crashes)
- `C.UTF-8` locale (zero `setlocale` warnings)
- Operations strictly inside `/mnt/server` (`$HOME`) — **never** touching read-only `/mnt/install`
- Consistent Box-Header (`╔═══╗`), Tree-Sections (`┌─ ... └─`), and `✓` / `→` / `⚠` / `✗` logging

---

## Which Template to Use?

| Template | Use Case | Key Features |
| :--- | :--- | :--- |
| **[`egg-install-steamcmd.sh`](egg-install-steamcmd.sh)** | **SteamCMD / DepotDownloader Games** (Linux, Wine, Proton) | SteamCMD self-update bootstrap (`./steamcmd.sh +quit \|\| true`), AppID `1007`, DepotDownloader fallback, 32/64-bit `steamclient.so`, beta branches, custom library hooks, full system info check |
| **[`egg-install-game.sh`](egg-install-game.sh)** | **Non-Steam Games** (GitHub Releases / Direct URL) | GitHub Releases API resolver (`ASSET_REGEX`) or direct URL, retry downloads, optional SHA-256 checksum verification, `.tar.gz`/`.tar.xz`/`.zip`/binary handling, `chmod +x`, non-destructive config init |
| **[`egg-install-app.sh`](egg-install-app.sh)** | **Web Apps & All-in-One Services** (Zipline, Forgejo, Wiki.js, AegisTickets) | Data directory scaffolding, embedded PostgreSQL 18 (`postgres_data`, `0700`) / SQLite setup, cryptographic secret generation (`0600` `.env`), non-destructive reinstalls |
| **[`egg-install-bot.sh`](egg-install-bot.sh)** | **Discord & Utility Bots** (Node.js / Python) | Git clone/pull with optional PAT auth (token stripped from remote URL), automatic `pnpm`/`npm ci`/`npm install` or Python `.venv` + `requirements.txt` |
| **[`system-info.sh`](system-info.sh)** | **Standalone System Diagnostics** | Host/container kernel, distro, virtualization, CPU, RAM, disk report |

> **Note:** `egg-install-script.sh` is kept as a backwards-compatible copy of `egg-install-steamcmd.sh`.

---

## Local Verification Before Release

Test every egg built from these templates locally with the Pelican Test Suite (`pelican-test/suite.ps1`):

```powershell
cd "X:\Projekte\Pelican & Eggs\pelican-test"
.\suite.ps1 lint -Path "path\to\egg.yaml"
.\suite.ps1 install -Egg "path\to\egg.yaml" -ServerName "my-test"
```
