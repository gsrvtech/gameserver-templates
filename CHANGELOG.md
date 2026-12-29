# Changelog

All notable changes to this repository will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]
### Changed
- **StarRupture (`steamcmd-games/starrupture`)**: Verified and updated egg for **Update 3: Custom Game & Hotfix 0.4.1** (Steam AppID `3809400`, public branch build `27247824`), regenerated the egg UUID (`580b528c-322a-4758-b7a4-784b1014ad3f`) to avoid colliding with the official Pelican egg, updated `README.md` with Hotfix 0.4.1 branch & UDP-only port guidance, and added optional `EXTRA_FLAGS`, `VALIDATE`, and `STEAM_BETAID` variables.

### Security
- **StarRupture (`steamcmd-games/starrupture`)**: Added `DISABLE_REMOTE_CONTROL` (default `1`) appending `-RCWebControlDisable -RCWebInterfaceDisable` to the startup command to mitigate the unauthenticated Unreal Engine Remote Control HTTP vulnerability.

### Fixed
- **StarRupture (`steamcmd-games/starrupture`)**: Fixed empty default values on required `SESSION_NAME` (`MySaveGame`) and `SAVEGAME_NAME` (`AutoSave0.sav`) variables and corrected the `Save Intervall` typo to `Save Interval`.

## [2026-12-20]
### Added
- Imported 6 additional eggs from `DevEggs` into Pelican `PLCN_v3` YAML format with modernized `_scripts/egg-install-script.sh` install scripts, `ghcr.io/goover/*` Docker images, and READMEs (`Last Oasis`, `Kerbal Space Program - LMP Mod`, `Sniper Elite 4`, `EXILED SCP:SL Egg`, `Assetto Corsa Competizione`, `Dark Messiah Wine`).
- Imported 18 official gOOvER-authored eggs into Pelican `PLCN_v3` YAML format with modernized `_scripts/egg-install-script.sh` install scripts (`Among Us - Impostor Server`, `Citadel: Forged with Fire`, `Craftopia`, `Empyrion: Galactic Survival`, `Rising World Java Legacy`, `Rising World Unity`, `SCP:SL`, `SogeBot`, `Solace Crafting`, `Soldat`, `Space Engineers`, `Stationeers`, `Stationeers (BepInEx)`, `The Front`, `TS3 Manager`, `Uptime Kuma`, `Valheim BepInEx`, `Valheim Plus Mod`).
- Added automated GitHub Actions conversion workflow (`.github/workflows/convert-eggs.yml`) powered by [`goover-dev/egg-converter-action@v1`](https://github.com/goover-dev/egg-converter-action) generating Pterodactyl (`PTDL_v2`) and Calagopus (`CALA_v1`) JSON files alongside every Pelican YAML egg.
- Created 20 missing per-egg `README.md` files, `CONTRIBUTORS.md`, `CHANGELOG.md`, and `.github/assets/` branding files.

### Fixed
- **7 Days to Die (`steamcmd-games/7d2d`)**: Quoted startup flags containing spaces/special characters (`GAME_NAME`, `GAME_WORLD`, `WORLD_SEED`, `WEB_URL`, `LANGUAGE`, `TELNET_PW`), replaced unsafe `$(...)` telnet/rcon command substitution with `if/else` + `rcon -t telnet ... --retry 3 --retry-delay 2s`, added `mkdir -p logs`, fixed invalid `WORLD_SIZE` default (`6192` → `6144`), and updated `README.md` with accurate 2026 ports (`26900–26903`, `8081`, `8080`).

### Changed
- Standardized all egg `author` emails across the repository to `eggs@goover.dev` (updated 14 remaining eggs).
- Upgraded all 9 remaining older SteamCMD template eggs (`7d2d`, `abionicfactor`, `aloft`, `arksa`, `aska`, `echosofelysium`, `motortown`, `sonsoftheforest`, `starrupture`) to the latest `_scripts/egg-install-script.sh` template (including the SteamCMD self-update bootstrap fix & `copy_game_libs()`) and added the unified header box to `games/cybermp`.
- Replaced all remaining `ghcr.io/parkervcp/*` and `ghcr.io/pelican-eggs/*` runtime & installer Docker images across all Pelican YAML eggs and READMEs with `ghcr.io/goover/*` images (`wine:staging`, `wine:stable`, `apps:uptimekuma`, `bots:sogebot`, `games:thefront`, `dotnet:6/7/8`, `java:8`, `debian:13-trixie`, `steamcmd:debian/ubuntu/mono`, `installers:debian`).
- Rebuilt root `README.md` with full categorized catalog of all eggs (Pelican, Pterodactyl & Calagopus links), updated badges, and links to `goover-dev/custom-egg-repos`, `goover-dev/egg-converter-action`, and `goover-dev/rcon-cli`.
- Updated 34 existing per-egg `README.md` files to replace legacy `switchblade.xyz` / `discord.gg/raurR4vshX` links with `https://dsc.gg/goover` and include direct download links for Pelican, Pterodactyl, and Calagopus formats.
